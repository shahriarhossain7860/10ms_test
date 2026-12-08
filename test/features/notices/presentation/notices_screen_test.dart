import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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

class _MemoryAssetLoader extends AssetLoader {
  const _MemoryAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode];
  }
}

class _TestConnectivityChecker implements ConnectivityChecker {
  _TestConnectivityChecker({this.online = true});

  bool online;

  @override
  Future<bool> hasConnection() async => online;
}

void main() {
  late String noticesFixture;
  late Map<String, Map<String, dynamic>> translations;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();

    noticesFixture = File('assets/mock/notices.json').readAsStringSync();
    translations = {
      'en':
          jsonDecode(File('assets/translations/en.json').readAsStringSync())
              as Map<String, dynamic>,
      'bn':
          jsonDecode(File('assets/translations/bn.json').readAsStringSync())
              as Map<String, dynamic>,
    };
  });

  Future<
    ({
      MockNoticeDebugControls debugControls,
      _TestConnectivityChecker connectivity,
    })
  >
  pumpNoticeApp(
    WidgetTester tester, {
    Duration loadDelay = const Duration(milliseconds: 120),
    Duration saveDelay = const Duration(milliseconds: 30),
    String? customFixtureJson,
    bool initialOnline = true,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = NoticeLocalStorage(prefs);
    final connectivity = _TestConnectivityChecker(online: initialOnline);
    final debugControls = MockNoticeDebugControls();
    final adapter = MockNoticeAdapter(
      localStorage: storage,
      connectivityChecker: connectivity,
      debugControls: debugControls,
      assetLoader: () async => customFixtureJson ?? noticesFixture,
      loadDelay: loadDelay,
      saveDelay: saveDelay,
    );
    final repo = NoticeRepositoryImpl(
      remoteDataSource: NoticeRemoteDataSource(adapter: adapter),
      localStorage: storage,
    );

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: const Locale('en'),
        saveLocale: false,
        assetLoader: _MemoryAssetLoader(translations),
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(repo),
            noticeDebugControlsProvider.overrideWithValue(debugControls),
          ],
          child: const Notice101App(),
        ),
      ),
    );
    await tester.pump();
    return (debugControls: debugControls, connectivity: connectivity);
  }

  testWidgets(
    'displays skeleton placeholders during load then renders notices and expands in place',
    (tester) async {
      await pumpNoticeApp(tester, loadDelay: const Duration(milliseconds: 250));

      expect(find.byKey(const Key('notices_skeleton_list')), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notices_skeleton_list')), findsNothing);
      expect(find.text('Exam routine published'), findsOneWidget);
      expect(find.byKey(const Key('notice_new_badge_n_006')), findsOneWidget);
      expect(find.byKey(const Key('header_unread_badge')), findsOneWidget);

      await tester.tap(find.byKey(const Key('notice_card_n_006')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notice_body_n_006')), findsOneWidget);
      expect(find.byKey(const Key('notice_new_badge_n_006')), findsNothing);
      expect(find.byKey(const Key('notice_attachment_n_006')), findsOneWidget);
    },
  );

  testWidgets('renders empty state when API returns empty notices list', (
    tester,
  ) async {
    await pumpNoticeApp(
      tester,
      loadDelay: const Duration(milliseconds: 50),
      customFixtureJson: '{"notices": []}',
    );
    await tester.pump(const Duration(milliseconds: 80));
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
    expect(
      find.text('New notices from your school show up here'),
      findsOneWidget,
    );
  });

  testWidgets(
    'renders error state when offline and recovers cleanly on Retry',
    (tester) async {
      final h = await pumpNoticeApp(
        tester,
        loadDelay: const Duration(milliseconds: 50),
        initialOnline: false,
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);
      expect(find.byKey(const Key('error_retry_button')), findsOneWidget);

      h.connectivity.online = true;
      await tester.tap(find.byKey(const Key('error_retry_button')));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(find.text('Exam routine published'), findsOneWidget);
    },
  );

  testWidgets(
    'rolls back failed mark-as-read with friendly Retry snackbar and recovers on Retry',
    (tester) async {
      final h = await pumpNoticeApp(
        tester,
        loadDelay: const Duration(milliseconds: 40),
        saveDelay: const Duration(milliseconds: 40),
      );
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pumpAndSettle();

      h.debugControls.setFailNextSaveOnce(true);

      await tester.tap(find.byKey(const Key('notice_card_n_006')));
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notice_new_badge_n_006')), findsOneWidget);
      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);

      await tester.tap(find.text('RETRY'));
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('notice_new_badge_n_006')), findsNothing);
      expect(find.byKey(const Key('notice_body_n_006')), findsOneWidget);
    },
  );

  testWidgets(
    'shows friendly Unread empty view after Mark all read and supports Bangla + Dark mode toggle',
    (tester) async {
      await pumpNoticeApp(
        tester,
        loadDelay: const Duration(milliseconds: 40),
        saveDelay: const Duration(milliseconds: 20),
      );
      await tester.pump(const Duration(milliseconds: 80));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('filter_chip_unread')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('mark_all_read_button')));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('empty_title_unread')), findsOneWidget);
      expect(find.text("You're all caught up"), findsWidgets);

      await tester.tap(find.byKey(const Key('language_toggle_button')));
      await tester.pumpAndSettle();
      expect(find.text('নোটিশ'), findsOneWidget);

      await tester.tap(find.byKey(const Key('theme_toggle_button')));
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'renders cleanly with zero overflow on 360x640 compact phone in English and Bangla with 1.25x text scale',
    (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 1.25;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });

      await pumpNoticeApp(
        tester,
        loadDelay: const Duration(milliseconds: 30),
        saveDelay: const Duration(milliseconds: 20),
      );
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('notice_card_n_006')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('notice_attachment_n_006')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.byType(BottomSheet))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('language_toggle_button')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('debug_tools_button')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.byType(BottomSheet))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('mark_all_read_button')));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'renders cleanly with zero overflow in 640x360 landscape and 840x1180 tablet viewports',
    (tester) async {
      tester.view.physicalSize = const Size(640, 360);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await pumpNoticeApp(
        tester,
        loadDelay: const Duration(milliseconds: 30),
        saveDelay: const Duration(milliseconds: 20),
      );
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('debug_tools_button')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.byType(BottomSheet))).pop();
      await tester.pumpAndSettle();

      tester.view.physicalSize = const Size(840, 1180);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byKey(const Key('notices_list_view'))).width,
        lessThanOrEqualTo(720),
      );
    },
  );
}
