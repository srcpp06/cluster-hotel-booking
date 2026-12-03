import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_icon.dart';

/// Floating 40px green "View in Map" / "View in List" button.
class FloatingPillButton extends StatelessWidget {
  const FloatingPillButton({super.key, required this.icon, required this.label, required this.onTap});

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary75,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onTap,
        child: Container(
          height: 40.w,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon, size: 20, color: AppColors.greyscale0),
              SizedBox(width: 8.w),
              Text(label, style: AppTextStyles.title2.copyWith(color: AppColors.greyscale0)),
            ],
          ),
        ),
      ),
    );
  }
}
