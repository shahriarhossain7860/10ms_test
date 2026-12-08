import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_colors.dart';
import 'package:notice_101/core/theme/app_spacing.dart';

/// Builds Light and Dark [ThemeData] using [AppColorsExtension] and
/// [AppSpacingExtension] so widgets pull all colors and spacing from theme.
abstract final class AppTheme {
  static ThemeData light() => _buildTheme(
    brightness: Brightness.light,
    colors: AppColorsExtension.light,
    spacing: AppSpacingExtension.standard,
  );

  static ThemeData dark() => _buildTheme(
    brightness: Brightness.dark,
    colors: AppColorsExtension.dark,
    spacing: AppSpacingExtension.standard,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppColorsExtension colors,
    required AppSpacingExtension spacing,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primarySurface,
      onPrimaryContainer: colors.textPrimary,
      secondary: colors.primary,
      onSecondary: colors.onPrimary,
      secondaryContainer: colors.primarySurface,
      onSecondaryContainer: colors.textPrimary,
      error: colors.error,
      onError: colors.onPrimary,
      errorContainer: colors.errorSurface,
      onErrorContainer: colors.error,
      surface: colors.cardUnread,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      outline: colors.cardBorderUnread,
      outlineVariant: colors.divider,
    );

    final baseTextTheme = ThemeData(brightness: brightness).textTheme;
    final textTheme = baseTextTheme.copyWith(
      headlineSmall: baseTextTheme.headlineSmall?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: colors.textPrimary,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: colors.textPrimary,
      ),
      titleSmall: baseTextTheme.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textPrimary,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textSecondary,
      ),
      bodySmall: baseTextTheme.bodySmall?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: colors.textMuted,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: colors.primary,
      ),
      labelMedium: baseTextTheme.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: colors.textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      textTheme: textTheme,
      dividerColor: colors.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radiusFull),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.sm,
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.snackbarBackground,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.snackbarText,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: colors.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusMd),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.cardUnread,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(spacing.radiusLg),
          ),
        ),
      ),
      extensions: [colors, spacing],
    );
  }
}

/// Convenience accessors so widgets read colors and spacing cleanly from theme.
extension AppThemeContextX on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>() ??
      AppColorsExtension.light;

  AppSpacingExtension get appSpacing =>
      Theme.of(this).extension<AppSpacingExtension>() ??
      AppSpacingExtension.standard;
}
