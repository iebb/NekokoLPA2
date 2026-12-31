import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/logic/profile_manager.dart';
import 'package:nlpa2/models/asn1/rsp_definitions.g.dart';
import 'package:nlpa2/pages/profiles_screen.dart';
import 'package:nlpa2/services/database_service.dart';
import 'package:nlpa2/services/notification_service.dart';
import 'package:nlpa2/utils/foreground_card_session.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const eid = '89049032000000000000000000000001';
PendingNotification notification(
  int event, {
  int seq = 7,
  int identity = 1,
  String host = 'smdp.example.test',
}) => PendingNotification.decode(
  PendingNotification(
    otherSignedNotification: OtherSignedNotification(
      tbsOtherNotification: NotificationMetadata(
        seqNumber: seq,
        profileManagementOperation: NotificationEvent(event),
        notificationAddress: host,
        iccid: Uint8List.fromList([identity]),
      ),
      euiccNotificationSignature: Uint8List.fromList([1, 2, 3]),
    ),
  ).encode(),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(sqfliteFfiInit);
  late Database db;
  late DatabaseService store;
  late NotificationService service;
  late _Manager manager;
  late int sends;
  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await db.execute('''CREATE TABLE notifications (
      eid TEXT, iccid TEXT, seqNumber INTEGER, content TEXT, timestamp INTEGER,
      status INTEGER, responseCode INTEGER, responseContent TEXT,
      notificationServer TEXT, notificationType TEXT, deletePending INTEGER DEFAULT 0,
      PRIMARY KEY(eid, seqNumber, iccid))''');
    await DatabaseService.createNotificationDeliveryReceipts(db);
    store = DatabaseService.withDatabase(db);
    sends = 0;
    service = NotificationService.forTesting(
      database: store,
      sender: (n, address) async {
        sends++;
        return SendResult(true, 204, '');
      },
    );
    manager = _Manager(_Adapter());
  });
  tearDown(() async {
    await db.close();
  });

  Future<void> process({
    bool send = true,
    bool dropEnable = false,
    bool remove = false,
    Channel? channel,
    Future<void>? channelClosed,
  }) => service.processPendingNotifications(
    manager,
    channel,
    channelClosed: channelClosed,
    readerName: 'ble:test',
    eid: eid,
    autoSendInstall: send,
    autoRemoveInstall: remove,
    autoSendEnable: send,
    autoRemoveEnable: remove,
    deleteWithoutSendingEnable: dropEnable,
    autoSendDisable: send,
    autoRemoveDisable: remove,
    deleteWithoutSendingDisable: false,
    autoSendDelete: send,
    autoRemoveDelete: remove,
  );

  test(
    'enable and delete are sent without opening the notification page',
    () async {
      manager.card = [
        notification(NotificationEvent.notificationLocalEnable),
        notification(NotificationEvent.notificationLocalDelete, seq: 8),
      ];
      await process();
      expect(sends, 2);
      expect(service.pendingCount.value, 0);
      expect(service.currentNotifications.value, hasLength(2));
      expect(manager.removed, isEmpty);
    },
  );

  test(
    'deleting sent history preserves only a receipt and never sends again',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      await process();
      final record = (await store.getAllNotifications()).single;
      await store.deleteNotification(
        record.eid,
        record.seqNumber,
        record.iccid,
      );
      expect(await store.getAllNotifications(), isEmpty);
      final receipt = (await db.query('notification_delivery_receipts')).single;
      expect(
        receipt.keys,
        unorderedEquals(['eid', 'seqNumber', 'iccid', 'contentHash']),
      );
      expect(receipt.values, isNot(contains(record.content)));
      await process();
      expect(sends, 1);
      expect(await store.getAllNotifications(), isEmpty);
      expect(service.currentNotifications.value, hasLength(1));
      expect(service.pendingCount.value, 0);
    },
  );

  test('a manually sent entry has a persistent delivery receipt', () async {
    final n = notification(NotificationEvent.notificationLocalDelete);
    expect(
      await service.sendNotification(n, 'smdp.example.test', eid: eid),
      isTrue,
    );
    expect(
      await service.sendNotification(n, 'smdp.example.test', eid: eid),
      isTrue,
    );
    expect(sends, 1);
    expect((await store.getAllNotifications()).single.status, 1);
  });

  test(
    'removing a retained notification is card-only and does not send',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      await process();
      sends = 0;
      await service.removeFromCard(
        manager,
        _Channel(manager.adapter),
        7,
        expectedEid: eid,
      );
      expect(sends, 0);
      expect(manager.removed, [7]);
      expect(service.currentNotifications.value, isEmpty);
      expect(service.removedSeq.value, 7);
    },
  );

  test('an unsuccessful card removal is not reported as success', () async {
    manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    manager.removalStatus =
        NotificationSentResponse_deleteNotificationStatus.undefinedError;
    await expectLater(
      service.removeFromCard(manager, _Channel(manager.adapter), 7),
      throwsStateError,
    );
    expect(service.removedSeq.value, isNull);
    expect(manager.card, hasLength(1));
  });

  test('an unconfirmed removal keeps the card entry visible', () async {
    manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    manager.leaveOnCard = true;
    await expectLater(
      service.removeFromCard(manager, _Channel(manager.adapter), 7),
      throwsStateError,
    );
    expect(service.removedSeq.value, isNull);
  });

  test(
    'failed auto-removal retains retry state and the delivery receipt',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      manager.removalStatus =
          NotificationSentResponse_deleteNotificationStatus.undefinedError;
      await process(remove: true);
      expect(sends, 1);
      expect((await store.getAllNotifications()).single.deletePending, 1);
      expect(service.currentNotifications.value, hasLength(1));
      expect(service.removedSeq.value, isNull);
      manager.removalStatus =
          NotificationSentResponse_deleteNotificationStatus.ok;
      await process(remove: true);
      expect(sends, 1);
      expect(service.currentNotifications.value, isEmpty);
    },
  );

  test('a failed send must not delete a notification', () async {
    service = NotificationService.forTesting(
      database: store,
      sender: (n, address) async {
        sends++;
        return SendResult(false, 503, 'Unavailable');
      },
    );
    manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    await process(remove: true);
    expect(sends, 1);
    expect(manager.removed, isEmpty);
    expect(manager.card, hasLength(1));
    expect((await store.getAllNotifications()).single.status, 2);
    expect(await db.query('notification_delivery_receipts'), isEmpty);
    expect(service.pendingCount.value, 1);
  });

  test(
    'a reported removal that leaves the card entry is retried without resending',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      manager.leaveOnCard = true;
      await process(remove: true);
      expect((await store.getAllNotifications()).single.deletePending, 1);
      expect(service.removedSeq.value, isNull);
      manager.leaveOnCard = false;
      await process(remove: true);
      expect(sends, 1);
      expect(service.currentNotifications.value, isEmpty);
      expect((await store.getAllNotifications()).single.deletePending, 0);
    },
  );

  test('a failed read does not poison later queued processing', () async {
    manager.card = [notification(NotificationEvent.notificationLocalEnable)];
    manager.beforeFirstRead = () async => throw StateError('Disconnected');
    await Future.wait([process(send: false), process()]);
    expect(sends, 1);
    expect(service.isProcessing.value, isFalse);
  });

  test(
    'a send request queued behind a badge-only fetch is not discarded',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalEnable)];
      final entered = Completer<void>(), release = Completer<void>();
      manager.beforeFirstRead = () async {
        entered.complete();
        await release.future;
      };
      final badge = process(send: false);
      await entered.future;
      final sending = process();
      release.complete();
      await Future.wait([badge, sending]);
      expect(sends, 1);
      expect(service.isProcessing.value, isFalse);
    },
  );

  test(
    'a borrowed channel is not queued behind a job waiting for its owner',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalEnable)];
      late Future<void> queued;
      await manager.adapter.runExclusive(() async {
        queued = process(send: false);
        await process(channel: _Channel(manager.adapter));
      });
      await queued;
      expect(sends, 1);
      expect(service.isProcessing.value, isFalse);
    },
  );

  test('a changed card cannot inherit a queued notification job', () async {
    manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    manager.eidValue = '89049032000000000000000000000002';
    await process();
    expect(sends, 0);
    await expectLater(
      service.removeFromCard(
        manager,
        _Channel(manager.adapter),
        7,
        expectedEid: eid,
      ),
      throwsStateError,
    );
    expect(manager.removed, isEmpty);
  });

  test(
    'a failed replacement stays pending even with a matching old sequence',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      await process();
      final failed = NotificationService.forTesting(
        database: store,
        sender: (_, _) async => SendResult(false, 500, ''),
      );
      for (final identity in [1, 2]) {
        manager.card = [
          notification(
            NotificationEvent.notificationLocalEnable,
            identity: identity,
          ),
        ];
        expect(await failed.syncAndGetCount(eid, manager.card), 1);
        expect(await failed.statusesFor(eid, manager.card), isEmpty);
        service = failed;
        await process(remove: true);
        expect(await failed.statusesFor(eid, manager.card), {7: 2});
        expect(service.pendingCount.value, 1);
        expect(manager.removed, isEmpty);
      }
    },
  );

  test(
    'old removal flags cannot override current send-only settings',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      manager.retainSeq = 7;
      await process(remove: true);
      manager.retainSeq = null;
      await process();
      expect(manager.removed, isEmpty);
      expect(sends, 1);
    },
  );

  test('a malformed address cannot cause delivery or cleanup', () async {
    manager.card = [
      notification(NotificationEvent.notificationLocalDelete, host: 'bad/path'),
    ];
    await process(remove: true);
    expect(manager.removed, isEmpty);
    expect(sends, 0);
    expect(service.pendingCount.value, 1);
  });

  test(
    'explicit discard only removes its own event type without sending',
    () async {
      manager.card = [
        notification(NotificationEvent.notificationLocalEnable),
        notification(NotificationEvent.notificationLocalDelete, seq: 8),
      ];
      await process(send: false, dropEnable: true, remove: true);
      expect(manager.removed, [7]);
      expect(sends, 0);
      expect(service.pendingCount.value, 1);
    },
  );

  test(
    'queued background jobs cannot block the current reader owner',
    () async {
      late Future<void> queued;
      await manager.adapter.runExclusive(() async {
        queued = process();
        await pumpEventQueue();
        expect(manager.sessions, 0);
        expect(service.isUsingCard.value, isFalse);
      });
      await queued;
      expect(manager.sessions, 1);
    },
  );

  test(
    'a switch interrupts a backlog of card removals after the current command',
    () async {
      manager.card = List.generate(
        24,
        (i) => notification(NotificationEvent.notificationLocalDelete, seq: i),
      );
      manager.afterRemove = () => ProfilesScreen.isSwitchingGlobal = true;
      try {
        await process(remove: true).timeout(const Duration(seconds: 3));
        expect(manager.removed, [0]);
        expect(manager.openSessions, 0);
        expect(service.isUsingCard.value, isFalse);
        expect(manager.card, hasLength(23));
      } finally {
        ProfilesScreen.isSwitchingGlobal = false;
        manager.afterRemove = null;
      }
      await process(remove: true);
      expect(manager.card, isEmpty);
      expect(sends, 24);
    },
  );

  test(
    'foreground work can take over during a two-step background scan',
    () async {
      final entries = List.generate(
        24,
        (i) => notification(NotificationEvent.notificationLocalDelete, seq: i),
      );
      manager.card = entries
          .map(
            (n) => ProfileManager.createSkeleton(
              ProfileManager.extractMetadata(n)!,
            ),
          )
          .toList();
      var reads = 0;
      manager.resolve = (n) {
        if (reads == 0) ForegroundCardSession.begin();
        return entries[reads++];
      };
      try {
        await process();
        expect(reads, 1);
        expect(manager.openSessions, 0);
        expect(service.isUsingCard.value, isFalse);
        expect(sends, 0);
      } finally {
        ForegroundCardSession.end();
      }
    },
  );

  test(
    'an unreachable server costs one attempt and other servers continue',
    () async {
      manager.card = [
        for (int i = 0; i < 30; i++)
          notification(NotificationEvent.notificationLocalDelete, seq: i),
        notification(
          NotificationEvent.notificationLocalDelete,
          seq: 30,
          host: 'healthy.example.test',
        ),
      ];
      service = NotificationService.forTesting(
        database: store,
        sender: (n, host) async {
          sends++;
          return host.startsWith('healthy.')
              ? SendResult(true, 204, '')
              : SendResult(false, 0, 'timeout');
        },
      );
      await process(remove: true);
      expect(sends, 2);
      expect(manager.removed, [30]);
      expect(service.pendingCount.value, 30);
      expect(service.isProcessing.value, isFalse);
      expect(await store.getAllNotifications(), hasLength(31));
    },
  );

  test('pause never traps a borrowed download channel', () async {
    manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    service.togglePause();
    await process(
      channel: _Channel(manager.adapter),
      remove: true,
    ).timeout(const Duration(seconds: 2));
    expect(sends, 0);
    expect(service.isUsingCard.value, isFalse);
    expect(manager.removed, isEmpty);
    service.togglePause();
    await process(remove: true);
    expect(sends, 1);
  });

  test('manual removal rechecks the selected signed entry', () async {
    final old = notification(NotificationEvent.notificationLocalDelete);
    manager.card = [notification(NotificationEvent.notificationLocalEnable)];
    await expectLater(
      service.removeFromCard(
        manager,
        _Channel(manager.adapter),
        7,
        expectedEid: eid,
        expectedNotification: old,
      ),
      throwsStateError,
    );
    expect(manager.removed, isEmpty);
  });

  test(
    'two-step listing resolves reused sequences from the card and isolates failures',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      await process();
      final next = notification(NotificationEvent.notificationLocalEnable);
      manager.card = [
        ProfileManager.createSkeleton(ProfileManager.extractMetadata(next)!),
        ProfileManager.createSkeleton(
          ProfileManager.extractMetadata(
            notification(NotificationEvent.notificationLocalDelete, seq: 8),
          )!,
        ),
        notification(NotificationEvent.notificationLocalDelete, seq: 9),
      ];
      manager.resolve = (entry) {
        if (ProfileManager.extractMetadata(entry)?.seqNumber == 8)
          throw StateError('unreadable');
        return next;
      };
      await process(remove: true);
      expect(sends, 3);
      expect(manager.removed, [7, 9]);
      expect(service.pendingCount.value, 1);
    },
  );

  test('receipt matching is batched for large backlogs', () async {
    manager.card = List.generate(
      301,
      (i) => notification(NotificationEvent.notificationLocalDelete, seq: i),
    );
    await service.sendNotification(
      manager.card.last,
      'smdp.example.test',
      eid: eid,
    );
    expect(await service.syncAndGetCount(eid, manager.card), 300);
    expect(await service.statusesFor(eid, manager.card), {300: 1});
  });

  test('a reused sequence with another payload is not suppressed', () async {
    manager.card = [notification(NotificationEvent.notificationLocalEnable)];
    await process();
    manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    await process();
    expect(sends, 2);
  });

  test(
    'one read, one verification for a backlog, even with a retained entry',
    () async {
      manager.card = List.generate(
        24,
        (i) => notification(NotificationEvent.notificationLocalDelete, seq: i),
      );
      manager.retainSeq = 8;
      await process(remove: true, channel: _Channel(manager.adapter));
      expect(manager.reads, 2);
      expect(sends, 24);
      expect(manager.removed, hasLength(23));
      expect(service.currentNotifications.value, hasLength(1));
      expect(
        (await store.getDeletePendingNotifications(eid)).single.seqNumber,
        8,
      );
      manager.retainSeq = null;
      await process(remove: true);
      expect(manager.card, isEmpty);
      expect(sends, 24);
      expect(await store.getDeletePendingNotifications(eid), isEmpty);
    },
  );

  test(
    'visible queue reports progress early and shares the remaining verification',
    () async {
      manager.card = List.generate(
        12,
        (i) => notification(NotificationEvent.notificationLocalDelete, seq: i),
      );
      final progress = <int>[];
      service.removedSeq.addListener(
        () => progress.add(service.removedSeq.value!),
      );
      await process(remove: true);
      expect(manager.reads, 4);
      expect(progress, List.generate(12, (i) => i));
      expect(manager.card, isEmpty);
    },
  );

  test(
    'pending removal does not follow a reused sequence into a failed send',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalEnable)];
      manager.leaveOnCard = true;
      await process(remove: true);
      expect(await store.getDeletePendingNotifications(eid), hasLength(1));
      manager.leaveOnCard = false;
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
      service = NotificationService.forTesting(
        database: store,
        sender: (_, _) async => SendResult(false, 503, ''),
      );
      await process(remove: true);
      expect(manager.card, hasLength(1));
      expect(manager.removed, isEmpty);
      expect((await store.getAllNotifications()).single.status, 2);
    },
  );

  test('a failed confirmation read keeps every entry retryable', () async {
    manager.card = List.generate(
      3,
      (i) => notification(NotificationEvent.notificationLocalDelete, seq: i),
    );
    manager.failRead = 3;
    await process(remove: true);
    expect(service.removedSeq.value, isNull);
    expect(await store.getDeletePendingNotifications(eid), hasLength(3));
    expect(service.currentNotifications.value, hasLength(3));
    expect(service.isUsingCard.value, isFalse);
  });

  test(
    'send-only borrowed sessions do not re-read an unchanged list',
    () async {
      manager.card = [notification(NotificationEvent.notificationLocalEnable)];
      await process(channel: _Channel(manager.adapter));
      expect(manager.reads, 1);
      expect(await service.statusesFor(eid, manager.card), {7: 1});
      await store.deleteNotification(eid, 7, '10');
      expect(await service.statusesFor(eid, manager.card), {7: 1});
      expect(await service.statusesFor('another', manager.card), isEmpty);
    },
  );

  test('orders per host and limits independent server work', () async {
    manager.card = [
      for (var seq = 0; seq < 14; seq++)
        notification(
          NotificationEvent.notificationLocalEnable,
          seq: seq,
          host: 's${seq % 7}.example.test',
        ),
    ];
    final inFlight = <String>{};
    final seen = <String, List<int>>{};
    var maximum = 0;
    service = NotificationService.forTesting(
      database: store,
      sender: (n, address) async {
        expect(inFlight.add(address), isTrue);
        if (inFlight.length > maximum) maximum = inFlight.length;
        (seen[address] ??= []).add(
          ProfileManager.extractMetadata(n)!.seqNumber!,
        );
        await Future<void>.delayed(const Duration(milliseconds: 2));
        inFlight.remove(address);
        return SendResult(true, 204, '');
      },
    );
    await process();
    expect(maximum, lessThanOrEqualTo(4));
    for (var i = 0; i < 7; i++) {
      expect(seen['s$i.example.test'], [i, i + 7]);
    }
  });

  group('while a server is slow', () {
    late Completer<SendResult> answer;
    late Completer<void> sending;
    setUp(() {
      answer = Completer();
      sending = Completer();
      service = NotificationService.forTesting(
        database: store,
        sender: (n, address) {
          sends++;
          if (!sending.isCompleted) sending.complete();
          return answer.future;
        },
      );
      manager.card = [notification(NotificationEvent.notificationLocalDelete)];
    });
    final delivered = SendResult(true, 204, '');

    Future<NotificationRecord> record() async =>
        (await store.getAllNotifications()).single;

    test(
      'a preview snapshots entries but sends nothing until confirmed',
      () async {
        final closed = Completer<void>();
        final done = Completer<void>();
        service.isProcessing.addListener(() {
          if (!service.isProcessing.value) done.complete();
        });
        final start = await service.readBeforeDownload(
          manager,
          _Channel(manager.adapter),
        );
        expect(start, isNotNull);
        expect(manager.reads, 1);
        expect(sends, 0);
        expect(manager.removed, isEmpty);
        expect(await store.getAllNotifications(), isEmpty);
        expect(service.isUsingCard.value, isFalse);
        expect(service.isProcessing.value, isFalse);

        // No further card commands during authentication, even after delivery.
        await start!(closed.future);
        await sending.future;
        expect(service.isProcessing.value, isTrue);
        answer.complete(delivered);
        while ((await record()).status != 1) {
          await pumpEventQueue();
        }
        expect(manager.reads, 1);
        expect(manager.sessions, 0);
        expect(manager.removed, isEmpty);
        closed.complete();
        await done.future;
        expect(manager.removed, [7]);
        expect(sends, 1);
      },
      timeout: const Timeout(Duration(seconds: 5)),
    );

    test(
      'a failed preflight read leaves no work on the authenticated channel',
      () async {
        manager.failRead = 1;
        expect(
          await service.readBeforeDownload(manager, _Channel(manager.adapter)),
          isNull,
        );
        expect(service.isUsingCard.value, isFalse);
        expect(manager.reads, 1);
        expect(sends, 0);
      },
    );

    test(
      'post-install returns after backup and cannot remove on the open channel',
      () async {
        final closed = Completer<void>();
        final done = Completer<void>();
        service.isProcessing.addListener(() {
          if (!service.isProcessing.value) done.complete();
        });
        await process(
          channel: _Channel(manager.adapter),
          channelClosed: closed.future,
          remove: true,
        ).timeout(const Duration(seconds: 3));
        expect((await record()).status, 0);
        await sending.future;
        expect(service.isUsingCard.value, isFalse);
        expect(service.isProcessing.value, isTrue);
        answer.complete(delivered);
        while ((await record()).status != 1) {
          await pumpEventQueue();
        }
        expect(manager.sessions, 0);
        expect(manager.removed, isEmpty);
        closed.complete();
        await done.future;
        expect(manager.removed, [7]);
        expect(manager.sessions, 1);
        expect(manager.openSessions, 0);
        expect(manager.reads, 3);
      },
    );

    test(
      'post-install cleanup rechecks the EID after the channel closes',
      () async {
        final done = Completer<void>();
        service.isProcessing.addListener(() {
          if (!service.isProcessing.value) done.complete();
        });
        await process(
          channel: _Channel(manager.adapter),
          channelClosed: Future.value(),
          remove: true,
        );
        await sending.future;
        manager.eidValue = 'another';
        answer.complete(delivered);
        await done.future;
        expect(manager.removed, isEmpty);
        expect((await record()).deletePending, 1);
      },
    );

    test('the card is free, and is reserved again to remove', () async {
      final run = process(remove: true);
      await sending.future;
      expect(service.isProcessing.value, isTrue);
      expect(service.isUsingCard.value, isFalse);
      expect(manager.openSessions, 0);
      expect(manager.adapter.isExclusivelyBusy, isFalse);
      expect(await manager.adapter.runExclusiveNow(() async => 'free'), 'free');
      expect(manager.removed, isEmpty);

      answer.complete(delivered);
      await run;
      expect(manager.removed, [7]);
      expect(manager.sessions, 2);
      expect(manager.openSessions, 0);
      expect(service.pendingCount.value, 0);
      expect(service.isProcessing.value, isFalse);
      expect(service.isUsingCard.value, isFalse);
    });

    test('a send-only run does not open the card again', () async {
      final run = process();
      await sending.future;
      answer.complete(delivered);
      await run;
      expect(manager.sessions, 1);
      expect(service.pendingCount.value, 0);
    });

    final interruptions = <String, (void Function(), void Function())>{
      'another card is inserted': (
        () => manager.eidValue = '89049032000000000000000000000002',
        () => manager.eidValue = eid,
      ),
      'another reader is selected': (
        () => manager.adapter.updateConnectedReader(
          Reader(id: 'ble:other', name: 'Other', source: manager.adapter),
        ),
        () => manager.adapter.updateConnectedReader(
          Reader(id: 'ble:test', name: 'Test', source: manager.adapter),
        ),
      ),
      'a download starts': (
        ForegroundCardSession.begin,
        ForegroundCardSession.end,
      ),
      'a profile switch starts': (
        () => ProfilesScreen.isSwitchingGlobal = true,
        () => ProfilesScreen.isSwitchingGlobal = false,
      ),
    };
    interruptions.forEach((what, steps) {
      test('$what: removal waits for the next run', () async {
        final (interrupt, restore) = steps;
        final run = process(remove: true);
        await sending.future;
        interrupt();
        addTearDown(restore);
        answer.complete(delivered);
        await run;
        expect(manager.removed, isEmpty);
        expect((await record()).status, 1);
        expect((await record()).deletePending, 1);
        expect(service.isUsingCard.value, isFalse);

        restore();
        await process(remove: true);
        expect(manager.removed, [7]);
        expect(sends, 1);
        expect((await record()).deletePending, 0);
      });
    });

    test('a card that cannot be opened again keeps the removal', () async {
      final run = process(remove: true);
      await sending.future;
      manager.openError = StateError('Disconnected');
      answer.complete(delivered);
      await run;
      expect((await record()).deletePending, 1);
      expect(service.isProcessing.value, isFalse);
    });

    test('another card shown meanwhile keeps its own count', () async {
      final run = process();
      await sending.future;
      final other = [
        notification(NotificationEvent.notificationLocalEnable, seq: 1),
        notification(NotificationEvent.notificationLocalEnable, seq: 2),
      ];
      await service.syncAndGetCount('other-card', other);
      answer.complete(delivered);
      await run;
      expect(service.currentEid, 'other-card');
      expect(service.pendingCount.value, 2);
      expect(service.currentNotifications.value, hasLength(2));
    });

    test('overlapping runs and a manual send deliver once', () async {
      final first = process(remove: true);
      await sending.future;
      final borrowed = process(channel: _Channel(manager.adapter));
      final queued = process();
      final manual = service.sendNotification(
        manager.card.single,
        'smdp.example.test',
        eid: eid,
      );
      await pumpEventQueue();
      answer.complete(delivered);
      await Future.wait([first, borrowed, queued]);
      expect(await manual, isTrue);
      expect(sends, 1);
      expect(manager.removed, [7]);
      expect((await record()).status, 1);
    });

    test(
      'late success cannot acknowledge or delete another signed entry',
      () async {
        final run = process(remove: true);
        await sending.future;
        manager.card = [
          notification(NotificationEvent.notificationLocalEnable),
        ];
        final replacement = manager.card.single;
        final other = NotificationService.forTesting(
          database: store,
          sender: (_, _) async => SendResult(false, 503, 'retry'),
        );
        final original = service;
        service = other;
        await process(remove: true);
        answer.complete(delivered);
        await run;
        expect(manager.removed, isEmpty);
        expect((await record()).content, base64Encode(replacement.encode()));
        expect((await record()).status, 2);
        expect((await record()).deletePending, 0);
        expect(original.pendingCount.value, 1);
        expect(original.sentSeq.value, isNull);
      },
    );

    test(
      'history shares delivery and retains the real response after a failed retry',
      () async {
        final run = process();
        await sending.future;
        final retry = service.resend(await record());
        answer.complete(SendResult(true, 200, 'response'));
        await run;
        expect((await retry).success, isTrue);
        expect(sends, 1);
        final failed = NotificationService.forTesting(
          database: store,
          sender: (_, _) async => SendResult(false, 500, 'error'),
        );
        expect((await failed.resend(await record())).success, isFalse);
        expect((await record()).status, 1);
        expect((await record()).responseContent, 'response');
      },
    );

    test(
      'a slow preflight does not block the next install or transfer pass',
      () async {
        final closed = Completer<void>(), done = Completer<void>();
        service.isProcessing.addListener(() {
          if (!service.isProcessing.value && !done.isCompleted) done.complete();
        });
        final channel = _Channel(manager.adapter);
        Future<void> pass() => process(
          channel: channel,
          channelClosed: closed.future,
          remove: true,
        ).timeout(const Duration(seconds: 2));
        await pass();
        await sending.future;
        manager.card.add(
          notification(NotificationEvent.notificationLocalEnable, seq: 8),
        );
        await pass();
        expect(sends, 1);
        expect(service.isUsingCard.value, isFalse);
        expect(await store.getAllNotifications(), hasLength(2));
        closed.complete();
        await manager.adapter
            .runExclusive(() async {
              expect(manager.openSessions, 0);
              expect(manager.removed, isEmpty);
            })
            .timeout(const Duration(seconds: 2));
        answer.complete(delivered);
        await done.future.timeout(const Duration(seconds: 3));
        expect(sends, 2);
        expect(manager.removed, unorderedEquals([7, 8]));
        expect(service.isProcessing.value, isFalse);
      },
    );

    test('a pause before removal leaves the card free', () async {
      final run = process(remove: true);
      await sending.future;
      service.togglePause();
      answer.complete(delivered);
      await pumpEventQueue();
      expect(manager.removed, isEmpty);
      expect(service.isUsingCard.value, isFalse);
      expect(manager.adapter.isExclusivelyBusy, isFalse);
      service.togglePause();
      await run;
      expect(manager.removed, [7]);
    });
  });

  test('a pause between removals closes the session until resumed', () async {
    manager.card = [
      notification(NotificationEvent.notificationLocalDelete),
      notification(NotificationEvent.notificationLocalDelete, seq: 8),
    ];
    service.removedSeq.addListener(() {
      if (service.removedSeq.value == 7) service.togglePause();
    });
    final run = process(remove: true);
    while (!service.isPaused.value) {
      await pumpEventQueue();
    }
    await pumpEventQueue();
    expect(manager.removed, [7]);
    expect(manager.openSessions, 0);
    expect(service.isUsingCard.value, isFalse);
    service.togglePause();
    await run;
    expect(manager.removed, [7, 8]);
    expect(manager.openSessions, 0);
  });

  test('migration preserves deduplication of existing sent history', () async {
    final n = notification(NotificationEvent.notificationLocalDelete);
    final record = NotificationRecord(
      eid: eid,
      iccid: '10',
      seqNumber: 7,
      content: base64Encode(n.encode()),
      timestamp: 1,
      status: 1,
    );
    await db.insert('notifications', record.toMap());
    await DatabaseService.createNotificationDeliveryReceipts(db);
    await store.deleteNotification(eid, 7, '10');
    expect(
      await store.isNotificationSent(eid, 7, '10', content: record.content),
      isTrue,
    );
    expect(
      await store.isNotificationSent(
        'other-card',
        7,
        '10',
        content: record.content,
      ),
      isFalse,
    );
    expect(
      await store.isNotificationSent(eid, 7, '20', content: record.content),
      isFalse,
    );
  });
}

