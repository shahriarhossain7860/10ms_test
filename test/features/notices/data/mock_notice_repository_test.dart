import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/network/connectivity_checker.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_debug_controls.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/errors/notice_failure.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeConnectivityChecker implements ConnectivityChecker {
  bool online = true;

  @override
  Future<bool> hasConnection() async => online;
}

void main() {
  late String fixtureJson;

  setUpAll(() {
    fixtureJson = File('assets/mock/notices.json').readAsStringSync();
  });

  Future<
    ({
      NoticeRepositoryImpl repo,
      MockNoticeDebugControls debugControls,
      _FakeConnectivityChecker connectivity,
      SharedPreferences prefs,
    })
  >
  createHarness({
    Map<String, Object> initialPrefs = const {},
    Duration loadDelay = Duration.zero,
    Duration saveDelay = Duration.zero,
  }) async {
    SharedPreferences.setMockInitialValues(initialPrefs);
    final prefs = await SharedPreferences.getInstance();
    final storage = NoticeLocalStorage(prefs);
    final connectivity = _FakeConnectivityChecker();
    final debugControls = MockNoticeDebugControls();
    final adapter = MockNoticeAdapter(
      localStorage: storage,
      connectivityChecker: connectivity,
      debugControls: debugControls,
      assetLoader: () async => fixtureJson,
      loadDelay: loadDelay,
      saveDelay: saveDelay,
    );
    final remote = NoticeRemoteDataSource(adapter: adapter);
    final repo = NoticeRepositoryImpl(
      remoteDataSource: remote,
      localStorage: storage,
    );
    return (
      repo: repo,
      debugControls: debugControls,
      connectivity: connectivity,
      prefs: prefs,
    );
  }

  group('MockNoticeAdapter & NoticeRepositoryImpl', () {
    test(
      'GET /notices loads all 12 bilingual notices and GET ?filter=unread filters unread only',
      () async {
        final h = await createHarness();

        final allNotices = await h.repo.getNotices();
        expect(allNotices, hasLength(12));
        expect(allNotices.every((n) => n.titleEn.isNotEmpty), isTrue);
        expect(allNotices.every((n) => n.titleBn.isNotEmpty), isTrue);

        final unreadNotices = await h.repo.getNotices(unreadOnly: true);
        expect(unreadNotices, isNotEmpty);
        expect(unreadNotices.every((n) => !n.isRead), isTrue);
        expect(
          unreadNotices.length,
          equals(allNotices.where((n) => !n.isRead).length),
        );
      },
    );

    test(
      'POST /notices/{id}/read updates in-memory API state and survives app restart via local storage',
      () async {
        final h = await createHarness();
        final initial = await h.repo.getNotices();
        final firstUnread = initial.firstWhere((n) => !n.isRead);

        await h.repo.markAsRead(firstUnread.id);

        final afterRead = await h.repo.getNotices();
        expect(
          afterRead.firstWhere((n) => n.id == firstUnread.id).isRead,
          isTrue,
        );

        // Simulate a cold app restart by creating a brand-new adapter & repo
        // sharing the same SharedPreferences instance.
        final storageAfterRestart = NoticeLocalStorage(h.prefs);
        final adapterAfterRestart = MockNoticeAdapter(
          localStorage: storageAfterRestart,
          connectivityChecker: _FakeConnectivityChecker(),
          debugControls: MockNoticeDebugControls(),
          assetLoader: () async => fixtureJson,
          loadDelay: Duration.zero,
          saveDelay: Duration.zero,
        );
        final repoAfterRestart = NoticeRepositoryImpl(
          remoteDataSource: NoticeRemoteDataSource(
            adapter: adapterAfterRestart,
          ),
          localStorage: storageAfterRestart,
        );

        final restartedNotices = await repoAfterRestart.getNotices();
        expect(
          restartedNotices.firstWhere((n) => n.id == firstUnread.id).isRead,
          isTrue,
        );
      },
    );

    test(
      'POST /notices/read-all marks every notice read and persists across restart',
      () async {
        final h = await createHarness();
        final initialUnread = (await h.repo.getNotices(
          unreadOnly: true,
        )).length;

        final updatedCount = await h.repo.markAllAsRead();
        expect(updatedCount, equals(initialUnread));

        final unreadAfter = await h.repo.getNotices(unreadOnly: true);
        expect(unreadAfter, isEmpty);

        // Verify persisted flags match every notice being read.
        final persisted = NoticeLocalStorage(h.prefs).loadReadFlags();
        expect(persisted.length, equals(12));
        expect(persisted.values.every((flag) => flag), isTrue);
      },
    );

    test(
      'POST /notices/{id}/unread flips read notice back to unread',
      () async {
        final h = await createHarness();
        final firstRead = (await h.repo.getNotices()).firstWhere(
          (n) => n.isRead,
        );

        await h.repo.markAsUnread(firstRead.id);

        final refreshed = await h.repo.getNotices();
        expect(
          refreshed.firstWhere((n) => n.id == firstRead.id).isRead,
          isFalse,
        );
      },
    );

    test(
      'failNextLoadOnce fails deterministically once then auto-resets',
      () async {
        final h = await createHarness();
        h.debugControls.setFailNextLoadOnce(true);

        await expectLater(
          h.repo.getNotices(),
          throwsA(const NoticeFailure.loadFailed()),
        );
        expect(h.debugControls.config.failNextLoadOnce, isFalse);

        final notices = await h.repo.getNotices();
        expect(notices, hasLength(12));
      },
    );

    test(
      'failNextSaveOnce fails without mutating memory or storage then succeeds on retry',
      () async {
        final h = await createHarness();
        final firstUnread = (await h.repo.getNotices()).firstWhere(
          (n) => !n.isRead,
        );
        h.debugControls.setFailNextSaveOnce(true);

        await expectLater(
          h.repo.markAsRead(firstUnread.id),
          throwsA(const NoticeFailure.saveFailed()),
        );
        expect(h.debugControls.config.failNextSaveOnce, isFalse);

        // Neither in-memory API nor local storage should have changed.
        final stillUnread = (await h.repo.getNotices()).firstWhere(
          (n) => n.id == firstUnread.id,
        );
        expect(stillUnread.isRead, isFalse);
        expect(
          NoticeLocalStorage(h.prefs).loadReadFlags()[firstUnread.id],
          isNull,
        );

        // Retry now succeeds cleanly.
        await h.repo.markAsRead(firstUnread.id);
        final updated = (await h.repo.getNotices()).firstWhere(
          (n) => n.id == firstUnread.id,
        );
        expect(updated.isRead, isTrue);
      },
    );

    test(
      'simulateEmptyOnce returns empty list once then auto-resets',
      () async {
        final h = await createHarness();
        h.debugControls.setSimulateEmptyOnce(true);

        final empty = await h.repo.getNotices();
        expect(empty, isEmpty);
        expect(h.debugControls.config.simulateEmptyOnce, isFalse);

        final full = await h.repo.getNotices();
        expect(full, hasLength(12));
      },
    );

    test(
      'offline connectivity throws NoticeFailure.offline and recovers once online',
      () async {
        final h = await createHarness();
        h.connectivity.online = false;

        await expectLater(
          h.repo.getNotices(),
          throwsA(const NoticeFailure.offline()),
        );

        h.connectivity.online = true;
        final notices = await h.repo.getNotices();
        expect(notices, hasLength(12));
      },
    );
  });
}
