import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/step_progress.dart';
import '../../domain/entities/onboarding_slide.dart';
import '../../domain/repositories/onboarding_repository.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, this.initialPage = 0});

  final int initialPage;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _repo = sl<OnboardingRepository>();
  late final _slides = _repo.slides();
  late final _controller = PageController(initialPage: widget.initialPage);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await _repo.complete();
    if (mounted) context.go(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                itemBuilder: (_, i) => _SlideView(slide: _slides[i], index: i, total: _slides.length),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 16.w, 24.w, 24.w),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    AppButton.secondary(label: 'Skip', size: AppButtonSize.large, expand: false, onPressed: _finish),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: AppButton(label: 'Log in or Sign up', size: AppButtonSize.large, onPressed: _finish),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide, required this.index, required this.total});

  final OnboardingSlide slide;
  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 482 in Figma; shrinks on short screens so the copy always fits.
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 482.w),
            child: SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(slide.image, fit: BoxFit.cover, alignment: Alignment(slide.imageAlignment ?? 0, 0)),
                  const ColoredBox(color: Color(0x33000000)),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 16.w),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StepProgress(count: total, completed: index + 1),
              SizedBox(height: 12.w),
              const AppLogo(iconSize: 24),
              SizedBox(height: 12.w),
              Text(slide.title, style: AppTextStyles.headline3),
              SizedBox(height: 12.w),
              Text(slide.description, style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75)),
            ],
          ),
        ),
      ],
    );
  }
}
