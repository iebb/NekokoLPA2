import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ble/ble.dart';
import 'package:logging/logging.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../euicc_adapter.dart';
import '../../utils/error_codes.dart';
import 'ble_adapter.dart';
import 'ble_transport_utils.dart';
import 'foesim_claim.dart';
import 'foesim_frame_decoder.dart';

/// FOESIM / 7eSIM Bluetooth eSIM reader (advertises as `eSIM-BLE-XXXXXXXX`).
///
/// It uses the same framed APDU tunnel as ESTKme-RED:
///
///   0x04 | len_lo | len_hi | `<payload>`
///
/// but with a different characteristic layout and its own claim (see
/// [claimFoesimReader]).
/// Verified against a real reader on 2026-11-13.
class FoesimBleAdapter extends BaseAdapter implements BleAdapter {
  static final Logger _log = Logger('FoesimBleAdapter');

  FoesimBleAdapter() : super(_log);

  BluetoothDevice? _device;
  BluetoothCharacteristic? _txChar;
  BluetoothCharacteristic? _rxChar;
  StreamSubscription? _rxSub;

  // A single, long-lived notification subscription. Re-subscribing per
  // request makes flutter_blue_plus replay the last value on each listen,
  // which mixes a stale frame into the next response and corrupts the SW.
  final FoesimFrameDecoder _decoder = FoesimFrameDecoder();
  Completer<Uint8List>? _pendingResponse;
  int _pendingCmd = -1;

  // On-device GATT (bleak, E8:05:ED:E5:63:FC):
  //   service 00004553-...
  //     0000494d-...  write, write-without-response  (host -> reader)
  //     00004553-...  notify, CCCD 00002902-...      (reader -> host)
  final Guid serviceUuid = Guid('4553');
  final Guid txCharUuid = Guid('494d');
  final Guid rxCharUuid = Guid('4553');

  static const Duration _claimTimeout = Duration(seconds: 5);
  static const String _installIdKey = 'foesim_ble_install_id';

  final StreamController<EuiccPortState> _stateController =
      StreamController<EuiccPortState>.broadcast();

  @override
  Stream<EuiccPortState> get stateStream => _stateController.stream;

  @override
  bool get requiresRefresh => false;

  @override
  String? get lastAtr => null;

  @override
  Future<List<Reader>> listReaders({bool force = false}) async {
    return connectedReader != null ? [connectedReader!] : <Reader>[];
  }

  @override
  Future<void> connect(Reader reader) async {
    return await runExclusive(() async {
      updateConnectedReader(reader);
      // Reader ids are "<type>: <name>|<deviceId>".
      final deviceId = reader.id.split('|').last;
      _device = BluetoothDevice.fromId(deviceId);
      log.info('Connecting to FOESIM BLE device: $deviceId');
      try {
        await connectBleDevice(_device!, log, progress: connectProgress);

        // NOTE: do not subscribe to connectionState here. On Windows the
        // flutter_blue_plus WinRT backend emits a transient `disconnected`
        // while CCCD is being subscribed, which would clear the two
        // characteristics before the handshake and make _transmit throw
        // "FOESIM BLE not connected". Disconnect is handled by disconnect().
        reportConnectStep(ReaderConnectStep.discoveringServices);
        final services = await _device!.discoverServices();
        final service = services.firstWhere(
          (s) => s.uuid == serviceUuid,
          orElse: () => throw AppException(
            AppErrorCode.ERROR_BLUETOOTH_SERVICE_NOT_FOUND,
            message: 'FOESIM BLE service (4553) not found',
          ),
        );

        _txChar = service.characteristics.firstWhere(
          (c) => c.uuid == txCharUuid,
          orElse: () => throw AppException(
            AppErrorCode.ERROR_BLUETOOTH_CHARACTERISTIC_NOT_FOUND,
            message: 'FOESIM TX characteristic (494d) not found',
          ),
        );
        _rxChar = service.characteristics.firstWhere(
          (c) => c.uuid == rxCharUuid,
          orElse: () => throw AppException(
            AppErrorCode.ERROR_BLUETOOTH_CHARACTERISTIC_NOT_FOUND,
            message: 'FOESIM RX characteristic (4553) not found',
          ),
        );
        log.info('Found characteristics - TX: $txCharUuid, RX: $rxCharUuid');

        reportConnectStep(ReaderConnectStep.enablingNotifications);
        await _rxChar!.setNotifyValue(true);
        await _rxSub?.cancel();
        _rxSub = _rxChar!.onValueReceived.listen(_onNotification);

        // Until a claim is accepted the reader rejects every card APDU with
        // 6988. MANAGE CHANNEL / SELECT AID are handled later by
        // BaseAdapter.openLogicalChannel -- do not send them here.
        reportConnectStep(ReaderConnectStep.initializing);
        final claimed = await claimFoesimReader(
          (payload) => _transmit(0x02, payload, timeout: _claimTimeout),
          installId: await _installIdSuffix(),
        );
        // Do not hard-fail without an acknowledgement: the card path is what
        // matters, and MANAGE CHANNEL surfaces a reader that stayed locked.
        if (claimed) {
          log.info('FOESIM BLE claim acknowledged (02 00 00)');
        } else {
          log.warning('FOESIM BLE claim not acknowledged');
        }

        _stateController.add(EuiccPortState.open);
      } catch (e) {
        log.shout('Connection failed: $e');
        await disconnect();
        if (e is TimeoutException) {
          throw AppException(
            AppErrorCode.ERROR_BLUETOOTH_TIMEOUT,
            originalError: e,
          );
        }
        throw AppException(
          AppErrorCode.ERROR_BLUETOOTH_CONNECT_FAILED,
          originalError: e,
        );
      }
    });
  }

