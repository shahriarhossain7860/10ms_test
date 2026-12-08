import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_responsive.dart';
import 'package:notice_101/core/theme/app_theme.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final layout = AppLayout.of(context);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final fill = Color.lerp(
          colors.skeletonBase,
          colors.skeletonHighlight,
          Curves.easeInOut.transform(_controller.value),
        )!;

        return ListView.separated(
          key: const Key('notices_skeleton_list'),
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            layout.pagePadding,
            spacing.xs,
            layout.pagePadding,
            spacing.xl,
          ),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) =>
              SizedBox(height: layout.isCompact ? spacing.sm + 2 : spacing.md),
          itemBuilder: (_, index) => _SkeletonRow(
            color: fill,
            avatarSize: layout.iconBoxSize + 6,
            secondaryWidthFactor: index.isEven ? 0.56 : 0.44,
          ),
        );
      },
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({
    required this.color,
    required this.avatarSize,
    required this.secondaryWidthFactor,
  });

  final Color color;
  final double avatarSize;
  final double secondaryWidthFactor;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(spacing.radiusSm + 2),
          ),
        ),
        SizedBox(width: spacing.sm + 2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 14,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(spacing.radiusFull),
                ),
              ),
              SizedBox(height: spacing.xs + 2),
              FractionallySizedBox(
                widthFactor: secondaryWidthFactor,
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(spacing.radiusFull),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
