import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/services/database_service.dart';
import 'package:nlpa2/services/profile_metadata_service.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(sqfliteFfiInit);
  late Database db;
  late DatabaseService store;
  late ProfileMetadataService metadata;

  setUp(() async {
    db = await databaseFactoryFfiNoIsolate.openDatabase(inMemoryDatabasePath);
    store = DatabaseService.withDatabase(db);
    metadata = ProfileMetadataService.withDatabase(store);
    await db.execute('''CREATE TABLE profile_metadata (
      iccid TEXT PRIMARY KEY, nickname TEXT, name TEXT, providerName TEXT,
      mcc TEXT, mnc TEXT, enabled INTEGER, profileClass INTEGER, profileSize INTEGER,
      gid1 TEXT, gid2 TEXT, tags TEXT, lastSeen INTEGER, eid TEXT, customIcon TEXT
    )''');
    await db.execute('''CREATE TABLE card_status_cache (
      iccid TEXT PRIMARY KEY, data TEXT, expiry INTEGER, lastUpdated INTEGER
    )''');
  });
  tearDown(() => db.close());

  test(
    'a scan round-trips icons, sizes and tags across query chunks',
    () async {
      final time = DateTime.now();
      final profiles = List.generate(
        405,
        (i) => ProfileMetadata(
          iccid: 'profile-$i',
          eid: 'card',
          customIcon: 'icon-$i',
          tags: ['one', 'two'],
          profileSize: i,
          enabled: i == 400,
          lastSeen: time,
        ),
      );
      await metadata.saveScan(profiles);
      final rows = await metadata.getProfiles([
        ...profiles.map((p) => p.iccid),
        'missing',
        'profile-400',
      ]);
      expect(rows, hasLength(405));
      for (final profile in profiles) {
        expect(rows[profile.iccid]!.toMap(), profile.toMap());
      }
      await metadata.saveProfile(iccid: 'profile-400', nickname: 'updated');
      expect(
        (await metadata.getProfile('profile-400'))!.customIcon,
        'icon-400',
      );
      expect(await metadata.getProfiles([]), isEmpty);
    },
  );

  test('a status preload only returns requested profiles', () async {
    for (final id in ['a', 'b', 'c']) {
      await db.insert('card_status_cache', {'iccid': id, 'data': '{}'});
    }
    final rows = await store.cardStatusRows(['b', 'a', 'b', 'other']);
    expect(rows.map((r) => r['iccid']), unorderedEquals(['a', 'b']));
    expect(await store.cardStatusRows([]), isEmpty);
  });
}
