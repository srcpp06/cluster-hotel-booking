import 'dart:convert';

import 'package:cluster_hotel_booking_app/core/di/injection.dart';
import 'package:cluster_hotel_booking_app/core/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/core/utils/clock.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Loads every font declared in the FontManifest so goldens render real glyphs.
Future<void> loadAppFonts() async {
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final f in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(f['family'] as String);
    for (final a in (f['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(a['asset'] as String));
    }
    await loader.load();
  }
}

/// "Today" in the Figma mocks (check-in defaults to Sat, 10 Oct 2025).
final figmaToday = DateTime(2025, 10, 9, 9);

Future<void> setUpGoldenEnv({Map<String, Object> prefs = const {}}) async {
  SharedPreferences.setMockInitialValues(prefs);
  await sl.reset();
  await configureDependencies(clock: FixedClock(figmaToday));
  await loadAppFonts();
}

/// Pumps [child] in a 375×812 frame with a 44px status-bar inset (as in Figma).
Future<void> pumpScreen(WidgetTester tester, Widget child, {double height = 812}) async {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = Size(375 * 2, height * 2);
  tester.view.padding = const FakeViewPadding(top: 88);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, _) => BlocProvider.value(
        value: sl<SearchCubit>(),
        child: MaterialApp(debugShowCheckedModeBanner: false, theme: AppTheme.light, home: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await settleImages(tester);
}

/// Decodes every on-screen image for real (fake-async never finishes it).
Future<void> settleImages(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      final img = e.widget as Image;
      await precacheImage(img.image, e);
    }
  });
  await tester.pumpAndSettle();
}
