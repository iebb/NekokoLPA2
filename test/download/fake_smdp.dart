import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:nlpa2/models/asn1/rsp_definitions.g.dart';
import 'package:nlpa2/utils/hex_utils.dart';

import '../devtools/fake_card.dart';

/// The OID in [serverCertificateHex].
const serverOid = '1.3.6.1.4.1.30277.1.1.1';

/// A public test SM-DP+'s certificate, as captured in es9_download_test.dart.
const serverCertificateHex =
    '3082028330820228A003020102021064055185218BD277DFA47D746D99432430'
    '0A06082A8648CE3D040302304431183016060355040A130F47534D204173736F'
    '63696174696F6E312830260603550403131F47534D204173736F63696174696F'
    '6E202D205253503220526F6F7420434931301E170D3234303232373030303030'
    '305A170D3237303232363233353935395A306C310B3009060355040613024742'
    '310F300D060355040713064C6F6E646F6E31253023060355040A131C54502047'
    '6C6F62616C204F7065726174696F6E73204C696D69746564310C300A06035504'
    '0B1303525350311730150603550403130E31474C4F42414C20534D2D44502B30'
    '59301306072A8648CE3D020106082A8648CE3D030107034200046FBF48592158'
    '490C37D65380F6CF1C15EC02FB0E04CB9788A371731BD2AFA627EA906C12BD02'
    'B74A05C08163CE1EFFDC357332DCD9C3139729922221D6A7A51CA381D33081D0'
    '30170603551D200101FF040D300B3009060767811201020104304D0603551D1F'
    '044630443042A040A03E863C687474703A2F2F67736D612D63726C2E73796D61'
    '7574682E636F6D2F6F66666C696E6563612F67736D612D727370322D726F6F74'
    '2D6369312E63726C300E0603551D0F0101FF04040302078030160603551D1104'
    '0F300D880B2B0601040181EC45010101301D0603551D0E0416041418F04C54D7'
    'A617353B0662E1BD055474D19CD33F301F0603551D2304183016801481370F51'
    '25D0B1D408D4C3B232E6D25E795BEBFB300A06082A8648CE3D04030203490030'
    '46022100BFBFD9279495D8A09531E55C9728C99B7B7533629FB3D564AC0C5CAD'
    '09405972022100F4BAF4758E94D403A6F66EB746A3C6D2FBF24E19067128182E'
    '7794FAD1FA1FBA';

const _transactionId = '000000001D006587';

String _base64(Uint8List bytes) => base64Encode(bytes);

/// An SM-DP+ on this machine that answers up to the profile preview.
class FakeSmdp {
  FakeSmdp._(this._server, this.metadata) {
    _server.listen(_answer);
  }

  final HttpServer _server;
  final StoreMetadataRequest metadata;
  bool requireConfirmationCode = false;
  String notificationStatus = 'Executed-Success';
  final List<int?> clientPorts = [];

  /// The subject and reason code with which authenticateClient fails.
  (String, String)? refusal;
  final List<(String endpoint, Map<String, dynamic> body)> requests = [];

  String get url => 'http://localhost:${_server.port}';

  Iterable<String> get endpoints => requests.map((r) => r.$1);

  static Future<FakeSmdp> start(StoreMetadataRequest metadata) async =>
      FakeSmdp._(
        await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
        metadata,
      );

  Future<void> close() => _server.close(force: true);

  Future<void> _answer(HttpRequest request) async {
    clientPorts.add(request.connectionInfo?.remotePort);
    final endpoint = request.uri.pathSegments.last;
    final body = jsonDecode(await utf8.decodeStream(request));
    requests.add((endpoint, body as Map<String, dynamic>));
    final failure = endpoint == 'authenticateClient' ? refusal : null;
    request.response.write(
      jsonEncode({
        'header': {
          'functionExecutionStatus': failure == null
              ? {
                  'status': endpoint == 'handleNotification'
                      ? notificationStatus
                      : 'Executed-Success',
                }
              : {
                  'status': 'Failed',
                  'statusCodeData': {
                    'subjectCode': failure.$1,
                    'reasonCode': failure.$2,
                  },
                },
        },
        if (failure == null)
          ...switch (endpoint) {
            'initiateAuthentication' => {
              'transactionId': _transactionId,
              'serverSigned1': _base64(
                ServerSigned1(
                  transactionId: HexUtils.hexToBytes(_transactionId),
                  euiccChallenge: Uint8List(16),
                  serverAddress: 'smdp.example',
                  serverChallenge: Uint8List(16),
                ).encode(),
              ),
              'serverSignature1': _base64(HexUtils.hexToBytes('5F370101')),
              'euiccCiPKIdToBeUsed': _base64(HexUtils.hexToBytes('040101')),
              'serverCertificate': _base64(
                HexUtils.hexToBytes(serverCertificateHex),
              ),
            },
            'authenticateClient' => {
              'transactionId': _transactionId,
              'profileMetadata': _base64(metadata.encode()),
              'smdpSigned2': _base64(
                SmdpSigned2(
                  transactionId: HexUtils.hexToBytes(_transactionId),
                  ccRequiredFlag: requireConfirmationCode,
                ).encode(),
              ),
              'smdpSignature2': _base64(HexUtils.hexToBytes('5F370101')),
              'smdpCertificate': _base64(
                HexUtils.hexToBytes(serverCertificateHex),
              ),
            },
            'getBoundProfilePackage' => {
              'boundProfilePackage': _base64(
                HexUtils.hexToBytes('BF3603BF2300'),
              ),
            },
            _ => const <String, dynamic>{},
          },
      }),
    );
    await request.response.close();
  }
}

/// Lets [card] authenticate any server and cancel a session.
void enableDownloads(FakeCard card) {
  String hex(Uint8List bytes) => HexUtils.bytesToHex(bytes).toUpperCase();
  final certificate = Certificate.decode(
    HexUtils.hexToBytes(serverCertificateHex),
  );
  card.answers['BF2E00'] = 'BF2E128010${'11' * 16}';
  card.answersByTag['BF38'] = hex(
    AuthenticateServerResponse(
      authenticateResponseOk: AuthenticateResponseOk(
        euiccSigned1: EuiccSigned1(
          transactionId: HexUtils.hexToBytes(_transactionId),
          serverAddress: 'smdp.example',
          serverChallenge: Uint8List(16),
          euiccInfo2: EUICCInfo2.decode(
            HexUtils.hexToBytes(card.answers['BF2200']!),
          ),
        ),
        euiccSignature1: Uint8List(64),
        euiccCertificate: certificate,
        nextCertInChain: certificate,
      ),
    ).encode(),
  );
  card.answersByTag['BF41'] = hex(
    CancelSessionResponse(
      cancelSessionResponseOk: CancelSessionResponseOk(
        euiccCancelSessionSigned: EuiccCancelSessionSigned(
          transactionId: HexUtils.hexToBytes(_transactionId),
        ),
        euiccCancelSessionSignature: Uint8List(64),
      ),
    ).encode(),
  );
}
