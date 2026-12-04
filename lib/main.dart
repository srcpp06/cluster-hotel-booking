import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/hotel/presentation/cubit/search_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
  runApp(const ClusterApp());
}

class ClusterApp extends StatelessWidget {
  const ClusterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // Figma frame size.
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, _) => BlocProvider.value(
        // Search criteria live for the whole session (Home, list, checkout).
        value: sl<SearchCubit>(),
        child: MaterialApp.router(
          title: 'Cluster',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          routerConfig: appRouter,
          // Honour the system font size, but cap it so layouts stay intact.
          builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
            // Dark status-bar icons unless a page (onboarding) overrides it.
            value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
            child: MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: child!),
          ),
        ),
      ),
    );
  }
}
