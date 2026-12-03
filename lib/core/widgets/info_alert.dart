import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_icons.dart';
import 'app_icon.dart';

/// Light-green "Alert" box (e.g. "Check your email").
class InfoAlert extends StatelessWidget {
  const InfoAlert({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.onClose,
    this.background = AppColors.success0,
  });

  final String icon;
  final String title;
  final String? message;
  final VoidCallback? onClose;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIcon(icon, size: 24, color: AppColors.greyscale100),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.title2),
                if (message != null) ...[SizedBox(height: 6.w), Text(message!, style: AppTextStyles.paragraph1)],
              ],
            ),
          ),
          if (onClose != null) ...[
            SizedBox(width: 16.w),
            GestureDetector(
              onTap: onClose,
              child: AppIcon(AppIcons.close, size: 20, color: AppColors.greyscale100),
            ),
          ],
        ],
      ),
    );
  }
}
