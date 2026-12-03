import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import 'app_icon.dart';

/// 40×40 white rounded button with a hairline border (close / back / like).
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 40,
    this.iconSize = 24,
    this.iconColor = AppColors.greyscale100,
    this.badge = false,
  });

  final String icon;
  final VoidCallback? onPressed;
  final double size;
  final double iconSize;
  final Color iconColor;

  /// Shows the small red dot used on the notification bell.
  final bool badge;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12.r);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size.r,
          height: size.r,
          decoration: BoxDecoration(
            color: AppColors.greyscale0,
            borderRadius: radius,
            border: Border.all(color: AppColors.greyscale30),
            boxShadow: AppShadows.xSmall,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: radius,
              onTap: onPressed,
              child: AppIcon(icon, size: iconSize, color: iconColor),
            ),
          ),
        ),
        if (badge)
          Positioned(
            top: -2.r,
            right: -2.r,
            child: Container(
              width: 8.r,
              height: 8.r,
              decoration: const BoxDecoration(color: Color(0xFFFF0000), shape: BoxShape.circle),
            ),
          ),
      ],
    );
  }
}
