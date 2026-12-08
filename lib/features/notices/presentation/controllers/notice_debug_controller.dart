import 'package:notice_101/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_debug_controls.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_debug_controller.g.dart';

/// Reactive presentation controller exposing deterministic test/debug switches
/// via the domain [NoticeDebugControls] contract.
@riverpod
class NoticeDebugController extends _$NoticeDebugController {
  @override
  NoticeDebugConfig build() {
    final controls = ref.watch(noticeDebugControlsProvider);
    final subscription = controls.changes.listen((next) {
      state = next;
    });
    ref.onDispose(subscription.cancel);
    return controls.config;
  }

  void setFailNextLoadOnce(bool value) {
    ref.read(noticeDebugControlsProvider).setFailNextLoadOnce(value);
  }

  void setFailNextSaveOnce(bool value) {
    ref.read(noticeDebugControlsProvider).setFailNextSaveOnce(value);
  }

  void setSimulateEmptyOnce(bool value) {
    ref.read(noticeDebugControlsProvider).setSimulateEmptyOnce(value);
  }
}
