import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Account / Review / Verification kabi bosqichlar indikatori.
/// [current] — nechta bosqich bajarilgan (0..steps.length).
class StepProgress extends StatelessWidget {
  final List<String> steps;
  final int current;

  const StepProgress({super.key, required this.steps, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.w,
      children: [
        for (var i = 0; i < steps.length; i++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: i < current
                        ? context.appColors.greyscale100
                        : context.appColors.greyscale30,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  steps[i],
                  style: context.textStyles.paragraph2.copyWith(
                    color: i < current
                        ? context.appColors.greyscale100
                        : context.appColors.greyscale75,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
