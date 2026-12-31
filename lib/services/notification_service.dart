import 'dart:async';
import 'dart:convert';
import 'notification_processing_queue.dart';
import 'package:flutter/foundation.dart';
import '../models/asn1/rsp_definitions.g.dart';
import '../logic/profile_manager.dart';
import '../settings/app_settings.dart';
import '../adapter/euicc_adapter.dart';
import '../utils/notification_address.dart';
import '../utils/foreground_card_session.dart';
import '../utils/hex_utils.dart';
import 'database_service.dart';
import 'package:logging/logging.dart';
import '../services/smdp_client.dart';
import '../pages/profiles_screen.dart';
import '../vowifi/session_owner.dart';

/// Starts delivery only after the user proceeds with the download. Deletion
/// must wait until the authenticated channel has been released.
typedef BeforeDownloadNotifications =
    Future<void> Function(Future<void> channelClosed);

// Helper class for send result
class SendResult {
  final bool success;
  final int statusCode;
  final String body;
  SendResult(this.success, this.statusCode, this.body);
}

/// What to do with each kind of notification.
class _Rules {
  const _Rules({
    required this.sendInstall,
    required this.removeInstall,
    required this.sendEnable,
    required this.removeEnable,
    required this.dropEnable,
    required this.sendDisable,
    required this.removeDisable,
    required this.dropDisable,
    required this.sendDelete,
    required this.removeDelete,
  });

  final bool sendInstall, removeInstall;
  final bool sendEnable, removeEnable, dropEnable;
  final bool sendDisable, removeDisable, dropDisable;
  final bool sendDelete, removeDelete;

  bool get anyEnabled =>
      sendInstall ||
      sendEnable ||
      dropEnable ||
      sendDisable ||
      dropDisable ||
      sendDelete;

  /// `drop` deletes the notification from the card without sending it.
  ({bool send, bool remove, bool drop}) of(NotificationMetadata metadata) {
    final event = metadata.profileManagementOperation?.value ?? 0;
    if ((event & NotificationEvent.notificationInstall) != 0) {
      return (send: sendInstall, remove: removeInstall, drop: false);
    }
    if ((event & NotificationEvent.notificationLocalEnable) != 0) {
      return (send: sendEnable, remove: removeEnable, drop: dropEnable);
    }
    if ((event & NotificationEvent.notificationLocalDisable) != 0) {
      return (send: sendDisable, remove: removeDisable, drop: dropDisable);
    }
    if ((event & NotificationEvent.notificationLocalDelete) != 0) {
      return (send: sendDelete, remove: removeDelete, drop: false);
    }
    return (send: false, remove: false, drop: false);
  }
}

/// The work one card needs, decided while its session was open.
class _Plan {
  _Plan(this.eid, this.readerId);

  final String eid;
  final String? readerId;

  /// Notifications to send, by server address.
  final sends = <String, List<(PendingNotification, String)>>{};

  /// Card entries to remove: sequence number to ICCID.
  final removals = <int, String>{};
  final sent = <int>{};
  final contents = <int, String>{};
}

// The live notification page relies on confirmation events between commands
// (including to pause). Unattended cleanup can verify the whole group at once.
class _RemovalProgress extends ValueNotifier<int?> {
  _RemovalProgress() : super(null);

  bool get isObserved => hasListeners;
}

class NotificationService {
  static final Logger _log = Logger('NotificationService');
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal()
    : _database = DatabaseService(),
      _sender = null;

  @visibleForTesting
  NotificationService.forTesting({
    required DatabaseService database,
    Future<SendResult> Function(PendingNotification, String)? sender,
  }) : _database = database,
       _sender = sender;

  final DatabaseService _database;
  final Future<SendResult> Function(PendingNotification, String)? _sender;
  final _queue = NotificationProcessingQueue();
  int _activeRuns = 0;
  int _cardUsers = 0;

  // The card is free while a notification is sent, so another run or a manual
  // send can reach the same notification. Both then share one delivery.
  final _deliveries = <String, Future<SendResult>>{};
  String? currentEid;

  /// True from the start of a run to its end, including sends.
  final ValueNotifier<bool> isProcessing = ValueNotifier<bool>(false);

  /// True only while a run needs the card. Other card work must wait for this;
  /// it need not wait for a server to answer.
  final ValueNotifier<bool> isUsingCard = ValueNotifier<bool>(false);

