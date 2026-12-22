import '../adapter/euicc_adapter.dart';
import '../logic/profile_manager.dart';

/// The card the developer tools work on: whichever reader is selected on the
/// main screen.
class DevToolsTarget {
  const DevToolsTarget({
    required this.manager,
    required this.adapter,
    required this.reader,
    required this.onCardChanged,
  });

  final ProfileManager manager;
  final Adapter adapter;
  final Reader reader;

  /// Reloads what the main screen shows after a tool changed the card.
  final void Function() onCardChanged;

  /// Set by the main screen while it exists. Returns null when no reader is
  /// selected or Wi-Fi calling holds it.
  static DevToolsTarget? Function()? resolver;

  static DevToolsTarget? get current => resolver?.call();

  /// Runs [action] with the reader connected and to itself.
  ///
  /// Fails with [ReaderBusyException] instead of queueing: a command must not
  /// run later than the moment it was asked for.
  Future<T> withCard<T>(Future<T> Function() action) {
    return adapter.runExclusiveNow(() async {
      await adapter.connect(reader);
      return action();
    });
  }
}
