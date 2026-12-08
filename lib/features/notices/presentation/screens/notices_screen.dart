import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_mode_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_debug_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_state.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_tools_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_attachment_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_header.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final debugConfig = ref.watch(noticeDebugControllerProvider);
    final colors = context.appColors;
    final layout = AppLayout.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ref.listen<bool>(
      noticesControllerProvider.select((s) => s.isInitialLoading),
      (previous, isLoading) {
        if (isLoading && previous != true) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        }
      },
    );

    ref.listen<NoticeUiFeedback?>(
      noticesControllerProvider.select((s) => s.feedback),
      (previous, next) {
        if (next == null || previous == next) return;
        _showFeedbackSnackBar(context, ref, next);
        controller.clearFeedback();
      },
    );

    final showContentChrome =
        !state.isInitialLoading &&
        !state.hasErrorState &&
        !state.isGeneralEmpty;
    final hasArmedDebugSwitch =
        debugConfig.failNextLoadOnce ||
        debugConfig.failNextSaveOnce ||
        debugConfig.simulateEmptyOnce;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: layout.maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NoticesHeader(
                  unreadCount: state.unreadCount,
                  showContentActions: showContentChrome,
                  canMarkAllRead:
                      state.hasUnread &&
                      !state.isMarkingAllRead &&
                      state.inFlightIds.isEmpty,
                  isDarkMode: isDark,
                  hasArmedDebugSwitch: hasArmedDebugSwitch,
                  onMarkAllRead: () => unawaited(controller.markAllAsRead()),
                  onToggleLocale: () {
                    final nextLocale = context.locale.languageCode == 'bn'
                        ? const Locale('en')
                        : const Locale('bn');
                    unawaited(context.setLocale(nextLocale));
                  },
                  onToggleTheme: () {
                    final platformBrightness = MediaQuery.platformBrightnessOf(
                      context,
                    );
                    unawaited(
                      ref
                          .read(themeModeControllerProvider.notifier)
                          .toggle(platformBrightness),
                    );
                  },
                  onOpenDebugTools: () =>
                      unawaited(DebugToolsSheet.show(context)),
                ),
                if (showContentChrome)
                  NoticeFilterBar(
                    statusFilter: state.statusFilter,
                    selectedCategory: state.selectedCategory,
                    unreadCount: state.unreadCount,
                    onSelectAll: controller.selectAllFilter,
                    onSelectUnread: controller.selectUnreadFilter,
                    onToggleCategory: controller.toggleCategory,
                  ),
                Expanded(
                  child: _buildBody(
                    context: context,
                    state: state,
                    controller: controller,
                    layout: layout,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required NoticesState state,
    required NoticesController controller,
    required AppLayout layout,
  }) {
    if (state.isInitialLoading) {
      return const NoticeSkeletonList();
    }

    if (state.hasErrorState) {
      return RefreshIndicator(
        onRefresh: controller.loadInitial,
        child: NoticesErrorView(
          onRetry: () => unawaited(controller.loadInitial()),
        ),
      );
    }

    if (state.isGeneralEmpty) {
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: const NoticesEmptyView(kind: NoticesEmptyKind.general),
      );
    }

    if (state.isUnreadEmpty) {
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: const NoticesEmptyView(kind: NoticesEmptyKind.unread),
      );
    }

    if (state.isFilteredEmpty) {
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: NoticesEmptyView(
          kind: NoticesEmptyKind.filtered,
          onClearFilter: controller.selectAllFilter,
        ),
      );
    }

    final visibleNotices = state.visibleNotices;
    final appSpacing = context.appSpacing;
    final languageCode = context.locale.languageCode;

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        key: const Key('notices_list_view'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          layout.pagePadding,
          appSpacing.xxs,
          layout.pagePadding,
          appSpacing.xxl + MediaQuery.paddingOf(context).bottom,
        ),
        itemCount: visibleNotices.length,
        separatorBuilder: (_, _) => SizedBox(height: layout.cardGap),
        itemBuilder: (context, index) {
          final notice = visibleNotices[index];
          final isExpanded = state.expandedIds.contains(notice.id);
          final isInFlight =
              state.inFlightIds.contains(notice.id) || state.isMarkingAllRead;

          return NoticeCard(
            notice: notice,
            isExpanded: isExpanded,
            isInFlight: isInFlight,
            onTap: () => unawaited(controller.onNoticeTap(notice.id)),
            onSwipeToggleRead: () =>
                unawaited(controller.swipeToggleRead(notice.id)),
            onAttachmentTap: () {
              final url = notice.attachmentUrl;
              if (url == null || url.isEmpty) return;
              unawaited(
                NoticeAttachmentSheet.show(
                  context,
                  label:
                      notice.localizedAttachmentLabel(languageCode) ??
                      'notices.attachment.default_label'.tr(),
                  url: url,
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeUiFeedback feedback,
  ) {
    final controller = ref.read(noticesControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    final layout = AppLayout.of(context);
    messenger.hideCurrentSnackBar();

    final (String message, SnackBarAction? action) = switch (feedback) {
      MarkReadFailedFeedback(:final noticeId) => (
        'notices.snackbar.save_read_failed'.tr(),
        SnackBarAction(
          label: 'notices.snackbar.retry'.tr(),
          onPressed: () => unawaited(controller.retryMarkAsRead(noticeId)),
        ),
      ),
      MarkUnreadFailedFeedback(:final noticeId) => (
        'notices.snackbar.save_unread_failed'.tr(),
        SnackBarAction(
          label: 'notices.snackbar.retry'.tr(),
          onPressed: () => unawaited(controller.retryMarkAsUnread(noticeId)),
        ),
      ),
      MarkAllReadFailedFeedback() => (
        'notices.snackbar.save_all_failed'.tr(),
        SnackBarAction(
          label: 'notices.snackbar.retry'.tr(),
          onPressed: () => unawaited(controller.markAllAsRead()),
        ),
      ),
      RefreshFailedFeedback() => (
        'notices.snackbar.refresh_failed'.tr(),
        SnackBarAction(
          label: 'notices.snackbar.retry'.tr(),
          onPressed: () => unawaited(controller.refresh()),
        ),
      ),
      SwipeMarkedReadFeedback(:final noticeId) => (
        'notices.snackbar.marked_read'.tr(),
        SnackBarAction(
          label: 'notices.snackbar.undo'.tr(),
          onPressed: () => unawaited(
            controller.undoSwipeReadToggle(noticeId, restoreReadState: false),
          ),
        ),
      ),
      SwipeMarkedUnreadFeedback(:final noticeId) => (
        'notices.snackbar.marked_unread'.tr(),
        SnackBarAction(
          label: 'notices.snackbar.undo'.tr(),
          onPressed: () => unawaited(
            controller.undoSwipeReadToggle(noticeId, restoreReadState: true),
          ),
        ),
      ),
      MarkedAllReadFeedback() => (
        'notices.snackbar.marked_all_read'.tr(),
        null,
      ),
    };

    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        width: layout.isExpanded ? 520 : null,
        duration: const Duration(seconds: 4),
        persist: false,
      ),
    );
  }
}
