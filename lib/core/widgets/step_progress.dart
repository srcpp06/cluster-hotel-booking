import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Segmented progress bar with optional labels under each segment.
class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.count, required this.completed, this.labels});

  final int count;

  /// Number of segments drawn as active (dark).
  final int completed;
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: i < completed ? AppColors.greyscale100 : AppColors.greyscale30,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                if (labels != null) ...[
                  SizedBox(height: 4.w),
                  Text(
                    labels![i],
                    style: AppTextStyles.paragraph2.copyWith(
                      color: i < completed ? AppColors.greyscale100 : AppColors.greyscale75,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
