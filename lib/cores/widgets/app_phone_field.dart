import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/custom_country_selector_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// Davlat kodi tanlanadigan telefon maydoni (phone_form_field paketi asosida).
class AppPhoneField extends StatelessWidget {
  final String? label;
  final bool requiredMark;
  final Widget? labelTrailing;
  final PhoneController controller;
  final ValueChanged<PhoneNumber>? onChanged;
  final bool enabled;
  final bool verified;

  const AppPhoneField({
    super.key,
    this.label,
    this.requiredMark = false,
    this.labelTrailing,
    required this.controller,
    this.onChanged,
    this.enabled = true,
    this.verified = false,
  });

  /// Raqam to'g'ri kiritilganini tekshirish (formadan tashqarida).
  static bool isValid(PhoneNumber? n) =>
      n != null && n.nsn.isNotEmpty && n.isValid(type: PhoneNumberType.mobile);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            children: [
              Text(
                label!,
                style: context.textStyles.paragraph1.copyWith(
                  color: context.appColors.greyscale100,
                ),
              ),
              if (requiredMark)
                Text(
                  '  *',
                  style: context.textStyles.paragraph1.copyWith(
                    color: context.appColors.error90,
                  ),
                ),
              const Spacer(),
              ?labelTrailing,
            ],
          ),
          Gap(6.h),
        ],
        PhoneFormField(
          controller: controller,
          enabled: enabled,
          onChanged: onChanged,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          validator: PhoneValidator.compose([
            PhoneValidator.required(context, errorText: 'Enter your phone'),
            PhoneValidator.validMobile(
              context,
              errorText: 'Phone number is not valid',
            ),
          ]),
          countryButtonStyle: CountryButtonStyle(
            flagSize: 20.r,
            textStyle: context.textStyles.paragraph1.copyWith(
              color: context.appColors.greyscale100,
            ),
          ),
          countrySelectorNavigator: CustomCountrySelectorNavigator(
            searchAutofocus: false,
          ),
          style: context.textStyles.paragraph1.copyWith(
            color: context.appColors.greyscale100,
          ),
          decoration: InputDecoration(
            hintText: 'Input your phone',
            fillColor: enabled ? null : context.appColors.greyscale30,
            suffixIcon: verified
                ? Icon(
                    Icons.verified,
                    size: 20.r,
                    color: context.appColors.primary90,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
