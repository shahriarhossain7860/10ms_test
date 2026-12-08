import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/errors/notice_failure.dart';

part 'notices_state.freezed.dart';

/// One-shot UI feedback events rendered as friendly localized snackbars.
@freezed
sealed class NoticeUiFeedback with _$NoticeUiFeedback {
  const factory NoticeUiFeedback.markReadFailed({
    required int eventId,
    required String noticeId,
  }) = MarkReadFailedFeedback;

  const factory NoticeUiFeedback.markUnreadFailed({
    required int eventId,
    required String noticeId,
  }) = MarkUnreadFailedFeedback;

  const factory NoticeUiFeedback.markAllReadFailed({required int eventId}) =
      MarkAllReadFailedFeedback;

  const factory NoticeUiFeedback.refreshFailed({required int eventId}) =
      RefreshFailedFeedback;

  const factory NoticeUiFeedback.swipeMarkedRead({
    required int eventId,
    required String noticeId,
  }) = SwipeMarkedReadFeedback;

  const factory NoticeUiFeedback.swipeMarkedUnread({
    required int eventId,
    required String noticeId,
  }) = SwipeMarkedUnreadFeedback;

  const factory NoticeUiFeedback.markedAllRead({required int eventId}) =
      MarkedAllReadFeedback;
}

/// Immutable state for the single-screen Notice Board.
@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    @Default(<Notice>[]) List<Notice> notices,
    @Default(true) bool isInitialLoading,
    @Default(false) bool isRefreshing,
    NoticeFailure? loadFailure,
    @Default(NoticeStatusFilter.all) NoticeStatusFilter statusFilter,
    NoticeCategory? selectedCategory,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> keptVisibleInUnreadIds,
    @Default(<String>{}) Set<String> inFlightIds,
    @Default(false) bool isMarkingAllRead,
    NoticeUiFeedback? feedback,
  }) = _NoticesState;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  bool get hasUnread => unreadCount > 0;

  bool get hasErrorState =>
      !isInitialLoading && loadFailure != null && notices.isEmpty;

  bool get isGeneralEmpty =>
      !isInitialLoading && loadFailure == null && notices.isEmpty;

  /// Notices visible under the currently active read-status and category
  /// filters. Notices tapped while on the Unread tab stay visible until
  /// collapsed or refreshed so the student can read the expanded body in place.
  List<Notice> get visibleNotices {
    return notices.where((notice) {
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      if (statusFilter == NoticeStatusFilter.unread) {
        return !notice.isRead || keptVisibleInUnreadIds.contains(notice.id);
      }
      return true;
    }).toList();
  }

  bool get isUnreadEmpty =>
      !isInitialLoading &&
      loadFailure == null &&
      notices.isNotEmpty &&
      statusFilter == NoticeStatusFilter.unread &&
      selectedCategory == null &&
      visibleNotices.isEmpty;

  bool get isFilteredEmpty =>
      !isInitialLoading &&
      loadFailure == null &&
      notices.isNotEmpty &&
      visibleNotices.isEmpty &&
      !isUnreadEmpty;
}
