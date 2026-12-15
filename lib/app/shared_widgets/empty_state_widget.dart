import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../config/app_colors.dart';
import 'my_text.dart';

/// A centered empty-state placeholder. Pass any [icon] widget (Icon, image, etc.).
class EmptyStateWidget extends StatelessWidget {
  final String message;
  final Widget? icon;

  const EmptyStateWidget({super.key, required this.message, this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ??
              Icon(Icons.inbox_outlined,
                  size: 64, color: AppColors.iconColor),
          SizedBox(height: 3.h),
          MyText(
            title: message,
            size: 16.sp,
            weight: FontWeight.w500,
            color: AppColors.hint,
            align: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
