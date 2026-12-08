import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';

enum NoticesEmptyKind { general, unread, filtered }

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({super.key, required this.kind, this.onClearFilter});

  final NoticesEmptyKind kind;
  final VoidCallback? onClearFilter;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);
    final textTheme = Theme.of(context).textTheme;

    final (icon, title, subtitle) = switch (kind) {
      NoticesEmptyKind.general => (
        Icons.campaign_rounded,
        'notices.empty.title'.tr(),
        'notices.empty.subtitle'.tr(),
      ),
      NoticesEmptyKind.unread => (
        Icons.check_circle_outline_rounded,
        'notices.empty.unread_title'.tr(),
        'notices.empty.unread_subtitle'.tr(),
      ),
      NoticesEmptyKind.filtered => (
        Icons.filter_list_off_rounded,
        'notices.empty.category_title'.tr(),
        'notices.empty.category_subtitle'.tr(),
      ),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(
                  layout.isCompact || layout.isShortHeight
                      ? spacing.md
                      : spacing.xl,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: layout.emptyBadgeSize,
                      height: layout.emptyBadgeSize,
                      decoration: BoxDecoration(
                        color: colors.primarySurface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: layout.emptyIconSize,
                        color: colors.primary,
                      ),
                    ),
                    SizedBox(
                      height: layout.isShortHeight ? spacing.md : spacing.lg,
                    ),
                    Text(
                      title,
                      key: Key('empty_title_${kind.name}'),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: layout.isCompact ? 17 : 18,
                      ),
                    ),
                    SizedBox(height: spacing.xs),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 280),
                      child: Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                    if (kind == NoticesEmptyKind.filtered &&
                        onClearFilter != null) ...[
                      SizedBox(height: spacing.lg),
                      FilledButton(
                        onPressed: onClearFilter,
                        child: Text('notices.empty.clear_filter'.tr()),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
