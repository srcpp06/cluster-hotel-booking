import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_icons.dart';
import 'app_icon.dart';

/// Floating rounded header card with a back chevron, title and subtitle
/// (e.g. "Terms & Conditions — Updated at 01 May 2025").
class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.title, this.subtitle, this.onBack, this.trailing});

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 0),
      child: Container(
        constraints: BoxConstraints(minHeight: 56.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: AppColors.greyscale0,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.greyscale30),
          boxShadow: AppShadows.xSmall,
        ),
        child: Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onBack ?? () => context.pop(),
              child: SizedBox.square(
                dimension: 24.r,
                child: AppIcon(AppIcons.chevronLeft, size: 24, color: AppColors.greyscale100),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.title1, maxLines: 1, overflow: TextOverflow.ellipsis),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: AppTextStyles.helper1.copyWith(color: AppColors.greyscale75, fontWeight: FontWeight.w400),
                    ),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
