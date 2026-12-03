import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/auth_header.dart';
import '../../../../core/widgets/dashed_divider.dart';
import '../../../../core/widgets/info_alert.dart';
import '../../../../core/widgets/labeled_divider.dart';
import '../../../../core/widgets/otp_input.dart';
import '../../../../core/widgets/phone_field.dart';
import '../../../../core/widgets/segmented_tabs.dart';
import '../../../../core/widgets/social_login_row.dart';
import '../../../../core/widgets/step_progress.dart';
import '../../domain/entities/credential.dart';
import '../cubit/login_cubit.dart' show FormStatus;
import '../cubit/sign_up_cubit.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/widgets/app_icon.dart';

const _stepLabels = ['Account', 'Review', 'Verification'];

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listenWhen: (p, c) => p.status != c.status && c.status == FormStatus.success,
      listener: (context, _) => showAppBottomSheet<void>(
        context,
        isDismissible: false,
        builder: (sheet) => SuccessSheetContent(
          title: 'Congratulation!',
          message: 'Your account is created complete.\nLet’s get started!',
          actionLabel: 'Log In',
          onAction: () {
            Navigator.of(sheet).pop();
            context.go(Routes.home);
          },
        ),
      ),
      child: BlocBuilder<SignUpCubit, SignUpState>(
        buildWhen: (p, c) => p.step != c.step,
        builder: (context, state) {
          final cubit = context.read<SignUpCubit>();
          return PopScope(
            canPop: state.step == SignUpStep.account,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) cubit.back();
            },
            child: Scaffold(
              body: SafeArea(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: switch (state.step) {
                    SignUpStep.account => const _AccountStep(),
                    SignUpStep.review => const _ReviewStep(),
                    SignUpStep.verification => const _VerificationStep(),
                    SignUpStep.alreadyRegistered => const _AlreadyRegisteredStep(),
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AccountStep extends StatelessWidget {
  const _AccountStep();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    return BlocBuilder<SignUpCubit, SignUpState>(
      builder: (context, state) => SingleChildScrollView(
        padding: EdgeInsets.all(24.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthHeader(title: 'Sign Up', onClose: () => context.canPop() ? context.pop() : context.go(Routes.login)),
            SizedBox(height: 16.w),
            StepProgress(count: 3, completed: state.progress, labels: _stepLabels),
            SizedBox(height: 16.w),
            SegmentedTabs(tabs: const ['Email', 'Phone'], selectedIndex: state.tab.index, onChanged: cubit.tabChanged),
            SizedBox(height: 16.w),
            AppTextField(
              label: 'Name',
              hintText: 'Input your name',
              controller: _controller(context, 'name', state.name),
              textInputAction: TextInputAction.next,
              onChanged: cubit.nameChanged,
            ),
            SizedBox(height: 16.w),
            if (state.tab == CredentialType.email)
              AppTextField(
                key: const ValueKey('signup-email'),
                label: 'Email',
                hintText: 'Input your email',
                controller: _controller(context, 'email', state.email),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                onChanged: cubit.emailChanged,
              )
            else
              PhoneField(
                key: const ValueKey('signup-phone'),
                country: state.country,
                controller: _controller(context, 'phone', state.phone),
                onCountryChanged: cubit.countryChanged,
                onChanged: cubit.phoneChanged,
              ),
            SizedBox(height: 16.w),
            AppTextField(
              label: 'Password',
              hintText: 'Input password',
              isPassword: true,
              controller: _controller(context, 'password', state.password),
              onChanged: cubit.passwordChanged,
            ),
            SizedBox(height: 16.w),
            AppTextField(
              label: 'Confirm Password',
              hintText: 'Input password',
              isPassword: true,
              controller: _controller(context, 'confirm', state.confirm),
              errorText: state.confirmError,
              onChanged: cubit.confirmChanged,
            ),
            SizedBox(height: 16.w),
            AppButton(
              label: 'Sign Up',
              isLoading: state.status == FormStatus.submitting,
              onPressed: state.canSignUp ? cubit.submitAccount : null,
            ),
            SizedBox(height: 16.w),
            const LabeledDivider(label: 'or'),
            SizedBox(height: 16.w),
            SocialLoginRow(
              onPressed: (_) => cubit.prefillFromSocial(name: 'John Doe', email: 'johndoe@gmail.com'),
            ),
            SizedBox(height: 16.w),
            const LabeledDivider(label: 'Already have account?'),
            SizedBox(height: 16.w),
            AppButton.secondary(
              label: 'Log In',
              onPressed: () => context.canPop() ? context.pop() : context.go(Routes.login),
            ),
          ],
        ),
      ),
    );
  }

  /// Keeps text fields in sync when the step is rebuilt or prefilled.
  TextEditingController _controller(BuildContext context, String key, String value) {
    final store = _ControllerStore.of(context);
    final c = store.putIfAbsent(key, () => TextEditingController(text: value));
    if (c.text != value) {
      c.value = TextEditingValue(
        text: value,
        selection: TextSelection.collapsed(offset: value.length),
      );
    }
    return c;
  }
}

/// Tiny controller cache scoped to the SignUpCubit instance.
class _ControllerStore {
  static final _stores = Expando<Map<String, TextEditingController>>();

  static Map<String, TextEditingController> of(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    return _stores[cubit] ??= {};
  }
}

class _StepScaffold extends StatelessWidget {
  const _StepScaffold({required this.children, this.bottom, this.showProgress = true, this.showBack = true});

  final List<Widget> children;
  final Widget? bottom;
  final bool showProgress;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    final state = context.watch<SignUpCubit>().state;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthHeader(title: 'Sign Up', onBack: showBack ? cubit.back : null),
                if (showProgress) ...[
                  SizedBox(height: 16.w),
                  StepProgress(count: 3, completed: state.progress, labels: _stepLabels),
                ],
                SizedBox(height: 16.w),
                ...children,
              ],
            ),
          ),
        ),
        ?bottom,
      ],
    );
  }
}

