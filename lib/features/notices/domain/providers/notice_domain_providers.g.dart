// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_domain_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Abstract provider for [NoticeRepository], bound to the concrete data-layer
/// implementation in `bootstrap.dart`. Keeping this in `domain/` ensures
/// presentation screens never import the `data/` layer.

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// Abstract provider for [NoticeRepository], bound to the concrete data-layer
/// implementation in `bootstrap.dart`. Keeping this in `domain/` ensures
/// presentation screens never import the `data/` layer.

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// Abstract provider for [NoticeRepository], bound to the concrete data-layer
  /// implementation in `bootstrap.dart`. Keeping this in `domain/` ensures
  /// presentation screens never import the `data/` layer.
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'1f1e8cf65c1823d54e10b5e0978d1803043f587c';

/// Abstract provider for [NoticeDebugControls], bound in `bootstrap.dart`.

@ProviderFor(noticeDebugControls)
final noticeDebugControlsProvider = NoticeDebugControlsProvider._();

/// Abstract provider for [NoticeDebugControls], bound in `bootstrap.dart`.

final class NoticeDebugControlsProvider
    extends
        $FunctionalProvider<
          NoticeDebugControls,
          NoticeDebugControls,
          NoticeDebugControls
        >
    with $Provider<NoticeDebugControls> {
  /// Abstract provider for [NoticeDebugControls], bound in `bootstrap.dart`.
  NoticeDebugControlsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDebugControlsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDebugControlsHash();

  @$internal
  @override
  $ProviderElement<NoticeDebugControls> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeDebugControls create(Ref ref) {
    return noticeDebugControls(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugControls value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDebugControls>(value),
    );
  }
}

String _$noticeDebugControlsHash() =>
    r'446fd01473acf3a399ac6e1949aaa97b05a04652';
