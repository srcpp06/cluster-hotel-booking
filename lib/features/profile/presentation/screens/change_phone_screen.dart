import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_phone_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// Telefon raqamini o'zgartirish: yangi raqam -> OTP -> saqlash.
class ChangePhoneScreen extends StatefulWidget {
  const ChangePhoneScreen({super.key});

  @override
  State<ChangePhoneScreen> createState() => _ChangePhoneScreenState();
}

class _ChangePhoneScreenState extends State<ChangePhoneScreen> {
  final _phone = PhoneController();

  @override
  void initState() {
    super.initState();
    _phone.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _continue() {
    final number = _phone.value.international;
    Navigator.pushNamed(
      context,
      AppRoutes.otp,
      arguments: OtpArgs(
        title: 'Verify Phone',
        destination: number,
        onVerified: (ctx) async {
          final auth = ctx.read<AuthCubit>();
          await auth.updateProfile(auth.state.user!.copyWith(phone: number));
          if (!ctx.mounted) return;
          Navigator.popUntil(
            ctx,
            (r) => r.settings.name == AppRoutes.editProfile,
          );
          showAppSnack(ctx, 'Phone number updated');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'Change Phone'),
            Gap(24.h),
            Text(
              'Input your new phone number. We will send an OTP code to verify it.',
              style: context.textStyles.paragraph1.copyWith(
                color: context.appColors.greyscale75,
              ),
            ),
            Gap(16.h),
            AppPhoneField(
              label: 'New Phone',
              requiredMark: true,
              controller: _phone,
            ),
            Gap(24.h),
            AppButton(
              text: 'Continue',
              onPressed: AppPhoneField.isValid(_phone.value) ? _continue : null,
            ),
          ],
        ),
      ),
    );
  }
}
