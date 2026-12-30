import 'dart:async';
import 'dart:convert';
import 'notification_processing_queue.dart';
import 'package:flutter/foundation.dart';
import '../models/asn1/rsp_definitions.g.dart';
import '../logic/profile_manager.dart';
import '../adapter/euicc_adapter.dart';
import '../adapter/se_hal_adapter.dart';
import '../utils/foreground_card_session.dart';
import '../utils/hex_utils.dart';
import 'database_service.dart';
import 'package:logging/logging.dart';
import '../services/smdp_client.dart';
import '../pages/profiles_screen.dart';
import '../vowifi/session_owner.dart';

// Helper class for send result
class SendResult {
  final bool success;
  final int statusCode;
  final String body;
  SendResult(this.success, this.statusCode, this.body);
}

/// What to do with each kind of notification.
class _Rules {
  const _Rules({
    required this.sendInstall,
    required this.removeInstall,
    required this.sendEnable,
    required this.removeEnable,
    required this.dropEnable,
    required this.sendDisable,
    required this.removeDisable,
    required this.dropDisable,
    required this.sendDelete,
    required this.removeDelete,
  });

  final bool sendInstall, removeInstall;
  final bool sendEnable, removeEnable, dropEnable;
  final bool sendDisable, removeDisable, dropDisable;
  final bool sendDelete, removeDelete;

  bool get anyEnabled =>
      sendInstall ||
      sendEnable ||
      dropEnable ||
      sendDisable ||
      dropDisable ||
      sendDelete;

  bool get neverRemoves =>
      !removeInstall &&
      !removeEnable &&
      !dropEnable &&
      !removeDisable &&
      !dropDisable &&
      !removeDelete;

  /// `drop` deletes the notification from the card without sending it.
  ({bool send, bool remove, bool drop}) of(NotificationMetadata metadata) {
    final event = metadata.profileManagementOperation?.value ?? 0;
    if ((event & NotificationEvent.notificationInstall) != 0) {
      return (send: sendInstall, remove: removeInstall, drop: false);
    }
    if ((event & NotificationEvent.notificationLocalEnable) != 0) {
      return (send: sendEnable, remove: removeEnable, drop: dropEnable);
    }
    if ((event & NotificationEvent.notificationLocalDisable) != 0) {
      return (send: sendDisable, remove: removeDisable, drop: dropDisable);
    }
    if ((event & NotificationEvent.notificationLocalDelete) != 0) {
      return (send: sendDelete, remove: removeDelete, drop: false);
    }
    return (send: false, remove: false, drop: false);
  }
}

/// The work one card needs, decided while its session was open.
class _Plan {
  _Plan(this.eid, this.readerId);

  final String eid;
  final String? readerId;

  /// Notifications to send, by server address.
  final sends = <String, List<(PendingNotification, String)>>{};

  /// Card entries to remove: sequence number to ICCID.
  final removals = <int, String>{};
  final sent = <int>{};
}

// The live notification page relies on confirmation events between commands
// (including to pause). Unattended cleanup can verify the whole group at once.
class _RemovalProgress extends ValueNotifier<int?> {
  _RemovalProgress() : super(null);

  bool get isObserved => hasListeners;
}

class NotificationService {
  static final Logger _log = Logger('NotificationService');
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal()
    : _database = DatabaseService(),
      _sender = null;

  @visibleForTesting
  NotificationService.forTesting({
    required DatabaseService database,
    Future<SendResult> Function(PendingNotification, String)? sender,
  }) : _database = database,
       _sender = sender;

  final DatabaseService _database;
  final Future<SendResult> Function(PendingNotification, String)? _sender;
  final _queue = NotificationProcessingQueue();
  int _activeRuns = 0;
  int _cardUsers = 0;

  // The card is free while a notification is sent, so another run or a manual
  // send can reach the same notification. Both then share one delivery.
  final _deliveries = <String, Future<SendResult>>{};
  String? currentEid;

  /// True from the start of a run to its end, including sends.
  final ValueNotifier<bool> isProcessing = ValueNotifier<bool>(false);

