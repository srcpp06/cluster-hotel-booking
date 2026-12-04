// Pumps every screen on several phone sizes and text scales and fails on any
// layout overflow ("RenderFlex overflowed", "A RenderFlex overflowed", etc.).
import 'package:cluster_hotel_booking_app/core/di/injection.dart';
import 'package:cluster_hotel_booking_app/core/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/login_page.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/sign_up_page.dart';
import 'package:cluster_hotel_booking_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:cluster_hotel_booking_app/features/home/presentation/pages/home_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel_filter.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_detail_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_list_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/location_search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/check_in_date_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/duration_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/guest_room_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_detail_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_list_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_map_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_sub_pages.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/location_search_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/room_pages.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/edit_search_sheet.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/filter_sheet.dart';
import 'package:cluster_hotel_booking_app/features/legal/presentation/pages/legal_page.dart';
import 'package:cluster_hotel_booking_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:cluster_hotel_booking_app/features/onboarding/presentation/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import '../golden/golden_harness.dart';

typedef Device = ({String name, double w, double h, double text, double top, double bottom});

const devices = <Device>[
  (name: 'small 320x568', w: 320, h: 568, text: 1, top: 20, bottom: 0),
  (name: 'android 360x640', w: 360, h: 640, text: 1, top: 24, bottom: 0),
  (name: 'waydroid 369x800', w: 415 / 1.125, h: 900 / 1.125, text: 1, top: 24, bottom: 48),
  (name: 'iphone se 375x667', w: 375, h: 667, text: 1, top: 20, bottom: 0),
  (name: 'pixel 412x915', w: 412, h: 915, text: 1, top: 24, bottom: 24),
  (name: 'tablet 800x1280', w: 800, h: 1280, text: 1, top: 24, bottom: 0),
  (name: 'large text 360x740 x1.3', w: 360, h: 740, text: 1.3, top: 24, bottom: 0),
  (name: 'large text 375x812 x1.3', w: 375, h: 812, text: 1.3, top: 44, bottom: 34),
];

typedef Screen = ({
  String name,
  bool signedIn,
  Future<Widget> Function(WidgetTester t) build,
  Future<void> Function(WidgetTester t)? after,
});

Future<HotelDetailCubit> _detail(WidgetTester t) async {
  final c = sl<HotelDetailCubit>();
  await t.runAsync(() => c.load('sanur-resort'));
  return c;
}

Future<HotelListCubit> _list(WidgetTester t) async {
  final c = sl<HotelListCubit>();
  await t.runAsync(() => c.load(sl<SearchCubit>().state));
  return c;
}

Widget _opener(void Function(BuildContext) open) => Builder(
  builder: (ctx) => Scaffold(
    body: Center(
      child: TextButton(onPressed: () => open(ctx), child: const Text('open')),
    ),
  ),
);

Future<void> _tapOpen(WidgetTester t) async {
  await t.tap(find.text('open'));
  await t.pumpAndSettle();
}

Screen s(
  String name,
  Future<Widget> Function(WidgetTester t) build, {
  bool signedIn = false,
  Future<void> Function(WidgetTester t)? after,
}) => (name: name, signedIn: signedIn, build: build, after: after);

