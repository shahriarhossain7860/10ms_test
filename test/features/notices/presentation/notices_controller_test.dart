import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/errors/notice_failure.dart';
import 'package:notice_101/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_state.dart';

class _StubNoticeRepository implements NoticeRepository {
  _StubNoticeRepository(this._notices);

  List<Notice> _notices;
  int markAsReadCalls = 0;
  int markAllCalls = 0;
  int unreadEndpointCalls = 0;
  Completer<void>? pendingMarkRead;
  Completer<int>? pendingMarkAll;
  NoticeFailure? nextLoadFailure;
  NoticeFailure? nextSaveFailure;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    if (unreadOnly) unreadEndpointCalls++;
    final fail = nextLoadFailure;
    if (fail != null) {
      nextLoadFailure = null;
      throw fail;
    }
    return unreadOnly
        ? _notices.where((n) => !n.isRead).toList()
        : List<Notice>.from(_notices);
  }

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    final pending = pendingMarkRead;
    if (pending != null) {
      await pending.future;
    }
    final fail = nextSaveFailure;
    if (fail != null) {
      nextSaveFailure = null;
      throw fail;
    }
    _notices = [
      for (final n in _notices) n.id == id ? n.copyWith(isRead: true) : n,
    ];
  }

  @override
  Future<void> markAsUnread(String id) async {
    final fail = nextSaveFailure;
    if (fail != null) {
      nextSaveFailure = null;
      throw fail;
    }
    _notices = [
      for (final n in _notices) n.id == id ? n.copyWith(isRead: false) : n,
    ];
  }

  @override
  Future<int> markAllAsRead() async {
    markAllCalls++;
    final pending = pendingMarkAll;
    if (pending != null) {
      return pending.future;
    }
    final fail = nextSaveFailure;
    if (fail != null) {
      nextSaveFailure = null;
      throw fail;
    }
    final count = _notices.where((n) => !n.isRead).length;
    _notices = [for (final n in _notices) n.copyWith(isRead: true)];
    return count;
  }

  @override
  Future<void> resetLocalReadState() async {}
}

List<Notice> _sampleNotices() => const [
  Notice(
    id: 'n_1',
    category: NoticeCategory.exams,
    titleEn: 'Exam routine published',
    titleBn: 'পরীক্ষার রুটিন প্রকাশিত হয়েছে',
    bodyEn: 'Check your subject schedule.',
    bodyBn: 'আপনার বিষয়ের সময়সূচি দেখে নিন।',
    publishedAt: '08:30:00',
    isRead: false,
  ),
  Notice(
    id: 'n_2',
    category: NoticeCategory.classes,
    titleEn: 'New live class added',
    titleBn: 'নতুন লাইভ ক্লাস যোগ হয়েছে',
    bodyEn: 'Physics class tonight at 8 PM.',
    bodyBn: 'আজ রাত ৮টায় পদার্থবিজ্ঞান ক্লাস।',
    publishedAt: '10:15:00',
    isRead: false,
  ),
  Notice(
    id: 'n_3',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Classes off on Monday.',
    bodyBn: 'সোমবার ক্লাস বন্ধ।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
];

Future<void> _pumpMicrotasks() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}

