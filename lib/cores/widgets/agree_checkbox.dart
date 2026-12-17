import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// "I agree to Terms & Conditions and Privacy Policy for ..." kartochkasi.
class AgreeCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String suffix;

  const AgreeCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.suffix = 'for sign up',
  });

  @override
  Widget build(BuildContext context) {
    final base = context.textStyles.paragraph1.copyWith(
      color: context.appColors.greyscale100,
    );
    final link = context.textStyles.title2.copyWith(
      color: context.appColors.primary90,
    );
    return AppCard(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 24.r,
            child: Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: context.appColors.greyscale200,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          Gap(12.w),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: base,
                children: [
                  const TextSpan(text: 'I agree to '),
                  TextSpan(
                    text: 'Terms & Conditions',
                    style: link,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () =>
                          Navigator.pushNamed(context, AppRoutes.terms),
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: link,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () =>
                          Navigator.pushNamed(context, AppRoutes.privacy),
                  ),
                  TextSpan(text: ' $suffix'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
