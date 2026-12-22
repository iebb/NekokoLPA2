import '../l10n/app_localizations.dart';
import '../logic/download_checks.dart';
import '../logic/profile_manager.dart';
import '../models/asn1/rsp_definitions.g.dart';
import '../services/smdp_client.dart';
import 'error_codes.dart';

/// An error as the user reads it: what to do about it, and the original text
/// for whoever has to look into it.
class FriendlyError {
  const FriendlyError(this.message, [this.details]);

  final String message;
  final String? details;

  /// [withoutCode] is true when the download named only a server, so nothing
  /// the user typed can be wrong.
  factory FriendlyError.from(
    Object error,
    AppLocalizations l10n, {
    bool withoutCode = false,
  }) {
    final text = error.toString();
    final message = switch (error) {
      ServerIdentityException() => l10n.serverIdentityMismatch,
      ProfileNotAllowedException() => l10n.restrictionsNotAllowed,
      RestrictionsDeclinedException() => l10n.downloadDeclined,
      SmdpException() => _smdp(error, l10n, withoutCode),
      InstallationException() => _installation(text, l10n),
      AppException() => _app(error, l10n),
      _ => _unreachable(text) ? l10n.errorProviderUnreachable : null,
    };
    return FriendlyError(message ?? l10n.errorSomethingWrong, text);
  }

  static bool _unreachable(String text) =>
      text.contains('Failed to contact SM-DP+') ||
      text.contains('did not respond within') ||
      text.contains('SM-DP+ Network Error');

  static String? _app(AppException error, AppLocalizations l10n) =>
      switch (error.code) {
        AppErrorCode.ERROR_BLUETOOTH_TIMEOUT => l10n.errorBluetoothTimeout,
        AppErrorCode.ERROR_OMAPI_SECURITYEXCEPTION ||
        AppErrorCode.ERROR_OMAPI_PERMISSION_DENIED => l10n.errorOmapiSecurity,
        AppErrorCode.ERROR_APPLICATION_NOT_FOUND =>
          l10n.errorApplicationNotFound,
        AppErrorCode.ERROR_CONDITION_OF_USE_NOT_SATISFIED =>
          l10n.cardNeedsReplugMessage,
        AppErrorCode.ERROR_CARD_NOT_PRESENT => l10n.noCardDetectedSubtitle,
        AppErrorCode.ERROR_BLUETOOTH_CONNECT_FAILED ||
        AppErrorCode.ERROR_BLUETOOTH_SERVICE_NOT_FOUND ||
        AppErrorCode.ERROR_BLUETOOTH_CHARACTERISTIC_NOT_FOUND ||
        AppErrorCode.ERROR_BLUETOOTH_NOT_CONNECTED => l10n.errorBluetoothLost,
        _ => error.message,
      };

  static String? _installation(String text, AppLocalizations l10n) {
    bool failedWith(ErrorReason reason) => text.contains(reason.name);
    if (failedWith(ErrorReason.installFailedDueToIccidAlreadyExistsOnEuicc)) {
      return l10n.errorAlreadyInstalled;
    }
    if (failedWith(
      ErrorReason.installFailedDueToInsufficientMemoryForProfile,
    )) {
      return l10n.errorCardFull;
    }
    if (failedWith(ErrorReason.installFailedDueToInterruption)) {
      return l10n.errorInstallInterrupted;
    }
    if (failedWith(ErrorReason.pprNotAllowed)) {
      return l10n.restrictionsNotAllowed;
    }
    if (text.startsWith('Installation Failed:')) return null;
    // Thrown with a translated message.
    return text;
  }

  /// Subject and reason codes are listed in SGP.22 §5.2.6.
  static String _smdp(
    SmdpException error,
    AppLocalizations l10n,
    bool withoutCode,
  ) {
    final subject = error.subjectCode;
    final reason = error.reasonCode;
    if (reason == '4.8') return l10n.errorCardFull;
    if (subject == '8.1.1') return l10n.errorWrongCard;
    if (withoutCode && (subject == '8.2.6' || subject == '8.2')) {
      return l10n.errorNothingWaiting;
    }
    if (reason == '6.4') return l10n.errorTooManyTries;
    if (reason == '4.10') return l10n.errorCodeExpired;
    if (subject == '8.2.7') return l10n.errorConfirmationCodeWrong;
    if (subject == '8.2.6') return l10n.errorCodeRefused;
    if (subject == '8.2' && reason == '1.2') return l10n.errorNotReleased;
    if (const {
      '8.1',
      '8.1.2',
      '8.1.3',
      '8.2.5',
      '8.8.2',
      '8.8.3',
      '8.11.1',
    }.contains(subject)) {
      return l10n.errorCardNotAccepted;
    }
    return l10n.errorProviderRefused;
  }
}