  /// True only while a run needs the card. Other card work must wait for this;
  /// it need not wait for a server to answer.
  final ValueNotifier<bool> isUsingCard = ValueNotifier<bool>(false);

  final ValueNotifier<bool> isPaused = ValueNotifier<bool>(false);
  bool _pauseRequestedByUser = false;
  bool get pauseRequestedByUser => _pauseRequestedByUser;
  final ValueNotifier<bool> isFetching = ValueNotifier<bool>(false);
  final ValueNotifier<int?> processingSeq = ValueNotifier<int?>(null);
  final _removalProgress = _RemovalProgress();
  ValueNotifier<int?> get removedSeq => _removalProgress;
  final ValueNotifier<int?> sentSeq = ValueNotifier<int?>(null);
  final ValueNotifier<int> pendingCount = ValueNotifier<int>(0);
  final ValueNotifier<List<PendingNotification>> currentNotifications =
      ValueNotifier<List<PendingNotification>>([]);

  Future<bool> sendNotification(
    PendingNotification notification,
    String address, {
    String? eid,
  }) async {
    final metadata = ProfileManager.extractMetadata(notification);
    final seq = metadata?.seqNumber;
    final iccid = metadata?.iccid == null
        ? 'Unknown'
        : HexUtils.swapNibbles(HexUtils.bytesToHex(metadata!.iccid!));
    if (eid == null || seq == null) {
      return (await sendNotificationRaw(notification, address)).success;
    }
    final result = await _deliver(
      notification,
      address,
      eid: eid,
      seq: seq,
      iccid: iccid,
    );
    if (result.success) {
      currentEid = eid;
      sentSeq.value = null;
      sentSeq.value = seq;
    }
    return result.success;
  }

  /// Sends one notification of a known card at most once, however many callers
  /// ask for it at the same time.
  Future<SendResult> _deliver(
    PendingNotification notification,
    String address, {
    required String eid,
    required int seq,
    required String iccid,
    String? encoded,
    NotificationConnection? connection,
  }) {
    final content = encoded ?? base64Encode(notification.encode());
    final key = '${eid.toLowerCase()}|$seq|${iccid.toLowerCase()}|$content';
    final running = _deliveries[key];
    if (running != null) return running;

    Future<SendResult> deliver() async {
      try {
        if (await _database.isNotificationSent(
          eid,
          seq,
          iccid,
          content: content,
        )) {
          return SendResult(true, 0, 'Already sent');
        }
        await _database.saveNotification(
          NotificationRecord(
            eid: eid,
            iccid: iccid,
            seqNumber: seq,
            content: content,
            timestamp: DateTime.now().millisecondsSinceEpoch,
            status: 0,
            notificationServer: address,
            notificationType: _getNotificationType(
              ProfileManager.extractMetadata(notification),
            ),
            deletePending: 0,
          ),
        );
        final result = await _sendEncoded(
          notification,
          address,
          content,
          connection,
        );
        await _database.updateNotificationStatus(
          eid,
          seq,
          iccid,
          result.success ? 1 : 2,
          responseCode: result.statusCode,
          responseContent: result.body,
        );
        if (result.success && currentEid == eid) {
          sentSeq.value = seq;
          if (pendingCount.value > 0) pendingCount.value--;
        }
        return result;
      } finally {
        // Only now does the database answer for this notification.
        _deliveries.remove(key);
      }
    }

    return _deliveries[key] = deliver();
  }

  Future<SendResult> sendNotificationRaw(
    PendingNotification notification,
    String address,
  ) async => _sendEncoded(
    notification,
    address,
    base64Encode(notification.encode()),
    null,
  );

  Future<SendResult> _sendEncoded(
    PendingNotification notification,
    String address,
    String content,
    NotificationConnection? connection,
  ) async {
    if (address.isEmpty) return SendResult(false, 0, "Empty address");
    if (_sender != null) return _sender(notification, address);

    try {
      final data = await SmdpClient.post(
        smdpAddress: address,
        endpoint: 'handleNotification',
        bodyData: {'pendingNotification': content},
        notificationConnection: connection,
      );
      // HTTP errors and explicit SM-DP+ execution failures are not delivered.
      return SendResult(true, 200, jsonEncode(data));
    } catch (e) {
      return SendResult(false, 0, e.toString());
    }
  }

