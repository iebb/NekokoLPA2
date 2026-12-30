import 'dart:convert';
import 'package:logging/logging.dart';
import 'database_service.dart';

/// In-memory cache for card status to avoid repeated database queries
class CardStatusCache {
  static final Logger _log = Logger('CardStatusCache');
  static final CardStatusCache _instance = CardStatusCache._internal();

  factory CardStatusCache() => _instance;

  CardStatusCache._internal();

  final Map<String, Map<String, dynamic>?> _cache = {};

  /// Get card status from cache or database
  Future<Map<String, dynamic>?> getCardStatus(String iccid) async {
    // Check cache first
    if (_cache.containsKey(iccid)) {
      return _cache[iccid];
    }

    await preloadCardStatuses([iccid]);
    return _cache[iccid];
  }

  /// Get synchronously from cache only (returns null if not cached)
  Map<String, dynamic>? getCardStatusSync(String iccid) {
    return _cache[iccid];
  }

  /// Preload card statuses for multiple ICCIDs
  Future<void> preloadCardStatuses(List<String> iccids) async {
    final missing = iccids.where((id) => !_cache.containsKey(id)).toSet();
    if (missing.isEmpty) return;
    try {
      final rows = await DatabaseService().cardStatusRows(missing);
      final now = DateTime.now().millisecondsSinceEpoch;
      for (final row in rows) {
        final id = row['iccid'] as String;
        final expiry = row['expiry'] as int?;
        if (row['data'] == null || (expiry != null && now > expiry)) continue;
        try {
          // A live plugin update during the query wins over the disk snapshot.
          _cache.putIfAbsent(
            id,
            () => jsonDecode(row['data'] as String) as Map<String, dynamic>?,
          );
        } catch (e) {
          _log.warning('Failed to decode a cached card status: $e');
        }
      }
      for (final id in missing) {
        _cache.putIfAbsent(id, () => null);
      }
    } catch (e) {
      _log.warning('Failed to read card statuses: $e');
    }
  }

  /// Directly update the cache for a specific ICCID
  void updateCache(String iccid, Map<String, dynamic>? data) {
    _cache[iccid] = data;
  }

  /// Clear cache for a specific ICCID
  void invalidate(String iccid) {
    _cache.remove(iccid);
  }

  /// Clear entire cache
  void clear() {
    _cache.clear();
  }
}