  final ValueNotifier<bool> isPaused = ValueNotifier<bool>(false);
  bool _pauseRequestedByUser = false;
  bool get pauseRequestedByUser => _pauseRequestedByUser;
  final ValueNotifier<bool> isFetching = ValueNotifier<bool>(false);
  final ValueNotifier<int?> processingSeq = ValueNotifier<int?>(null);
  final _removalProgress = _RemovalProgress();
  ValueNotifier<int?> get removedSeq => _removalProgress;
  final ValueNotifier<int?> sentSeq = ValueNotifier<int?>(null);
  final ValueNotifier<int> pendingCount = ValueNotifier<int>(0);
  final ValueNotifier<List<PendingNotification>> currentNotifications =
      ValueNotifier<List<PendingNotification>>([]);

  Future<bool> sendNotification(
    PendingNotification notification,
    String address, {
    String? eid,
  }) async {
    final metadata = ProfileManager.extractMetadata(notification);
    final seq = metadata?.seqNumber;
    final iccid = metadata?.iccid == null
        ? 'Unknown'
        : HexUtils.swapNibbles(HexUtils.bytesToHex(metadata!.iccid!));
    if (eid == null || seq == null || notification.asn1 == null) return false;
    final result = await _deliver(
      notification,
      address,
      eid: eid,
      seq: seq,
      iccid: iccid,
    );
    return result.success;
  }

  /// Explicit resends share an ongoing request. A failed retry cannot undo
  /// the original delivery or replace a newer row with an older backup.
  Future<SendResult> resend(NotificationRecord record) {
    final notification = PendingNotification.decode(
      base64Decode(record.content),
    );
    final metadata = ProfileManager.extractMetadata(notification);
    if (metadata == null ||
        metadata.seqNumber != record.seqNumber ||
        (_iccidOf(metadata) ?? 'Unknown').toLowerCase() !=
            record.iccid.toLowerCase()) {
      throw StateError('Notification history does not match the signed entry');
    }
    return _deliver(
      notification,
      metadata.notificationAddress ?? '',
      eid: record.eid,
      seq: record.seqNumber,
      iccid: record.iccid,
      encoded: record.content,
      force: true,
    );
  }

  /// Sends one notification of a known card at most once, however many callers
  /// ask for it at the same time.
  Future<SendResult> _deliver(
    PendingNotification notification,
    String address, {
    required String eid,
    required int seq,
    required String iccid,
    String? encoded,
    bool force = false,
    NotificationConnection? connection,
  }) {
    final content = encoded ?? base64Encode(notification.encode());
    final key = '${eid.toLowerCase()}|$seq|${iccid.toLowerCase()}|$content';
    final running = _deliveries[key];
    if (running != null) return running;

    Future<SendResult> deliver() async {
      try {
        final delivered = await _database.isNotificationSent(
          eid,
          seq,
          iccid,
          content: content,
        );
        if (delivered && !force) {
          return SendResult(true, 0, 'Already sent');
        }
        if (encoded == null) {
          await _database.backUpNotifications([
            _backup(
              eid,
              seq,
              iccid,
              content,
              ProfileManager.extractMetadata(notification)!,
            ),
          ]);
        }
        final result = await _sendEncoded(
          notification,
          address,
          content,
          connection,
        );
        if (delivered && !result.success) return result;
        final updated = await _database.updateNotificationStatus(
          eid,
          seq,
          iccid,
          result.success ? 1 : 2,
          content: content,
          responseCode: result.statusCode,
          responseContent: result.body,
        );
        if (updated &&
            currentEid == eid &&
            currentNotifications.value.any(
              (n) =>
                  ProfileManager.extractMetadata(n)?.seqNumber == seq &&
                  n.asn1 != null &&
                  base64Encode(n.encode()) == content,
            )) {
          if (result.success) {
            sentSeq.value = null;
            sentSeq.value = seq;
            if (!delivered && pendingCount.value > 0) pendingCount.value--;
          }
          if (force || encoded == null) await _recount(eid);
        }
        return result;
      } finally {
        // Only now does the database answer for this notification.
        _deliveries.remove(key);
      }
    }

    return _deliveries[key] = deliver();
  }

