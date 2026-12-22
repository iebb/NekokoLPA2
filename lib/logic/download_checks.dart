import 'dart:convert';
import 'dart:typed_data';

import 'package:asn1_codegen/runtime.dart';
import 'package:logging/logging.dart';

import '../adapter/euicc_adapter.dart';
import '../models/asn1/rsp_definitions.g.dart';
import '../services/es9plus_service.dart';
import '../utils/hex_utils.dart';
import 'profile_manager.dart';

final Logger _log = Logger('DownloadChecks');

/// The SM-DP+ that answered is not the one the activation code names.
class ServerIdentityException implements Exception {
  const ServerIdentityException(this.expected, this.found);

  final String expected;
  final List<String> found;

  @override
  String toString() =>
      'SM-DP+ OID mismatch: the activation code names $expected, the '
      'certificate ${found.isEmpty ? 'has none' : 'has ${found.join(', ')}'}';
}

/// The card does not let this operator set the policy rules in the profile.
class ProfileNotAllowedException implements Exception {
  const ProfileNotAllowedException(this.restrictions);

  final ProfileRestrictions restrictions;

  @override
  String toString() =>
      'Profile policy rules not allowed by the card: $restrictions';
}

/// The user did not accept the profile's policy rules.
class RestrictionsDeclinedException implements Exception {
  const RestrictionsDeclinedException(this.restrictions);

  final ProfileRestrictions restrictions;

  @override
  String toString() => 'Profile policy rules declined: $restrictions';
}

/// What a profile's policy rules (SGP.22 §2.9.1) take away from the user.
class ProfileRestrictions {
  const ProfileRestrictions(this._rules);

  ProfileRestrictions.of(StoreMetadataRequest metadata)
    : _rules = metadata.profilePolicyRules?.value ?? 0;

  static const none = ProfileRestrictions(0);

  final int _rules;

  bool get cannotDisable => _rules & PprIds.ppr1 != 0;
  bool get cannotDelete => _rules & PprIds.ppr2 != 0;
  bool get any => cannotDisable || cannotDelete;

  /// Whether this takes away nothing that [accepted] did not.
  bool isWithin(ProfileRestrictions accepted) =>
      (!cannotDisable || accepted.cannotDisable) &&
      (!cannotDelete || accepted.cannotDelete);

  @override
  String toString() => [
    if (cannotDisable) 'PPR1 (cannot be disabled)',
    if (cannotDelete) 'PPR2 (cannot be deleted)',
    if (!any) 'none',
  ].join(', ');
}

/// Checks the certificate against the OID in the activation code, which is
/// optional there (SGP.22 §4.1). Throws [ServerIdentityException].
void verifyServerOid(Uint8List serverCertificate, String? expectedOid) {
  if (expectedOid == null || expectedOid.isEmpty) return;
  final found = certificateOids(Certificate.decode(serverCertificate));
  if (!found.contains(expectedOid)) {
    throw ServerIdentityException(expectedOid, found);
  }
}

/// The registered IDs in the certificate's subjectAltName. An SM-DP+ or SM-DS
/// certificate carries its server's OID there (SGP.22 §4.5.2.1).
List<String> certificateOids(Certificate certificate) {
  const subjectAltName = '2.5.29.17';
  final oids = <String>[];
  for (final extension
      in certificate.tbsCertificate?.extensions ?? const <Extension>[]) {
    final id = extension.extnID;
    final value = extension.extnValue;
    if (id == null || value == null || decodeOid(id) != subjectAltName) {
      continue;
    }
    for (final name
        in Asn1Reader(value).readNext()?.children ?? const <Asn1Node>[]) {
      if (name.tag == 0x88) oids.add(decodeOid(name.value));
    }
  }
  return oids;
}

/// The dotted form of an encoded OBJECT IDENTIFIER.
String decodeOid(Uint8List bytes) {
  final arcs = <BigInt>[];
  var arc = BigInt.zero;
  for (final byte in bytes) {
    arc = (arc << 7) | BigInt.from(byte & 0x7F);
    if (byte & 0x80 == 0) {
      arcs.add(arc);
      arc = BigInt.zero;
    }
  }
  if (arcs.isEmpty) return '';
  final first = arcs.removeAt(0);
  final root = first < BigInt.from(80) ? first ~/ BigInt.from(40) : BigInt.two;
  return [root, first - root * BigInt.from(40), ...arcs].join('.');
}

