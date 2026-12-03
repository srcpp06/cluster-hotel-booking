import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_icons.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

/// Title 1 heading with an optional green "View more ›" link.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.onViewMore, this.actionLabel = 'View more'});

  final String title;
  final String actionLabel;
  final VoidCallback? onViewMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(title, style: AppTextStyles.title1)),
        if (onViewMore != null)
          GestureDetector(
            onTap: onViewMore,
            child: Row(
              children: [
                Text(actionLabel, style: AppTextStyles.title2.copyWith(color: AppColors.primary75)),
                SizedBox(width: 6.w),
                const AppIcon(AppIcons.chevronRight, size: 20, color: AppColors.primary75),
              ],
            ),
          ),
      ],
    );
  }
}