  Future<SendResult> _sendEncoded(
    PendingNotification notification,
    String address,
    String content,
    NotificationConnection? connection,
  ) async {
    if (!isValidNotificationAddress(address) ||
        ProfileManager.extractMetadata(notification)?.notificationAddress !=
            address) {
      return SendResult(false, 0, 'Invalid notification address');
    }
    if (_sender != null) return _sender(notification, address);

    var httpStatus = 0;
    String? responseBody;
    try {
      await SmdpClient.post(
        smdpAddress: address,
        endpoint: 'handleNotification',
        bodyData: {'pendingNotification': content},
        notificationConnection: connection,
        // A receipt does not build a profile package. Bound a silent endpoint
        // separately from the longer authentication and download exchanges.
        timeout: const Duration(seconds: 12),
        onResponse: (status, body) {
          httpStatus = status;
          responseBody = body;
        },
      );
      return SendResult(true, httpStatus, responseBody ?? '');
    } catch (e) {
      return SendResult(false, httpStatus, responseBody ?? e.toString());
    }
  }

  /// Sends and removes the card's notifications as the caller's settings ask.
  ///
  /// With a [channel], everything runs on it, inside the caller's reservation.
  /// Without one, the card is reserved only to read it and to remove entries;
  /// it is free while servers are contacted.
  ///
  /// A download may supply [channelClosed]. In that case only reading and
  /// backing up the entries are awaited here. Delivery can overlap the rest of
  /// installation. Cleanup waits for the download to release its channel and
  /// checks the reader and EID again in a new session.
  Future<void> processPendingNotifications(
    ProfileManager manager,
    Channel? channel, {
    Future<void>? channelClosed,
    bool reportReadErrors = false,
    String? readerName,
    String? eid,
    required bool autoSendInstall,
    required bool autoRemoveInstall,
    required bool autoSendEnable,
    required bool autoRemoveEnable,
    required bool deleteWithoutSendingEnable,
    required bool autoSendDisable,
    required bool autoRemoveDisable,
    required bool deleteWithoutSendingDisable,
    required bool autoSendDelete,
    required bool autoRemoveDelete,
  }) async {
    final rules = _Rules(
      sendInstall: autoSendInstall,
      removeInstall: autoRemoveInstall,
      sendEnable: autoSendEnable,
      removeEnable: autoRemoveEnable,
      dropEnable: deleteWithoutSendingEnable,
      sendDisable: autoSendDisable,
      removeDisable: autoRemoveDisable,
      dropDisable: deleteWithoutSendingDisable,
      sendDelete: autoSendDelete,
      removeDelete: autoRemoveDelete,
    );
    _activeRuns++;
    isProcessing.value = true;
    try {
      if (channel == null) {
        await _processWithOwnSessions(manager, rules, readerName, eid);
      } else if (channelClosed != null) {
        final plan = await _usingCard(
          () => _prepare(manager, channel, rules, eid),
        );
        if (plan != null) {
          unawaited(_finishInBackground(manager, plan, rules, channelClosed));
        }
      } else {
        await _usingCard(() => _processOn(manager, channel, rules, eid));
      }
    } catch (e) {
      if (reportReadErrors) rethrow;
      final errStr = e.toString().toLowerCase();
      final isConnectivity =
          errStr.contains('secure element') ||
          errStr.contains('not_connected') ||
          errStr.contains('connection_failed') ||
          errStr.contains('channel_failed') ||
          errStr.contains('proactiverefreshexception') ||
          (ProfilesScreen.isSwitchingGlobal &&
              errStr.contains('no supported euicc'));

      if (ProfilesScreen.isSwitchingGlobal && isConnectivity) {
        _log.info(
          "Connectivity error while processing notifications (switching profile): $e",
        );
        return;
      }
      _log.severe("Error processing notifications: $e");
    } finally {
      _activeRuns--;
      isProcessing.value = _activeRuns != 0;
    }
  }

  Future<T> _usingCard<T>(Future<T> Function() action) async {
    _cardUsers++;
    isUsingCard.value = true;
    try {
      return await action();
    } finally {
      _cardUsers--;
      isUsingCard.value = _cardUsers != 0;
    }
  }

