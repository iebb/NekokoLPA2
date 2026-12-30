import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logging/logging.dart';
import 'package:sqflite/sqflite.dart';

import '../logic/profile_download_session.dart';
import '../utils/iccid_formatter.dart';
import '../utils/platform_adapter.dart';

class DownloadCodes {
  final String matchingId;
  final String? confirmationCode;

  const DownloadCodes(this.matchingId, this.confirmationCode);
}

class SavedDownload {
  final DateTime downloadedAt;
  final String _id;

  const SavedDownload._(this.downloadedAt, this._id);

  // Only fetch the secret when the user chooses to reveal this download.
  Future<DownloadCodes?> readCodes() async {
    try {
      final value = await _CodeStore.read(_id);
      if (value == null) return null;
      final data = jsonDecode(value) as Map<String, dynamic>;
      return DownloadCodes(
        data['matchingId'] as String,
        data['confirmationCode'] as String?,
      );
    } catch (_) {
      // An unavailable keychain or malformed value must not leak into logs.
      return null;
    }
  }
}

/// The database is exportable. Keep the credentials themselves in the device
/// store, with a separate random key for every install, even for repeat ICCIDs.
class ProfileDownloadHistory {
  ProfileDownloadHistory(this._database);

  final Future<Database> Function() _database;
  static final _log = Logger('ProfileDownloadHistory');

  static Future<void> createTable(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS profile_downloads (
        id TEXT PRIMARY KEY NOT NULL,
        iccid TEXT NOT NULL,
        downloadedAt INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE INDEX IF NOT EXISTS profile_downloads_by_iccid
      ON profile_downloads (iccid, downloadedAt)
    ''');
  }

  /// Called only after the card accepted the package. A storage failure must
  /// never cause a retry of a successful installation or log the credentials.
  Future<void> recordInstalled(ProfileDownloadSession session) async {
    final iccid = session.profileIccid;
    if (iccid == null) return;
    try {
      final db = await _database();
      final random = Random.secure();
      final id = base64UrlEncode(List.generate(18, (_) => random.nextInt(256)));
      final downloadedAt = DateTime.now().millisecondsSinceEpoch;
      await _CodeStore.write(
        id,
        jsonEncode({
          'matchingId': session.matchingId ?? '',
          'confirmationCode': session.confirmationCode,
        }),
      );
      try {
        await db.insert('profile_downloads', {
          'id': id,
          'iccid': iccid,
          'downloadedAt': downloadedAt,
        });
      } catch (_) {
        await _CodeStore.delete(id);
        rethrow;
      }
    } catch (_) {
      _log.warning('Could not save download codes on this device.');
    }
  }

  Future<List<SavedDownload>> forIccid(String iccid) async {
    final normalized = IccidFormatter.forDisplay(iccid.trim()).toLowerCase();
    if (normalized.isEmpty) return const [];
    final db = await _database();
    final rows = await db.query(
      'profile_downloads',
      columns: ['id', 'downloadedAt'],
      where: 'iccid = ?',
      whereArgs: [normalized],
      orderBy: 'downloadedAt DESC, rowid DESC',
    );
    return [
      for (final row in rows)
        SavedDownload._(
          DateTime.fromMillisecondsSinceEpoch(row['downloadedAt'] as int),
          row['id'] as String,
        ),
    ];
  }

  Future<void> clear() async {
    final db = await _database();
    final rows = await db.query('profile_downloads', columns: ['id']);
    for (final row in rows) {
      final id = row['id'] as String;
      await _CodeStore.delete(id);
      await db.delete('profile_downloads', where: 'id = ?', whereArgs: [id]);
    }
  }
}

class _CodeStore {
  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    ),
    mOptions: MacOsOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    ),
  );
  // The upstream Flutter plugin does not register on HarmonyOS.
  static const _ohos = MethodChannel('ee.nekoko.download_codes');

  static Future<void> write(String id, String value) {
    if (PlatformX.isOhos) {
      return _ohos.invokeMethod<void>('write', {
        'id': id,
        'value': utf8.encode(value),
      });
    }
    return _storage.write(key: 'nlpa.download.$id', value: value);
  }

  static Future<String?> read(String id) async {
    if (PlatformX.isOhos) {
      final bytes = await _ohos.invokeMethod<Uint8List>('read', {'id': id});
      return bytes == null ? null : utf8.decode(bytes);
    }
    return _storage.read(key: 'nlpa.download.$id');
  }

  static Future<void> delete(String id) {
    if (PlatformX.isOhos) {
      return _ohos.invokeMethod<void>('delete', {'id': id});
    }
    return _storage.delete(key: 'nlpa.download.$id');
  }
}
