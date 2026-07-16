import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:svg_flutter/svg.dart';

class InputWidget extends StatelessWidget {
  final bool isPasswordField;
  final String hintText;
  final bool state;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String?> validator;
  final GlobalKey<FormFieldState> fieldKey;
  final VoidCallback? OnPressed;
  const InputWidget({
    super.key,
    this.state = false,
    required this.controller,
    required this.onChanged,
    required this.hintText,
    this.OnPressed,
    this.isPasswordField = false,
    required this.validator,
    required this.fieldKey,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: fieldKey,
      focusNode: FocusNode()..addListener(() {}),
      obscureText: state,
      errorBuilder: (context, errorText) {
        return Transform.translate(
          offset: Offset(-17.w, 0),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/warning.svg',
                width: 20.r,
                height: 20.r,
                colorFilter: ColorFilter.mode(
                  context.appColors.error90,
                  BlendMode.srcIn,
                ),
              ),
              Gap(6.w),
              Text(
                errorText,
                style: context.textStyles.paragraph2.copyWith(
                  color: context.appColors.error90,
                ),
              ),
            ],
          ),
        );
      },
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        suffixIcon: isPasswordField
            ? IconButton(
                onPressed: OnPressed,
                icon: SvgPicture.asset(
                  state
                      ? 'assets/icons/visiblity_of.svg'
                      : 'assets/icons/visiblity.svg',
                  colorFilter: ColorFilter.mode(
                    context.appColors.greyscale75,
                    .srcIn,
                  ),
                ),
              )
            : null,
      ),
      validator: validator,
    );
  }
}
