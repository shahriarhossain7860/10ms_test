import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_failure.freezed.dart';

/// Domain-level failure types so the presentation layer never surfaces raw
/// HTTP or platform errors.
@freezed
sealed class NoticeFailure with _$NoticeFailure implements Exception {
  const factory NoticeFailure.offline() = NoticeOfflineFailure;

  const factory NoticeFailure.loadFailed() = NoticeLoadFailure;

  const factory NoticeFailure.saveFailed() = NoticeSaveFailure;
}
