import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../auth/domain/usecases/auth_usecases.dart';
import '../../domain/repositories/onboarding_repository.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, this.autoNavigate = true});

  /// Disabled in golden tests.
  final bool autoNavigate;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    if (widget.autoNavigate) _route();
  }

  Future<void> _route() async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    final user = await sl<GetCurrentUser>()();
    if (!mounted) return;
    if (user != null) return context.go(Routes.home);
    context.go(sl<OnboardingRepository>().isCompleted() ? Routes.login : Routes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: AppLogo.splash()));
  }
}
