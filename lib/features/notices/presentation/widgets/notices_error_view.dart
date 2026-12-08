import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme.dart';

/// Friendly error view matching the assessment Error wireframe:
/// coral circular warning badge, calm message (no raw errors), and Retry CTA.
class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: colors.errorSurface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 42,
                        color: colors.error,
                      ),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      'notices.error.title'.tr(),
                      key: const Key('error_state_title'),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(fontSize: 18),
                    ),
                    SizedBox(height: spacing.xs),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 280),
                      child: Text(
                        'notices.error.subtitle'.tr(),
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                    SizedBox(height: spacing.lg),
                    FilledButton(
                      key: const Key('error_retry_button'),
                      onPressed: onRetry,
                      child: Text('notices.error.retry'.tr()),
                    ),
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