  /// Sends and removes the card's notifications as the caller's settings ask.
  ///
  /// With a [channel], everything runs on it, inside the caller's reservation.
  /// Without one, the card is reserved only to read it and to remove entries;
  /// it is free while servers are contacted.
  ///
  /// A download may supply [channelClosed]. In that case only reading and
  /// backing up the entries are awaited here. Delivery can overlap the rest of
  /// installation. Cleanup waits for the download to release its channel and
  /// checks the reader and EID again in a new session.
  Future<void> processPendingNotifications(
    ProfileManager manager,
    Channel? channel, {
    Future<void>? channelClosed,
    bool reportReadErrors = false,
    String? readerName,
    String? eid,
    required bool autoSendInstall,
    required bool autoRemoveInstall,
    required bool autoSendEnable,
    required bool autoRemoveEnable,
    required bool deleteWithoutSendingEnable,
    required bool autoSendDisable,
    required bool autoRemoveDisable,
    required bool deleteWithoutSendingDisable,
    required bool autoSendDelete,
    required bool autoRemoveDelete,
  }) async {
    final rules = _Rules(
      sendInstall: autoSendInstall,
      removeInstall: autoRemoveInstall,
      sendEnable: autoSendEnable,
      removeEnable: autoRemoveEnable,
      dropEnable: deleteWithoutSendingEnable,
      sendDisable: autoSendDisable,
      removeDisable: autoRemoveDisable,
      dropDisable: deleteWithoutSendingDisable,
      sendDelete: autoSendDelete,
      removeDelete: autoRemoveDelete,
    );
    _activeRuns++;
    isProcessing.value = true;
    try {
      if (channel == null) {
        await _processWithOwnSessions(manager, rules, readerName, eid);
      } else if (channelClosed != null) {
        final plan = await _usingCard(
          () => _prepare(manager, channel, rules, eid),
        );
        if (plan != null) {
          unawaited(_finishInBackground(manager, plan, rules, channelClosed));
        }
      } else {
        await _usingCard(() => _processOn(manager, channel, rules, eid));
      }
    } catch (e) {
      if (reportReadErrors) rethrow;
      final errStr = e.toString().toLowerCase();
      final isConnectivity =
          errStr.contains('secure element') ||
          errStr.contains('not_connected') ||
          errStr.contains('connection_failed') ||
          errStr.contains('channel_failed') ||
          errStr.contains('proactiverefreshexception') ||
          (ProfilesScreen.isSwitchingGlobal &&
              errStr.contains('no supported euicc'));

      if (ProfilesScreen.isSwitchingGlobal && isConnectivity) {
        _log.info(
          "Connectivity error while processing notifications (switching profile): $e",
        );
        return;
      }
      _log.severe("Error processing notifications: $e");
    } finally {
      _activeRuns--;
      isProcessing.value = _activeRuns != 0;
    }
  }

  Future<T> _usingCard<T>(Future<T> Function() action) async {
    _cardUsers++;
    isUsingCard.value = true;
    try {
      return await action();
    } finally {
      _cardUsers--;
      isUsingCard.value = _cardUsers != 0;
    }
  }

  /// Runs [action] in a card session of its own. Returns false, without having
  /// run it, when the card is not [readerId]'s or something else needs it.
  Future<bool> _inOwnSession(
    ProfileManager manager,
    String? readerId,
    Future<void> Function(Channel channel) action,
  ) async {
    if (_cardTakenElsewhere) return false;
    var ran = false;
    (Object, StackTrace)? failure;
    await _usingCard(
      () => _queue.run(() async {
        // The queue runs jobs in the root zone, and an error cannot leave it
        // for a caller in another error zone. Carry it out as a value.
        try {
          await manager.adapter.runExclusive(() async {
            if (_cardTakenElsewhere ||
                (readerId != null &&
                    manager.adapter.connectedReader?.id != readerId)) {
              return;
            }
            final channel = await manager.openSession();
            try {
              ran = true;
              await action(channel);
            } finally {
              await channel.close();
            }
          });
        } catch (error, stack) {
          failure = (error, stack);
        }
      }),
    );
    if (failure case (final error, final stack)) {
      Error.throwWithStackTrace(error, stack);
    }
    return ran;
  }

