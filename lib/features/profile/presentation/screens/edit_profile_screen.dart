import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_text_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _user = context.read<AuthCubit>().state.user!;
  late final _first = TextEditingController(text: _user.firstName);
  late final _last = TextEditingController(text: _user.lastName);
  final _oldPass = TextEditingController();
  final _newPass = TextEditingController();
  final _confirm = TextEditingController();
  bool _showPassword = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    for (final c in [_first, _last, _oldPass, _newPass, _confirm]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [_first, _last, _oldPass, _newPass, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _passwordFilled =>
      _oldPass.text.isNotEmpty ||
      _newPass.text.isNotEmpty ||
      _confirm.text.isNotEmpty;

  bool get _valid =>
      _first.text.trim().isNotEmpty &&
      _last.text.trim().isNotEmpty &&
      (!_passwordFilled ||
          (_oldPass.text.isNotEmpty &&
              AppValidators.password(_newPass.text) == null &&
              _confirm.text == _newPass.text));

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final auth = context.read<AuthCubit>();
      if (_passwordFilled) {
        await context.read<AuthRepository>().changePassword(
          _user.email,
          _oldPass.text,
          _newPass.text,
        );
      }
      await auth.updateProfile(
        auth.state.user!.copyWith(
          firstName: _first.text.trim(),
          lastName: _last.text.trim(),
        ),
      );
      if (!mounted) return;
      showAppSnack(context, 'Profile updated');
      Navigator.pop(context);
    } on AuthException catch (e) {
      if (mounted) showAppSnack(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final phone = context.select((AuthCubit c) => c.state.user?.phone ?? '');
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'Edit Profile'),
            Gap(24.h),
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: () => showAppSnack(
                  context,
                  'Photo upload is not available in demo',
                ),
                child: Stack(
                  children: [
                    AppImage(
                      'assets/images/avatar.jpg',
                      width: 80.r,
                      height: 80.r,
                      radius: 100,
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: EdgeInsets.all(5.r),
                        decoration: BoxDecoration(
                          color: colors.primary90,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: colors.greyscale0,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          Icons.edit,
                          size: 14.r,
                          color: colors.greyscale0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Gap(16.h),
            Text(
              'Personal Info',
              style: context.textStyles.title1.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Gap(12.h),
            Row(
              spacing: 12.w,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppTextField(
                    label: 'First Name',
                    requiredMark: true,
                    hintText: 'First name',
                    controller: _first,
                    validator: AppValidators.required,
                  ),
                ),
                Expanded(
                  child: AppTextField(
                    label: 'Last Name',
                    requiredMark: true,
                    hintText: 'Last name',
                    controller: _last,
                    validator: AppValidators.required,
                  ),
                ),
              ],
            ),
            if (_user.email.isNotEmpty) ...[
              Gap(16.h),
              AppTextField(
                label: 'Email',
                requiredMark: true,
                hintText: '',
                initialValue: _user.email,
                readOnly: true,
                verified: true,
                helperText: 'Your email cannot to change',
              ),
            ],
            Gap(16.h),
            AppTextField(
              key: ValueKey(phone),
              label: 'Phone',
              requiredMark: true,
              labelTrailing: LinkText(
                'Want change?',
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.changePhone),
              ),
              hintText: 'No phone number',
              initialValue: phone,
              readOnly: true,
              verified: phone.isNotEmpty,
            ),
            Divider(height: 40.h, color: colors.greyscale30),
            InkWell(
              onTap: () => setState(() => _showPassword = !_showPassword),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Want to change password?',
                      style: context.textStyles.title1.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                  ),
                  Icon(
                    _showPassword
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: colors.greyscale75,
                  ),
                ],
              ),
            ),
            if (_showPassword) ...[
              Gap(16.h),
              AppTextField(
                label: 'Current Password',
                hintText: 'Input current password',
                controller: _oldPass,
                isPassword: true,
              ),
              Gap(16.h),
              AppTextField(
                label: 'New Password',
                hintText: 'Input new password',
                controller: _newPass,
                isPassword: true,
                validator: AppValidators.password,
              ),
              Gap(16.h),
              AppTextField(
                label: 'Confirm New Password',
                hintText: 'Input new password',
                controller: _confirm,
                isPassword: true,
                validator: AppValidators.confirmPassword(() => _newPass.text),
              ),
            ],
            Gap(24.h),
            AppButton(
              text: 'Save Change',
              isLoading: _saving,
              onPressed: _valid ? _save : null,
            ),
            Gap(16.h),
            AppButton(
              text: 'Delete Account',
              type: AppButtonType.danger,
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.deleteAccount),
            ),
          ],
        ),
      ),
    );
  }
}
