import 'package:notice_101/features/notices/domain/entities/notice.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  Future<void> resetLocalReadState();
}