  /// A download keeps its channel open between commands, and Wi-Fi calling
  /// keeps the reader until the user stops it. Do not wait for either.
  bool get _cardTakenElsewhere =>
      ForegroundCardSession.isOpen ||
      VoWifiSessionOwner.instance.activeService != null;

  Future<void> _processWithOwnSessions(
    ProfileManager manager,
    _Rules rules,
    String? readerName,
    String? eid,
  ) async {
    _Plan? prepared;
    await _inOwnSession(manager, readerName, (channel) async {
      final plan = await _prepare(manager, channel, rules, eid);
      // Nothing to wait for: finish while the session is open.
      if (plan != null && plan.sends.isEmpty && plan.removals.isNotEmpty) {
        await _removeEntries(manager, channel, plan);
      }
      prepared = plan;
    });
    final plan = prepared;
    if (plan == null) return;

    await _finishWithOwnSessions(manager, plan, rules);
  }

  Future<void> _finishInBackground(
    ProfileManager manager,
    _Plan plan,
    _Rules rules,
    Future<void> channelClosed,
  ) async {
    _activeRuns++;
    try {
      await _finishWithOwnSessions(
        manager,
        plan,
        rules,
        channelClosed: channelClosed,
      );
    } catch (e) {
      _log.warning('Background notification processing failed: $e');
    } finally {
      _activeRuns--;
      isProcessing.value = _activeRuns != 0;
    }
  }

  Future<void> _finishWithOwnSessions(
    ProfileManager manager,
    _Plan plan,
    _Rules rules, {
    Future<void>? channelClosed,
  }) async {
    await _sendAll(plan, rules);
    if (channelClosed != null && plan.removals.isNotEmpty) await channelClosed;

    try {
      while (plan.removals.isNotEmpty) {
        await _waitWhilePaused();
        // The user may have started a switch, or moved to another card, since.
        if (ProfilesScreen.isSwitchingGlobal) break;
        var sameCard = false;
        final ran = await _inOwnSession(manager, plan.readerId, (
          channel,
        ) async {
          if (ProfilesScreen.isSwitchingGlobal) return;
          final current = await manager.getEid(useChannel: channel);
          if (current.toLowerCase() != plan.eid.toLowerCase()) return;
          sameCard = true;
          await _removeEntries(manager, channel, plan);
        });
        if (!ran || !sameCard) break;
      }
    } finally {
      await _deferRemovals(plan);
    }
    if (plan.sends.isNotEmpty) await _recount(plan.eid);
  }

  Future<void> _processOn(
    ProfileManager manager,
    Channel channel,
    _Rules rules,
    String? eid,
  ) async {
    final plan = await _prepare(manager, channel, rules, eid);
    if (plan == null) return;
    await _sendAll(plan, rules);
    while (plan.removals.isNotEmpty) {
      await _waitWhilePaused();
      await _removeEntries(manager, channel, plan);
    }
    if (plan.sends.isNotEmpty) await _recount(plan.eid);
  }

  /// Reads the card and decides what to do with it. Null when there is nothing
  /// to do or the card is not [expectedEid].
  Future<_Plan?> _prepare(
    ProfileManager manager,
    Channel channel,
    _Rules rules,
    String? expectedEid,
  ) async {
    final String eid;
    final List<PendingNotification> notifications;
    try {
      isFetching.value = true;
      eid = await manager.getEid(useChannel: channel);
      if (expectedEid != null &&
          expectedEid != 'Unknown' &&
          eid.toLowerCase() != expectedEid.toLowerCase()) {
        _log.info('Skipping notification request for a card that has changed');
        return null;
      }
      notifications = await manager.retrieveNotifications(useChannel: channel);
    } finally {
      isFetching.value = false;
    }

    // Perform sync and update pending count (Current Card only)
    await syncAndGetCount(eid, notifications);
    if (notifications.isEmpty || !rules.anyEnabled) return null;

    final plan = _Plan(eid, manager.adapter.connectedReader?.id);
    // HAL automatic send-only flows must not remove historical pending deletes.
    final halSendOnly =
        (channel is HalDownloadChannel ||
            manager.adapter.connectedReader?.source is SeHalAdapter) &&
        rules.neverRemoves;
    for (final n in notifications) {
      await _planNotification(
        manager,
        channel,
        rules,
        plan,
        n,
        retryRemovals: !halSendOnly,
      );
    }
    return plan;
  }

