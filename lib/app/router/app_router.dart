import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const String notices = '/notices';
}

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
