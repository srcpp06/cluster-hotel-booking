import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class RegisteredScreen extends StatelessWidget {
  final AppUser user;

  const RegisteredScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isEmail = user.email.isNotEmpty;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          children: [
            Gap(24.h),
            const BrandHeader(),
            Gap(16.h),
            Text(
              'Sign Up',
              style: context.textStyles.headline3.copyWith(
                color: colors.greyscale100,
              ),
            ),
            Gap(16.h),
            AppCard(
              color: colors.greyscale05,
              shadow: false,
              borderColor: colors.greyscale15,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'You are registered',
                    style: context.textStyles.title1.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                  Text(
                    'Please review your data in below',
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                  const DashedDivider(),
                  InfoRow(
                    icon: isEmail
                        ? Icons.alternate_email
                        : Icons.phone_outlined,
                    label: isEmail ? 'Email' : 'Phone',
                    value: isEmail
                        ? AppFormatters.maskEmail(user.email)
                        : user.phone,
                  ),
                ],
              ),
            ),
            Gap(16.h),
            AppButton(
              text: 'Log In',
              onPressed: () async {
                await context.read<AuthCubit>().login(user);
                if (!context.mounted) return;
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (_) => false,
                );
              },
            ),
            Gap(16.h),
            AppButton.outline(
              text: 'Sign Up New Account',
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, AppRoutes.signUp),
            ),
          ],
        ),
      ),
    );
  }
}