final screens = <Screen>[
  s('splash', (_) async => const SplashPage(autoNavigate: false)),
  for (var i = 0; i < 3; i++) s('onboarding $i', (_) async => OnboardingPage(initialPage: i)),
  s('login', (_) async => BlocProvider(create: (_) => sl<LoginCubit>(), child: const LoginPage())),
  s(
    'login required',
    (_) async => BlocProvider(create: (_) => sl<LoginCubit>(), child: const LoginPage(required: true)),
  ),
  s('sign up', (_) async => BlocProvider(create: (_) => sl<SignUpCubit>(), child: const SignUpPage())),
  s('forgot', (_) async => BlocProvider(create: (_) => sl<ForgotPasswordCubit>(), child: const ForgotPasswordPage())),
  s('legal', (_) async => const LegalPage(document: LegalDocument.terms)),
  for (final signed in [false, true])
    s('home${signed ? '' : ' guest'}', (t) async {
      final c = sl<HomeCubit>();
      await t.runAsync(c.load);
      return BlocProvider.value(value: c, child: const HomePage());
    }, signedIn: signed),
  s('location search', (t) async {
    final c = sl<LocationSearchCubit>();
    await t.runAsync(c.load);
    return BlocProvider.value(value: c, child: const LocationSearchPage());
  }),
  s('duration', (_) async => const DurationPage()),
  s('guest room', (_) async => const GuestRoomPage()),
  s('check-in', (_) async => const CheckInDatePage()),
  s('hotel list', (t) async => BlocProvider.value(value: await _list(t), child: const HotelListPage())),
  s('hotel map', (t) async => BlocProvider.value(value: await _list(t), child: const HotelMapPage())),
  s('filter sheet', (_) async => _opener((c) => showFilterSheet(c, const HotelFilter())), after: _tapOpen),
  s('edit search sheet', (_) async => _opener(showEditSearchSheet), after: _tapOpen),
  for (final signed in [false, true]) ...[
    s(
      'hotel detail${signed ? '' : ' guest'}',
      (t) async => BlocProvider.value(value: await _detail(t), child: const HotelDetailPage()),
      signedIn: signed,
    ),
    s(
      'rooms${signed ? '' : ' guest'}',
      (t) async => BlocProvider.value(value: await _detail(t), child: const RoomListPage()),
      signedIn: signed,
    ),
  ],
  s('room detail', (t) async {
    final c = await _detail(t);
    return BlocProvider.value(
      value: c,
      child: RoomDetailPage(roomId: c.state.hotel!.rooms.first.id),
    );
  }),
  s('gallery', (t) async {
    final c = await _detail(t);
    return BlocProvider.value(
      value: c,
      child: GalleryPage(title: c.state.hotel!.name, groups: c.state.hotel!.photos),
    );
  }),
  s('facilities', (t) async => BlocProvider.value(value: await _detail(t), child: const FacilitiesPage())),
  s('reviews', (t) async {
    final c = await _detail(t);
    return BlocProvider.value(
      value: c,
      child: ReviewsPage(title: 'Hotel review', reviews: c.state.hotel!.reviews),
    );
  }),
  s('location', (t) async => BlocProvider.value(value: await _detail(t), child: const HotelLocationPage())),
  s('nearby', (t) async => BlocProvider.value(value: await _detail(t), child: const NearbyPage())),
];

void main() {
  for (final d in devices) {
    group(d.name, () {
      for (final sc in screens) {
        group(sc.name, () {
          setUp(() => setUpGoldenEnv(prefs: sc.signedIn ? {'auth.session': 'u_1'} : const {}));
          testWidgets('fits', (t) async {
            final errors = <String>[];
            final prev = FlutterError.onError;
            FlutterError.onError = (e) {
              final m = e.exceptionAsString();
              if (m.contains('overflow')) {
                errors.add(m.split('\n').first);
              } else {
                prev?.call(e);
              }
            };
            addTearDown(() => FlutterError.onError = prev);

            final child = await sc.build(t);
            t.view.devicePixelRatio = 1;
            t.view.physicalSize = Size(d.w, d.h);
            t.view.padding = FakeViewPadding(top: d.top * 1.125, bottom: d.bottom * 1.125);
            addTearDown(t.view.reset);
            await t.pumpWidget(
              ScreenUtilInit(
                designSize: const Size(375, 812),
                minTextAdapt: true,
                builder: (_, _) => BlocProvider.value(
                  value: sl<SearchCubit>(),
                  child: MaterialApp(
                    theme: AppTheme.light,
                    builder: (ctx, w) => MediaQuery(
                      data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(d.text)),
                      child: w!,
                    ),
                    home: child,
                  ),
                ),
              ),
            );
            await t.pump(const Duration(milliseconds: 500));
            await t.pump(const Duration(milliseconds: 500));
            if (sc.after != null) await sc.after!(t);
            await t.pump(const Duration(milliseconds: 500));
            FlutterError.onError = prev;
            expect(errors, isEmpty, reason: errors.toSet().join('\n'));
          });
        });
      }
    });
  }
}
