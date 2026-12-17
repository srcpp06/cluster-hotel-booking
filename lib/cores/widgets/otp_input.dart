import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// OTP kodining 6 ta katakchasi: kiritilgan raqamlar nuqta (●),
/// oxirgi kiritilgan raqam esa bir lahzaga ko'rinadi (Figma'dagidek).
class OtpDots extends StatelessWidget {
  final String code;
  final int length;
  final bool hasError;

  const OtpDots({
    super.key,
    required this.code,
    this.length = 6,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: hasError ? colors.error0 : colors.greyscale05,
        borderRadius: BorderRadius.circular(12.r),
        border: hasError ? Border.all(color: colors.error90) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(length, (i) {
          final filled = i < code.length;
          final isLast = i == code.length - 1;
          if (filled && isLast) {
            return SizedBox(
              width: 12.r,
              child: Text(
                code[i],
                textAlign: TextAlign.center,
                style: context.textStyles.title2.copyWith(
                  color: colors.greyscale200,
                ),
              ),
            );
          }
          return Container(
            width: 12.r,
            height: 12.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled ? colors.greyscale200 : Colors.transparent,
              border: filled ? null : Border.all(color: colors.greyscale50),
            ),
          );
        }),
      ),
    );
  }
}

/// Ekrandagi raqamli klaviatura (1..9, 0, o'chirish).
class NumericKeypad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  const NumericKeypad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    Widget key(Widget child, VoidCallback onTap) => Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(100.r),
        onTap: onTap,
        child: SizedBox(
          height: 56.h,
          child: Center(child: child),
        ),
      ),
    );
    Widget digit(String d) => key(
      Text(
        d,
        style: context.textStyles.headline4.copyWith(
          fontWeight: FontWeight.w400,
          color: context.appColors.greyscale100,
        ),
      ),
      () => onDigit(d),
    );

    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 16.h),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.appColors.greyscale30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in const [
            ['1', '2', '3'],
            ['4', '5', '6'],
            ['7', '8', '9'],
          ])
            Row(children: row.map(digit).toList()),
          Row(
            children: [
              const Expanded(child: SizedBox()),
              digit('0'),
              key(
                Icon(
                  Icons.backspace_outlined,
                  size: 22.r,
                  color: context.appColors.greyscale100,
                ),
                onBackspace,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
