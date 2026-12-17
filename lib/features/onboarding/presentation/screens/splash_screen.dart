import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:svg_flutter/svg_flutter.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  /// Sessiyani tiklaydi va qaysi sahifaga o'tishni hal qiladi:
  /// onboarding ko'rilmagan bo'lsa -> Onboarding, aks holda -> Home.
  Future<void> _start() async {
    final auth = context.read<AuthCubit>();
    final repo = context.read<AuthRepository>();
    await Future.wait([
      auth.restoreSession(),
      Future<void>.delayed(const Duration(milliseconds: 1200)),
    ]);
    final seen = await repo.isOnboardingSeen();
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      seen ? AppRoutes.home : AppRoutes.onboarding,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/logo/app_logo.svg',
              width: 46.r,
              height: 56.r,
            ),
            Gap(8.h),
            Text(
              'Cluster',
              style: context.textStyles.headline4.copyWith(
                color: context.appColors.greyscale100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
