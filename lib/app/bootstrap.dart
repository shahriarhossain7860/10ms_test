import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/core/network/connectivity_checker.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_debug_controls.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Composition root wiring concrete data-layer implementations into domain
/// provider overrides so presentation screens never import `data/`.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final localStorage = NoticeLocalStorage(sharedPreferences);
  final connectivityChecker = ConnectivityPlusChecker();
  final debugControls = MockNoticeDebugControls();
  final mockAdapter = MockNoticeAdapter(
    localStorage: localStorage,
    connectivityChecker: connectivityChecker,
    debugControls: debugControls,
  );
  final remoteDataSource = NoticeRemoteDataSource(adapter: mockAdapter);
  final noticeRepository = NoticeRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localStorage: localStorage,
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          noticeRepositoryProvider.overrideWithValue(noticeRepository),
          noticeDebugControlsProvider.overrideWithValue(debugControls),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}