class _Manager extends ProfileManager {
  _Manager(super.adapter);
  var card = <PendingNotification>[];
  final removed = <int>[];
  String eidValue = eid;
  bool leaveOnCard = false;
  var removalStatus = NotificationSentResponse_deleteNotificationStatus.ok;
  Future<void> Function()? beforeFirstRead;
  void Function()? afterRemove;
  @override
  Future<String> getEid({Channel? useChannel}) async => eidValue;
  @override
  Future<Channel> openSession({List<String>? aids}) async {
    if (openError case final error?) throw error;
    sessions++;
    openSessions++;
    return _Channel(adapter, onClose: () => openSessions--);
  }

  int sessions = 0, openSessions = 0;
  int reads = 0;
  int? retainSeq, failRead;
  Object? openError;
  @override
  Future<List<PendingNotification>> retrieveNotifications({
    Channel? useChannel,
  }) async {
    if (++reads == failRead) throw StateError('Disconnected');
    final read = beforeFirstRead;
    beforeFirstRead = null;
    await read?.call();
    return card.toList();
  }

  PendingNotification Function(PendingNotification)? resolve;
  @override
  Future<PendingNotification> resolveNotification(
    PendingNotification n, {
    Channel? useChannel,
  }) async => resolve?.call(n) ?? n;
  @override
  Future<NotificationSentResponse_deleteNotificationStatus?> removeNotification(
    int seqNumber, {
    Channel? useChannel,
  }) async {
    if (removalStatus == NotificationSentResponse_deleteNotificationStatus.ok &&
        !leaveOnCard &&
        seqNumber != retainSeq) {
      removed.add(seqNumber);
      afterRemove?.call();
      card.removeWhere(
        (n) => ProfileManager.extractMetadata(n)?.seqNumber == seqNumber,
      );
    }
    return removalStatus;
  }
}

class _Adapter extends BaseAdapter {
  _Adapter() : super(Logger('NotificationTest')) {
    updateConnectedReader(Reader(id: 'ble:test', name: 'Test', source: this));
  }
  @override
  Stream<EuiccPortState> get stateStream => const Stream.empty();
  @override
  bool get requiresRefresh => false;
  @override
  String? get lastAtr => null;
  @override
  Future<List<Reader>> listReaders({bool force = false}) async => [];
  @override
  Future<void> connect(Reader r) async {
    updateConnectedReader(r);
  }

  @override
  Future<void> disconnect() async {}
  @override
  Future<Channel> openChannel({List<String>? aids}) async => _Channel(this);
  @override
  Future<Uint8List> sendRawApdu(Uint8List apdu) => throw UnimplementedError();
}

class _Channel implements Channel {
  _Channel(this.adapter, {this.onClose});
  final void Function()? onClose;
  @override
  final Adapter adapter;
  @override
  String? get aid => null;
  @override
  int get channelNumber => 1;
  @override
  Future<void> close() async => onClose?.call();
  @override
  Future<Uint8List> transmit(
    int cla,
    int ins,
    int p1,
    int p2, [
    Uint8List? data,
    int? le,
  ]) => throw UnimplementedError();
}