void main() {
  group('NoticesController', () {
    test(
      'optimistically expands and marks unread notice read with double-tap protection',
      () async {
        final repo = _StubNoticeRepository(_sampleNotices());
        final container = ProviderContainer(
          overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        // Keep provider alive & trigger initial load.
        final sub = container.listen(noticesControllerProvider, (_, _) {});
        addTearDown(sub.close);
        await _pumpMicrotasks();

        expect(
          container.read(noticesControllerProvider).unreadCount,
          equals(2),
        );

        // Hold markAsRead in flight to test optimistic UI + double-tap guard.
        repo.pendingMarkRead = Completer<void>();
        final controller = container.read(noticesControllerProvider.notifier);

        final firstTap = controller.onNoticeTap('n_1');
        // Second rapid tap while still in flight must be ignored.
        final secondTap = controller.onNoticeTap('n_1');

        final midState = container.read(noticesControllerProvider);
        expect(midState.unreadCount, equals(1));
        expect(midState.expandedIds, contains('n_1'));
        expect(midState.inFlightIds, contains('n_1'));
        expect(repo.markAsReadCalls, equals(1));

        repo.pendingMarkRead!.complete();
        await Future.wait([firstTap, secondTap]);

        final settled = container.read(noticesControllerProvider);
        expect(settled.inFlightIds, isEmpty);
        expect(settled.notices.first.isRead, isTrue);
      },
    );

    test(
      'rolls back unread status, collapses notice, and emits retry feedback when save fails',
      () async {
        final repo = _StubNoticeRepository(_sampleNotices());
        final container = ProviderContainer(
          overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        final sub = container.listen(noticesControllerProvider, (_, _) {});
        addTearDown(sub.close);
        await _pumpMicrotasks();

        repo.nextSaveFailure = const NoticeFailure.saveFailed();
        final controller = container.read(noticesControllerProvider.notifier);

        await controller.onNoticeTap('n_1');

        final rolledBack = container.read(noticesControllerProvider);
        expect(rolledBack.unreadCount, equals(2));
        expect(rolledBack.notices.first.isRead, isFalse);
        expect(rolledBack.expandedIds, isNot(contains('n_1')));
        expect(rolledBack.feedback, isA<MarkReadFailedFeedback>());

        // Retrying succeeds.
        await controller.retryMarkAsRead('n_1');
        final retried = container.read(noticesControllerProvider);
        expect(retried.unreadCount, equals(1));
        expect(retried.notices.first.isRead, isTrue);
        expect(retried.expandedIds, contains('n_1'));
      },
    );

    test(
      'markAllAsRead protects double taps and rolls back only previously unread notices on failure',
      () async {
        final repo = _StubNoticeRepository(_sampleNotices());
        final container = ProviderContainer(
          overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        final sub = container.listen(noticesControllerProvider, (_, _) {});
        addTearDown(sub.close);
        await _pumpMicrotasks();

        repo.pendingMarkAll = Completer<int>();
        final controller = container.read(noticesControllerProvider.notifier);

        final first = controller.markAllAsRead();
        final second = controller.markAllAsRead();

        // Immediately optimistic 0 unread, only 1 API call.
        expect(
          container.read(noticesControllerProvider).unreadCount,
          equals(0),
        );
        expect(repo.markAllCalls, equals(1));

        // Fail the in-flight mark-all request.
        repo.pendingMarkAll!.completeError(const NoticeFailure.saveFailed());
        await Future.wait([first, second]);

        final rolledBack = container.read(noticesControllerProvider);
        expect(rolledBack.unreadCount, equals(2));
        expect(rolledBack.notices[0].isRead, isFalse);
        expect(rolledBack.notices[1].isRead, isFalse);
        expect(rolledBack.notices[2].isRead, isTrue); // remained read
        expect(rolledBack.feedback, isA<MarkAllReadFailedFeedback>());
      },
    );

    test(
      'swipe toggle marks read/unread with undo and unread filter refresh hits unread endpoint',
      () async {
        final repo = _StubNoticeRepository(_sampleNotices());
        final container = ProviderContainer(
          overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        final sub = container.listen(noticesControllerProvider, (_, _) {});
        addTearDown(sub.close);
        await _pumpMicrotasks();

        final controller = container.read(noticesControllerProvider.notifier);

        await controller.swipeToggleRead('n_1');
        expect(
          container.read(noticesControllerProvider).unreadCount,
          equals(1),
        );
        expect(
          container.read(noticesControllerProvider).feedback,
          isA<SwipeMarkedReadFeedback>(),
        );

        await controller.undoSwipeReadToggle('n_1', restoreReadState: false);
        expect(
          container.read(noticesControllerProvider).unreadCount,
          equals(2),
        );

        // Switch to Unread filter and refresh -> calls GET /notices?filter=unread.
        controller.selectUnreadFilter();
        expect(
          container.read(noticesControllerProvider).statusFilter,
          equals(NoticeStatusFilter.unread),
        );
        await controller.refresh();
        expect(repo.unreadEndpointCalls, equals(1));

        // Filter by category exams.
        controller.selectAllFilter();
        controller.toggleCategory(NoticeCategory.exams);
        expect(
          container
              .read(noticesControllerProvider)
              .visibleNotices
              .map((e) => e.id),
          equals(['n_1']),
        );
      },
    );
  });
}
