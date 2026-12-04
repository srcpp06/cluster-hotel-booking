import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_icons.dart';
import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

/// The booking-flow "Topbar": 56px floating card (radius 16, 0.5 hairline,
/// small shadow) with a 40px back button, title (+ optional helper line)
/// and up to a few 40px trailing actions.
class PageTopBar extends StatelessWidget {
  const PageTopBar({super.key, required this.title, this.subtitle, this.onBack, this.actions = const []});

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 56.w),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppShadows.small,
      ),
      // Figma strokes sit inside the 56px box.
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.greyscale30, width: .5),
      ),
      child: Row(
        children: [
          TopBarButton(icon: AppIcons.chevronLeft, onTap: onBack ?? () => context.pop()),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.title1, maxLines: 1, overflow: TextOverflow.ellipsis),
                if (subtitle != null)
                  Text(subtitle!, style: AppTextStyles.helper1.copyWith(color: AppColors.greyscale75)),
              ],
            ),
          ),
          for (final a in actions) ...[SizedBox(width: 8.w), a],
        ],
      ),
    );
  }
}

/// Borderless 40×40 icon button with a 20px glyph used inside top bars.
class TopBarButton extends StatelessWidget {
  const TopBarButton({super.key, required this.icon, required this.onTap, this.color = AppColors.greyscale100});

  final String icon;
  final VoidCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.greyscale0,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onTap,
        child: SizedBox.square(
          dimension: 40.r,
          child: AppIcon(icon, size: 20, color: color),
        ),
      ),
    );
  }
}
