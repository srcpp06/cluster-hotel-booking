import 'package:cluster_hotel_booking_app/core/di/injection.dart';
import 'package:cluster_hotel_booking_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:cluster_hotel_booking_app/features/home/presentation/pages/home_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/destination.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_list_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/location_search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/check_in_date_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/duration_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/guest_room_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_list_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_map_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/location_search_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/filter_sheet.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel_filter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'golden_harness.dart';

void main() {
  Future<void> shot(WidgetTester t, String name) =>
      expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));

  group('signed in', () {
    setUp(() => setUpGoldenEnv(prefs: {'auth.session': 'u_1'}));

    testWidgets('home', (t) async {
      final cubit = sl<HomeCubit>();
      await t.runAsync(cubit.load);
      await pumpScreen(t, BlocProvider.value(value: cubit, child: const HomePage()), height: 933);
      await shot(t, 'home');
    });

    testWidgets('home with destination', (t) async {
      sl<SearchCubit>().setDestination(const Destination(name: 'Sanur', region: 'Bali', description: ''));
      final cubit = sl<HomeCubit>();
      await t.runAsync(cubit.load);
      await pumpScreen(t, BlocProvider.value(value: cubit, child: const HomePage()));
      await shot(t, 'home_destination');
    });
  });

  group('guest', () {
    setUp(setUpGoldenEnv);

    testWidgets('home guest', (t) async {
      final cubit = sl<HomeCubit>();
      await t.runAsync(cubit.load);
      await pumpScreen(t, BlocProvider.value(value: cubit, child: const HomePage()));
      await shot(t, 'home_guest');
    });

    testWidgets('location search', (t) async {
      final cubit = sl<LocationSearchCubit>();
      await t.runAsync(cubit.load);
      await pumpScreen(t, BlocProvider.value(value: cubit, child: const LocationSearchPage()));
      await shot(t, 'search_location');
      await t.runAsync(cubit.useCurrentLocation);
      await t.pumpAndSettle();
      await shot(t, 'search_live_location');
      await t.enterText(find.byType(TextField), 'Jakarta');
      await t.runAsync(() => cubit.keywordChanged('Jakarta'));
      FocusManager.instance.primaryFocus?.unfocus();
      await t.pumpAndSettle();
      await shot(t, 'search_location_result');
    });

    testWidgets('duration', (t) async {
      await pumpScreen(t, const DurationPage());
      await shot(t, 'search_duration');
    });

    testWidgets('guest & room', (t) async {
      await pumpScreen(t, const GuestRoomPage());
      await shot(t, 'search_guest_room');
    });

    testWidgets('check-in date', (t) async {
      await pumpScreen(t, const CheckInDatePage());
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pumpAndSettle();
      await shot(t, 'search_checkin_date');
    });

    testWidgets('hotel list + map + filter', (t) async {
      final cubit = sl<HotelListCubit>();
      await t.runAsync(() => cubit.load(sl<SearchCubit>().state));
      await pumpScreen(t, BlocProvider.value(value: cubit, child: const HotelListPage()));
      await shot(t, 'hotel_list');

      await pumpScreen(t, BlocProvider.value(value: cubit, child: const HotelMapPage()));
      await shot(t, 'hotel_map');
      await t.tap(find.text('\$500').first);
      await t.pumpAndSettle();
      await settleImages(t);
      await shot(t, 'hotel_map_list');

      await pumpScreen(
        t,
        Builder(
          builder: (ctx) => Scaffold(
            body: Center(
              child: TextButton(onPressed: () => showFilterSheet(ctx, const HotelFilter()), child: const Text('open')),
            ),
          ),
        ),
      );
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
      await shot(t, 'hotel_filter');
    });

    testWidgets('wishlist', (t) async {
      final cubit = sl<HotelListCubit>();
      await t.runAsync(() async {
        await cubit.load(sl<SearchCubit>().state);
        await cubit.toggleWishlist(cubit.state.hotels[1]);
        await cubit.loadWishlist();
      });
      await pumpScreen(t, BlocProvider.value(value: cubit, child: const WishlistPage()));
      await shot(t, 'wishlist');
    });
  });
}
