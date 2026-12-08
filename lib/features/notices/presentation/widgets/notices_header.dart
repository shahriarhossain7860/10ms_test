import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/utils/locale_formatters.dart';

class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    super.key,
    required this.unreadCount,
    required this.showContentActions,
    required this.canMarkAllRead,
    required this.isDarkMode,
    required this.hasArmedDebugSwitch,
    required this.onMarkAllRead,
    required this.onToggleLocale,
    required this.onToggleTheme,
    required this.onOpenDebugTools,
  });

  final int unreadCount;
  final bool showContentActions;
  final bool canMarkAllRead;
  final bool isDarkMode;
  final bool hasArmedDebugSwitch;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleLocale;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDebugTools;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);
    final textTheme = Theme.of(context).textTheme;
    final languageCode = context.locale.languageCode;
    final localizedCount = LocaleFormatters.localizeDigits(
      '$unreadCount',
      languageCode,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        layout.pagePadding,
        layout.isShortHeight ? spacing.xs : spacing.sm,
        layout.pagePadding,
        spacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        'notices.screen_title'.tr(),
                        style: textTheme.headlineSmall?.copyWith(
                          fontSize: layout.titleFontSize,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (showContentActions && unreadCount > 0) ...[
                      SizedBox(width: layout.isCompact ? 6 : spacing.xs),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Container(
                          key: ValueKey('header-unread-$unreadCount'),
                          padding: EdgeInsets.symmetric(
                            horizontal: layout.isCompact ? 8 : spacing.xs + 2,
                            vertical: spacing.xxs / 2 + 1,
                          ),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(
                              spacing.radiusFull,
                            ),
                          ),
                          child: Text(
                            localizedCount,
                            key: const Key('header_unread_badge'),
                            style: textTheme.labelMedium?.copyWith(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: spacing.xs),
              _LanguageButton(
                label: 'controls.language_code'.tr(),
                tooltip: 'notices.semantics.language_toggle'.tr(),
                isCompact: layout.isCompact,
                onPressed: onToggleLocale,
              ),
              SizedBox(width: spacing.xxs),
              _CompactIconButton(
                key: const Key('theme_toggle_button'),
                size: layout.headerIconButtonSize,
                icon: isDarkMode
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
                tooltip: 'notices.semantics.theme_toggle'.tr(),
                onPressed: onToggleTheme,
              ),
              SizedBox(width: spacing.xxs),
              _CompactIconButton(
                key: const Key('debug_tools_button'),
                size: layout.headerIconButtonSize,
                icon: Icons.tune_rounded,
                tooltip: 'notices.semantics.debug_tools'.tr(),
                showIndicatorDot: hasArmedDebugSwitch,
                onPressed: onOpenDebugTools,
              ),
            ],
          ),
          if (showContentActions) ...[
            SizedBox(height: layout.isCompact ? 6 : spacing.xs),
            Row(
              children: [
                Expanded(
                  child: unreadCount > 0
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: colors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: spacing.xs),
                            Flexible(
                              child: Text(
                                'notices.unread_badge_label'.tr(
                                  args: [localizedCount],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.textSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Text(
                          'notices.empty.unread_title'.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                ),
                SizedBox(width: spacing.xs),
                TextButton(
                  key: const Key('mark_all_read_button'),
                  onPressed: canMarkAllRead ? onMarkAllRead : null,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: layout.isCompact ? 6 : spacing.xs,
                      vertical: spacing.xxs,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'notices.mark_all_read'.tr(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      fontSize: layout.isCompact ? 13 : 14,
                      color: canMarkAllRead ? colors.primary : colors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  const _LanguageButton({
    required this.label,
    required this.tooltip,
    required this.isCompact,
    required this.onPressed,
  });

  final String label;
  final String tooltip;
  final bool isCompact;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: colors.chipUnselectedBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          side: BorderSide(color: colors.chipUnselectedBorder),
        ),
        child: InkWell(
          key: const Key('language_toggle_button'),
          onTap: onPressed,
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 8 : spacing.sm - 2,
              vertical: isCompact ? 5 : spacing.xxs + 2,
            ),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompactIconButton extends StatelessWidget {
  const _CompactIconButton({
    super.key,
    required this.size,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.showIndicatorDot = false,
  });

  final double size;
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool showIndicatorDot;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: colors.chipUnselectedBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          side: BorderSide(
            color: showIndicatorDot
                ? colors.error
                : colors.chipUnselectedBorder,
          ),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, size: size * 0.53, color: colors.textPrimary),
                if (showIndicatorDot)
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: colors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
