import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/auth_header.dart';
import '../../../../core/widgets/info_alert.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/login_cubit.dart' show FormStatus;

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen: (p, c) => p.status != c.status && c.status == FormStatus.success,
      listener: (context, _) => showAppBottomSheet<void>(
        context,
        isDismissible: false,
        builder: (sheet) => SuccessSheetContent(
          title: 'New password successfully created',
          message: 'Get started to log in',
          actionLabel: 'Log In',
          onAction: () {
            Navigator.of(sheet).pop();
            context.go(Routes.login);
          },
        ),
      ),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24.r),
            child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
              builder: (context, state) => state.step == ForgotStep.email
                  ? _EmailStep(state: state)
                  : _NewPasswordStep(state: state),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmailStep extends StatelessWidget {
  const _EmailStep({required this.state});

  final ForgotPasswordState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgotPasswordCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthHeader(title: 'Forgot Password'),
        SizedBox(height: 16.w),
        AppTextField(
          label: 'Email',
          hintText: 'Input your registered email',
          keyboardType: TextInputType.emailAddress,
          prefix: Icon(Symbols.alternate_email_rounded, size: 24.r, color: AppColors.greyscale75),
          errorText: state.emailError,
          onChanged: cubit.emailChanged,
          onSubmitted: (_) => cubit.sendLink(),
        ),
        SizedBox(height: 16.w),
        AppButton(
          label: 'Continue',
          isLoading: state.status == FormStatus.submitting,
          onPressed: state.canContinue ? cubit.sendLink : null,
        ),
        SizedBox(height: 16.w),
        AppButton.secondary(
          label: 'Back to Log In',
          onPressed: () => context.canPop() ? context.pop() : context.go(Routes.login),
        ),
        if (state.linkSent) ...[
          SizedBox(height: 16.w),
          GestureDetector(
            // In a real app the link opens from the mailbox via a deep link.
            onTap: cubit.openResetLink,
            child: InfoAlert(
              icon: Symbols.mail_rounded,
              title: 'Check your email',
              message: 'for get access to create new password',
              onClose: cubit.dismissAlert,
            ),
          ),
        ],
      ],
    );
  }
}

class _NewPasswordStep extends StatelessWidget {
  const _NewPasswordStep({required this.state});

  final ForgotPasswordState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgotPasswordCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthHeader(title: 'Create New Password'),
        SizedBox(height: 16.w),
        Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(color: AppColors.greyscale5, borderRadius: BorderRadius.circular(10.r)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Symbols.alternate_email_rounded, size: 24.r, color: AppColors.greyscale100),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your email', style: AppTextStyles.title2),
                    SizedBox(height: 6.w),
                    Text(state.email, style: AppTextStyles.paragraph1),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.w),
        AppTextField(
          label: 'New Password',
          hintText: 'Input new password',
          isPassword: true,
          onChanged: cubit.passwordChanged,
        ),
        SizedBox(height: 16.w),
        AppTextField(
          label: 'Confirm New Password',
          hintText: 'Input new password',
          isPassword: true,
          errorText: state.confirmError,
          onChanged: cubit.confirmChanged,
          onSubmitted: (_) => cubit.createPassword(),
        ),
        SizedBox(height: 16.w),
        AppButton(
          label: 'Create New Password',
          isLoading: state.status == FormStatus.submitting,
          onPressed: state.canCreate ? cubit.createPassword : null,
        ),
      ],
    );
  }
}
