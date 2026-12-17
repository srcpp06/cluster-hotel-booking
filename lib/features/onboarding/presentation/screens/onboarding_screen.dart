import 'dart:async';

import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class _Slide {
  final String image;
  final String title;
  final String text;
  const _Slide(this.image, this.title, this.text);
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _slides = [
    _Slide(
      'assets/images/onboarding_1.jpg',
      'Quality time with Family in comfort stay and safe',
      'Create unforgettable memories with your loved ones in a place that '
          'offers both comfort and safety.',
    ),
    _Slide(
      'assets/images/onboarding_2.jpg',
      'Your Perfect Stay for Every Business Journey',
      'Enjoy a seamless blend of comfort, convenience, and productivity '
          'designed to support your business trip.',
    ),
    _Slide(
      'assets/images/onboarding_3.jpg',
      'Experience Comfort and Independence',
      'Relax, recharge, and embrace the freedom of traveling solo with a '
          'comfortable and secure environment just for you.',
    ),
  ];

  final _controller = PageController();
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Slaydlar avtomatik almashadi (Figma'dagi progress chiziqlari kabi)
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      final next = (_index + 1) % _slides.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish(String route) async {
    await context.read<AuthRepository>().setOnboardingSeen();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
    if (route != AppRoutes.home) Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final imageHeight = MediaQuery.sizeOf(context).height * .56;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _slides.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                final s = _slides[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      s.image,
                      height: imageHeight,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Gap(24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Progress(index: i, count: _slides.length),
                          Gap(14.h),
                          AppLogo(
                            size: 24.r,
                            style: context.textStyles.title1.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                              color: context.appColors.greyscale100,
                            ),
                          ),
                          Gap(12.h),
                          Text(
                            s.title,
                            style: context.textStyles.headline4.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.appColors.greyscale100,
                            ),
                          ),
                          Gap(12.h),
                          Text(
                            s.text,
                            style: context.textStyles.paragraph1.copyWith(
                              color: context.appColors.greyscale75,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 16.h),
              child: Row(
                children: [
                  AppButton.outline(
                    text: 'Skip',
                    width: 84.w,
                    onPressed: () => _finish(AppRoutes.home),
                  ),
                  Gap(12.w),
                  Expanded(
                    child: AppButton(
                      text: 'Log in or Sign up',
                      onPressed: () => _finish(AppRoutes.signIn),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  final int index;
  final int count;

  const _Progress({required this.index, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.w,
      children: List.generate(
        count,
        (i) => Expanded(
          child: Container(
            height: 6.h,
            decoration: BoxDecoration(
              color: i <= index
                  ? context.appColors.greyscale100
                  : context.appColors.greyscale30,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        ),
      ),
    );
  }
}
