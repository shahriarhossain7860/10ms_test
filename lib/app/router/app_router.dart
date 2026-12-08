import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const String notices = '/notices';
}

/// Application router powered by [GoRouter]. Notice 101 intentionally uses a
/// single-screen notice board where cards expand in place with no separate
/// detail route.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.notices,
    routes: [
      GoRoute(
        path: AppRoutes.notices,
        name: 'notices',
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
    redirect: (context, state) {
      if (state.matchedLocation == '/') {
        return AppRoutes.notices;
      }
      return null;
    },
    errorBuilder: (context, state) => const NoticesScreen(),
  );
}
