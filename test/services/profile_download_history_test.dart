import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/logic/profile_download_session.dart';
import 'package:nlpa2/models/asn1/rsp_definitions.g.dart';
import 'package:nlpa2/services/database_service.dart';
import 'package:nlpa2/services/profile_download_history.dart';
import 'package:nlpa2/settings/app_settings.dart';
import 'package:nlpa2/utils/hex_utils.dart';
import 'package:nlpa2/widgets/common/simple_dialog_container.dart';
import 'package:nlpa2/widgets/profiles_screen/profile_download_section.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _iccid = '8900000000000000034';

ProfileDownloadSession _session({
  String? cardHex = '980000000000000030F4',
  String matchingId = 'TEST-ID',
  String? confirmationCode,
}) =>
    ProfileDownloadSession(
      smdpAddress: 'smdp.example.test',
      matchingId: matchingId,
      confirmationCode: confirmationCode,
    )..processAuthenticateClientResponse(
      'Executed-Success',
      AuthenticateClientResponseEs9(
        authenticateClientOk: AuthenticateClientOk(
          profileMetadata: StoreMetadataRequest(
            iccid: cardHex == null ? null : HexUtils.hexToBytes(cardHex),
          ),
        ),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(sqfliteFfiInit);
  late Database db;
  late DatabaseService store;
  late Map<String, String> secrets;
  late Directory directory;

  setUp(() async {
    secrets = {};
    FlutterSecureStorage.setMockInitialValues(secrets);
    directory = await Directory.systemTemp.createTemp('nlpa-download-');
    db = await databaseFactoryFfiNoIsolate.openDatabase(
      '${directory.path}/app.db',
    );
    await ProfileDownloadHistory.createTable(db);
    store = DatabaseService.withDatabase(db);
  });

  tearDown(() async {
    AppSettings().setFullHideSensitiveData(false);
    await db.close();
    await directory.delete(recursive: true);
  });

  test(
    'matches printed ICCID including BCD padding and keeps each install',
    () async {
      final first = _session(confirmationCode: '0001');
      expect(first.profileIccid, _iccid);
      await store.downloads.recordInstalled(first);
      await store.downloads.recordInstalled(
        _session(cardHex: '980000000000000030F5'),
      );
      final repeat = _session(matchingId: 'NEW-ID')
        ..setConfirmationCode('0002');
      await store.downloads.recordInstalled(repeat);
      await store.downloads.recordInstalled(repeat);

      // Reopen with a fresh service to rule out relying on session state.
      final path = db.path;
      await db.close();
      db = await databaseFactoryFfiNoIsolate.openDatabase(path);
      final history = DatabaseService.withDatabase(db).downloads;
      final rows = await history.forIccid('${_iccid}F');
      expect(rows, hasLength(3));
      expect((await rows.first.readCodes())!.matchingId, 'NEW-ID');
      expect((await rows[1].readCodes())!.confirmationCode, '0002');
      expect((await rows.last.readCodes())!.matchingId, 'TEST-ID');
      expect((await rows.last.readCodes())!.confirmationCode, '0001');
      expect(await history.forIccid(_iccid), hasLength(3));
      expect(await history.forIccid('8900000000000000035'), hasLength(1));
      expect(await history.forIccid('890000000000000003'), isEmpty);
      expect(secrets, hasLength(4));
    },
  );

  test(
    'ignores missing ICCIDs and preserves interior F and absent codes',
    () async {
      for (final hex in [null, '', 'FFFF']) {
        await store.downloads.recordInstalled(_session(cardHex: hex));
      }
      expect(secrets, isEmpty);
      await store.downloads.recordInstalled(
        _session(cardHex: '98000000F000000030F4', matchingId: ''),
      );
      final rows = await store.downloads.forIccid('890000000F000000034');
      final codes = await rows.single.readCodes();
      expect(codes!.matchingId, isEmpty);
      expect(codes.confirmationCode, isNull);
      expect(await store.downloads.forIccid(_iccid), isEmpty);
    },
  );

  test(
    'keeps secrets out of exports and clears only download codes on reset',
    () async {
      secrets['unrelated'] = 'other';
      await store.downloads.recordInstalled(
        _session(confirmationCode: 'EXAMPLE-CC'),
      );
      final bytes = await store.exportDatabase();
      final snapshot = latin1.decode(bytes);
      expect(snapshot, isNot(contains('TEST-ID')));
      expect(snapshot, isNot(contains('EXAMPLE-CC')));
      expect(secrets, hasLength(2));
      await store.resetDatabase();
      expect(await store.downloads.forIccid(_iccid), isEmpty);
      expect(secrets, {'unrelated': 'other'});
    },
  );

  test(
    'history failures do not fail an install or leave orphaned codes',
    () async {
      FlutterSecureStorage.setMockInitialValues(const {});
      await store.downloads.recordInstalled(_session());
      expect(await store.downloads.forIccid(_iccid), isEmpty);

      FlutterSecureStorage.setMockInitialValues(secrets);
      await db.execute('DROP TABLE profile_downloads');
      await store.downloads.recordInstalled(_session());
      expect(secrets, isEmpty);
    },
  );

  Future<void> showDetails(WidgetTester tester, String iccid) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SimpleDialogContainer(
          title: 'Profile Details',
          primaryActionLabel: 'OK',
          onPrimaryAction: () {},
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ProfileDownloadSection(
              iccid: iccid,
              history: store.downloads,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('details lists only matches and reveals one download at a time', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await store.downloads.recordInstalled(_session());
    await store.downloads.recordInstalled(
      _session(matchingId: 'NEW-ID')..setConfirmationCode('0123'),
    );
    await showDetails(tester, '8900000000000000035');
    expect(find.text('Downloads on this device'), findsNothing);
    await showDetails(tester, _iccid);
    final reveal = find.text('Show download codes');
    expect(reveal, findsNWidgets(2));
    expect(find.text('NEW-ID'), findsNothing);
    expect(find.text('0123'), findsNothing);
    await tester.tap(reveal.first);
    await tester.pumpAndSettle();
    expect(find.text('NEW-ID'), findsOneWidget);
    expect(find.text('0123'), findsOneWidget);
    expect(find.text('TEST-ID'), findsNothing);
    await tester.ensureVisible(reveal);
    await tester.tap(reveal);
    await tester.pumpAndSettle();
    expect(find.text('0123'), findsNothing);
    expect(find.text('TEST-ID'), findsOneWidget);
    expect(find.text('Not used'), findsOneWidget);
    await tester.tap(find.text('Hide download codes'));
    await tester.pumpAndSettle();
    expect(find.text('TEST-ID'), findsNothing);
    expect(reveal, findsNWidgets(2));
    AppSettings().setFullHideSensitiveData(true);
    await tester.pumpAndSettle();
    expect(reveal, findsNothing);
    expect(find.text('Downloads on this device'), findsNothing);
  });

  testWidgets('unavailable secrets leave the rest of Details readable', (
    tester,
  ) async {
    await store.downloads.recordInstalled(_session());
    await showDetails(tester, _iccid);
    secrets.clear();
    await tester.tap(find.text('Show download codes'));
    await tester.pumpAndSettle();
    expect(
      find.text('Couldn’t read the saved codes on this device.'),
      findsOneWidget,
    );
    expect(find.text('Profile Details'), findsOneWidget);
    expect(find.text('TEST-ID'), findsNothing);
  });
}
