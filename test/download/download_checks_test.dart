import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/logic/download_checks.dart';
import 'package:nlpa2/models/activation_code.dart';
import 'package:nlpa2/models/asn1/rsp_definitions.g.dart';
import 'package:nlpa2/services/smdp_client.dart';
import 'package:nlpa2/services/smds_discovery_service.dart';
import 'package:nlpa2/utils/friendly_error.dart';
import 'package:nlpa2/utils/hex_utils.dart';

import 'fake_smdp.dart';

void main() {
  final certificate = HexUtils.hexToBytes(serverCertificateHex);

  group('server OID', () {
    test('is read from a real SM-DP+ certificate', () {
      expect(certificateOids(Certificate.decode(certificate)), [serverOid]);
    });

    test('passes when it matches or was not given', () {
      verifyServerOid(certificate, serverOid);
      verifyServerOid(certificate, null);
      verifyServerOid(certificate, '');
    });

    test('fails when the code names another server', () {
      expect(
        () => verifyServerOid(certificate, '1.3.6.1.4.1.30277.1.1.2'),
        throwsA(isA<ServerIdentityException>()),
      );
    });

    test('decodes first arcs above two', () {
      expect(decodeOid(HexUtils.hexToBytes('883703')), '2.999.3');
      expect(decodeOid(HexUtils.hexToBytes('551D11')), '2.5.29.17');
    });
  });

  group('policy rules', () {
    OperatorId operator(String mccMnc, {String? gid1}) => OperatorId(
      mccMnc: HexUtils.hexToBytes(mccMnc),
      gid1: gid1 == null ? null : HexUtils.hexToBytes(gid1),
    );
    ProfilePolicyAuthorisationRule rule(int ids, OperatorId allowed) =>
        ProfilePolicyAuthorisationRule(
          pprIds: PprIds(ids),
          allowedOperators: [allowed],
        );
    const both = ProfileRestrictions(PprIds.ppr1 | PprIds.ppr2);
    const cannotDelete = ProfileRestrictions(PprIds.ppr2);

    test('of a card that lets any operator set them', () {
      // Read from a card: any operator, with empty gids.
      final table = GetRatResponse.decode(
        HexUtils.hexToBytes(
          'BF4318A016301480020560A10B30098003EEEEEE81008200820100',
        ),
      ).rat!;
      expect(
        restrictionsAllowed(both, owner: operator('62F220'), table: table),
        isTrue,
      );
      expect(restrictionsAllowed(both, owner: null, table: table), isTrue);
      expect(
        restrictionsAllowed(
          both,
          owner: operator('62F220'),
          table: table,
          forbidden: const PprIds(PprIds.ppr1),
        ),
        isFalse,
      );
    });

    test('need an entry for each rule and for the owner', () {
      final table = [rule(PprIds.ppr2, operator('62F2E0'))];
      bool allowed(ProfileRestrictions r, OperatorId? owner) =>
          restrictionsAllowed(r, owner: owner, table: table);
      expect(allowed(cannotDelete, operator('62F220')), isTrue);
      expect(allowed(cannotDelete, operator('62F320')), isFalse);
      expect(allowed(cannotDelete, null), isFalse);
      expect(allowed(both, operator('62F220')), isFalse);
      expect(
        restrictionsAllowed(cannotDelete, owner: null, table: const []),
        isFalse,
      );
    });

    test('respect a different gid', () {
      final table = [rule(PprIds.ppr2, operator('62F220', gid1: '01'))];
      bool allowed(String? gid) => restrictionsAllowed(
        cannotDelete,
        owner: operator('62F220', gid1: gid),
        table: table,
      );
      expect(allowed('01'), isTrue);
      expect(allowed('02'), isFalse);
      expect(allowed(null), isTrue);
    });

    test('compare what was accepted with what a retry brings', () {
      expect(cannotDelete.isWithin(both), isTrue);
      expect(both.isWithin(cannotDelete), isFalse);
      expect(ProfileRestrictions.none.any, isFalse);
    });
  });

  group('activation code in text', () {
    const code = r'LPA:1$smdp.example$AB-12';

    test('is found in messages and setup links', () {
      for (final text in [
        code,
        '  $code\n',
        'Your eSIM: $code.',
        r'lpa:1$smdp.example$AB-12',
        r'1$smdp.example$AB-12',
        'https://esimsetup.apple.com/esim_qrcode_provisioning?carddata=$code',
        'https://example.com/?c=LPA%3A1%24smdp.example%24AB-12&x=1',
      ]) {
        expect(ActivationCode.findIn(text), code, reason: text);
      }
    });

    test('keeps the optional parts', () {
      const full = '$code\$1.2.3\$1';
      expect(ActivationCode.findIn('x $full y'), full);
    });

    test('is absent from anything else', () {
      for (final text in [
        '',
        'https://example.com',
        'WIFI:S:x;;',
        '100% %zz',
      ]) {
        expect(ActivationCode.findIn(text), isNull, reason: text);
      }
    });
  });

  test("discovery asks the card's server and the GSMA root once", () {
    expect(SmdsDiscoveryService.smdsHosts(null), [kRootSmdsAddress]);
    expect(SmdsDiscoveryService.smdsHosts(' '), [kRootSmdsAddress]);
    expect(SmdsDiscoveryService.smdsHosts('LPA.ds.gsma.com'), [
      kRootSmdsAddress,
    ]);
    expect(SmdsDiscoveryService.smdsHosts('testrootsmds.example.com'), [
      'testrootsmds.example.com',
      kRootSmdsAddress,
    ]);
  });

  test('server refusals are explained', () async {
    final l10n = await AppLocalizations.delegate.load(
      AppLocalizations.supportedLocales.firstWhere(
        (locale) => locale.languageCode == 'en',
      ),
    );
    String explain(String subject, String reason, {bool withoutCode = false}) =>
        FriendlyError.from(
          SmdpException(
            subjectCode: subject,
            reasonCode: reason,
            subjectIdentifier: '',
            message: '',
          ),
          l10n,
          withoutCode: withoutCode,
        ).message;
    expect(explain('8.2.6', '3.8'), l10n.errorCodeRefused);
    expect(
      explain('8.2.6', '3.8', withoutCode: true),
      l10n.errorNothingWaiting,
    );
    expect(explain('8.1.1', '3.8'), l10n.errorWrongCard);
    expect(explain('8.2.7', '3.8'), l10n.errorConfirmationCodeWrong);
    expect(explain('8.2.7', '6.4'), l10n.errorTooManyTries);
    expect(explain('8.8.5', '4.10'), l10n.errorCodeExpired);
    expect(explain('8.2', '1.2'), l10n.errorNotReleased);
    expect(explain('8.1', '4.8'), l10n.errorCardFull);
    expect(explain('1.1', '9.9'), l10n.errorProviderRefused);

    final other = FriendlyError.from(Exception('odd'), l10n);
    expect(other.message, l10n.errorSomethingWrong);
    expect(other.details, contains('odd'));
  });

  test('restrictions come from the metadata', () {
    final metadata = StoreMetadataRequest.decode(
      StoreMetadataRequest(
        iccid: Uint8List(10),
        serviceProviderName: 'A',
        profileName: 'B',
        profilePolicyRules: const PprIds(PprIds.ppr2),
      ).encode(),
    );
    final restrictions = ProfileRestrictions.of(metadata);
    expect(restrictions.cannotDelete, isTrue);
    expect(restrictions.cannotDisable, isFalse);
  });
}