  /// Runs [action] in a card session of its own. Returns false, without having
  /// run it, when the card is not [readerId]'s or something else needs it.
  Future<bool> _inOwnSession(
    ProfileManager manager,
    String? readerId,
    Future<void> Function(Channel channel) action,
  ) async {
    if (_cardTakenElsewhere) return false;
    var ran = false;
    (Object, StackTrace)? failure;
    await _queue.run(() async {
      // The queue runs jobs in the root zone, and an error cannot leave it
      // for a caller in another error zone. Carry it out as a value.
      try {
        await manager.adapter.runExclusive(() async {
          if (_cardTakenElsewhere ||
              (readerId != null &&
                  manager.adapter.connectedReader?.id != readerId)) {
            return;
          }
          // Waiting for another owner is not card use. In particular, do
          // not make the owner wait for the notification job queued behind it.
          await _usingCard(() async {
            final channel = await manager.openSession();
            try {
              ran = true;
              await action(channel);
            } finally {
              await channel.close();
            }
          });
        });
      } catch (error, stack) {
        failure = (error, stack);
      }
    });
    if (failure case (final error, final stack)) {
      Error.throwWithStackTrace(error, stack);
    }
    return ran;
  }

  /// A download keeps its channel open between commands, and Wi-Fi calling
  /// keeps the reader until the user stops it. Do not wait for either.
  bool get _cardTakenElsewhere =>
      ForegroundCardSession.isOpen ||
      VoWifiSessionOwner.instance.activeService != null;

  Future<void> _processWithOwnSessions(
    ProfileManager manager,
    _Rules rules,
    String? readerName,
    String? eid,
  ) async {
    _Plan? prepared;
    await _inOwnSession(manager, readerName, (channel) async {
      final plan = await _prepare(
        manager,
        channel,
        rules,
        eid,
        background: true,
      );
      // Nothing to wait for: finish while the session is open.
      if (plan != null && plan.sends.isEmpty && plan.removals.isNotEmpty) {
        await _removeEntries(manager, channel, plan, background: true);
      }
      prepared = plan;
    });
    final plan = prepared;
    if (plan == null) return;

    await _finishWithOwnSessions(manager, plan, rules);
  }

  Future<void> _finishInBackground(
    ProfileManager manager,
    _Plan plan,
    _Rules rules,
    Future<void> channelClosed,
  ) async {
    _activeRuns++;
    isProcessing.value = true;
    try {
      await _finishWithOwnSessions(
        manager,
        plan,
        rules,
        channelClosed: channelClosed,
      );
    } catch (e) {
      _log.warning('Background notification processing failed: $e');
    } finally {
      _activeRuns--;
      isProcessing.value = _activeRuns != 0;
    }
  }

  Future<void> _finishWithOwnSessions(
    ProfileManager manager,
    _Plan plan,
    _Rules rules, {
    Future<void>? channelClosed,
  }) async {
    await _sendAll(plan, rules);
    if (channelClosed != null && plan.removals.isNotEmpty) await channelClosed;

    try {
      while (plan.removals.isNotEmpty) {
        await _waitWhilePaused();
        // The user may have started a switch, or moved to another card, since.
        if (ProfilesScreen.isSwitchingGlobal) break;
        var sameCard = false;
        final ran = await _inOwnSession(manager, plan.readerId, (
          channel,
        ) async {
          if (ProfilesScreen.isSwitchingGlobal) return;
          final current = await manager.getEid(useChannel: channel);
          if (current.toLowerCase() != plan.eid.toLowerCase()) return;
          sameCard = true;
          // A sequence may have been reused while the network was busy.
          final fresh = await readCardNotifications(
            manager,
            channel,
            background: true,
          );
          if (_yieldToForeground) return;
          final entries = _entries(fresh);
          final before = plan.removals.length;
          plan.removals.removeWhere(
            (seq, _) => entries[seq]?.content != plan.contents[seq],
          );
          if (plan.removals.length != before && currentEid == plan.eid) {
            await syncAndGetCount(plan.eid, fresh);
          }
          await _removeEntries(manager, channel, plan, background: true);
        });
        if (!ran || !sameCard) break;
      }
    } finally {
      await _deferRemovals(plan);
    }
    if (plan.sends.isNotEmpty) await _recount(plan.eid);
  }

  Future<void> _processOn(
    ProfileManager manager,
    Channel channel,
    _Rules rules,
    String? eid,
  ) async {
    final plan = await _prepare(manager, channel, rules, eid);
    if (plan == null) return;
    // Never hold a caller's open download channel waiting for user input.
    await _sendAll(plan, rules, borrowed: true);
    await _removeEntries(manager, channel, plan);
    await _deferRemovals(plan);
    if (plan.sends.isNotEmpty) await _recount(plan.eid);
  }

