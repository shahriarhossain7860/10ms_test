import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_debug_controls.freezed.dart';

/// Deterministic fault-injection flags used to verify error, rollback, and
/// empty states without random failures.
@freezed
abstract class NoticeDebugConfig with _$NoticeDebugConfig {
  const factory NoticeDebugConfig({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool simulateEmptyOnce,
  }) = _NoticeDebugConfig;
}

/// Domain interface for toggling deterministic mock API behaviors from the UI
/// without importing the data layer.
abstract interface class NoticeDebugControls {
  NoticeDebugConfig get config;

  Stream<NoticeDebugConfig> get changes;

  void setFailNextLoadOnce(bool value);

  void setFailNextSaveOnce(bool value);

  void setSimulateEmptyOnce(bool value);
}
