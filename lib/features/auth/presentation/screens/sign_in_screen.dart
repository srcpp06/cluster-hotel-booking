import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_phone_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_text_field.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/segmented_tabs.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/entities/app_user.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/otp_screen.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/widgets/social_login_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phone_form_field/phone_form_field.dart';

class SignInScreen extends StatefulWidget {
  /// true bo'lsa login'dan keyin oldingi sahifaga qaytadi
  /// (masalan, mehmon xona tanlaganda login talab qilinganda).
  final bool redirectBack;

  const SignInScreen({super.key, this.redirectBack = false});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = PhoneController();
  int _tab = 0;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _email.addListener(_refresh);
    _password.addListener(_refresh);
    _phone.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _phone.dispose();
    super.dispose();
  }

  bool get _isValid {
    final idOk = _tab == 0
        ? AppValidators.email(_email.text) == null
        : AppPhoneField.isValid(_phone.value);
    return idOk && AppValidators.password(_password.text) == null;
  }

  String get _identifier =>
      _tab == 0 ? _email.text.trim() : _phone.value.international;

  /// Login yakunlanganda: sessiyani saqlash va kerakli sahifaga o'tish.
  Future<void> _complete(BuildContext ctx, AppUser user) async {
    await ctx.read<AuthCubit>().login(user);
    if (!ctx.mounted) return;
    if (widget.redirectBack) {
      Navigator.popUntil(
        ctx,
        (r) =>
            r.settings.name != AppRoutes.otp &&
            r.settings.name != AppRoutes.signIn &&
            r.settings.name != AppRoutes.signUp &&
            r.settings.name != AppRoutes.registered,
      );
    } else {
      Navigator.pushNamedAndRemoveUntil(ctx, AppRoutes.home, (_) => false);
    }
    showAppSnack(ctx, 'Welcome, ${user.firstName}!');
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final user = await context.read<AuthRepository>().checkCredentials(
        _identifier,
        _password.text,
      );
      if (!mounted) return;
      Navigator.pushNamed(
        context,
        AppRoutes.otp,
        arguments: OtpArgs(
          title: 'Log In',
          destination: _identifier,
          onVerified: (ctx) => _complete(ctx, user),
        ),
      );
    } on AuthException catch (e) {
      if (mounted) showAppSnack(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Ijtimoiy tarmoq orqali kirish demo'da demo akkauntga kiradi.
  Future<void> _social(String provider) async {
    setState(() => _loading = true);
    final user = await context.read<AuthRepository>().checkCredentials(
      'johndoe@gmail.com',
      '123456',
    );
    if (!mounted) return;
    setState(() => _loading = false);
    await _complete(context, user);
  }

  void _close() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            children: [
              Gap(24.h),
              BrandHeader(onClose: _close),
              Gap(16.h),
              Text(
                'Log In',
                style: context.textStyles.headline3.copyWith(
                  color: colors.greyscale100,
                ),
              ),
              Gap(16.h),
              SegmentedTabs(
                items: const ['Email', 'Phone'],
                selectedIndex: _tab,
                onChanged: (i) => setState(() => _tab = i),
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
                labelTrailing: GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.forgotPassword),
                  child: Text(
                    'Forgot Password?',
                    style: context.textStyles.title2.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                ),
                hintText: 'Input your password',
                controller: _password,
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: AppValidators.password,
              ),
              Gap(16.h),
              AppButton(
                text: 'Log In',
                isLoading: _loading,
                onPressed: _isValid ? _login : null,
              ),
              Gap(8.h),
              Text(
                'Demo: johndoe@gmail.com / 123456',
                textAlign: TextAlign.center,
                style: context.textStyles.paragraph2.copyWith(
                  color: colors.greyscale75,
                ),
              ),
              Gap(16.h),
              const OrDivider('or'),
              Gap(16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SocialLoginButton(
                    imageUrl: 'assets/icons/google.svg',
                    onPressed: () => _social('Google'),
                  ),
                  SocialLoginButton(
                    imageUrl: 'assets/icons/facebook.svg',
                    onPressed: () => _social('Facebook'),
                  ),
                  SocialLoginButton(
                    imageUrl: 'assets/icons/apple.svg',
                    onPressed: () => _social('Apple'),
                  ),
                ],
              ),
              Gap(16.h),
              const OrDivider('No have account?'),
              Gap(16.h),
              AppButton.outline(
                text: 'Sign Up',
                onPressed: () => Navigator.pushNamed(context, AppRoutes.signUp),
              ),
              Gap(24.h),
            ],
          ),
        ),
      ),
    );
  }
}

/// "—— or ——" ajratgichi (Sign Up sahifasi ham ishlatadi).
class OrDivider extends StatelessWidget {
  final String text;
  const OrDivider(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Divider(height: 1, color: context.appColors.greyscale30),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            text,
            style: context.textStyles.paragraph1.copyWith(
              color: context.appColors.greyscale400,
            ),
          ),
        ),
        line,
      ],
    );
  }
}
