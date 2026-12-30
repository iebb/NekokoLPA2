import '../services/smdp_client.dart';

class Es9PlusService {
  static final Es9PlusService _instance = Es9PlusService._internal();
  factory Es9PlusService() => _instance;
  Es9PlusService._internal();

  // Once the eUICC has accepted a profile the optional size measurement
  // can fall back to a direct card read. Do not wait a full download timeout.
  static const sizeMeasurementTimeout = Duration(seconds: 6);

  Future<Map<String, dynamic>> initiateAuthentication({
    required String smdpAddress,
    required String euiccChallenge, // Base64
    required String euiccInfo1, // Base64
    required String clientTransactionId,
    Duration timeout = SmdpClient.requestTimeout,
  }) async {
    return await SmdpClient.post(
      smdpAddress: smdpAddress,
      endpoint: 'initiateAuthentication',
      timeout: timeout,
      bodyData: {
        'euiccChallenge': euiccChallenge,
        'euiccInfo1': euiccInfo1,
        'smdpAddress': smdpAddress,
      },
    );
  }

  Future<Map<String, dynamic>> authenticateClient({
    required String smdpAddress,
    required String transactionId,
    required String authenticateServerResponse, // Base64
  }) async {
    return await SmdpClient.post(
      smdpAddress: smdpAddress,
      endpoint: 'authenticateClient',
      bodyData: {
        'transactionId': transactionId,
        'authenticateServerResponse': authenticateServerResponse,
      },
    );
  }

  Future<Map<String, dynamic>> getBoundProfilePackage({
    required String smdpAddress,
    required String transactionId,
    required String prepareDownloadResponse, // Base64
  }) async {
    return await SmdpClient.post(
      smdpAddress: smdpAddress,
      endpoint: 'getBoundProfilePackage',
      bodyData: {
        'transactionId': transactionId,
        'prepareDownloadResponse': prepareDownloadResponse,
      },
    );
  }

  /// Releases the order the SM-DP+ is holding for this transaction so a later
  /// attempt is not refused while the server waits out its own timeout.
  Future<Map<String, dynamic>> cancelSession({
    required String smdpAddress,
    required String transactionId,
    required String cancelSessionResponse, // Base64
  }) async {
    return await SmdpClient.post(
      smdpAddress: smdpAddress,
      endpoint: 'cancelSession',
      bodyData: {
        'transactionId': transactionId,
        'cancelSessionResponse': cancelSessionResponse,
      },
    );
  }
}
