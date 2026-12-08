import 'package:flutter/material.dart';

/// Semantic color tokens for Notice 101 derived from the design brief palette:
/// `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.primary,
    required this.onPrimary,
    required this.primarySurface,
    required this.background,
    required this.cardUnread,
    required this.cardRead,
    required this.cardBorderUnread,
    required this.cardBorderRead,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.chipUnselectedBg,
    required this.chipUnselectedBorder,
    required this.chipUnselectedText,
    required this.error,
    required this.errorSurface,
    required this.snackbarBackground,
    required this.snackbarText,
    required this.snackbarAction,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.divider,
    required this.swipeReadBg,
    required this.swipeUnreadBg,
    required this.swipeUnreadFg,
  });

  final Color primary;
  final Color onPrimary;
  final Color primarySurface;
  final Color background;
  final Color cardUnread;
  final Color cardRead;
  final Color cardBorderUnread;
  final Color cardBorderRead;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color chipUnselectedBg;
  final Color chipUnselectedBorder;
  final Color chipUnselectedText;
  final Color error;
  final Color errorSurface;
  final Color snackbarBackground;
  final Color snackbarText;
  final Color snackbarAction;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color divider;
  final Color swipeReadBg;
  final Color swipeUnreadBg;
  final Color swipeUnreadFg;

  static const AppColorsExtension light = AppColorsExtension(
    primary: Color(0xFF0891B2),
    onPrimary: Color(0xFFFFFFFF),
    primarySurface: Color(0xFFE6F6FA),
    background: Color(0xFFF7FAFC),
    cardUnread: Color(0xFFFFFFFF),
    cardRead: Color(0xFFF2F6F8),
    cardBorderUnread: Color(0xFFCBE5EE),
    cardBorderRead: Color(0xFFE4ECF0),
    textPrimary: Color(0xFF0F2530),
    textSecondary: Color(0xFF4D6572),
    textMuted: Color(0xFF7D929D),
    chipUnselectedBg: Color(0xFFFFFFFF),
    chipUnselectedBorder: Color(0xFFD3E1E7),
    chipUnselectedText: Color(0xFF3E5663),
    error: Color(0xFFE5484D),
    errorSurface: Color(0xFFFCE9EA),
    snackbarBackground: Color(0xFF0F2530),
    snackbarText: Color(0xFFF8FAFC),
    snackbarAction: Color(0xFFF5B841),
    skeletonBase: Color(0xFFD5E1E8),
    skeletonHighlight: Color(0xFFE8F0F5),
    divider: Color(0xFFE6EEF2),
    swipeReadBg: Color(0xFFE6F6FA),
    swipeUnreadBg: Color(0xFFFFF4E5),
    swipeUnreadFg: Color(0xFFB45309),
  );

  static const AppColorsExtension dark = AppColorsExtension(
    primary: Color(0xFF22B8CF),
    onPrimary: Color(0xFF06202A),
    primarySurface: Color(0xFF103442),
    background: Color(0xFF091820),
    cardUnread: Color(0xFF112835),
    cardRead: Color(0xFF0D1E28),
    cardBorderUnread: Color(0xFF1F4D60),
    cardBorderRead: Color(0xFF172E3A),
    textPrimary: Color(0xFFF0F7FA),
    textSecondary: Color(0xFFA2BAC6),
    textMuted: Color(0xFF6E8896),
    chipUnselectedBg: Color(0xFF102430),
    chipUnselectedBorder: Color(0xFF213C4B),
    chipUnselectedText: Color(0xFFBFD3DD),
    error: Color(0xFFF26468),
    errorSurface: Color(0xFF331B1F),
    snackbarBackground: Color(0xFF1C3947),
    snackbarText: Color(0xFFF0F7FA),
    snackbarAction: Color(0xFFFBBF24),
    skeletonBase: Color(0xFF152C38),
    skeletonHighlight: Color(0xFF1E3C4C),
    divider: Color(0xFF1A3442),
    swipeReadBg: Color(0xFF103442),
    swipeUnreadBg: Color(0xFF332614),
    swipeUnreadFg: Color(0xFFFBBF24),
  );

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primarySurface,
    Color? background,
    Color? cardUnread,
    Color? cardRead,
    Color? cardBorderUnread,
    Color? cardBorderRead,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? chipUnselectedBg,
    Color? chipUnselectedBorder,
    Color? chipUnselectedText,
    Color? error,
    Color? errorSurface,
    Color? snackbarBackground,
    Color? snackbarText,
    Color? snackbarAction,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? divider,
    Color? swipeReadBg,
    Color? swipeUnreadBg,
    Color? swipeUnreadFg,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primarySurface: primarySurface ?? this.primarySurface,
      background: background ?? this.background,
      cardUnread: cardUnread ?? this.cardUnread,
      cardRead: cardRead ?? this.cardRead,
      cardBorderUnread: cardBorderUnread ?? this.cardBorderUnread,
      cardBorderRead: cardBorderRead ?? this.cardBorderRead,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      chipUnselectedBg: chipUnselectedBg ?? this.chipUnselectedBg,
      chipUnselectedBorder: chipUnselectedBorder ?? this.chipUnselectedBorder,
      chipUnselectedText: chipUnselectedText ?? this.chipUnselectedText,
      error: error ?? this.error,
      errorSurface: errorSurface ?? this.errorSurface,
      snackbarBackground: snackbarBackground ?? this.snackbarBackground,
      snackbarText: snackbarText ?? this.snackbarText,
      snackbarAction: snackbarAction ?? this.snackbarAction,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      divider: divider ?? this.divider,
      swipeReadBg: swipeReadBg ?? this.swipeReadBg,
      swipeUnreadBg: swipeUnreadBg ?? this.swipeUnreadBg,
      swipeUnreadFg: swipeUnreadFg ?? this.swipeUnreadFg,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primarySurface: Color.lerp(primarySurface, other.primarySurface, t)!,
      background: Color.lerp(background, other.background, t)!,
      cardUnread: Color.lerp(cardUnread, other.cardUnread, t)!,
      cardRead: Color.lerp(cardRead, other.cardRead, t)!,
      cardBorderUnread: Color.lerp(
        cardBorderUnread,
        other.cardBorderUnread,
        t,
      )!,
      cardBorderRead: Color.lerp(cardBorderRead, other.cardBorderRead, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      chipUnselectedBg: Color.lerp(
        chipUnselectedBg,
        other.chipUnselectedBg,
        t,
      )!,
      chipUnselectedBorder: Color.lerp(
        chipUnselectedBorder,
        other.chipUnselectedBorder,
        t,
      )!,
      chipUnselectedText: Color.lerp(
        chipUnselectedText,
        other.chipUnselectedText,
        t,
      )!,
      error: Color.lerp(error, other.error, t)!,
      errorSurface: Color.lerp(errorSurface, other.errorSurface, t)!,
      snackbarBackground: Color.lerp(
        snackbarBackground,
        other.snackbarBackground,
        t,
      )!,
      snackbarText: Color.lerp(snackbarText, other.snackbarText, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      divider: Color.lerp(divider, other.divider, t)!,
      swipeReadBg: Color.lerp(swipeReadBg, other.swipeReadBg, t)!,
      swipeUnreadBg: Color.lerp(swipeUnreadBg, other.swipeUnreadBg, t)!,
      swipeUnreadFg: Color.lerp(swipeUnreadFg, other.swipeUnreadFg, t)!,
    );
  }
}
