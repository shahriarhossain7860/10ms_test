import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticeAttachmentSheet extends StatelessWidget {
  const NoticeAttachmentSheet({
    super.key,
    required this.label,
    required this.url,
  });

  final String label;
  final String url;

  static Future<void> show(
    BuildContext context, {
    required String label,
    required String url,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 560),
      builder: (_) => NoticeAttachmentSheet(label: label, url: url),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);
    final textTheme = Theme.of(context).textTheme;

    final copyButton = OutlinedButton.icon(
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: url));
        if (!context.mounted) return;
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('notices.attachment.copied'.tr()),
              persist: false,
            ),
          );
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.textPrimary,
        side: BorderSide(color: colors.chipUnselectedBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.sm,
        ),
      ),
      icon: const Icon(Icons.copy_rounded, size: 18),
      label: Text(
        'notices.attachment.copy_link'.tr(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    final openButton = FilledButton.icon(
      onPressed: () => _openLink(context),
      style: FilledButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.sm,
        ),
      ),
      icon: const Icon(Icons.open_in_new_rounded, size: 18),
      label: Text(
        'notices.attachment.open_link'.tr(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            layout.isCompact ? spacing.md : spacing.lg,
            0,
            layout.isCompact ? spacing.md : spacing.lg,
            spacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: layout.iconBoxSize,
                    height: layout.iconBoxSize,
                    decoration: BoxDecoration(
                      color: colors.primarySurface,
                      borderRadius: BorderRadius.circular(spacing.radiusSm),
                    ),
                    child: Icon(
                      Icons.attach_file_rounded,
                      size: layout.iconSize,
                      color: colors.primary,
                    ),
                  ),
                  SizedBox(width: spacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'notices.attachment.sheet_title'.tr(),
                          style: textTheme.bodySmall,
                        ),
                        Text(
                          label,
                          style: textTheme.titleMedium?.copyWith(
                            fontSize: layout.cardTitleFontSize,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: spacing.md),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(spacing.sm),
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.circular(spacing.radiusSm),
                  border: Border.all(color: colors.divider),
                ),
                child: Text(
                  url,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
              SizedBox(height: spacing.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 340) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        openButton,
                        SizedBox(height: spacing.xs),
                        copyButton,
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: copyButton),
                      SizedBox(width: spacing.sm),
                      Expanded(child: openButton),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openLink(BuildContext context) async {
    final uri = Uri.tryParse(url);
    var launched = false;
    if (uri != null) {
      try {
        launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        launched = false;
      }
    }
    if (!context.mounted) return;
    Navigator.of(context).pop();
    if (!launched) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('notices.attachment.cannot_open'.tr()),
            persist: false,
          ),
        );
    }
  }
}
