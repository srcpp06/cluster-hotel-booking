import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

/// The 67px white list item used across search pages: a 40px rounded icon
/// box, a title + optional subtitle and an optional trailing widget.
class ListTileCard extends StatelessWidget {
  const ListTileCard({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.titleSpan,
    this.trailing,
    this.onTap,
    this.iconSize = 24,
    this.iconBackground = AppColors.greyscale15,
    this.iconColor = AppColors.greyscale75,
  });

  final String icon;
  final String title;
  final String? subtitle;

  /// Overrides [title] with rich text (bold search matches).
  final InlineSpan? titleSpan;
  final Widget? trailing;
  final VoidCallback? onTap;
  final double iconSize;
  final Color iconBackground;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12.r);
    return Container(
      constraints: BoxConstraints(minHeight: 67.w),
      decoration: BoxDecoration(color: AppColors.greyscale0, borderRadius: radius, boxShadow: AppShadows.small),
      // Figma strokes sit inside the frame, so they must not add to its size.
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: AppColors.greyscale30, width: .5),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(color: iconBackground, borderRadius: BorderRadius.circular(8.r)),
                  child: AppIcon(icon, size: iconSize, color: iconColor),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (titleSpan != null)
                        Text.rich(titleSpan!, style: AppTextStyles.paragraph1)
                      else
                        Text(title, style: AppTextStyles.paragraph1),
                      if (subtitle != null) ...[
                        SizedBox(height: 4.w),
                        Text(subtitle!, style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale75)),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[SizedBox(width: 16.w), trailing!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
