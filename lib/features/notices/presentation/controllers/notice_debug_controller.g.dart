// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_debug_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reactive presentation controller exposing deterministic test/debug switches
/// via the domain [NoticeDebugControls] contract.

@ProviderFor(NoticeDebugController)
final noticeDebugControllerProvider = NoticeDebugControllerProvider._();

/// Reactive presentation controller exposing deterministic test/debug switches
/// via the domain [NoticeDebugControls] contract.
final class NoticeDebugControllerProvider
    extends $NotifierProvider<NoticeDebugController, NoticeDebugConfig> {
  /// Reactive presentation controller exposing deterministic test/debug switches
  /// via the domain [NoticeDebugControls] contract.
  NoticeDebugControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDebugControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDebugControllerHash();

  @$internal
  @override
  NoticeDebugController create() => NoticeDebugController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDebugConfig>(value),
    );
  }
}

String _$noticeDebugControllerHash() =>
    r'efbe1473de10c99e21d74a28d4425e055207449a';

/// Reactive presentation controller exposing deterministic test/debug switches
/// via the domain [NoticeDebugControls] contract.

abstract class _$NoticeDebugController extends $Notifier<NoticeDebugConfig> {
  NoticeDebugConfig build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<NoticeDebugConfig, NoticeDebugConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeDebugConfig, NoticeDebugConfig>,
              NoticeDebugConfig,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