  @override
  Future<void> disconnect() async {
    return await runExclusive(() async {
      log.info('Disconnecting from FOESIM BLE device...');
      await _rxSub?.cancel();
      _rxSub = null;
      _pendingResponse = null;
      _pendingCmd = -1;
      _decoder.clear();
      await _device?.disconnect();
      _device = null;
      _txChar = null;
      _rxChar = null;
      updateConnectedReader(null);
      _stateController.add(EuiccPortState.closed);
      log.info('Disconnected.');
    });
  }

  /// BaseAdapter.sendApdu routes through ApduChainer, which appends Le=0x00
  /// to any command without an explicit Le. This reader drops the link when
  /// TERMINAL CAPABILITY (80 AA ...) carries that extra byte -- measured on
  /// hardware: 15-byte command answers 9000, the same command plus 0x00
  /// times out and disconnects. Send framework-level APDUs verbatim.
  @override
  Future<Uint8List> sendApdu(Uint8List apdu) async {
    return await runExclusive(() async => await sendRawApdu(apdu));
  }

  @override
  Future<Uint8List> sendRawApdu(Uint8List apdu) async {
    // 04 | LEN | APDU  ->  CMD | LEN | DATA+SW
    final resp = await _transmit(0x04, apdu);
    if (resp.length < 3) {
      log.warning('APDU << Error: Invalid response length (${resp.length})');
      throw AppException(
        AppErrorCode.ERROR_TRANSACTION_FAILED,
        message: 'Invalid response from FOESIM BLE',
      );
    }
    return resp.sublist(3);
  }

  Future<Uint8List> _transmit(
    int cmd,
    Uint8List? payload, {
    Duration timeout = const Duration(seconds: 15),
  }) async {
    if (_device == null || _txChar == null || _rxChar == null) {
      throw AppException(
        AppErrorCode.ERROR_BLUETOOTH_CONNECT_FAILED,
        message: 'FOESIM BLE not connected',
      );
    }

    final payloadLen = payload?.length ?? 0;
    final header = Uint8List(3);
    header[0] = cmd;
    header[1] = payloadLen & 0xFF;
    header[2] = (payloadLen >> 8) & 0xFF;
    final request = Uint8List.fromList(<int>[...header, ...?payload]);

    // Discard anything left over from the previous exchange (a replayed
    // notification, a late response to a timed-out request, or a status
    // frame). A profile download is hundreds of these exchanges back to back,
    // so one stale frame would corrupt the SW of an unrelated APDU.
    _decoder.clear();
    _pendingCmd = cmd;
    final completer = Completer<Uint8List>();
    _pendingResponse = completer;

    try {
      await _writeChunks(request);
      return await completer.future.timeout(
        timeout,
        onTimeout: () => throw AppException(
          AppErrorCode.ERROR_BLUETOOTH_TIMEOUT,
          message: 'FOESIM BLE transmission timeout',
        ),
      );
    } finally {
      _pendingResponse = null;
      _pendingCmd = -1;
      // Also drop a response that arrived just after the deadline; otherwise
      // it would be delivered to the next request.
      _decoder.clear();
    }
  }

  void _onNotification(List<int> data) {
    final pending = _pendingResponse;
    if (pending == null || pending.isCompleted) {
      // No exchange in flight: still consume the stream so no stale bytes
      // accumulate for the next request.
      _decoder.add(data);
      return;
    }
    for (final frame in _decoder.add(data)) {
      // Only the frame type we asked for answers this request. Status frames
      // (cmd 0x02) and replayed old values are not APDU responses.
      if (frame.cmd != _pendingCmd) {
        log.fine('Ignoring FOESIM frame with cmd 0x${frame.cmd.toRadixString(16)}');
        continue;
      }
      pending.complete(frame.bytes);
      return;
    }
  }

  /// The vendor app sends the last six characters of a persisted install id
  /// in the second handshake frame. Keep one per install so the reader keeps
  /// seeing the same id across sessions.
  Future<String> _installIdSuffix() async {
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(_installIdKey);
    if (id == null || id.length < 6) {
      id = DateTime.now().microsecondsSinceEpoch.toRadixString(16);
      await prefs.setString(_installIdKey, id);
    }
    return id.substring(id.length - 6);
  }

  /// The vendor app always writes without response, 15 ms between slices.
  /// `writeBleChunks` would pick a write-with-response here because the
  /// characteristic advertises both, so the framing stays local.
  Future<void> _writeChunks(Uint8List data) async {
    final chunkSize = calculateBleWriteChunkSize(_device!.mtuNow);
    for (var offset = 0; offset < data.length; offset += chunkSize) {
      final end = math.min(offset + chunkSize, data.length);
      await _txChar!.write(
        Uint8List.sublistView(data, offset, end),
        withoutResponse: true,
      );
      await Future.delayed(const Duration(milliseconds: 15));
    }
  }

  @override
  Future<Channel> openChannel({List<String>? aids}) async {
    return await openLogicalChannel(aids: aids);
  }
}