class _ReviewStep extends StatelessWidget {
  const _ReviewStep();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    final state = context.watch<SignUpCubit>().state;
    final isEmail = state.tab == CredentialType.email;
    final link = AppTextStyles.title2Medium.copyWith(color: AppColors.primary75);
    return _StepScaffold(
      children: [
        _DataCard(
          title: 'Review',
          rows: [
            _DataRow(icon: AppIcons.user, label: 'Name', value: state.name),
            _DataRow(
              icon: isEmail ? AppIcons.at : AppIcons.phone,
              label: isEmail ? 'Email' : 'Phone',
              value: isEmail ? state.email : state.credential.value,
            ),
          ],
          action: AppButton.secondary(label: 'Edit', size: AppButtonSize.small, onPressed: cubit.back),
        ),
        SizedBox(height: 16.w),
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.greyscale0,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.greyscale30),
            boxShadow: AppShadows.small,
          ),
          child: Row(
            children: [
              AppCheckbox(value: state.agreed, onChanged: cubit.agreedChanged),
              SizedBox(width: 16.w),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: AppTextStyles.paragraph1,
                    children: [
                      const TextSpan(text: 'I agree to '),
                      TextSpan(
                        text: 'Terms & Conditions',
                        style: link,
                        recognizer: TapGestureRecognizer()..onTap = () => context.push(Routes.terms),
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: link,
                        recognizer: TapGestureRecognizer()..onTap = () => context.push(Routes.privacy),
                      ),
                      const TextSpan(text: ' for sign up'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.w),
        AppButton(
          label: 'Continue',
          isLoading: state.status == FormStatus.submitting,
          onPressed: state.agreed ? cubit.confirmReview : null,
        ),
      ],
    );
  }
}

class _VerificationStep extends StatelessWidget {
  const _VerificationStep();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    final state = context.watch<SignUpCubit>().state;
    final isEmail = state.tab == CredentialType.email;
    return _StepScaffold(
      bottom: NumberKeypad(onDigit: cubit.otpDigit, onBackspace: cubit.otpBackspace),
      children: [
        Text('OTP Verification', style: AppTextStyles.title1),
        SizedBox(height: 4.w),
        Text(
          isEmail
              ? 'We’ve sent the code to your email, please check it and input the code'
              : 'We’ve sent the code to your phone number, please check it and input the code',
          style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75),
        ),
        SizedBox(height: 16.w),
        OtpDigits(code: state.otp),
        if (state.status == FormStatus.failure) ...[
          SizedBox(height: 6.w),
          const FieldError(message: 'Invalid code, please try again!'),
        ],
        SizedBox(height: 16.w),
        InfoAlert(
          icon: AppIcons.info,
          title: isEmail ? 'Check your email' : 'Check SMS notification',
          message: 'for get access to OTP',
        ),
      ],
    );
  }
}

class _AlreadyRegisteredStep extends StatelessWidget {
  const _AlreadyRegisteredStep();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    final state = context.watch<SignUpCubit>().state;
    final isEmail = state.tab == CredentialType.email;
    return _StepScaffold(
      showProgress: false,
      showBack: false,
      children: [
        _DataCard(
          title: 'You are registered',
          rows: [
            _DataRow(
              icon: isEmail ? AppIcons.at : AppIcons.phone,
              label: isEmail ? 'Email' : 'Phone',
              value: isEmail ? Validators.maskEmail(state.email) : Validators.maskPhone(state.credential.value),
            ),
          ],
        ),
        SizedBox(height: 16.w),
        AppButton(label: 'Log In', onPressed: () => context.go(Routes.login)),
        SizedBox(height: 16.w),
        AppButton.secondary(label: 'Sign Up New Account', onPressed: cubit.back),
      ],
    );
  }
}

class _DataCard extends StatelessWidget {
  const _DataCard({required this.title, required this.rows, this.action});

  final String title;
  final List<_DataRow> rows;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.greyscale5,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.greyscale30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: AppTextStyles.title1),
          SizedBox(height: 4.w),
          Text(
            'Please review your data in below',
            style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75),
          ),
          SizedBox(height: 16.w),
          const DashedDivider(),
          for (final r in rows) ...[SizedBox(height: 16.w), r],
          if (action != null) ...[SizedBox(height: 16.w), action!],
        ],
      ),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({required this.icon, required this.label, required this.value});

  final String icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final muted = AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75);
    return Row(
      children: [
        AppIcon(icon, size: 20, color: AppColors.greyscale75),
        SizedBox(width: 10.w),
        Text(label, style: muted),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: AppTextStyles.paragraph1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
