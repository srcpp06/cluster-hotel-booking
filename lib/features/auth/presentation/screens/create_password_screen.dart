import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_text_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CreatePasswordScreen extends StatefulWidget {
  final String email;

  const CreatePasswordScreen({super.key, required this.email});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _password.addListener(() => setState(() {}));
    _confirm.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool get _valid =>
      AppValidators.password(_password.text) == null &&
      _confirm.text == _password.text;

  Future<void> _create() async {
    setState(() => _loading = true);
    await context.read<AuthRepository>().resetPassword(
      widget.email,
      _password.text,
    );
    if (!mounted) return;
    setState(() => _loading = false);
    await showSuccessSheet(
      context,
      title: 'New password successfully created',
      message: 'Get started to log in',
      buttonText: 'Log In',
    );
    if (!mounted) return;
    Navigator.popUntil(
      context,
      (r) => r.settings.name == AppRoutes.signIn || r.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          children: [
            Gap(24.h),
            const BrandHeader(),
            Gap(16.h),
            Text(
              'Create New Password',
              style: context.textStyles.headline3.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Gap(16.h),
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: colors.greyscale05,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(Icons.alternate_email, color: colors.greyscale100),
                  Gap(16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your email',
                        style: context.textStyles.title2.copyWith(
                          color: colors.greyscale100,
                        ),
                      ),
                      Text(
                        widget.email,
                        style: context.textStyles.paragraph1.copyWith(
                          color: colors.greyscale100,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Gap(16.h),
            AppTextField(
              label: 'New Password',
              hintText: 'Input new password',
              controller: _password,
              isPassword: true,
              validator: AppValidators.password,
            ),
            Gap(16.h),
            AppTextField(
              label: 'Confirm New Password',
              hintText: 'Input new password',
              controller: _confirm,
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: AppValidators.confirmPassword(() => _password.text),
            ),
            Gap(16.h),
            AppButton(
              text: 'Create New Password',
              isLoading: _loading,
              onPressed: _valid ? _create : null,
            ),
          ],
        ),
      ),
    );
  }
}
