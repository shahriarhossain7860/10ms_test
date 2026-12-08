import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// Domain contract for fetching notices and persisting read status changes.
abstract interface class NoticeRepository {
  /// Fetches notices from the API. When [unreadOnly] is `true`, calls
  /// `GET /notices?filter=unread`; otherwise calls `GET /notices`.
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  /// Marks a single notice as read (`POST /notices/{id}/read`).
  Future<void> markAsRead(String id);

  /// Marks a single notice as unread (`POST /notices/{id}/unread`).
  Future<void> markAsUnread(String id);

  /// Marks every notice as read (`POST /notices/read-all`) and returns the
  /// number of updated items.
  Future<int> markAllAsRead();

  /// Clears locally persisted read overrides and resets the mock API store to
  /// its initial fixture state.
  Future<void> resetLocalReadState();
}