/// Whether the card lets the profile's owner set its policy rules.
///
/// Each rule needs a Rules Authorisation Table entry that names both the rule
/// and the owner (SGP.22 §2.9.2). A gid that differs rules an entry out; a gid
/// only one side has does not, since the card has the last word when it stores
/// the metadata.
bool restrictionsAllowed(
  ProfileRestrictions restrictions, {
  required OperatorId? owner,
  required List<ProfilePolicyAuthorisationRule> table,
  PprIds? forbidden,
}) {
  bool allowed(int rule) =>
      (forbidden?.value ?? 0) & rule == 0 &&
      table.any(
        (entry) =>
            (entry.pprIds?.value ?? 0) & rule != 0 &&
            (entry.allowedOperators ?? const <OperatorId>[]).any(
              (pattern) => _operatorMatches(pattern, owner),
            ),
      );
  return (!restrictions.cannotDisable || allowed(PprIds.ppr1)) &&
      (!restrictions.cannotDelete || allowed(PprIds.ppr2));
}

bool _operatorMatches(OperatorId pattern, OperatorId? owner) {
  final wanted = HexUtils.bytesToHex(
    pattern.mccMnc ?? Uint8List(0),
  ).toUpperCase();
  final actual = HexUtils.bytesToHex(
    owner?.mccMnc ?? Uint8List(0),
  ).toUpperCase();
  if (wanted.isEmpty) return false;
  for (var i = 0; i < wanted.length; i++) {
    // E stands for any digit.
    if (wanted[i] == 'E') continue;
    if (i >= actual.length || wanted[i] != actual[i]) return false;
  }
  bool gidMatches(Uint8List? a, Uint8List? b) =>
      a == null ||
      b == null ||
      a.isEmpty ||
      b.isEmpty ||
      HexUtils.bytesToHex(a) == HexUtils.bytesToHex(b);
  return gidMatches(pattern.gid1, owner?.gid1) &&
      gidMatches(pattern.gid2, owner?.gid2);
}

/// Reads the card's rules and checks [metadata] against them.
///
/// Returns the restrictions the user has to accept. Throws
/// [ProfileNotAllowedException] when the card would refuse the profile. A card
/// that does not answer leaves that decision to the installation.
Future<ProfileRestrictions> checkProfilePolicy({
  required ProfileManager manager,
  required Channel channel,
  required StoreMetadataRequest metadata,
  PprIds? forbidden,
}) async {
  final restrictions = ProfileRestrictions.of(metadata);
  if (!restrictions.any) return restrictions;

  final List<ProfilePolicyAuthorisationRule> table;
  try {
    table = await manager.getRulesAuthorisationTable(useChannel: channel);
  } catch (e) {
    _log.warning('Rules Authorisation Table could not be read: $e');
    return restrictions;
  }
  if (!restrictionsAllowed(
    restrictions,
    owner: metadata.profileOwner,
    table: table,
    forbidden: forbidden,
  )) {
    throw ProfileNotAllowedException(restrictions);
  }
  return restrictions;
}

/// Ends an RSP session on the card and at the server (SGP.22 §3.1.3.2). Best
/// effort: failures are logged.
Future<void> cancelDownloadSession({
  required ProfileManager manager,
  required Channel channel,
  required String smdpAddress,
  required String transactionId,
  required CancelSessionReason reason,
}) async {
  try {
    final response = await manager.cancelSession(
      transactionId: HexUtils.hexToBytes(transactionId),
      reason: reason,
      useChannel: channel,
    );
    await Es9PlusService().cancelSession(
      smdpAddress: smdpAddress,
      transactionId: transactionId,
      cancelSessionResponse: base64Encode(response.encode()),
    );
  } catch (e) {
    _log.warning('Session could not be cancelled: $e');
  }
}
