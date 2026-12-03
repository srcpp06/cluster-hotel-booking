import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/widgets/app_icon.dart';

/// 32×32 stepper button. "+" is outlined, "−" is flat; disabled glyphs turn light.
class CounterButton extends StatelessWidget {
  const CounterButton({super.key, required this.icon, required this.onTap, this.outlined = true});

  final String icon;
  final VoidCallback? onTap;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final radius = BorderRadius.circular(12.r);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32.r,
        height: 32.r,
        decoration: BoxDecoration(
          color: AppColors.greyscale0,
          borderRadius: radius,
          border: outlined ? Border.all(color: AppColors.greyscale30) : null,
          boxShadow: outlined ? AppShadows.xSmall : null,
        ),
        child: AppIcon(icon, size: 20, color: enabled ? AppColors.greyscale100 : AppColors.greyscale50),
      ),
    );
  }
}
