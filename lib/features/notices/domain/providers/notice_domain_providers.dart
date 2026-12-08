import 'package:notice_101/features/notices/domain/repositories/notice_debug_controls.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_domain_providers.g.dart';

/// Abstract provider for [NoticeRepository], bound to the concrete data-layer
/// implementation in `bootstrap.dart`. Keeping this in `domain/` ensures
/// presentation screens never import the `data/` layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope.',
  );
}

/// Abstract provider for [NoticeDebugControls], bound in `bootstrap.dart`.
@Riverpod(keepAlive: true)
NoticeDebugControls noticeDebugControls(Ref ref) {
  throw UnimplementedError(
    'noticeDebugControlsProvider must be overridden in ProviderScope.',
  );
}
