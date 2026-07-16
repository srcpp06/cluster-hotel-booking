import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StepTabItem extends StatelessWidget {
  final String text;
  final Color color;
  const StepTabItem({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(
            color: color,
            thickness: 8.h,
            radius: BorderRadius.circular(10.r),
          ),
          Text(
            text,
            style: context.textStyles.paragraph2.copyWith(
              color: context.appColors.greyscale75,
            ),
          ),
        ],
      ),
    );
  }
}