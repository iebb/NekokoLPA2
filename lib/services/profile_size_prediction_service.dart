import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

typedef _SizeRow = Map<String, dynamic>;
typedef _Reference = ({List<_SizeRow> rows, Map<String, List<_SizeRow>> byRsp});

class ProfileSizePredictionService extends ChangeNotifier {
  static final Logger _log = Logger('ProfileSizePredictionService');
  static final ProfileSizePredictionService _instance =
      ProfileSizePredictionService._internal();
  factory ProfileSizePredictionService() => _instance;
  ProfileSizePredictionService._internal();

  _Reference? _data;
  Future<void>? _loading;
  final Map<(String?, String?, String?, String?), int?> _predictions = {};
  static const _maxCachedPredictions = 512;

  Future<void> ensureLoaded() {
    if (_data != null) return Future<void>.value();
    return _loading ??= _load();
  }

  Future<void> _load() async {
    try {
      final jsonString = await rootBundle.loadString(
        'data/reference_sizes_simple.json',
      );
      // Parse and index on the worker isolate, including the case folding
      // needed for every comparison when a profile has no SM-DP+ address.
      _data = await compute(_decodeReference, jsonString);
    } catch (error) {
      _log.severe('Failed to load reference sizes: $error');
      _data = (rows: [], byRsp: {});
    }
    notifyListeners();
  }

  static _Reference _decodeReference(String source) {
    final rows = <_SizeRow>[];
    final byRsp = <String, List<_SizeRow>>{};
    for (final row
        in (jsonDecode(source)['results'] as List).cast<_SizeRow>()) {
      final rsp = row['rsp'] as String?;
      if (rsp == null) continue;
      row['serviceProviderName'] = (row['serviceProviderName'] as String?)
          ?.toLowerCase();
      rows.add(row);
      (byRsp[rsp.toLowerCase()] ??= []).add(row);
    }
    return (rows: rows, byRsp: byRsp);
  }

  int? predictSize({
    required String? eid,
    String? smdpAddress,
    String? plmn,
    String? serviceProviderName,
  }) {
    if (_data == null) return null;
    final key = (
      eid != null && eid.length >= 8 ? eid.substring(0, 8) : null,
      smdpAddress?.toLowerCase(),
      plmn,
      serviceProviderName?.toLowerCase(),
    );
    if (_predictions.containsKey(key)) return _predictions[key];
    final prediction = _predictUncached(key.$1, key.$2, key.$3, key.$4);
    if (_predictions.length >= _maxCachedPredictions) {
      _predictions.remove(_predictions.keys.first);
    }
    return _predictions[key] = prediction;
  }

  int? _predictUncached(
    String? eum,
    String? rsp,
    String? plmn,
    String? provider,
  ) {
    if (rsp == null && plmn == null && provider == null) return null;
    final rows = rsp == null
        ? _data!.rows
        : _data!.byRsp[rsp] ?? const <_SizeRow>[];
    final base = rsp == null ? 0 : 1;
    final maximum = base + (plmn == null ? 0 : 2) + (provider == null ? 0 : 3);
    _SizeRow? best;
    var bestScore = 0;
    for (final row in rows) {
      var score = base;
      if (plmn != null && row['plmn'] == plmn) score += 2;
      final name = row['serviceProviderName'] as String?;
      if (provider != null && name != null && provider.contains(name)) {
        score += 3;
      }
      if (score > bestScore) {
        bestScore = score;
        best = row;
        // Ties always go to the first reference row.
        if (score == maximum) break;
      }
    }
    if (best == null) return null;
    final sizes = best['eum_sizes'] as Map<String, dynamic>?;
    return (eum == null ? null : sizes?[eum] as int?) ??
        best['reference_size'] as int;
  }
}
