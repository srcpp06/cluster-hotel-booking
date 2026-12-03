import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/sign_up_cubit.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/legal/presentation/pages/legal_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/onboarding/presentation/pages/splash_page.dart';
import '../di/injection.dart';
import 'routes.dart';

final appRouter = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(path: Routes.splash, builder: (_, _) => const SplashPage()),
    GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingPage()),
    GoRoute(
      path: Routes.login,
      builder: (_, _) => BlocProvider(create: (_) => sl<LoginCubit>(), child: const LoginPage()),
    ),
    GoRoute(
      path: Routes.forgotPassword,
      builder: (_, _) => BlocProvider(create: (_) => sl<ForgotPasswordCubit>(), child: const ForgotPasswordPage()),
    ),
    GoRoute(
      path: Routes.signUp,
      builder: (_, _) => BlocProvider(create: (_) => sl<SignUpCubit>(), child: const SignUpPage()),
    ),
    GoRoute(
      path: Routes.terms,
      builder: (_, _) => const LegalPage(document: LegalDocument.terms),
    ),
    GoRoute(
      path: Routes.privacy,
      builder: (_, _) => const LegalPage(document: LegalDocument.privacy),
    ),
    GoRoute(path: Routes.home, builder: (_, _) => const _HomePlaceholder()),
  ],
);

class _HomePlaceholder extends StatelessWidget {
  const _HomePlaceholder();

  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Home')));
}
