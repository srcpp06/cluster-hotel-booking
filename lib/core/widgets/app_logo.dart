import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Logo mark + "Cluster" word-mark.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.iconSize = 32, this.vertical = false});

  /// Splash variant: 60px icon stacked above the name.
  const AppLogo.splash({super.key}) : iconSize = 60, vertical = true;

  final double iconSize;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final icon = SvgPicture.asset(AppAssets.logo, width: iconSize.r, height: iconSize.r);
    final name = Text(
      'Cluster',
      style: AppTextStyles.headline4.copyWith(color: vertical ? AppColors.greyscale150 : AppColors.greyscale100),
    );
    if (vertical) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          SizedBox(height: 6.w),
          name,
        ],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        SizedBox(width: 6.w),
        name,
      ],
    );
  }
}
