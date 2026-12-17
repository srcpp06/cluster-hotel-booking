import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:svg_flutter/svg_flutter.dart';

/// Label + TextFormField. Parol maydoni bo'lsa ko'z tugmasi o'zi boshqariladi
/// (har bir maydonning o'z holati bor — shuning uchun StatefulWidget).
class AppTextField extends StatefulWidget {
  final String? label;
  final bool requiredMark;
  final Widget? labelTrailing;
  final String hintText;
  final TextEditingController? controller;
  final String? initialValue;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final bool isPassword;
  final bool readOnly;
  final bool verified;
  final IconData? prefixIcon;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onTap;
  final String? helperText;
  final TextInputAction? textInputAction;

  const AppTextField({
    super.key,
    this.label,
    this.requiredMark = false,
    this.labelTrailing,
    required this.hintText,
    this.controller,
    this.initialValue,
    this.validator,
    this.onChanged,
    this.isPassword = false,
    this.readOnly = false,
    this.verified = false,
    this.prefixIcon,
    this.suffix,
    this.keyboardType,
    this.inputFormatters,
    this.onTap,
    this.helperText,
    this.textInputAction,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Text(
                widget.label!,
                style: context.textStyles.paragraph1.copyWith(
                  color: colors.greyscale100,
                ),
              ),
              if (widget.requiredMark)
                Text(
                  '  *',
                  style: context.textStyles.paragraph1.copyWith(
                    color: colors.error90,
                  ),
                ),
              const Spacer(),
              ?widget.labelTrailing,
            ],
          ),
          Gap(6.h),
        ],
        TextFormField(
          controller: widget.controller,
          initialValue: widget.controller == null ? widget.initialValue : null,
          obscureText: _obscure,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          keyboardType: widget.keyboardType,
          inputFormatters: widget.inputFormatters,
          textInputAction: widget.textInputAction ?? TextInputAction.next,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: widget.validator,
          onChanged: widget.onChanged,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          style: context.textStyles.paragraph1.copyWith(
            color: colors.greyscale100,
          ),
          errorBuilder: (context, errorText) => Row(
            children: [
              SvgPicture.asset(
                'assets/icons/warning.svg',
                width: 16.r,
                height: 16.r,
                colorFilter: ColorFilter.mode(colors.error90, BlendMode.srcIn),
              ),
              Gap(6.w),
              Expanded(
                child: Text(
                  errorText,
                  style: context.textStyles.paragraph2.copyWith(
                    color: colors.error90,
                  ),
                ),
              ),
            ],
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            fillColor: widget.readOnly ? colors.greyscale30 : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 14.h,
            ),
            prefixIcon: widget.prefixIcon == null
                ? null
                : Icon(
                    widget.prefixIcon,
                    size: 20.r,
                    color: colors.greyscale75,
                  ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: SvgPicture.asset(
                      _obscure
                          ? 'assets/icons/visiblity_of.svg'
                          : 'assets/icons/visiblity.svg',
                      colorFilter: ColorFilter.mode(
                        colors.greyscale75,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : widget.verified
                ? Icon(Icons.verified, size: 20.r, color: colors.primary90)
                : widget.suffix,
          ),
        ),
        if (widget.helperText != null) ...[
          Gap(6.h),
          Text(
            widget.helperText!,
            style: context.textStyles.paragraph2.copyWith(
              color: colors.greyscale100,
            ),
          ),
        ],
      ],
    );
  }
}
