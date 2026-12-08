import 'package:flutter/material.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_controller.g.dart';

const _themeModeStorageKey = 'notice_101_theme_mode';

/// Manages the user's preferred [ThemeMode] (light / dark) and persists it in
/// [SharedPreferences].
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final saved = prefs.getString(_themeModeStorageKey);
    return switch (saved) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  Future<void> toggle(Brightness currentPlatformBrightness) async {
    final isCurrentlyDark = switch (state) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => currentPlatformBrightness == Brightness.dark,
    };
    final nextMode = isCurrentlyDark ? ThemeMode.light : ThemeMode.dark;
    state = nextMode;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(
      _themeModeStorageKey,
      nextMode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    final prefs = ref.read(sharedPreferencesProvider);
    final value = switch (mode) {
      ThemeMode.dark => 'dark',
      ThemeMode.light => 'light',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_themeModeStorageKey, value);
  }
}
