import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/utils/locale_formatters.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isInFlight,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isInFlight;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final VoidCallback onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCode = context.locale.languageCode;

    final title = notice.localizedTitle(languageCode);
    final body = notice.localizedBody(languageCode);
    final categoryLabel = _categoryLabel(notice.category);
    final formattedTime = LocaleFormatters.formatPublishedTime(
      rawTime: notice.publishedAt,
      languageCode: languageCode,
      amLabel: 'notices.time.am'.tr(),
      pmLabel: 'notices.time.pm'.tr(),
    );
    final isUnread = !notice.isRead;

    final semanticLabel = isUnread
        ? 'notices.semantics.unread_notice'.tr(args: [title])
        : 'notices.semantics.read_notice'.tr(args: [title]);
    final semanticHint = isExpanded
        ? 'notices.semantics.expanded_hint'.tr()
        : 'notices.semantics.collapsed_hint'.tr();

    final cardContent = Semantics(
      button: true,
      label: semanticLabel,
      hint: semanticHint,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isUnread ? colors.cardUnread : colors.cardRead,
          borderRadius: BorderRadius.circular(spacing.radiusMd),
          border: Border.all(
            color: isUnread ? colors.cardBorderUnread : colors.cardBorderRead,
            width: isUnread ? 1.4 : 1.0,
          ),
          boxShadow: isUnread && !isDark
              ? [
                  BoxShadow(
                    color: colors.textPrimary.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : const [],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(spacing.radiusMd - 1),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              key: Key('notice_card_${notice.id}'),
              onTap: onTap,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: isUnread ? 4 : 0,
                      color: colors.primary,
                    ),
                  ),
                  AnimatedPadding(
                    duration: const Duration(milliseconds: 220),
                    padding: EdgeInsets.only(left: isUnread ? 4 : 0),
                    child: Padding(
                      padding: EdgeInsets.all(layout.cardPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CategoryIconBox(
                                category: notice.category,
                                isUnread: isUnread,
                                boxSize: layout.iconBoxSize,
                                iconSize: layout.iconSize,
                              ),
                              SizedBox(
                                width: layout.isCompact ? 10 : spacing.sm,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      title,
                                      style: textTheme.titleMedium?.copyWith(
                                        fontSize: layout.cardTitleFontSize,
                                        fontWeight: isUnread
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isUnread
                                            ? colors.textPrimary
                                            : colors.textMuted,
                                      ),
                                    ),
                                    SizedBox(height: spacing.xxs),
                                    Text(
                                      '$formattedTime · $categoryLabel',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme.bodySmall?.copyWith(
                                        fontSize: layout.isCompact ? 12 : 13,
                                        color: isUnread
                                            ? colors.textSecondary
                                            : colors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: layout.isCompact ? 6 : spacing.xs,
                              ),
                              _TrailingStatus(
                                noticeId: notice.id,
                                isUnread: isUnread,
                                isExpanded: isExpanded,
                                isCompact: layout.isCompact,
                              ),
                            ],
                          ),
                          AnimatedSize(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            alignment: Alignment.topCenter,
                            child: isExpanded
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: spacing.sm),
                                      Divider(height: 1, color: colors.divider),
                                      SizedBox(height: spacing.sm),
                                      Text(
                                        body,
                                        key: Key('notice_body_${notice.id}'),
                                        style: textTheme.bodyMedium?.copyWith(
                                          fontSize: layout.isCompact
                                              ? 13.5
                                              : 14,
                                          color: colors.textPrimary,
                                          height: 1.55,
                                        ),
                                      ),
                                      if (notice.hasAttachment) ...[
                                        SizedBox(height: spacing.sm),
                                        _AttachmentChip(
                                          noticeId: notice.id,
                                          label:
                                              notice.localizedAttachmentLabel(
                                                languageCode,
                                              ) ??
                                              'notices.attachment.default_label'
                                                  .tr(),
                                          onTap: onAttachmentTap,
                                        ),
                                      ],
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return Dismissible(
      key: ValueKey('dismissible_${notice.id}'),
      direction: isInFlight
          ? DismissDirection.none
          : DismissDirection.horizontal,
      dismissThresholds: const {
        DismissDirection.startToEnd: 0.28,
        DismissDirection.endToStart: 0.28,
      },
      background: _SwipeActionBackground(
        isUnread: isUnread,
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: _SwipeActionBackground(
        isUnread: isUnread,
        alignment: Alignment.centerRight,
      ),
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        // snap back instead of removing the card
        return false;
      },
      child: cardContent,
    );
  }

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => 'notices.categories.exams'.tr(),
      NoticeCategory.classes => 'notices.categories.classes'.tr(),
      NoticeCategory.general => 'notices.categories.general'.tr(),
    };
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({
    required this.category,
    required this.isUnread,
    required this.boxSize,
    required this.iconSize,
  });

  final NoticeCategory category;
  final bool isUnread;
  final double boxSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final iconData = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.notifications_none_rounded,
    };

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: isUnread
                ? colors.primarySurface
                : colors.divider.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(spacing.radiusSm),
          ),
          child: Icon(
            iconData,
            size: iconSize,
            color: isUnread ? colors.primary : colors.textMuted,
          ),
        ),
        if (isUnread)
          Positioned(
            top: -3,
            right: -3,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: colors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: colors.cardUnread, width: 1.8),
              ),
            ),
          ),
      ],
    );
  }
}

class _TrailingStatus extends StatelessWidget {
  const _TrailingStatus({
    required this.noticeId,
    required this.isUnread,
    required this.isExpanded,
    required this.isCompact,
  });

  final String noticeId;
  final bool isUnread;
  final bool isExpanded;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isUnread)
          Container(
            key: Key('notice_new_badge_$noticeId'),
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 6 : spacing.xs,
              vertical: isCompact ? 2.5 : 3,
            ),
            decoration: BoxDecoration(
              color: colors.primarySurface,
              borderRadius: BorderRadius.circular(spacing.radiusFull),
              border: Border.all(color: colors.primary.withValues(alpha: 0.35)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 5.5,
                  height: 5.5,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: spacing.xxs),
                Text(
                  'notices.badge_new'.tr(),
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: isCompact ? 11 : 11.5,
                  ),
                ),
              ],
            ),
          )
        else
          AnimatedRotation(
            turns: isExpanded ? 0.5 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: colors.textMuted,
            ),
          ),
      ],
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({
    required this.noticeId,
    required this.label,
    required this.onTap,
  });

  final String noticeId;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.primarySurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        side: BorderSide(color: colors.primary.withValues(alpha: 0.3)),
      ),
      child: InkWell(
        key: Key('notice_attachment_$noticeId'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.sm,
            vertical: spacing.xs - 1,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.attach_file_rounded, size: 16, color: colors.primary),
              SizedBox(width: spacing.xxs + 2),
              Flexible(
                child: Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: spacing.xxs),
              Icon(Icons.open_in_new_rounded, size: 14, color: colors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.isUnread,
    required this.alignment,
  });

  final bool isUnread;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);
    final foreground = isUnread ? colors.primary : colors.swipeUnreadFg;
    final background = isUnread ? colors.swipeReadBg : colors.swipeUnreadBg;
    final label = isUnread
        ? 'notices.swipe.mark_read'.tr()
        : 'notices.swipe.mark_unread'.tr();
    final icon = isUnread
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: layout.pagePadding + 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: foreground, size: 20),
          SizedBox(width: spacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