  /// Some eUICCs lose their RSP session on an unrelated ES10 command.
  /// Read before GetEuiccChallenge, but do not send or drop anything merely
  /// because the user opened a preview. The callback never uses this channel.
  Future<BeforeDownloadNotifications?> readBeforeDownload(
    ProfileManager manager,
    Channel channel,
  ) async {
    final settings = AppSettings();
    if (!settings.notifProcessBeforeDownload ||
        !settings.isAnyNotificationProcessingEnabled) {
      return null;
    }
    final readerId = manager.adapter.connectedReader?.id;
    final String eid;
    final List<PendingNotification> notifications;
    try {
      (eid, notifications) = await _usingCard(
        () async => (
          await manager.getEid(useChannel: channel),
          await readCardNotifications(manager, channel),
        ),
      );
    } catch (e) {
      _log.warning('Could not read notifications before download: $e');
      return null;
    }
    return (channelClosed) async {
      if (!settings.notifProcessBeforeDownload ||
          !settings.isAnyNotificationProcessingEnabled) {
        return;
      }
      final rules = _Rules(
        sendInstall: settings.notifAutoSendInstall,
        removeInstall: settings.notifAutoRemoveInstall,
        sendEnable: settings.notifAutoSendEnable,
        removeEnable: settings.notifAutoRemoveEnable,
        dropEnable: settings.notifDeleteWithoutSendingEnable,
        sendDisable: settings.notifAutoSendDisable,
        removeDisable: settings.notifAutoRemoveDisable,
        dropDisable: settings.notifDeleteWithoutSendingDisable,
        sendDelete: settings.notifAutoSendDelete,
        removeDelete: settings.notifAutoRemoveDelete,
      );
      try {
        final plan = await _plan(eid, readerId, notifications, rules);
        if (plan != null) {
          unawaited(_finishInBackground(manager, plan, rules, channelClosed));
        }
      } catch (e) {
        _log.warning('Pre-download notification processing failed: $e');
      }
    };
  }

  /// Reads the card and decides what to do with it. Null when there is nothing
  /// to do or the card is not [expectedEid].
  Future<_Plan?> _prepare(
    ProfileManager manager,
    Channel channel,
    _Rules rules,
    String? expectedEid, {
    bool background = false,
  }) async {
    final String eid;
    final List<PendingNotification> notifications;
    try {
      isFetching.value = true;
      eid = await manager.getEid(useChannel: channel);
      if (expectedEid != null &&
          expectedEid != 'Unknown' &&
          eid.toLowerCase() != expectedEid.toLowerCase()) {
        _log.info('Skipping notification request for a card that has changed');
        return null;
      }
      notifications = await readCardNotifications(
        manager,
        channel,
        background: background,
      );
      if (background && _yieldToForeground) return null;
    } finally {
      isFetching.value = false;
    }

    return _plan(
      eid,
      manager.adapter.connectedReader?.id,
      notifications,
      rules,
    );
  }

  Future<_Plan?> _plan(
    String eid,
    String? readerId,
    List<PendingNotification> notifications,
    _Rules rules,
  ) async {
    final entries = _entries(notifications);
    final statuses = await _sync(eid, notifications, entries);
    if (entries.isEmpty || !rules.anyEnabled) return null;

    final plan = _Plan(eid, readerId);
    final backups = <NotificationRecord>[];
    final drops = <int, String>{};
    for (final n in notifications) {
      final metadata = ProfileManager.extractMetadata(n);
      final seq = metadata?.seqNumber;
      final entry = entries[seq];
      if (entry == null || seq == null || metadata == null) continue;
      final (:iccid, :content) = entry;
      plan.contents[seq] = content;
      final sent = statuses[seq] == 1;
      if (sent) plan.sent.add(seq);
      if (!statuses.containsKey(seq)) {
        backups.add(_backup(eid, seq, iccid, content, metadata));
      }

      // A previous failed removal does not override current settings.
      final rule = rules.of(metadata);
      final address = metadata.notificationAddress;
      if (rule.drop) {
        if (!sent) drops[seq] = iccid;
        plan.removals[seq] = iccid;
      } else if (rule.send && !sent && address != null) {
        plan.sends.putIfAbsent(address, () => []).add((n, content));
      } else if (rule.remove && sent) {
        plan.removals[seq] = iccid;
      }
    }
    await _database.backUpNotifications(backups);
    for (final drop in drops.entries) {
      await _database.updateNotificationStatus(
        eid,
        drop.key,
        drop.value,
        3,
        content: plan.contents[drop.key]!,
      );
    }
    return plan;
  }

