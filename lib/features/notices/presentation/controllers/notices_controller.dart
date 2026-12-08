import 'dart:async';

import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/errors/notice_failure.dart';
import 'package:notice_101/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

/// Coordinates notice loading, filtering, optimistic mark-as-read / mark-all /
/// swipe updates, rollback on failure, and double-tap protection.
@riverpod
class NoticesController extends _$NoticesController {
  int _feedbackCounter = 0;
  bool _isLoadInFlight = false;

  @override
  NoticesState build() {
    unawaited(Future<void>.microtask(loadInitial));
    return const NoticesState();
  }

  /// Initial load (or retry from error state) showing skeleton placeholders.
  Future<void> loadInitial() async {
    if (_isLoadInFlight) return;
    _isLoadInFlight = true;

    state = state.copyWith(
      isInitialLoading: true,
      isRefreshing: false,
      loadFailure: null,
      expandedIds: const {},
      keptVisibleInUnreadIds: const {},
    );

    try {
      final notices = await ref
          .read(noticeRepositoryProvider)
          .getNotices(unreadOnly: false);
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: notices,
        isInitialLoading: false,
        loadFailure: null,
      );
    } on NoticeFailure catch (failure) {
      if (!ref.mounted) return;
      state = state.copyWith(isInitialLoading: false, loadFailure: failure);
    } finally {
      _isLoadInFlight = false;
    }
  }

  /// Pull-to-refresh handler. When refreshing on the Unread filter with
  /// existing notices, calls `GET /notices?filter=unread` and merges the
  /// authoritative read states cleanly into memory.
  Future<void> refresh() async {
    if (_isLoadInFlight || state.isInitialLoading) return;
    _isLoadInFlight = true;

    state = state.copyWith(isRefreshing: true);

    try {
      final repo = ref.read(noticeRepositoryProvider);
      final useUnreadEndpoint =
          state.statusFilter == NoticeStatusFilter.unread &&
          state.notices.isNotEmpty;

      if (useUnreadEndpoint) {
        final unreadNotices = await repo.getNotices(unreadOnly: true);
        if (!ref.mounted) return;
        final merged = _mergeUnreadRefresh(state.notices, unreadNotices);
        state = state.copyWith(
          notices: merged,
          isRefreshing: false,
          loadFailure: null,
          keptVisibleInUnreadIds: const {},
        );
      } else {
        final notices = await repo.getNotices(unreadOnly: false);
        if (!ref.mounted) return;
        state = state.copyWith(
          notices: notices,
          isRefreshing: false,
          loadFailure: null,
          keptVisibleInUnreadIds: const {},
        );
      }
    } on NoticeFailure catch (failure) {
      if (!ref.mounted) return;
      if (state.notices.isEmpty) {
        state = state.copyWith(isRefreshing: false, loadFailure: failure);
      } else {
        state = state.copyWith(
          isRefreshing: false,
          feedback: NoticeUiFeedback.refreshFailed(eventId: ++_feedbackCounter),
        );
      }
    } finally {
      _isLoadInFlight = false;
    }
  }

  void selectAllFilter() {
    state = state.copyWith(
      statusFilter: NoticeStatusFilter.all,
      selectedCategory: null,
      keptVisibleInUnreadIds: const {},
    );
  }

  void selectUnreadFilter() {
    state = state.copyWith(
      statusFilter: NoticeStatusFilter.unread,
      keptVisibleInUnreadIds: const {},
    );
  }

  void toggleCategory(NoticeCategory category) {
    final nextCategory = state.selectedCategory == category ? null : category;
    state = state.copyWith(
      selectedCategory: nextCategory,
      keptVisibleInUnreadIds: const {},
    );
  }

  /// Taps a notice card: expands/collapses it in place. If the notice is unread
  /// and being opened, marks it read optimistically right away and rolls back
  /// cleanly if the mock save fails.
  Future<void> onNoticeTap(String noticeId) async {
    final notice = _findNotice(noticeId);
    if (notice == null) return;

    // Double-tap / concurrent-mutation guard.
    if (state.inFlightIds.contains(noticeId) || state.isMarkingAllRead) {
      return;
    }

    final isExpanded = state.expandedIds.contains(noticeId);
    if (isExpanded) {
      state = state.copyWith(
        expandedIds: {...state.expandedIds}..remove(noticeId),
        keptVisibleInUnreadIds: {...state.keptVisibleInUnreadIds}
          ..remove(noticeId),
      );
      return;
    }

    // Already read: expand in place with no network call.
    if (notice.isRead) {
      state = state.copyWith(expandedIds: {...state.expandedIds, noticeId});
      return;
    }

    await _optimisticOpenAndMarkRead(noticeId);
  }

  /// Retries a failed mark-as-read action from the rollback snackbar.
  Future<void> retryMarkAsRead(String noticeId) async {
    final notice = _findNotice(noticeId);
    if (notice == null || notice.isRead) return;
    if (state.inFlightIds.contains(noticeId) || state.isMarkingAllRead) {
      return;
    }
    await _optimisticOpenAndMarkRead(noticeId);
  }

  /// Retries a failed mark-as-unread action from the rollback snackbar.
  Future<void> retryMarkAsUnread(String noticeId) async {
    final notice = _findNotice(noticeId);
    if (notice == null || !notice.isRead) return;
    await _mutateSingleReadFlag(
      noticeId: noticeId,
      targetIsRead: false,
      showUndo: false,
    );
  }

  /// Optimistically marks every unread notice as read with rollback on failure
  /// and protection against double taps.
  Future<void> markAllAsRead() async {
    if (state.isMarkingAllRead ||
        !state.hasUnread ||
        state.inFlightIds.isNotEmpty) {
      return;
    }

    final previousUnreadIds = state.notices
        .where((notice) => !notice.isRead)
        .map((notice) => notice.id)
        .toSet();

    state = state.copyWith(
      notices: [
        for (final notice in state.notices)
          notice.isRead ? notice : notice.copyWith(isRead: true),
      ],
      isMarkingAllRead: true,
      keptVisibleInUnreadIds: const {},
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      if (!ref.mounted) return;
      state = state.copyWith(
        isMarkingAllRead: false,
        feedback: NoticeUiFeedback.markedAllRead(eventId: ++_feedbackCounter),
      );
    } on NoticeFailure {
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: [
          for (final notice in state.notices)
            previousUnreadIds.contains(notice.id)
                ? notice.copyWith(isRead: false)
                : notice,
        ],
        isMarkingAllRead: false,
        feedback: NoticeUiFeedback.markAllReadFailed(
          eventId: ++_feedbackCounter,
        ),
      );
    }
  }

  /// Bonus: Swipe a notice card to mark read or unread, offering an Undo action
  /// on success and a friendly rollback on failure.
  Future<void> swipeToggleRead(String noticeId) async {
    final notice = _findNotice(noticeId);
    if (notice == null) return;
    await _mutateSingleReadFlag(
      noticeId: noticeId,
      targetIsRead: !notice.isRead,
      showUndo: true,
    );
  }

  /// Reverts a swipe read/unread toggle triggered from the Undo snackbar.
  Future<void> undoSwipeReadToggle(
    String noticeId, {
    required bool restoreReadState,
  }) async {
    await _mutateSingleReadFlag(
      noticeId: noticeId,
      targetIsRead: restoreReadState,
      showUndo: false,
    );
  }

  /// Resets locally persisted read overrides and re-fetches notices cleanly.
  Future<void> resetLocalReadStateAndReload() async {
    if (_isLoadInFlight) return;
    await ref.read(noticeRepositoryProvider).resetLocalReadState();
    if (!ref.mounted) return;
    await loadInitial();
  }

  void clearFeedback() {
    if (state.feedback == null) return;
    state = state.copyWith(feedback: null);
  }

  Future<void> _optimisticOpenAndMarkRead(String noticeId) async {
    final nextKept = state.statusFilter == NoticeStatusFilter.unread
        ? {...state.keptVisibleInUnreadIds, noticeId}
        : state.keptVisibleInUnreadIds;

    state = state.copyWith(
      notices: _replaceNoticeReadFlag(state.notices, noticeId, isRead: true),
      expandedIds: {...state.expandedIds, noticeId},
      keptVisibleInUnreadIds: nextKept,
      inFlightIds: {...state.inFlightIds, noticeId},
    );

    try {
      await ref.read(noticeRepositoryProvider).markAsRead(noticeId);
      if (!ref.mounted) return;
      state = state.copyWith(
        inFlightIds: {...state.inFlightIds}..remove(noticeId),
      );
    } on NoticeFailure {
      if (!ref.mounted) return;
      // Kind rollback: restore unread state, collapse back to original card,
      // and present a friendly snackbar with Retry.
      state = state.copyWith(
        notices: _replaceNoticeReadFlag(state.notices, noticeId, isRead: false),
        expandedIds: {...state.expandedIds}..remove(noticeId),
        keptVisibleInUnreadIds: {...state.keptVisibleInUnreadIds}
          ..remove(noticeId),
        inFlightIds: {...state.inFlightIds}..remove(noticeId),
        feedback: NoticeUiFeedback.markReadFailed(
          eventId: ++_feedbackCounter,
          noticeId: noticeId,
        ),
      );
    }
  }

  Future<void> _mutateSingleReadFlag({
    required String noticeId,
    required bool targetIsRead,
    required bool showUndo,
  }) async {
    final notice = _findNotice(noticeId);
    if (notice == null) return;
    if (state.inFlightIds.contains(noticeId) || state.isMarkingAllRead) {
      return;
    }

    final previousIsRead = notice.isRead;
    if (previousIsRead == targetIsRead) return;

    state = state.copyWith(
      notices: _replaceNoticeReadFlag(
        state.notices,
        noticeId,
        isRead: targetIsRead,
      ),
      keptVisibleInUnreadIds: {...state.keptVisibleInUnreadIds}
        ..remove(noticeId),
      inFlightIds: {...state.inFlightIds, noticeId},
    );

    try {
      final repo = ref.read(noticeRepositoryProvider);
      if (targetIsRead) {
        await repo.markAsRead(noticeId);
      } else {
        await repo.markAsUnread(noticeId);
      }
      if (!ref.mounted) return;
      state = state.copyWith(
        inFlightIds: {...state.inFlightIds}..remove(noticeId),
        feedback: showUndo
            ? (targetIsRead
                  ? NoticeUiFeedback.swipeMarkedRead(
                      eventId: ++_feedbackCounter,
                      noticeId: noticeId,
                    )
                  : NoticeUiFeedback.swipeMarkedUnread(
                      eventId: ++_feedbackCounter,
                      noticeId: noticeId,
                    ))
            : state.feedback,
      );
    } on NoticeFailure {
      if (!ref.mounted) return;
      state = state.copyWith(
        notices: _replaceNoticeReadFlag(
          state.notices,
          noticeId,
          isRead: previousIsRead,
        ),
        inFlightIds: {...state.inFlightIds}..remove(noticeId),
        feedback: targetIsRead
            ? NoticeUiFeedback.markReadFailed(
                eventId: ++_feedbackCounter,
                noticeId: noticeId,
              )
            : NoticeUiFeedback.markUnreadFailed(
                eventId: ++_feedbackCounter,
                noticeId: noticeId,
              ),
      );
    }
  }

  Notice? _findNotice(String id) {
    for (final notice in state.notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }

  List<Notice> _replaceNoticeReadFlag(
    List<Notice> list,
    String noticeId, {
    required bool isRead,
  }) {
    return [
      for (final item in list)
        item.id == noticeId ? item.copyWith(isRead: isRead) : item,
    ];
  }

  List<Notice> _mergeUnreadRefresh(
    List<Notice> existing,
    List<Notice> unreadFromApi,
  ) {
    final unreadById = {for (final item in unreadFromApi) item.id: item};
    final existingIds = <String>{};
    final merged = <Notice>[];

    for (final item in existing) {
      existingIds.add(item.id);
      final updatedUnread = unreadById[item.id];
      if (updatedUnread != null) {
        merged.add(updatedUnread);
      } else {
        merged.add(item.copyWith(isRead: true));
      }
    }

    for (final item in unreadFromApi) {
      if (!existingIds.contains(item.id)) {
        merged.add(item);
      }
    }

    return merged;
  }
}
