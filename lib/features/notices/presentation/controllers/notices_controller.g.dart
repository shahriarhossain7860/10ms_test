// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Coordinates notice loading, filtering, optimistic mark-as-read / mark-all /
/// swipe updates, rollback on failure, and double-tap protection.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Coordinates notice loading, filtering, optimistic mark-as-read / mark-all /
/// swipe updates, rollback on failure, and double-tap protection.
final class NoticesControllerProvider
    extends $NotifierProvider<NoticesController, NoticesState> {
  /// Coordinates notice loading, filtering, optimistic mark-as-read / mark-all /
  /// swipe updates, rollback on failure, and double-tap protection.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesState>(value),
    );
  }
}

String _$noticesControllerHash() => r'27649bdd622e9db8644159a85fd864ab57a0ba91';

/// Coordinates notice loading, filtering, optimistic mark-as-read / mark-all /
/// swipe updates, rollback on failure, and double-tap protection.

abstract class _$NoticesController extends $Notifier<NoticesState> {
  NoticesState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<NoticesState, NoticesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesState, NoticesState>,
              NoticesState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
