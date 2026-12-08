// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Application router powered by [GoRouter]. Notice 101 intentionally uses a
/// single-screen notice board where cards expand in place with no separate
/// detail route.

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// Application router powered by [GoRouter]. Notice 101 intentionally uses a
/// single-screen notice board where cards expand in place with no separate
/// detail route.

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Application router powered by [GoRouter]. Notice 101 intentionally uses a
  /// single-screen notice board where cards expand in place with no separate
  /// detail route.
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'071f508c00a928d1b9b0cb84129a04b85d7ebeb6';
