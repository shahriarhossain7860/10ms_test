import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_failure.freezed.dart';

@freezed
sealed class NoticeFailure with _$NoticeFailure implements Exception {
  const factory NoticeFailure.offline() = NoticeOfflineFailure;

  const factory NoticeFailure.loadFailed() = NoticeLoadFailure;

  const factory NoticeFailure.saveFailed() = NoticeSaveFailure;
}
