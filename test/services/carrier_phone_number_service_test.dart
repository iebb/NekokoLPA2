import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/services/carrier_phone_number_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('ee.nekoko.telephony_plugin');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final calls = <MethodCall>[];
  Object? response;

  setUp(() {
    calls.clear();
    response = null;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return response;
    });
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
  });

  group('CarrierPhoneNumberInfo.fromMap', () {
    test('parses a full native reply', () {
      final info = CarrierPhoneNumberInfo.fromMap(<String, dynamic>{
        'supported': true,
        'subscriptionId': 12,
        'hasCarrierPrivileges': true,
        'uiccNumber': null,
        'carrierNumber': '+37251234567',
        'imsNumber': '',
      });

      expect(info.supported, isTrue);
      expect(info.subscriptionId, 12);
      expect(info.hasCarrierPrivileges, isTrue);
      expect(info.uiccNumber, isNull);
      expect(info.carrierNumber, '+37251234567');
      expect(info.imsNumber, isNull);
      expect(info.canSet, isTrue);
    });

    test('defaults safely on an empty reply', () {
      final info = CarrierPhoneNumberInfo.fromMap(const {});

      expect(info.supported, isFalse);
      expect(info.subscriptionId, isNull);
      expect(info.hasCarrierPrivileges, isFalse);
      expect(info.canSet, isFalse);
    });
  });

  group('CarrierPhoneNumberService', () {
    test('getInfo passes the ICCID and parses the reply', () async {
      response = <String, dynamic>{
        'supported': true,
        'subscriptionId': 12,
        'hasCarrierPrivileges': true,
        'carrierNumber': '+37251234567',
      };

      final info = await CarrierPhoneNumberService.getInfo(
        '8986001234567890123',
      );

      expect(calls, hasLength(1));
      expect(calls.single.method, 'getCarrierPhoneNumberInfo');
      expect(calls.single.arguments, <String, dynamic>{
        'iccid': '8986001234567890123',
      });
      expect(info.subscriptionId, 12);
      expect(info.carrierNumber, '+37251234567');
    });

    test('setNumber passes ICCID and number, empty clears', () async {
      response = <String, dynamic>{
        'supported': true,
        'subscriptionId': 12,
        'hasCarrierPrivileges': true,
      };

      await CarrierPhoneNumberService.setNumber(
        '8986001234567890123',
        '+37251234567',
      );
      await CarrierPhoneNumberService.setNumber('8986001234567890123', '');

      expect(calls.map((call) => call.method), [
        'setCarrierPhoneNumber',
        'setCarrierPhoneNumber',
      ]);
      expect(calls.first.arguments, <String, dynamic>{
        'iccid': '8986001234567890123',
        'number': '+37251234567',
      });
      expect(calls.last.arguments, <String, dynamic>{
        'iccid': '8986001234567890123',
        'number': '',
      });
    });

    test('native errors propagate as PlatformException', () async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        throw PlatformException(
          code: 'NO_CARRIER_PRIVILEGES',
          message: 'no privileges',
        );
      });

      await expectLater(
        CarrierPhoneNumberService.setNumber(
          '8986001234567890123',
          '+37251234567',
        ),
        throwsA(
          isA<PlatformException>().having(
            (e) => e.code,
            'code',
            'NO_CARRIER_PRIVILEGES',
          ),
        ),
      );
    });
  });

  group('isValidE164', () {
    test('accepts international format with separators', () {
      expect(CarrierPhoneNumberService.isValidE164('+37251234567'), isTrue);
      expect(CarrierPhoneNumberService.isValidE164('+372 5123 4567'), isTrue);
      expect(CarrierPhoneNumberService.isValidE164('+1-202-555-0123'), isTrue);
    });

    test('rejects national format and bad lengths', () {
      expect(CarrierPhoneNumberService.isValidE164('51234567'), isFalse);
      expect(CarrierPhoneNumberService.isValidE164('+01234567'), isFalse);
      expect(CarrierPhoneNumberService.isValidE164('+123456'), isFalse);
      expect(
        CarrierPhoneNumberService.isValidE164('+1234567890123456'),
        isFalse,
      );
    });

    test('empty is only valid as clear', () {
      expect(CarrierPhoneNumberService.isValidE164(''), isFalse);
      expect(
        CarrierPhoneNumberService.isValidE164('', allowEmpty: true),
        isTrue,
      );
    });
  });
}
