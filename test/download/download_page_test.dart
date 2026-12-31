import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/pages/batch_download_page.dart';
import 'package:nlpa2/services/transfer_downloader.dart';
import 'package:nlpa2/models/asn1/rsp_definitions.g.dart';
import 'package:nlpa2/pages/download_profile_page.dart';
import 'package:nlpa2/services/rsp_proxy_config.dart';
import 'package:nlpa2/settings/app_settings.dart';
import 'package:nlpa2/utils/hex_utils.dart';
import 'package:nlpa2/utils/crypto_utils.dart';
import 'package:nlpa2/services/smdp_client.dart';
import 'package:nlpa2/logic/download_checks.dart';
import 'package:nlpa2/widgets/profile_card.dart';
import 'package:nlpa2/widgets/restriction_notice.dart';
import 'package:nlpa2/models/euicc_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../devtools/fake_card.dart';
import 'fake_smdp.dart';

const _code = r'LPA:1$smdp.example$AB-12';

StoreMetadataRequest _metadata([int rules = 0]) => StoreMetadataRequest(
  iccid: HexUtils.hexToBytes('98943000000000000021'),
  serviceProviderName: 'Test Mobile',
  profileName: 'A plan with a name that needs more than one line to show',
  profilePolicyRules: rules == 0 ? null : PprIds(rules),
);

/// A card that only retains authentication until the next ES10 operation.
/// Reconnecting, closing the channel or selecting the applet again clears it.
class _SessionCard extends FakeCard {
  bool authenticated = false;
  int lostChannels = 0;
  int expired = 0;
  int preparations = 0;
  void Function()? onPrepare;
  DownloadErrorCode? rejection;

  _SessionCard() {
    enableDownloads(this);
    answersByTag['BF36'] = 'BF3600';
  }

  @override
  Future<void> connect(Reader reader) {
    authenticated = false;
    return super.connect(reader);
  }

  @override
  Future<Uint8List> sendRawApdu(Uint8List apdu) async {
    final ins = apdu[1];
    if (ins == 0xA4 || ins == 0x70) authenticated = false;
    if (ins == 0xE2 && apdu[3] == 0 && apdu.length >= 7) {
      final tag = (apdu[5] << 8) | apdu[6];
      final active = authenticated;
      authenticated = tag == 0xBF38;
      if (tag == 0xBF21) {
        preparations++;
        onPrepare?.call();
        if (lostChannels > 0) {
          lostChannels--;
          return Uint8List.fromList([0x68, 0x81]);
        }
        final error = !active || expired > 0
            ? DownloadErrorCode.noSession
            : rejection;
        if (expired > 0) expired--;
        answersByTag['BF21'] = HexUtils.bytesToHex(
          (error == null
                  ? const PrepareDownloadResponse(
                      downloadResponseOk: PrepareDownloadResponseOk(),
                    )
                  : PrepareDownloadResponse(
                      downloadResponseError: PrepareDownloadResponseError(
                        downloadErrorCode: error,
                      ),
                    ))
              .encode(),
        );
      }
    }
    return super.sendRawApdu(apdu);
  }
}

