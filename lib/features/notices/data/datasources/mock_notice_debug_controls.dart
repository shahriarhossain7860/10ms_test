import 'dart:async';

import 'package:notice_101/features/notices/domain/repositories/notice_debug_controls.dart';

class MockNoticeDebugControls implements NoticeDebugControls {
  NoticeDebugConfig _config = const NoticeDebugConfig();
  final StreamController<NoticeDebugConfig> _controller =
      StreamController<NoticeDebugConfig>.broadcast();

  @override
  NoticeDebugConfig get config => _config;

  @override
  Stream<NoticeDebugConfig> get changes => _controller.stream;

  void _update(NoticeDebugConfig next) {
    if (_config == next) return;
    _config = next;
    if (!_controller.isClosed) {
      _controller.add(next);
    }
  }

  @override
  void setFailNextLoadOnce(bool value) {
    _update(_config.copyWith(failNextLoadOnce: value));
  }

  @override
  void setFailNextSaveOnce(bool value) {
    _update(_config.copyWith(failNextSaveOnce: value));
  }

  @override
  void setSimulateEmptyOnce(bool value) {
    _update(_config.copyWith(simulateEmptyOnce: value));
  }

  bool consumeFailNextLoad() {
    if (!_config.failNextLoadOnce) return false;
    _update(_config.copyWith(failNextLoadOnce: false));
    return true;
  }

  bool consumeFailNextSave() {
    if (!_config.failNextSaveOnce) return false;
    _update(_config.copyWith(failNextSaveOnce: false));
    return true;
  }

  bool consumeSimulateEmpty() {
    if (!_config.simulateEmptyOnce) return false;
    _update(_config.copyWith(simulateEmptyOnce: false));
    return true;
  }

  void dispose() {
    unawaited(_controller.close());
  }
}
