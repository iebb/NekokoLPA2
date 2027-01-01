import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// State of the Android-side "carrier" phone number for one profile.
///
/// The number is the `numberFromCarrier` display value in the Android
/// subscription database, written through
/// `SubscriptionManager.setCarrierPhoneNumber` (Android 13+). It does not
/// change anything on the card: EF-MSISDN and IMS are untouched.
class CarrierPhoneNumberInfo {
  /// False on Android versions before 13, where the API does not exist.
  final bool supported;

  /// Android subscription ID matched by ICCID, or null when the profile
  /// is not an active Android subscription.
  final int? subscriptionId;

  /// Whether this app holds carrier privileges for the subscription.
  /// Android rejects writes without them.
  final bool hasCarrierPrivileges;

  /// Number stored on the SIM (EF-MSISDN), if any.
  final String? uiccNumber;

  /// Number previously set through the carrier API, if any.
  final String? carrierNumber;

  /// Number reported by IMS registration, if any.
  final String? imsNumber;

  const CarrierPhoneNumberInfo({
    required this.supported,
    required this.subscriptionId,
    required this.hasCarrierPrivileges,
    required this.uiccNumber,
    required this.carrierNumber,
    required this.imsNumber,
  });

  factory CarrierPhoneNumberInfo.fromMap(Map<dynamic, dynamic> map) {
    String? number(Object? value) =>
        value is String && value.isNotEmpty ? value : null;
    return CarrierPhoneNumberInfo(
      supported: map['supported'] == true,
      subscriptionId: (map['subscriptionId'] as num?)?.toInt(),
      hasCarrierPrivileges: map['hasCarrierPrivileges'] == true,
      uiccNumber: number(map['uiccNumber']),
      carrierNumber: number(map['carrierNumber']),
      imsNumber: number(map['imsNumber']),
    );
  }

  /// Whether [CarrierPhoneNumberService.setNumber] can succeed right now.
  bool get canSet =>
      supported && subscriptionId != null && hasCarrierPrivileges;
}

/// Android-only access to the carrier phone number of the active
/// subscription that belongs to a profile, matched by ICCID so no other
/// line can be modified.
class CarrierPhoneNumberService {
  CarrierPhoneNumberService._();

  static const MethodChannel _channel = MethodChannel(
    'ee.nekoko.telephony_plugin',
  );

  static bool get isSupportedPlatform =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// E.164 validation, mirroring the native side. An empty string is
  /// only valid with [allowEmpty], where it means "clear".
  static bool isValidE164(String number, {bool allowEmpty = false}) {
    final stripped = number.replaceAll(' ', '').replaceAll('-', '');
    if (stripped.isEmpty) return allowEmpty;
    return RegExp(r'^\+[1-9]\d{6,14}$').hasMatch(stripped);
  }

  static Future<CarrierPhoneNumberInfo> getInfo(String iccid) async {
    final result = await _channel.invokeMapMethod<String, dynamic>(
      'getCarrierPhoneNumberInfo',
      <String, dynamic>{'iccid': iccid},
    );
    return CarrierPhoneNumberInfo.fromMap(result ?? const {});
  }

  /// Sets the carrier number for the profile with [iccid], or clears it
  /// when [number] is empty. Returns the state read back afterwards.
  ///
  /// Throws [PlatformException] with codes such as
  /// `SUBSCRIPTION_NOT_FOUND`, `NO_CARRIER_PRIVILEGES`,
  /// `INVALID_NUMBER` or `SECURITY_EXCEPTION`.
  static Future<CarrierPhoneNumberInfo> setNumber(
    String iccid,
    String number,
  ) async {
    final result = await _channel.invokeMapMethod<String, dynamic>(
      'setCarrierPhoneNumber',
      <String, dynamic>{'iccid': iccid, 'number': number},
    );
    return CarrierPhoneNumberInfo.fromMap(result ?? const {});
  }
}