  Future<void> _planNotification(
    ProfileManager manager,
    Channel channel,
    _Rules rules,
    _Plan plan,
    PendingNotification n, {
    required bool retryRemovals,
  }) async {
    final eid = plan.eid;
    var metadata = ProfileManager.extractMetadata(n);
    if (metadata == null) return;
    var iccid = _iccidOf(metadata) ?? "Unknown";
    var seq = metadata.seqNumber ?? -1;

    // Ensure resolution and backup
    final existing = await _database.getNotification(eid, seq, iccid);
    if (existing == null) {
      if (n.asn1 == null) {
        // Skeleton from card -> Resolve
        _log.info("Fetching full signed notification for backup: seq=$seq");
        n = await manager.resolveNotification(n, useChannel: channel);
      }
    } else if (n.asn1 == null) {
      // Skeleton from card but we HAVE backup in DB -> Resolve from DB
      _log.info("Restoring notification from local backup: seq=$seq");
      n = PendingNotification.decode(base64Decode(existing.content));
    }
    metadata = ProfileManager.extractMetadata(n) ?? metadata;
    iccid = _iccidOf(metadata) ?? iccid;
    seq = metadata.seqNumber ?? seq;

    final content = base64Encode(n.encode());
    final sent = await _database.isNotificationSent(
      eid,
      seq,
      iccid,
      content: content,
    );
    if (sent) plan.sent.add(seq);
    // Reuse this row instead of loading every pending delete for the EID.
    // A reused sequence must never inherit an older payload's pending removal.
    if (retryRemovals &&
        existing?.deletePending == 1 &&
        existing!.content == content &&
        (sent || existing.status == 3)) {
      plan.removals[seq] = iccid;
    }
    // Backup only an unsent payload. Deleting history must stay deleted.
    if (!sent && (existing == null || existing.content != content)) {
      _log.info("Backing up notification: seq=$seq iccid=$iccid");
      await _database.saveNotification(
        NotificationRecord(
          eid: eid,
          iccid: iccid,
          seqNumber: seq,
          content: content,
          timestamp: DateTime.now().millisecondsSinceEpoch,
          status: 0,
          notificationServer: metadata.notificationAddress,
          notificationType: _getNotificationType(metadata),
          deletePending: 0,
        ),
      );
    }

    final rule = rules.of(metadata);
    if (rule.drop && seq != -1) {
      _log.info("Deleting notification without sending: seq=$seq iccid=$iccid");
      await _database.updateNotificationStatus(
        eid,
        seq,
        iccid,
        3, // status 3
      );
      plan.removals[seq] = iccid;
      return;
    }

    final address = metadata.notificationAddress;
    if (rule.send && address != null && !sent) {
      plan.sends.putIfAbsent(address, () => []).add((n, content));
    } else if (rule.remove && seq != -1) {
      // We should only remove if it doesn't need sending (or it's already sent)
      plan.removals[seq] = iccid;
    }
  }

