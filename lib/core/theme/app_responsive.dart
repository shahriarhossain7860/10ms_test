import 'package:flutter/widgets.dart';
import 'package:notice_101/core/theme/app_theme.dart';

class AppLayout {
  const AppLayout._({
    required this.width,
    required this.height,
    required this.pagePadding,
    required this.cardPadding,
    required this.cardGap,
    required this.iconBoxSize,
    required this.iconSize,
    required this.headerIconButtonSize,
    required this.emptyBadgeSize,
    required this.emptyIconSize,
    required this.chipHorizontalPadding,
    required this.chipVerticalPadding,
    required this.chipSpacing,
    required this.titleFontSize,
    required this.cardTitleFontSize,
    required this.isCompact,
    required this.isExpanded,
    required this.isShortHeight,
    required this.maxContentWidth,
  });

  factory AppLayout.of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final spacing = context.appSpacing;
    final width = size.width;
    final height = size.height;
    final isCompact = width < 380;
    final isExpanded = width >= 600;
    final isShortHeight = height < 560;

    return AppLayout._(
      width: width,
      height: height,
      pagePadding: isCompact
          ? spacing.sm
          : isExpanded
          ? spacing.xl
          : spacing.md,
      cardPadding: isCompact ? spacing.sm : spacing.md,
      cardGap: isCompact ? spacing.xs + 2 : spacing.sm,
      iconBoxSize: isCompact ? 38 : 44,
      iconSize: isCompact ? 20 : 22,
      headerIconButtonSize: isCompact ? 32 : 34,
      emptyBadgeSize: (isCompact || isShortHeight) ? 76 : 96,
      emptyIconSize: (isCompact || isShortHeight) ? 34 : 42,
      chipHorizontalPadding: isCompact ? 11 : spacing.md - 2,
      chipVerticalPadding: isCompact ? 6 : spacing.xs,
      chipSpacing: isCompact ? 6 : spacing.xs,
      titleFontSize: isCompact
          ? 21
          : isExpanded
          ? 26
          : 24,
      cardTitleFontSize: isCompact ? 15 : 16,
      isCompact: isCompact,
      isExpanded: isExpanded,
      isShortHeight: isShortHeight,
      maxContentWidth: 720,
    );
  }

  final double width;
  final double height;
  final double pagePadding;
  final double cardPadding;
  final double cardGap;
  final double iconBoxSize;
  final double iconSize;
  final double headerIconButtonSize;
  final double emptyBadgeSize;
  final double emptyIconSize;
  final double chipHorizontalPadding;
  final double chipVerticalPadding;
  final double chipSpacing;
  final double titleFontSize;
  final double cardTitleFontSize;
  final bool isCompact;
  final bool isExpanded;
  final bool isShortHeight;
  final double maxContentWidth;
}
