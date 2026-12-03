import 'package:cluster_hotel_booking_app/core/di/injection.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/login_page.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/sign_up_page.dart';
import 'package:cluster_hotel_booking_app/features/legal/presentation/pages/legal_page.dart';
import 'package:cluster_hotel_booking_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:cluster_hotel_booking_app/features/onboarding/presentation/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'golden_harness.dart';

void main() {
  setUp(setUpGoldenEnv);

  Future<void> shot(WidgetTester t, String name) =>
      expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));

  testWidgets('splash', (t) async {
    await pumpScreen(t, const SplashPage(autoNavigate: false));
    await shot(t, 'splash');
  });

  for (var i = 0; i < 3; i++) {
    testWidgets('onboarding $i', (t) async {
      await pumpScreen(t, OnboardingPage(initialPage: i));
      await shot(t, 'onboarding_$i');
    });
  }

  testWidgets('login states', (t) async {
    final cubit = sl<LoginCubit>();
    await pumpScreen(t, BlocProvider.value(value: cubit, child: const LoginPage()));
    await shot(t, 'login_empty');
    await t.enterText(find.byType(TextField).first, 'johndoe@gmail.com');
    await t.enterText(find.byType(TextField).last, 'wrongpass');
    await t.runAsync(cubit.submit);
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    await shot(t, 'login_error');
    cubit.tabChanged(1);
    await t.pumpAndSettle();
    await shot(t, 'login_phone');
  });

  testWidgets('forgot password', (t) async {
    final cubit = sl<ForgotPasswordCubit>();
    await pumpScreen(t, BlocProvider.value(value: cubit, child: const ForgotPasswordPage()));
    await shot(t, 'forgot_empty');
    await t.enterText(find.byType(TextField), 'johndo@gmail.com');
    await t.runAsync(cubit.sendLink);
    await t.pumpAndSettle();
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    await shot(t, 'forgot_error');
    await t.enterText(find.byType(TextField), 'johndoe@gmail.com');
    await t.runAsync(cubit.sendLink);
    await t.pumpAndSettle();
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    await shot(t, 'forgot_sent');
    cubit.openResetLink();
    await t.pumpAndSettle();
    await shot(t, 'forgot_new_empty');
    await t.enterText(find.byType(TextField).at(0), 'password1');
    await t.enterText(find.byType(TextField).at(1), '1wfad14a');
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    await shot(t, 'forgot_new_unmatched');
    await t.enterText(find.byType(TextField).at(1), 'password1');
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    await t.runAsync(cubit.createPassword);
    await t.pumpAndSettle();
    await shot(t, 'forgot_success');
  });

  testWidgets('sign up', (t) async {
    final cubit = sl<SignUpCubit>();
    await pumpScreen(t, BlocProvider.value(value: cubit, child: const SignUpPage()), height: 929);
    await shot(t, 'signup_empty');
    cubit
      ..nameChanged('John Doe')
      ..emailChanged('newuser@gmail.com')
      ..passwordChanged('password1')
      ..confirmChanged('password1');
    await t.pumpAndSettle();
    await shot(t, 'signup_filled');
    await t.runAsync(cubit.submitAccount);
    await t.pumpAndSettle();
    await shot(t, 'signup_review');
    cubit.agreedChanged(true);
    await t.pumpAndSettle();
    await shot(t, 'signup_review_checked');
    await t.runAsync(cubit.confirmReview);
    await t.pumpAndSettle();
    await shot(t, 'signup_otp_empty');
    for (final d in ['1', '2', '3']) {
      await cubit.otpDigit(d);
    }
    await t.pumpAndSettle();
    await shot(t, 'signup_otp_typing');
    await cubit.otpDigit('4');
    await cubit.otpDigit('5');
    await t.runAsync(() => cubit.otpDigit('6'));
    await t.pumpAndSettle();
    await shot(t, 'signup_success');
  });

  testWidgets('sign up already registered', (t) async {
    final cubit = sl<SignUpCubit>();
    await pumpScreen(t, BlocProvider.value(value: cubit, child: const SignUpPage()));
    cubit
      ..nameChanged('John Doe')
      ..emailChanged('johndoe@gmail.com')
      ..passwordChanged('password1')
      ..confirmChanged('password1');
    await t.runAsync(cubit.submitAccount);
    await t.pumpAndSettle();
    await shot(t, 'signup_registered');
  });

  testWidgets('legal', (t) async {
    await pumpScreen(t, const LegalPage(document: LegalDocument.terms));
    await shot(t, 'terms');
  });
}