  /// Preserve each server's order and reuse its connection. Bound the number
  /// of simultaneous TLS handshakes when a card has a large mixed backlog.
  Future<void> _sendAll(_Plan plan, _Rules rules) async {
    final servers = plan.sends.entries.iterator;
    Future<void> worker() async {
      while (servers.moveNext()) {
        final entry = servers.current;
        final connection = NotificationConnection();
        try {
          for (final (n, content) in entry.value) {
            await _waitWhilePaused();
            final metadata = ProfileManager.extractMetadata(n);
            if (metadata == null) continue;
            final iccid = _iccidOf(metadata) ?? "Unknown";
            final seq = metadata.seqNumber ?? -1;
            try {
              final result = await _deliver(
                n,
                entry.key,
                eid: plan.eid,
                seq: seq,
                iccid: iccid,
                encoded: content,
                connection: connection,
              );
              if (result.success) {
                plan.sent.add(seq);
                if (rules.of(metadata).remove && seq != -1) {
                  plan.removals[seq] = iccid;
                }
              }
            } catch (e) {
              _log.warning("Error sending notification $seq: $e");
            }
          }
        } finally {
          connection.close();
        }
      }
    }

    await Future.wait(
      List.generate(plan.sends.length.clamp(0, 4), (_) => worker()),
    );
  }

  /// Card writes stay sequential. Verify the accepted writes against a single
  /// snapshot before publishing removals. A missing readback proves nothing.
  Future<void> _removeEntries(
    ProfileManager manager,
    Channel channel,
    _Plan plan,
  ) async {
    List<PendingNotification>? remaining;
    // Give the visible queue an early, verified progress event. Subsequent
    // commands still check pause individually but share their readback.
    var reportFirst = _removalProgress.isObserved;
    while (plan.removals.isNotEmpty && !isPaused.value) {
      final attempted = <int, String>{};
      final accepted = <int>{};
      while (plan.removals.isNotEmpty && !isPaused.value) {
        final MapEntry(key: seq, value: iccid) = plan.removals.entries.first;
        processingSeq.value = seq;
        try {
          await _requestRemoval(manager, channel, seq);
          accepted.add(seq);
        } catch (e) {
          _log.warning("Failed to remove notification $seq: $e");
        } finally {
          attempted[seq] = iccid;
          plan.removals.remove(seq);
        }
        if (reportFirst) {
          reportFirst = false;
          break;
        }
      }

      remaining = null;
      try {
        remaining = await manager.retrieveNotifications(useChannel: channel);
      } catch (e) {
        _log.warning("Could not verify notification removals: $e");
      } finally {
        processingSeq.value = null;
      }
      final retained = remaining
          ?.map((n) => ProfileManager.extractMetadata(n)?.seqNumber)
          .toSet();
      for (final MapEntry(key: seq, value: iccid) in attempted.entries) {
        final verified =
            accepted.contains(seq) &&
            retained != null &&
            !retained.contains(seq);
        await _database.setDeletePending(plan.eid, seq, iccid, !verified);
        if (verified && currentEid == plan.eid) {
          if (!plan.sent.contains(seq) && pendingCount.value > 0) {
            pendingCount.value--;
          }
          removedSeq.value = seq;
        }
      }
    }
    if (remaining != null) await syncAndGetCount(plan.eid, remaining);
  }

  Future<void> _deferRemovals(_Plan plan) async {
    if (plan.removals.isEmpty) return;
    _log.info(
      'The card is not available; ${plan.removals.length} removals are left '
      'for the next run',
    );
    for (final MapEntry(key: seq, value: iccid) in plan.removals.entries) {
      await _database.setDeletePending(plan.eid, seq, iccid, true);
    }
  }

  /// Corrects the pending count after sends without reading the card. The user
  /// may be looking at another card by now, which keeps its own count.
  Future<void> _recount(String eid) async {
    final sent = await _database.getSentNotificationSequences(eid);
    final onCard = currentNotifications.value;
    if (currentEid != eid || onCard.isEmpty) return;
    pendingCount.value = onCard
        .where(
          (n) => !sent.contains(ProfileManager.extractMetadata(n)?.seqNumber),
        )
        .length;
  }

  static String? _iccidOf(NotificationMetadata metadata) =>
      metadata.iccid == null
      ? null
      : HexUtils.swapNibbles(HexUtils.bytesToHex(metadata.iccid!));

  void togglePause() {
    isPaused.value = !isPaused.value;
    _pauseRequestedByUser = isPaused.value;
  }

