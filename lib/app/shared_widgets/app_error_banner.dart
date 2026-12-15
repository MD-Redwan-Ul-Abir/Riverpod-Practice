import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../config/app_colors.dart';
import '../extensions/extensions.dart';
import 'my_container.dart';
import 'my_text.dart';

/// An inline error banner. Named [AppErrorBanner] to avoid clashing with
/// Flutter built-in [ErrorWidget].
class AppErrorBanner extends StatelessWidget {
  final String message;
  final VoidCallback? onClose;

  const AppErrorBanner({super.key, required this.message, this.onClose});

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      margin: EdgeInsets.only(bottom: 2.h),
      color: AppColors.error.withOpacityValue(0.1),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.error.withOpacityValue(0.3)),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppColors.error, size: 20.sp),
          SizedBox(width: 3.w),
          Expanded(
            child: MyText(
              title: message,
              size: 14.sp,
              color: AppColors.error,
              weight: FontWeight.w500,
            ),
          ),
          if (onClose != null) ...[
            SizedBox(width: 2.w),
            GestureDetector(
              onTap: onClose,
              child: Icon(Icons.close, color: AppColors.error, size: 18.sp),
            ),
          ],
        ],
      ),
    );
  }
}
