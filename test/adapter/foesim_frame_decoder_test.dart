import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/ble/foesim_frame_decoder.dart';

Uint8List frame(int cmd, List<int> payload) => Uint8List.fromList(<int>[
  cmd,
  payload.length & 0xFF,
  (payload.length >> 8) & 0xFF,
  ...payload,
]);

void main() {
  group('FOESIM frame decoder', () {
    test('extracts one complete frame', () {
      final decoder = FoesimFrameDecoder();
      final frames = decoder.add(frame(0x04, [0x90, 0x00]));
      expect(frames, hasLength(1));
      expect(frames.single.cmd, 0x04);
      expect(frames.single.payload, [0x90, 0x00]);
      expect(frames.single.bytes, [0x04, 0x02, 0x00, 0x90, 0x00]);
      expect(decoder.bufferedLength, 0);
    });

    test('waits for a frame split across notifications', () {
      final decoder = FoesimFrameDecoder();
      final bytes = frame(0x04, [0x61, 0x21, 0x6F, 0x1F, 0x90, 0x00]);
      expect(decoder.add(bytes.sublist(0, 2)), isEmpty);
      expect(decoder.add(bytes.sublist(2, 4)), isEmpty);
      final frames = decoder.add(bytes.sublist(4));
      expect(frames, hasLength(1));
      expect(frames.single.payload, [0x61, 0x21, 0x6F, 0x1F, 0x90, 0x00]);
    });

    test('returns every frame in one notification', () {
      final decoder = FoesimFrameDecoder();
      final frames = decoder.add(<int>[
        ...frame(0x02, [0x00, 0x00]),
        ...frame(0x04, [0x90, 0x00]),
      ]);
      expect(frames, hasLength(2));
      expect(frames[0].cmd, 0x02);
      expect(frames[1].cmd, 0x04);
      expect(frames[1].payload, [0x90, 0x00]);
    });

    test('keeps the command byte so a status frame cannot answer an APDU', () {
      final decoder = FoesimFrameDecoder();
      // Reader reject: 02 02 00 69 88 -- never an APDU response.
      final frames = decoder.add(frame(0x02, [0x69, 0x88]));
      expect(frames.single.cmd, 0x02);
      expect(frames.single.payload, [0x69, 0x88]);
    });

    test('handles a 16-bit payload length', () {
      final decoder = FoesimFrameDecoder();
      final payload = List<int>.filled(300, 0x5A);
      final frames = decoder.add(frame(0x04, payload));
      expect(frames, hasLength(1));
      expect(frames.single.payload, payload);
    });

    test('drops a corrupt length header instead of pinning the buffer', () {
      final decoder = FoesimFrameDecoder();
      final frames = decoder.add(<int>[0x04, 0xFF, 0xFF, ...frame(0x04, [0x90, 0x00])]);
      expect(frames, isEmpty);
      expect(decoder.bufferedLength, 0);
      // The next exchange starts clean and still decodes normally.
      expect(decoder.add(frame(0x04, [0x90, 0x00])), hasLength(1));
    });

    test('clear drops a partial frame left by a timed-out request', () {
      final decoder = FoesimFrameDecoder();
      decoder.add(frame(0x04, [0x90, 0x00]).sublist(0, 3));
      expect(decoder.bufferedLength, 3);
      decoder.clear();
      expect(decoder.add([0x90, 0x00]), isEmpty);
      expect(decoder.bufferedLength, 2);
    });
  });
}