  Future<void> _waitWhilePaused() async {
    while (isPaused.value) {
      final resumed = Completer<void>();
      void onChange() {
        if (!isPaused.value && !resumed.isCompleted) resumed.complete();
      }

      isPaused.addListener(onChange);
      try {
        await resumed.future;
      } finally {
        isPaused.removeListener(onChange);
      }
    }
  }

  Future<void> _requestRemoval(
    ProfileManager manager,
    Channel channel,
    int seqNumber,
  ) async {
    final status = await manager.removeNotification(
      seqNumber,
      useChannel: channel,
    );
    if (status != NotificationSentResponse_deleteNotificationStatus.ok &&
        status !=
            NotificationSentResponse_deleteNotificationStatus.nothingToDelete) {
      throw StateError('Notification removal failed (${status?.value})');
    }
  }

  Future<int> syncAndGetCount(
    String eid,
    List<PendingNotification> notificationsOnCard,
  ) async {
    final seqNumbersOnCard = notificationsOnCard
        .map((n) => ProfileManager.extractMetadata(n)?.seqNumber)
        .whereType<int>()
        .toList();

    final db = await _database.database;
    if (seqNumbersOnCard.isEmpty) {
      // None on card, delete all unsent/failed ones for this EID
      await db.delete(
        'notifications',
        where: 'eid = ? AND status IN (0, 2)',
        whereArgs: [eid],
      );
    } else {
      // Delete unsent/failed ones for this EID that are NOT in the card list
      await db.delete(
        'notifications',
        where:
            'eid = ? AND status IN (0, 2) AND seqNumber NOT IN (${seqNumbersOnCard.join(",")})',
        whereArgs: [eid],
      );
    }

    final sent = await _database.getSentNotificationSequences(eid);
    final unsentOnCard = notificationsOnCard
        .where(
          (n) => !sent.contains(ProfileManager.extractMetadata(n)?.seqNumber),
        )
        .length;
    currentEid = eid;
    pendingCount.value = unsentOnCard;
    currentNotifications.value = List.unmodifiable(notificationsOnCard);
    return unsentOnCard;
  }

  /// Removing a retained card entry is independent of sending it to SM-DP+.
  Future<void> removeFromCard(
    ProfileManager manager,
    Channel channel,
    int seq, {
    String? expectedEid,
  }) async {
    final eid = await manager.getEid(useChannel: channel);
    if (expectedEid != null && eid.toLowerCase() != expectedEid.toLowerCase()) {
      throw StateError(
        'The selected eUICC changed before notification removal',
      );
    }
    await _requestRemoval(manager, channel, seq);
    final remaining = await manager.retrieveNotifications(useChannel: channel);
    if (remaining.any(
      (n) => ProfileManager.extractMetadata(n)?.seqNumber == seq,
    )) {
      throw StateError('Notification removal was not confirmed by the card');
    }
    await syncAndGetCount(eid, remaining);
    removedSeq.value = seq;
  }

  String? _getNotificationType(NotificationMetadata? metadata) {
    if (metadata == null) return null;

    final op = metadata.profileManagementOperation;
    int dataByte = op?.value ?? 0;

    if ((dataByte & NotificationEvent.notificationInstall) != 0) {
      return 'install';
    }
    if ((dataByte & NotificationEvent.notificationLocalEnable) != 0) {
      return 'enable';
    }
    if ((dataByte & NotificationEvent.notificationLocalDisable) != 0) {
      return 'disable';
    }
    if ((dataByte & NotificationEvent.notificationLocalDelete) != 0) {
      return 'delete';
    }
    if ((dataByte & NotificationEvent.notificationRpmEnable) != 0) {
      return 'rpm enable';
    }
    if ((dataByte & NotificationEvent.notificationRpmDisable) != 0) {
      return 'rpm disable';
    }
    if ((dataByte & NotificationEvent.notificationRpmDelete) != 0) {
      return 'rpm delete';
    }
    if ((dataByte & NotificationEvent.loadRpmPackageResult) != 0) {
      return 'load rpm';
    }

    return null;
  }
}
