import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../constants/app_icons.dart';
import 'app_icon.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({super.key, required this.value, required this.onChanged, this.size = 20});

  final bool value;
  final ValueChanged<bool> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: size.r,
        height: size.r,
        decoration: BoxDecoration(
          color: value ? AppColors.greyscale200 : AppColors.greyscale0,
          borderRadius: BorderRadius.circular(4.r),
          border: value ? null : Border.all(color: AppColors.greyscale50),
        ),
        child: value ? AppIcon(AppIcons.check, size: (size - 4), color: AppColors.greyscale0) : null,
      ),
    );
  }
}