  NotificationRecord _backup(
    String eid,
    int seq,
    String iccid,
    String content,
    NotificationMetadata metadata,
  ) => NotificationRecord(
    eid: eid,
    iccid: iccid,
    seqNumber: seq,
    content: content,
    timestamp: DateTime.now().millisecondsSinceEpoch,
    status: 0,
    notificationServer: metadata.notificationAddress,
    notificationType: _getNotificationType(metadata),
    deletePending: 0,
  );

  bool get _yieldToForeground =>
      _cardTakenElsewhere || ProfilesScreen.isSwitchingGlobal;

  /// ListNotification metadata alone cannot prove a previous delivery.
  /// Keep unreadable entries visible, but never send or remove them.
  Future<List<PendingNotification>> readCardNotifications(
    ProfileManager manager,
    Channel channel, {
    bool background = false,
  }) async {
    final listed = await manager.retrieveNotifications(useChannel: channel);
    final result = <PendingNotification>[];
    for (var n in listed) {
      if (background && _yieldToForeground) return listed;
      final meta = ProfileManager.extractMetadata(n);
      if (n.asn1 == null && meta?.seqNumber != null) {
        try {
          final resolved = await manager.resolveNotification(
            n,
            useChannel: channel,
          );
          final signed = ProfileManager.extractMetadata(resolved);
          if (signed != null &&
              signed.seqNumber == meta!.seqNumber &&
              (meta.iccid == null || _iccidOf(signed) == _iccidOf(meta)) &&
              signed.profileManagementOperation?.value ==
                  meta.profileManagementOperation?.value) {
            n = resolved;
          }
        } catch (_) {
          _log.warning('Could not read signed notification ${meta?.seqNumber}');
        }
      }
      result.add(n);
    }
    return result;
  }

  Map<int, ({String iccid, String content})> _entries(
    List<PendingNotification> list,
  ) {
    final entries = <int, ({String iccid, String content})>{};
    final seen = <int>{};
    for (final n in list) {
      final metadata = ProfileManager.extractMetadata(n);
      final seq = metadata?.seqNumber;
      if (metadata == null || seq == null || seq < 0) continue;
      if (!seen.add(seq)) {
        entries.remove(seq);
      } else if (n.asn1 != null) {
        entries[seq] = (
          iccid: _iccidOf(metadata) ?? 'Unknown',
          content: base64Encode(n.encode()),
        );
      }
    }
    return entries;
  }

  Future<Map<int, int>> statusesFor(
    String eid,
    List<PendingNotification> list,
  ) => _database.getNotificationStatuses(eid, _entries(list));

  /// Preserve each server's order and reuse its connection. Bound the number
  /// of simultaneous TLS handshakes when a card has a large mixed backlog.
  Future<void> _sendAll(
    _Plan plan,
    _Rules rules, {
    bool borrowed = false,
  }) async {
    final servers = plan.sends.entries.iterator;
    Future<void> worker() async {
      while (servers.moveNext()) {
        final entry = servers.current;
        final connection = NotificationConnection();
        try {
          for (final (n, content) in entry.value) {
            if (borrowed && isPaused.value) return;
            if (!borrowed) await _waitWhilePaused();
            final metadata = ProfileManager.extractMetadata(n);
            if (metadata == null) continue;
            final iccid = _iccidOf(metadata) ?? "Unknown";
            final seq = metadata.seqNumber ?? -1;
            try {
              final result = await _deliver(
                n,
                entry.key,
                eid: plan.eid,
                seq: seq,
                iccid: iccid,
                encoded: content,
                connection: connection,
              );
              // A silent host should cost one timeout per batch, not one per
              // row. Leave the rest on the card for the next processing pass.
              if (!result.success && result.statusCode == 0) break;
              if (result.success) {
                plan.sent.add(seq);
                if (rules.of(metadata).remove && seq != -1) {
                  plan.removals[seq] = iccid;
                }
              }
            } catch (e) {
              _log.warning("Error sending notification $seq: $e");
            }
          }
        } finally {
          connection.close();
        }
      }
    }

    await Future.wait(
      List.generate(plan.sends.length.clamp(0, 4), (_) => worker()),
    );
  }

