import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/auth_header.dart';
import '../../../../core/widgets/labeled_divider.dart';
import '../../../../core/widgets/phone_field.dart';
import '../../../../core/widgets/segmented_tabs.dart';
import '../../../../core/widgets/social_login_row.dart';
import '../../domain/entities/credential.dart';
import '../cubit/login_cubit.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/widgets/app_icon.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.required = false});

  /// Opened from a guest-only action: shows the "You must log in" banner
  /// and pops back with `true` instead of going Home.
  final bool required;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Kept here so the typed value survives switching Email/Phone tabs.
  final _email = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (p, c) => p.status != c.status && c.status == FormStatus.success,
      listener: (context, _) => widget.required && context.canPop() ? context.pop(true) : context.go(Routes.home),
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.all(24.r),
                child: BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) {
                    final cubit = context.read<LoginCubit>();
                    final isEmail = state.tab == CredentialType.email;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthHeader(
                          title: 'Log In',
                          onClose: () => context.canPop() ? context.pop() : context.go(Routes.onboarding),
                        ),
                        SizedBox(height: 16.w),
                        SegmentedTabs(
                          tabs: const ['Email', 'Phone'],
                          selectedIndex: state.tab.index,
                          onChanged: cubit.tabChanged,
                        ),
                        SizedBox(height: 16.w),
                        if (isEmail)
                          AppTextField(
                            key: const ValueKey('login-email'),
                            label: 'Email',
                            controller: _email,
                            hintText: 'Input your email',
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            errorText: state.emailError,
                            onChanged: cubit.emailChanged,
                          )
                        else
                          PhoneField(
                            key: const ValueKey('login-phone'),
                            country: state.country,
                            controller: _phone,
                            onCountryChanged: cubit.countryChanged,
                            onChanged: cubit.phoneChanged,
                            errorText: state.emailError,
                          ),
                        SizedBox(height: 16.w),
                        AppTextField(
                          label: 'Password',
                          labelAction: GestureDetector(
                            onTap: () => context.push(Routes.forgotPassword),
                            child: Text('Forgot Password?', style: AppTextStyles.title2),
                          ),
                          hintText: 'Input your password',
                          isPassword: true,
                          errorText: state.passwordError,
                          onChanged: cubit.passwordChanged,
                          onSubmitted: (_) => cubit.submit(),
                        ),
                        SizedBox(height: 16.w),
                        AppButton(
                          label: 'Log In',
                          isLoading: state.status == FormStatus.submitting,
                          onPressed: state.canSubmit ? cubit.submit : null,
                        ),
                        SizedBox(height: 16.w),
                        const LabeledDivider(label: 'or'),
                        SizedBox(height: 16.w),
                        SocialLoginRow(onPressed: (_) => _socialUnavailable(context)),
                        SizedBox(height: 16.w),
                        const LabeledDivider(label: 'No have account?'),
                        SizedBox(height: 16.w),
                        AppButton.secondary(
                          label: 'Sign Up',
                          size: AppButtonSize.large,
                          onPressed: () => context.push(Routes.signUp),
                        ),
                      ],
                    );
                  },
                ),
              ),
              if (widget.required)
                Positioned(
                  top: 16.w,
                  left: 24.w,
                  right: 24.w,
                  child: const AppToastView.warning(message: 'You must log in to continue'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

void _socialUnavailable(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.greyscale100,
        content: Row(
          children: [
            const AppIcon(AppIcons.info, color: AppColors.greyscale0),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                'Social sign-in is not configured yet',
                style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale0),
              ),
            ),
          ],
        ),
      ),
    );
}
