import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Akkauntni o'chirish: shartlarga rozilik -> OTP tasdiqlash -> o'chirish.
class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  bool _agree = false;

  static const _points = [
    'All your personal data will be permanently deleted.',
    'Your booking history and saved cards will be removed.',
    'Active bookings will not be refunded automatically.',
    'This action cannot be undone.',
  ];

  void _continue() {
    final user = context.read<AuthCubit>().state.user!;
    Navigator.pushNamed(
      context,
      AppRoutes.otp,
      arguments: OtpArgs(
        title: 'Delete Account',
        destination: user.email.isNotEmpty ? user.email : user.phone,
        onVerified: (ctx) async {
          await ctx.read<AuthCubit>().deleteAccount();
          if (!ctx.mounted) return;
          Navigator.pushNamedAndRemoveUntil(ctx, AppRoutes.home, (_) => false);
          showAppSnack(ctx, 'Your account has been deleted');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
          children: [
            const AppHeader(title: 'Delete Account'),
            Gap(24.h),
            AppCard(
              color: colors.error0,
              borderColor: colors.error25,
              shadow: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Before you delete',
                    style: context.textStyles.title1.copyWith(
                      color: colors.error100,
                    ),
                  ),
                  Gap(8.h),
                  for (final p in _points)
                    Padding(
                      padding: EdgeInsets.only(top: 6.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 18.r,
                            color: colors.error90,
                          ),
                          Gap(8.w),
                          Expanded(
                            child: Text(
                              p,
                              style: context.textStyles.paragraph1.copyWith(
                                color: colors.greyscale100,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Gap(16.h),
            AppCard(
              onTap: () => setState(() => _agree = !_agree),
              child: Row(
                children: [
                  Checkbox(
                    value: _agree,
                    activeColor: colors.greyscale200,
                    onChanged: (v) => setState(() => _agree = v ?? false),
                  ),
                  Expanded(
                    child: Text(
                      'I understand and agree to delete my account',
                      style: context.textStyles.paragraph1.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(24.h),
            AppButton(
              text: 'Delete Account',
              type: AppButtonType.danger,
              onPressed: _agree ? _continue : null,
            ),
          ],
        ),
      ),
    );
  }
}