  /// Card writes stay sequential. Verify the accepted writes against a single
  /// snapshot before publishing removals. A missing readback proves nothing.
  Future<void> _removeEntries(
    ProfileManager manager,
    Channel channel,
    _Plan plan, {
    bool background = false,
  }) async {
    bool canContinue() =>
        !isPaused.value && (!background || !_yieldToForeground);
    List<PendingNotification>? remaining;
    // Give the visible queue an early, verified progress event. Subsequent
    // commands still check pause individually but share their readback.
    var reportFirst = _removalProgress.isObserved;
    while (plan.removals.isNotEmpty && canContinue()) {
      final attempted = <int, String>{};
      final accepted = <int>{};
      while (plan.removals.isNotEmpty && canContinue()) {
        final MapEntry(key: seq, value: iccid) = plan.removals.entries.first;
        processingSeq.value = seq;
        try {
          await _requestRemoval(manager, channel, seq);
          accepted.add(seq);
        } catch (e) {
          _log.warning("Failed to remove notification $seq: $e");
        } finally {
          attempted[seq] = iccid;
          plan.removals.remove(seq);
        }
        if (reportFirst) {
          reportFirst = false;
          break;
        }
      }

      remaining = null;
      try {
        if (!background || !_yieldToForeground) {
          remaining = await readCardNotifications(
            manager,
            channel,
            background: background,
          );
          if (background && _yieldToForeground) remaining = null;
        }
      } catch (e) {
        _log.warning("Could not verify notification removals: $e");
      } finally {
        processingSeq.value = null;
      }
      final retained = remaining
          ?.map((n) => ProfileManager.extractMetadata(n)?.seqNumber)
          .toSet();
      for (final MapEntry(key: seq, value: iccid) in attempted.entries) {
        final verified =
            accepted.contains(seq) &&
            retained != null &&
            !retained.contains(seq);
        await _database.setDeletePending(
          plan.eid,
          seq,
          iccid,
          !verified,
          content: plan.contents[seq]!,
        );
        if (verified && currentEid == plan.eid) {
          if (!plan.sent.contains(seq) && pendingCount.value > 0) {
            pendingCount.value--;
          }
          removedSeq.value = seq;
        }
      }
    }
    if (remaining != null && currentEid == plan.eid) {
      await syncAndGetCount(plan.eid, remaining);
    }
  }

  Future<void> _deferRemovals(_Plan plan) async {
    if (plan.removals.isEmpty) return;
    _log.info(
      'The card is not available; ${plan.removals.length} removals are left '
      'for the next run',
    );
    for (final MapEntry(key: seq, value: iccid) in plan.removals.entries) {
      await _database.setDeletePending(
        plan.eid,
        seq,
        iccid,
        true,
        content: plan.contents[seq]!,
      );
    }
  }

  /// Corrects the pending count after sends without reading the card. The user
  /// may be looking at another card by now, which keeps its own count.
  Future<void> _recount(String eid) async {
    final onCard = currentNotifications.value;
    if (currentEid != eid || onCard.isEmpty) return;
    final statuses = await statusesFor(eid, onCard);
    if (currentEid != eid || !identical(onCard, currentNotifications.value)) {
      return;
    }
    pendingCount.value =
        onCard.length - statuses.values.where((v) => v == 1).length;
    // Refresh failed rows too, even if the count did not change.
    currentNotifications.value = List.unmodifiable(onCard);
  }

  static String? _iccidOf(NotificationMetadata metadata) =>
      metadata.iccid == null
      ? null
      : HexUtils.swapNibbles(HexUtils.bytesToHex(metadata.iccid!));

  void togglePause() {
    isPaused.value = !isPaused.value;
    _pauseRequestedByUser = isPaused.value;
  }

  Future<void> _waitWhilePaused() async {
    while (isPaused.value) {
      final resumed = Completer<void>();
      void onChange() {
        if (!isPaused.value && !resumed.isCompleted) resumed.complete();
      }

      isPaused.addListener(onChange);
      try {
        await resumed.future;
      } finally {
        isPaused.removeListener(onChange);
      }
    }
  }

