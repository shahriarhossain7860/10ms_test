import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/utils/locale_formatters.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.statusFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onSelectAll,
    required this.onSelectUnread,
    required this.onToggleCategory,
  });

  final NoticeStatusFilter statusFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final VoidCallback onSelectAll;
  final VoidCallback onSelectUnread;
  final ValueChanged<NoticeCategory> onToggleCategory;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);
    final languageCode = context.locale.languageCode;
    final localizedUnreadCount = LocaleFormatters.localizeDigits(
      '$unreadCount',
      languageCode,
    );

    final isAllSelected =
        statusFilter == NoticeStatusFilter.all && selectedCategory == null;
    final isUnreadSelected = statusFilter == NoticeStatusFilter.unread;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        layout.pagePadding,
        spacing.xxs,
        layout.pagePadding,
        layout.isCompact ? spacing.xs + 2 : spacing.sm,
      ),
      child: Wrap(
        spacing: layout.chipSpacing,
        runSpacing: layout.chipSpacing,
        children: [
          _NoticeFilterChip(
            key: const Key('filter_chip_all'),
            label: 'notices.filters.all'.tr(),
            selected: isAllSelected,
            layout: layout,
            onTap: onSelectAll,
          ),
          _NoticeFilterChip(
            key: const Key('filter_chip_unread'),
            label: 'notices.filters.unread'.tr(),
            badgeText: unreadCount > 0 ? localizedUnreadCount : null,
            selected: isUnreadSelected,
            layout: layout,
            onTap: onSelectUnread,
          ),
          _NoticeFilterChip(
            key: const Key('filter_chip_exams'),
            label: 'notices.filters.exams'.tr(),
            selected: selectedCategory == NoticeCategory.exams,
            layout: layout,
            onTap: () => onToggleCategory(NoticeCategory.exams),
          ),
          _NoticeFilterChip(
            key: const Key('filter_chip_classes'),
            label: 'notices.filters.classes'.tr(),
            selected: selectedCategory == NoticeCategory.classes,
            layout: layout,
            onTap: () => onToggleCategory(NoticeCategory.classes),
          ),
          _NoticeFilterChip(
            key: const Key('filter_chip_general'),
            label: 'notices.filters.general'.tr(),
            selected: selectedCategory == NoticeCategory.general,
            layout: layout,
            onTap: () => onToggleCategory(NoticeCategory.general),
          ),
        ],
      ),
    );
  }
}

class _NoticeFilterChip extends StatelessWidget {
  const _NoticeFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.layout,
    required this.onTap,
    this.badgeText,
  });

  final String label;
  final bool selected;
  final AppLayout layout;
  final VoidCallback onTap;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: badgeText != null ? '$label $badgeText' : label,
      child: Material(
        color: selected ? colors.primary : colors.chipUnselectedBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          side: BorderSide(
            color: selected ? colors.primary : colors.chipUnselectedBorder,
            width: 1.2,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: layout.chipHorizontalPadding,
              vertical: layout.chipVerticalPadding,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    fontSize: layout.isCompact ? 12.5 : 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    color: selected
                        ? colors.onPrimary
                        : colors.chipUnselectedText,
                  ),
                ),
                if (badgeText != null) ...[
                  SizedBox(width: layout.isCompact ? 5 : spacing.xs - 2),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: spacing.xxs + 2,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? colors.onPrimary.withValues(alpha: 0.22)
                          : colors.primarySurface,
                      borderRadius: BorderRadius.circular(spacing.radiusFull),
                    ),
                    child: Text(
                      badgeText!,
                      style: textTheme.labelMedium?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: selected ? colors.onPrimary : colors.primary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
