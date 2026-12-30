import 'dart:typed_data';

/// One complete frame from the FOESIM BLE reader:
///
///   `cmd | len_lo | len_hi | <payload>`
///
/// `payload` for APDU frames (cmd 0x04) is the card's response including SW1SW2.
class FoesimFrame {
  FoesimFrame(this.cmd, this.payload);

  final int cmd;
  final Uint8List payload;

  /// The complete frame including its three-byte header.
  Uint8List get bytes => Uint8List.fromList(<int>[
    cmd,
    payload.length & 0xFF,
    (payload.length >> 8) & 0xFF,
    ...payload,
  ]);
}

/// Reassembles notifications into frames.
///
/// A notification is a BLE write chunk, not necessarily a frame boundary:
/// the reader splits a response across several notifications, and
/// flutter_blue_plus replays the last value when a listener attaches. During
/// a profile download there are hundreds of back-to-back APDU exchanges, so
/// a stale or non-APDU frame must never be mistaken for the current response.
/// Keeping this as a pure byte-stream decoder makes that behaviour testable
/// without a Bluetooth device.
class FoesimFrameDecoder {
  /// Refuse absurd lengths so a corrupted header cannot pin the buffer.
  /// Real frames are a few hundred bytes; an ES10b block is at most `mss`.
  static const int maxPayloadLength = 8 * 1024;

  final List<int> _buffer = <int>[];

  int get bufferedLength => _buffer.length;

  List<FoesimFrame> add(List<int> bytes) {
    _buffer.addAll(bytes);
    final frames = <FoesimFrame>[];

    while (true) {
      if (_buffer.length < 3) break;
      final payloadLength = _buffer[1] + (_buffer[2] << 8);
      if (payloadLength > maxPayloadLength) {
        // Not a frame header: drop the corrupt segment. The adapter clears
        // the decoder before every exchange, so the next response resyncs.
        _buffer.clear();
        break;
      }
      final frameLength = 3 + payloadLength;
      if (_buffer.length < frameLength) break;

      frames.add(
        FoesimFrame(
          _buffer[0],
          Uint8List.fromList(_buffer.sublist(3, frameLength)),
        ),
      );
      _buffer.removeRange(0, frameLength);
    }

    return frames;
  }

  void clear() => _buffer.clear();
}
