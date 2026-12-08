import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_debug_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

/// Deterministic test/debug control sheet fulfilling the assessment brief:
/// "There are no random errors: a small debug switch makes the next load or
/// save fail once, so you can show the error state and the rollback."
class DebugToolsSheet extends ConsumerWidget {
  const DebugToolsSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => const DebugToolsSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;
    final debugConfig = ref.watch(noticeDebugControllerProvider);
    final debugNotifier = ref.read(noticeDebugControllerProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(spacing.lg, 0, spacing.lg, spacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('debug.title'.tr(), style: textTheme.titleMedium),
            SizedBox(height: spacing.xxs),
            Text(
              'debug.subtitle'.tr(),
              style: textTheme.bodySmall?.copyWith(color: colors.textSecondary),
            ),
            SizedBox(height: spacing.md),
            SwitchListTile.adaptive(
              key: const Key('debug_fail_next_load_switch'),
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colors.primary,
              value: debugConfig.failNextLoadOnce,
              onChanged: debugNotifier.setFailNextLoadOnce,
              title: Text(
                'debug.fail_next_load'.tr(),
                style: textTheme.titleSmall,
              ),
              subtitle: Text(
                'debug.fail_next_load_desc'.tr(),
                style: textTheme.bodySmall,
              ),
            ),
            Divider(height: 1, color: colors.divider),
            SwitchListTile.adaptive(
              key: const Key('debug_fail_next_save_switch'),
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colors.primary,
              value: debugConfig.failNextSaveOnce,
              onChanged: debugNotifier.setFailNextSaveOnce,
              title: Text(
                'debug.fail_next_save'.tr(),
                style: textTheme.titleSmall,
              ),
              subtitle: Text(
                'debug.fail_next_save_desc'.tr(),
                style: textTheme.bodySmall,
              ),
            ),
            Divider(height: 1, color: colors.divider),
            SwitchListTile.adaptive(
              key: const Key('debug_simulate_empty_switch'),
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colors.primary,
              value: debugConfig.simulateEmptyOnce,
              onChanged: debugNotifier.setSimulateEmptyOnce,
              title: Text(
                'debug.simulate_empty'.tr(),
                style: textTheme.titleSmall,
              ),
              subtitle: Text(
                'debug.simulate_empty_desc'.tr(),
                style: textTheme.bodySmall,
              ),
            ),
            SizedBox(height: spacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    key: const Key('debug_reset_read_state_button'),
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref
                          .read(noticesControllerProvider.notifier)
                          .resetLocalReadStateAndReload();
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(content: Text('debug.reset_done'.tr())),
                        );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.textPrimary,
                      side: BorderSide(color: colors.chipUnselectedBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(spacing.radiusFull),
                      ),
                      padding: EdgeInsets.symmetric(vertical: spacing.sm),
                    ),
                    child: Text('debug.reset_read_state'.tr()),
                  ),
                ),
                SizedBox(width: spacing.sm),
                Expanded(
                  child: FilledButton(
                    key: const Key('debug_reload_now_button'),
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref
                          .read(noticesControllerProvider.notifier)
                          .loadInitial();
                    },
                    child: Text('debug.reload_now'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
