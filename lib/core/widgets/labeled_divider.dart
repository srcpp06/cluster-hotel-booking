import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// "—— or ——" divider.
class LabeledDivider extends StatelessWidget {
  const LabeledDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider(height: 1, thickness: 1, color: AppColors.greyscale30));
    return Row(
      children: [
        line,
        SizedBox(width: 12.w),
        Text(label, style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale400)),
        SizedBox(width: 12.w),
        line,
      ],
    );
  }
}
