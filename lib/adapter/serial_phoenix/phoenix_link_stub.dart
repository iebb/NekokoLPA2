import 'dart:typed_data';

/// Raised when the Phoenix link cannot complete a card transaction.
class PhoenixException implements Exception {
  final String message;
  PhoenixException(this.message);

  @override
  String toString() => 'PhoenixException: $message';
}

/// Stands in for the Win32 serial link where dart:ffi is unavailable (web).
class PhoenixLink {
  PhoenixLink._();

  int get echoErrors => 0;

  static List<String> availablePorts() => const [];

  static Future<PhoenixLink> open(String portName) async =>
      throw PhoenixException('serial readers are not supported here');

  Future<Uint8List> reset() async => throw PhoenixException('link is closed');

  Future<Uint8List> transceive(Uint8List apdu) async =>
      throw PhoenixException('link is closed');

  Future<void> close() async {}
}