void main() {
  late AppLocalizations l10n;
  late TestTarget target;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
    target = TestTarget();
    enableDownloads(target.card);
  });

  Future<void> show(
    WidgetTester tester, {
    String? initialCode,
    String? defaultSmdpAddress,
  }) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: DownloadProfilePage(
          profileManager: target.target.manager,
          adapter: target.card,
          reader: target.target.reader,
          initialCode: initialCode,
          defaultSmdpAddress: defaultSmdpAddress,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Runs [action] against a real local server until [done] shows up.
  Future<void> online(
    WidgetTester tester,
    FakeSmdp server,
    Future<void> Function() action,
    bool Function() done,
  ) async {
    await tester.runAsync(() async {
      final overrides = HttpOverrides.current;
      HttpOverrides.global = null;
      try {
        await action();
        for (var i = 0; i < 100 && !done(); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
          await tester.pump(const Duration(milliseconds: 20));
        }
      } finally {
        HttpOverrides.global = overrides;
      }
    });
    await tester.pump(const Duration(seconds: 1));
    expect(done(), isTrue, reason: '${server.endpoints}');
  }

  Future<FakeSmdp> serve(WidgetTester tester, [int rules = 0]) async {
    final server = (await tester.runAsync(
      () => FakeSmdp.start(_metadata(rules)),
    ))!;
    await AppSettings().setRspProxyConfig(
      RspProxyConfig(mode: RspProxyMode.reverse, reverseUrlPrefix: server.url),
    );
    addTearDown(() async {
      await AppSettings().setRspProxyConfig(
        const RspProxyConfig(mode: RspProxyMode.direct),
      );
      await server.close();
    });
    return server;
  }

  bool shown(String text) => find.text(text).evaluate().isNotEmpty;

  Future<void> tapContinue(WidgetTester tester) =>
      tester.tap(find.text(l10n.continueButton));

  void clipboard(WidgetTester tester, String text) {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async =>
          call.method == 'Clipboard.getData' ? {'text': text} : null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
  }

  testWidgets('opens without complaints and with the server fields folded', (
    tester,
  ) async {
    await show(tester);
    expect(shown(l10n.activationCodeRequired), isFalse);
    expect(shown(l10n.smdpAddressLabel), isFalse);
    expect(shown(l10n.usePresetServer), isFalse);

    await tester.tap(find.text(l10n.enterServerDetails));
    await tester.pumpAndSettle();
    expect(shown(l10n.smdpAddressLabel), isTrue);

    await tapContinue(tester);
    await tester.pumpAndSettle();
    expect(shown(l10n.activationCodeRequired), isTrue);
  });

  testWidgets('pastes a code out of a message and refuses other text', (
    tester,
  ) async {
    await show(tester);
    clipboard(tester, 'nothing here');
    await tester.tap(find.text(l10n.pasteActivationCode));
    await tester.pumpAndSettle();
    expect(shown(l10n.invalidLpaClipboard), isTrue);
    expect(shown(l10n.downloadFailed), isFalse);

    clipboard(tester, 'Hello, your code is $_code.');
    await tester.tap(find.text(l10n.pasteActivationCode));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField).first).controller!.text,
      _code,
    );
  });

  group('authenticated channel', () {
    late _SessionCard card;

    setUp(() async {
      card = _SessionCard();
      target = TestTarget(adapter: card);
      final stats = AppSettings().enableNekokoStats;
      await AppSettings().setEnableNekokoStats(false);
      addTearDown(() => AppSettings().setEnableNekokoStats(stats));
    });

    Future<FakeSmdp> install(
      WidgetTester tester, {
      void Function(FakeSmdp server)? afterPreview,
    }) async {
      final server = await serve(tester);
      await show(tester, initialCode: _code);
      await online(
        tester,
        server,
        () => tapContinue(tester),
        () => shown(l10n.download),
      );
      afterPreview?.call(server);
      await online(
        tester,
        server,
        () => tester.tap(find.text(l10n.download)),
        () => shown(l10n.enableProfileNow) || shown(l10n.tryAgain),
      );
      return server;
    }

    testWidgets('retains the preview until PrepareDownload', (tester) async {
      final server = await install(tester);
      expect(
        shown(l10n.enableProfileNow),
        isTrue,
        reason: '${card.requests.map((s) => s.substring(0, 4))}',
      );
      expect(
        server.endpoints.where((e) => e == 'authenticateClient'),
        hasLength(1),
      );
      expect(card.raw.where((s) => s.substring(2, 4) == 'A4'), isEmpty);
      expect(card.preparations, 1);
      final tags = card.requests.map((s) => s.substring(0, 4)).toList();
      expect(tags.indexOf('BF2B'), greaterThanOrEqualTo(0));
      expect(tags.indexOf('BF2B'), lessThan(tags.indexOf('BF2E')));
      expect(tags.indexOf('BF21'), tags.indexOf('BF38') + 1);
    });

    for (final stale in [false, true]) {
      testWidgets('refreshes a lost preview once (6881: $stale)', (
        tester,
      ) async {
        if (stale) {
          card.lostChannels = 1;
        } else {
          card.expired = 1;
        }
        final server = await install(tester);
        expect(shown(l10n.enableProfileNow), isTrue);
        expect(card.preparations, 2);
        expect(
          server.endpoints.where((e) => e == 'authenticateClient'),
          hasLength(2),
        );
        expect(
          server.endpoints.where((e) => e == 'getBoundProfilePackage'),
          hasLength(1),
        );
        expect(card.requests.where((e) => e.startsWith('BF36')), hasLength(1));
      });
    }

    testWidgets('a changed profile stops before a second PrepareDownload', (
      tester,
    ) async {
      card.expired = 1;
      final server = await install(
        tester,
        afterPreview: (server) {
          // Only the second authenticateClient response has a different ICCID.
          server.metadata.iccid!.last = 0x31;
        },
      );
      expect(shown(l10n.tryAgain), isTrue);
      expect(
        server.endpoints.where((e) => e == 'authenticateClient'),
        hasLength(2),
      );
      expect(server.endpoints, contains('cancelSession'));
      expect(server.endpoints, isNot(contains('getBoundProfilePackage')));
      expect(card.preparations, 1);
    });

    testWidgets('a swapped card cannot inherit the preview', (tester) async {
      card.expired = 1;
      card.onPrepare = () {
        card.answers['BF3E035C015A'] =
            'BF3E125A1089049032000000000000000000000043';
      };
      final server = await install(tester);
      expect(shown(l10n.tryAgain), isTrue);
      expect(card.preparations, 1);
      expect(
        server.endpoints.where((e) => e == 'initiateAuthentication'),
        hasLength(1),
      );
      expect(server.endpoints, isNot(contains('getBoundProfilePackage')));
    });

    for (final error in [
      DownloadErrorCode.noSession,
      DownloadErrorCode.invalidSignature,
    ]) {
      testWidgets('bounds recovery for ${error.name}', (tester) async {
        card.rejection = error;
        final server = await install(tester);
        expect(shown(l10n.tryAgain), isTrue);
        expect(card.preparations, error == DownloadErrorCode.noSession ? 2 : 1);
        expect(server.endpoints, isNot(contains('getBoundProfilePackage')));
      });
    }

    testWidgets('batch keeps the authenticated channel for installation', (
      tester,
    ) async {
      final server = await serve(tester);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: BatchDownloadPage(
            profileManager: target.target.manager,
            adapter: card,
            reader: target.target.reader,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, _code);
      await tester.pumpAndSettle();
      await online(
        tester,
        server,
        () => tester.tap(find.text(l10n.startBatch)),
        () =>
            card.requests.any((r) => r.startsWith('BF36')) ||
            shown(l10n.startBatch) && card.preparations > 0,
      );
      expect(card.requests, contains('BF3603BF2300'));
      expect(card.preparations, 1);
    });

    testWidgets('transfer keeps the authenticated channel for installation', (
      tester,
    ) async {
      final server = await serve(tester);
      final transfer = TransferDownloader(
        manager: target.target.manager,
        adapter: card,
        reader: target.target.reader,
      );
      await online(tester, server, () async {
        await transfer.downloadInstallEnable(
          activationCode: _code,
          acceptRestrictions: (_, _) async => true,
        );
      }, () => card.requests.contains('BF3603BF2300'));
      expect(card.preparations, 1);
    });
  });

  const flagged = _code + r'$$1';
  Finder codeField() => find.byWidgetPredicate(
    (w) =>
        w is TextField && w.decoration?.labelText == l10n.confirmationCodeLabel,
  );

  for (final edit in [false, true]) {
    testWidgets('scan code carries through to installation (edit: $edit)', (
      tester,
    ) async {
      final server = await serve(tester);
      server.requireConfirmationCode = true;
      final stats = AppSettings().enableNekokoStats;
      await AppSettings().setEnableNekokoStats(false);
      addTearDown(() => AppSettings().setEnableNekokoStats(stats));
      target.card.answersByTag['BF21'] = HexUtils.bytesToHex(
        const PrepareDownloadResponse(
          downloadResponseOk: PrepareDownloadResponseOk(),
        ).encode(),
      );
      target.card.answersByTag['BF36'] = 'BF3600';
      await show(tester);
      clipboard(tester, flagged);
      await tester.tap(find.text(l10n.pasteActivationCode));
      await tester.pumpAndSettle();
      await tester.enterText(codeField(), '0042');
      await tester.pump();
      expect(
        tester.widget<TextField>(find.byType(TextField).first).controller!.text,
        flagged,
      );
      await online(
        tester,
        server,
        () => tapContinue(tester),
        () => shown(l10n.download),
      );
      expect(tester.widget<TextField>(codeField()).controller!.text, '0042');
      if (edit) await tester.enterText(codeField(), '0912');
      await online(
        tester,
        server,
        () => tester.tap(find.text(l10n.download)),
        () => shown(l10n.enableProfileNow),
      );
      final command = target.card.requests.singleWhere(
        (v) => v.startsWith('BF21'),
      );
      final request = PrepareDownloadRequest.decode(
        HexUtils.hexToBytes(command),
      );
      expect(
        request.hashCc,
        CryptoUtils.computeHashCc(
          edit ? '0912' : '0042',
          request.smdpSigned2!.transactionId!,
        ),
      );
      expect(target.card.requests, contains('BF3603BF2300'));
    });
  }

  testWidgets(
    'a different QR must not inherit the previous confirmation code',
    (tester) async {
      await show(tester, initialCode: flagged);
      await tester.enterText(codeField(), '0042');
      clipboard(tester, r'LPA:1$smdp.example$CD-34$$1');
      await tester.tap(find.text(l10n.pasteActivationCode));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(codeField()).controller!.text, isEmpty);
    },
  );

  testWidgets('the QR flag alone is not a confirmation code', (tester) async {
    final server = await serve(tester);
    server.requireConfirmationCode = true;
    await show(tester, initialCode: flagged);
    await online(
      tester,
      server,
      () => tapContinue(tester),
      () => shown(l10n.download),
    );
    await tester.tap(find.text(l10n.download));
    await tester.pump();
    expect(shown(l10n.confirmationCodeRequired), isTrue);
    expect(target.card.requests.where((v) => v.startsWith('BF21')), isEmpty);
  });

  testWidgets('notification sends reuse only the scoped connection', (
    tester,
  ) async {
    final server = await serve(tester);
    await tester.runAsync(() async {
      final overrides = HttpOverrides.current;
      HttpOverrides.global = null;
      final connection = NotificationConnection();
      try {
        for (var i = 0; i < 3; i++) {
          await SmdpClient.post(
            smdpAddress: 'smdp.example',
            endpoint: 'handleNotification',
            bodyData: {'pendingNotification': 'example-$i'},
            notificationConnection: connection,
          );
          if (i == 1) connection.close();
        }
        server.notificationStatus = 'Expired';
        await expectLater(
          SmdpClient.post(
            smdpAddress: 'smdp.example',
            endpoint: 'handleNotification',
            bodyData: {'pendingNotification': 'expired'},
            notificationConnection: connection,
          ),
          throwsA(isA<SmdpException>()),
        );
      } finally {
        connection.close();
        HttpOverrides.global = overrides;
      }
    });
    expect(server.clientPorts, hasLength(4));
    expect(server.clientPorts.first, isNotNull);
    expect(server.clientPorts[0], server.clientPorts[1]);
    expect(server.clientPorts[2], isNot(server.clientPorts[1]));
  });

  testWidgets('a code that names another server stops before the card', (
    tester,
  ) async {
    final server = await serve(tester);
    await show(tester, initialCode: '$_code\$1.2.3');
    await online(
      tester,
      server,
      () => tapContinue(tester),
      () => shown(l10n.serverIdentityMismatch),
    );
    expect(server.endpoints, ['initiateAuthentication']);
    expect(target.card.requests.where((r) => r.startsWith('BF38')), isEmpty);
  });

  testWidgets('a profile without limits needs no consent', (tester) async {
    final server = await serve(tester);
    await show(tester, initialCode: '$_code\$$serverOid');
    await online(
      tester,
      server,
      () => tapContinue(tester),
      () => shown(l10n.download),
    );
    expect(shown(l10n.restrictionsTitle), isFalse);
    expect(target.card.requests, isNot(contains('BF4300')));
  });

  testWidgets('limits are explained and must be accepted', (tester) async {
    final server = await serve(tester, PprIds.ppr2);
    await show(tester, initialCode: _code);
    await online(
      tester,
      server,
      () => tapContinue(tester),
      () => shown(l10n.download),
    );
    expect(shown(l10n.restrictionCannotDisable), isFalse);
    expect(shown(l10n.restrictionCannotDelete), isTrue);

    await tester.tap(find.text(l10n.download));
    await tester.pumpAndSettle();
    expect(shown(l10n.restrictionsAcceptFirst), isTrue);
    expect(server.endpoints, isNot(contains('getBoundProfilePackage')));
    expect(target.card.requests.where((r) => r.startsWith('BF21')), isEmpty);

    await tester.tap(find.text(l10n.restrictionsAccept));
    await tester.pump();
    await online(
      tester,
      server,
      () => tester.tap(find.text(l10n.download)),
      () => target.card.requests.any((r) => r.startsWith('BF21')),
    );
  });

  testWidgets('limits the card forbids are left to the installation', (
    tester,
  ) async {
    // The card's EUICCInfo2 forbids PPR1.
    final server = await serve(tester, PprIds.ppr1);
    await show(tester, initialCode: _code);
    await online(
      tester,
      server,
      () => tapContinue(tester),
      () => shown(l10n.download),
    );
    expect(shown(l10n.restrictionCannotDisable), isTrue);
    expect(server.endpoints, isNot(contains('cancelSession')));
  });

  testWidgets("asks the card's own server without a code", (tester) async {
    final server = await serve(tester);
    server.refusal = ('8.2.6', '3.8');
    await show(tester, defaultSmdpAddress: 'smdp.example');
    await online(
      tester,
      server,
      () => tester.tap(find.text(l10n.usePresetServer)),
      () => shown(l10n.errorNothingWaiting),
    );
    // The server's own words stay available.
    await tester.tap(find.text(l10n.technicalDetails));
    await tester.pumpAndSettle();
    expect(find.textContaining('8.2.6'), findsOneWidget);
  });

  testWidgets('the consent dialog continues only once accepted', (
    tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (c) {
            context = c;
            return const Scaffold();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    bool? result;
    confirmRestrictions(
      context,
      const ProfileRestrictions(PprIds.ppr1 | PprIds.ppr2),
      profileName: 'Travel',
    ).then((value) => result = value);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tapContinue(tester);
    await tester.pumpAndSettle();
    expect(result, isNull);
    await tester.tap(find.text(l10n.restrictionsAccept));
    await tester.pump();
    await tapContinue(tester);
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('a screen reader can read and switch a profile', (tester) async {
    final semantics = tester.ensureSemantics();
    bool? switched;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: ProfileCard(
            profile: EuiccProfile(
              iccid: '8949000000000000012',
              name: 'Travel',
              enabled: false,
            ),
            onToggle: (value) => switched = value,
            onMenu: () {},
          ),
        ),
      ),
    );
    final node = find.semantics.byLabel(l10n.profileSwitchLabel('Travel'));
    expect(node, findsOne);
    expect(find.semantics.byLabel(RegExp(r'Travel[\s\S]*89')), findsOne);
    tester.semantics.tap(node);
    expect(switched, isTrue);
    semantics.dispose();
  });
}
