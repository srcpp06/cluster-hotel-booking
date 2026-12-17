import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/agree_checkbox.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_phone_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_text_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/segmented_tabs.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/step_progress.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/widgets/social_login_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// Ro'yxatdan o'tish: 1) Account (forma) -> 2) Review (tasdiqlash)
/// -> 3) Verification (OTP sahifasi) -> Registered.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const _steps = ['Account', 'Review', 'Verification'];

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = PhoneController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  int _tab = 0;
  bool _reviewStep = false;
  bool _agree = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    for (final c in [_name, _email, _password, _confirm]) {
      c.addListener(_refresh);
    }
    _phone.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    for (final c in [_name, _email, _password, _confirm]) {
      c.dispose();
    }
    _phone.dispose();
    super.dispose();
  }

  bool get _isValid =>
      AppValidators.validateName(_name.text) == null &&
      (_tab == 0
          ? AppValidators.email(_email.text) == null
          : AppPhoneField.isValid(_phone.value)) &&
      AppValidators.password(_password.text) == null &&
      _confirm.text == _password.text;

  String get _identifier =>
      _tab == 0 ? _email.text.trim() : _phone.value.international;

  AppUser get _user {
    final parts = _name.text.trim().split(RegExp(r'\s+'));
    return AppUser(
      firstName: parts.first,
      lastName: parts.skip(1).join(' '),
      email: _tab == 0 ? _email.text.trim() : '',
      phone: _tab == 1 ? _phone.value.international : '',
    );
  }

  void _toReview() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _reviewStep = true);
  }

  Future<void> _continue() async {
    setState(() => _loading = true);
    final repo = context.read<AuthRepository>();
    try {
      await repo.ensureAvailable(_identifier);
      if (!mounted) return;
      final user = _user;
      final password = _password.text;
      Navigator.pushNamed(
        context,
        AppRoutes.otp,
        arguments: OtpArgs(
          title: 'Sign Up',
          destination: _identifier,
          showDestination: false,
          steps: _steps,
          currentStep: 2,
          onVerified: (ctx) async {
            await repo.register(user: user, password: password);
            if (!ctx.mounted) return;
            Navigator.pushNamedAndRemoveUntil(
              ctx,
              AppRoutes.registered,
              (r) => r.settings.name == AppRoutes.home || r.isFirst,
              arguments: user,
            );
          },
        ),
      );
    } on AuthException catch (e) {
      if (mounted) showAppSnack(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return PopScope(
      canPop: !_reviewStep,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _reviewStep = false);
      },
      child: Scaffold(
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              children: [
                Gap(24.h),
                BrandHeader(
                  onClose: _reviewStep
                      ? null
                      : () => Navigator.maybePop(context),
                ),
                Gap(16.h),
                Row(
                  children: [
                    if (_reviewStep) ...[
                      AppIconButton(
                        icon: Icons.arrow_back,
                        onTap: () => setState(() => _reviewStep = false),
                      ),
                      Gap(12.w),
                    ],
                    Text(
                      'Sign Up',
                      style: context.textStyles.headline3.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                  ],
                ),
                Gap(16.h),
                StepProgress(steps: _steps, current: _reviewStep ? 1 : 0),
                Gap(16.h),
                if (_reviewStep) ..._review(context) else ..._account(context),
                Gap(24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _account(BuildContext context) => [
    SegmentedTabs(
      items: const ['Email', 'Phone'],
      selectedIndex: _tab,
      onChanged: (i) => setState(() => _tab = i),
    ),
    Gap(16.h),
    AppTextField(
      label: 'Name',
      hintText: 'Input your name',
      controller: _name,
      validator: AppValidators.validateName,
    ),
    Gap(16.h),
    if (_tab == 0)
      AppTextField(
        label: 'Email',
        hintText: 'Input your email',
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        validator: AppValidators.email,
      )
    else
      AppPhoneField(label: 'Phone', controller: _phone),
    Gap(16.h),
    AppTextField(
      label: 'Password',
      hintText: 'Input password',
      controller: _password,
      isPassword: true,
      validator: AppValidators.password,
    ),
    Gap(16.h),
    AppTextField(
      label: 'Confirm Password',
      hintText: 'Input password',
      controller: _confirm,
      isPassword: true,
      textInputAction: TextInputAction.done,
      validator: AppValidators.confirmPassword(() => _password.text),
    ),
    Gap(16.h),
    AppButton(text: 'Sign Up', onPressed: _isValid ? _toReview : null),
    Gap(16.h),
    const OrDivider('or'),
    Gap(16.h),
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final icon in ['google', 'facebook', 'apple'])
          SocialLoginButton(
            imageUrl: 'assets/icons/$icon.svg',
            onPressed: () => showAppSnack(
              context,
              'Social sign up uses Log In page in demo',
            ),
          ),
      ],
    ),
    Gap(16.h),
    const OrDivider('Already have account?'),
    Gap(16.h),
    AppButton.outline(
      text: 'Log In',
      onPressed: () =>
          Navigator.pushReplacementNamed(context, AppRoutes.signIn),
    ),
  ];

  List<Widget> _review(BuildContext context) {
    final colors = context.appColors;
    return [
      AppCard(
        color: colors.greyscale05,
        shadow: false,
        borderColor: colors.greyscale15,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Review',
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
              icon: Icons.person_outline,
              label: 'Name',
              value: _name.text.trim(),
            ),
            InfoRow(
              icon: _tab == 0 ? Icons.alternate_email : Icons.phone_outlined,
              label: _tab == 0 ? 'Email' : 'Phone',
              value: _identifier,
            ),
            Gap(12.h),
            AppButton.outline(
              text: 'Edit',
              height: 40.h,
              onPressed: () => setState(() => _reviewStep = false),
            ),
          ],
        ),
      ),
      Gap(16.h),
      AgreeCheckbox(
        value: _agree,
        onChanged: (v) => setState(() => _agree = v),
      ),
      Gap(16.h),
      AppButton(
        text: 'Continue',
        isLoading: _loading,
        onPressed: _agree ? _continue : null,
      ),
    ];
  }
}
