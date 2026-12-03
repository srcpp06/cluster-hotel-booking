import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/countries.dart';
import 'app_text_field.dart';
import 'country_code_sheet.dart';

/// Phone input with a tappable country-code prefix (flag + dial code).
class PhoneField extends StatelessWidget {
  const PhoneField({
    super.key,
    required this.country,
    required this.onCountryChanged,
    this.controller,
    this.onChanged,
    this.errorText,
    this.label = 'Phone',
    this.showChevron = true,
  });

  final Country country;
  final ValueChanged<Country> onCountryChanged;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final String? label;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      controller: controller,
      onChanged: onChanged,
      errorText: errorText,
      hintText: 'Input your phone',
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(14)],
      prefix: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          final picked = await showCountryCodeSheet(context, selected: country);
          if (picked != null) onCountryChanged(picked);
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            RoundFlag(country.isoCode),
            SizedBox(width: 6.w),
            Text(country.dialCode, style: AppTextStyles.paragraph1),
            if (showChevron) ...[
              SizedBox(width: 2.w),
              Icon(Symbols.keyboard_arrow_down_rounded, size: 20.r, color: AppColors.greyscale75),
            ],
          ],
        ),
      ),
    );
  }
}