  Future<void> _requestRemoval(
    ProfileManager manager,
    Channel channel,
    int seqNumber,
  ) async {
    final status = await manager.removeNotification(
      seqNumber,
      useChannel: channel,
    );
    if (status != NotificationSentResponse_deleteNotificationStatus.ok &&
        status !=
            NotificationSentResponse_deleteNotificationStatus.nothingToDelete) {
      throw StateError('Notification removal failed (${status?.value})');
    }
  }

  Future<int> syncAndGetCount(
    String eid,
    List<PendingNotification> notificationsOnCard,
  ) async {
    final statuses = await _sync(
      eid,
      notificationsOnCard,
      _entries(notificationsOnCard),
    );
    return notificationsOnCard.length -
        statuses.values.where((v) => v == 1).length;
  }

  Future<Map<int, int>> _sync(
    String eid,
    List<PendingNotification> notificationsOnCard,
    Map<int, ({String iccid, String content})> entries,
  ) async {
    final seqNumbersOnCard = notificationsOnCard
        .map((n) => ProfileManager.extractMetadata(n)?.seqNumber)
        .whereType<int>()
        .toList();

    final db = await _database.database;
    if (seqNumbersOnCard.isEmpty) {
      // None on card, delete all unsent/failed ones for this EID
      await db.delete(
        'notifications',
        where: 'eid = ? AND status IN (0, 2)',
        whereArgs: [eid],
      );
    } else {
      // Delete unsent/failed ones for this EID that are NOT in the card list
      await db.delete(
        'notifications',
        where:
            'eid = ? AND status IN (0, 2) AND seqNumber NOT IN (${seqNumbersOnCard.join(",")})',
        whereArgs: [eid],
      );
    }

    final statuses = await _database.getNotificationStatuses(eid, entries);
    final unsentOnCard =
        notificationsOnCard.length -
        statuses.values.where((v) => v == 1).length;
    currentEid = eid;
    pendingCount.value = unsentOnCard;
    currentNotifications.value = List.unmodifiable(notificationsOnCard);
    return statuses;
  }

  /// Removing a retained card entry is independent of sending it to SM-DP+.
  Future<void> removeFromCard(
    ProfileManager manager,
    Channel channel,
    int seq, {
    String? expectedEid,
    PendingNotification? expectedNotification,
  }) async {
    final eid = await manager.getEid(useChannel: channel);
    if (expectedEid != null && eid.toLowerCase() != expectedEid.toLowerCase()) {
      throw StateError(
        'The selected eUICC changed before notification removal',
      );
    }
    if (expectedNotification != null) {
      final fresh = await readCardNotifications(manager, channel);
      if (expectedNotification.asn1 == null ||
          _entries(fresh)[seq]?.content !=
              base64Encode(expectedNotification.encode())) {
        await syncAndGetCount(eid, fresh);
        throw StateError('The selected notification changed before removal');
      }
    }
    await _requestRemoval(manager, channel, seq);
    final remaining = await readCardNotifications(manager, channel);
    if (remaining.any(
      (n) => ProfileManager.extractMetadata(n)?.seqNumber == seq,
    )) {
      throw StateError('Notification removal was not confirmed by the card');
    }
    await syncAndGetCount(eid, remaining);
    removedSeq.value = seq;
  }

  String? _getNotificationType(NotificationMetadata? metadata) {
    if (metadata == null) return null;

    final op = metadata.profileManagementOperation;
    int dataByte = op?.value ?? 0;

    if ((dataByte & NotificationEvent.notificationInstall) != 0) {
      return 'install';
    }
    if ((dataByte & NotificationEvent.notificationLocalEnable) != 0) {
      return 'enable';
    }
    if ((dataByte & NotificationEvent.notificationLocalDisable) != 0) {
      return 'disable';
    }
    if ((dataByte & NotificationEvent.notificationLocalDelete) != 0) {
      return 'delete';
    }
    if ((dataByte & NotificationEvent.notificationRpmEnable) != 0) {
      return 'rpm enable';
    }
    if ((dataByte & NotificationEvent.notificationRpmDisable) != 0) {
      return 'rpm disable';
    }
    if ((dataByte & NotificationEvent.notificationRpmDelete) != 0) {
      return 'rpm delete';
    }
    if ((dataByte & NotificationEvent.loadRpmPackageResult) != 0) {
      return 'load rpm';
    }

    return null;
  }
}
