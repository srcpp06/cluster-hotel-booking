import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import 'app_icon.dart';
import '../theme/app_shadows.dart';
import '../theme/app_text_styles.dart';
import '../constants/app_icons.dart';

/// The "Text Input" component: label row + 48px input + optional error row.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label,
    this.labelAction,
    this.controller,
    this.hintText,
    this.errorText,
    this.onChanged,
    this.prefix,
    this.suffix,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.readOnly = false,
    this.onTap,
    this.autofocus = false,
    this.focusNode,
    this.onSubmitted,
  });

  final String? label;

  /// Widget shown at the right side of the label (e.g. "Forgot Password?").
  final Widget? labelAction;
  final TextEditingController? controller;
  final String? hintText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? prefix;
  final Widget? suffix;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool autofocus;
  final FocusNode? focusNode;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final FocusNode _focus = widget.focusNode ?? FocusNode();
  late bool _obscure = widget.isPassword;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
  }

  void _onFocus() => setState(() {});

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;
    final focused = _focus.hasFocus;
    final borderColor = hasError
        ? AppColors.error90
        : focused
        ? AppColors.primary75
        : AppColors.greyscale30;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Expanded(child: Text(widget.label!, style: AppTextStyles.paragraph1)),
              if (widget.labelAction != null) widget.labelAction!,
            ],
          ),
          SizedBox(height: 6.w),
        ],
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.readOnly ? widget.onTap : _focus.requestFocus,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            constraints: BoxConstraints(minHeight: 48.w),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.greyscale5,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: borderColor),
              boxShadow: hasError
                  ? AppShadows.inputError
                  : focused
                  ? const [BoxShadow(color: AppColors.primary30, blurRadius: 5)]
                  : null,
            ),
            child: Row(
              children: [
                if (widget.prefix != null) ...[widget.prefix!, SizedBox(width: 10.w)],
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focus,
                    autofocus: widget.autofocus,
                    readOnly: widget.readOnly,
                    onTap: widget.onTap,
                    obscureText: _obscure,
                    obscuringCharacter: '•',
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    keyboardType: widget.keyboardType,
                    textInputAction: widget.textInputAction,
                    inputFormatters: widget.inputFormatters,
                    style: AppTextStyles.paragraph1,
                    cursorHeight: 18.w,
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: widget.hintText,
                      hintStyle: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75),
                    ),
                  ),
                ),
                if (widget.suffix != null) ...[SizedBox(width: 10.w), widget.suffix!],
                if (widget.isPassword) ...[
                  SizedBox(width: 10.w),
                  GestureDetector(
                    onTap: () => setState(() => _obscure = !_obscure),
                    child: SvgPicture.asset(
                      _obscure ? AppIcons.hide : AppIcons.show,
                      width: 24.r,
                      height: 24.r,
                      colorFilter: const ColorFilter.mode(AppColors.greyscale75, BlendMode.srcIn),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (hasError) ...[SizedBox(height: 6.w), FieldError(message: widget.errorText!)],
      ],
    );
  }
}

/// Red error row with the warning glyph, used below inputs.
class FieldError extends StatelessWidget {
  const FieldError({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppIcon(AppIcons.warning, size: 20, color: AppColors.error90),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(message, style: AppTextStyles.paragraph2.copyWith(color: AppColors.error90)),
        ),
      ],
    );
  }
}
