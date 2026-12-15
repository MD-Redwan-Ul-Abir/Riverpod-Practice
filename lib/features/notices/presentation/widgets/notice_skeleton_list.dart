import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final shimmerColor = isDark
        ? AppColors.cardDark
        : AppColors.lightGrey;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, _) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _SkeletonBox(width: 72, height: 22, color: shimmerColor),
                    const Spacer(),
                    _SkeletonBox(width: 80, height: 14, color: shimmerColor),
                  ],
                ),
                const SizedBox(height: 12),
                _SkeletonBox(width: 220, height: 18, color: shimmerColor),
                const SizedBox(height: 8),
                _SkeletonBox(
                  width: double.infinity,
                  height: 14,
                  color: shimmerColor,
                ),
                const SizedBox(height: 6),
                _SkeletonBox(width: 260, height: 14, color: shimmerColor),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({
    required this.width,
    required this.height,
    required this.color,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
