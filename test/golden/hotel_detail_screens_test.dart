import 'package:cluster_hotel_booking_app/core/di/injection.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/pages/login_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_detail_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_detail_page.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/hotel_sub_pages.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/pages/room_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'golden_harness.dart';

void main() {
  Future<void> shot(WidgetTester t, String name) =>
      expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name.png'));

  Future<HotelDetailCubit> loaded(WidgetTester t) async {
    final c = sl<HotelDetailCubit>();
    await t.runAsync(() => c.load('sanur-resort'));
    return c;
  }

  Future<void> page(WidgetTester t, HotelDetailCubit c, Widget child, String name, {double height = 812}) async {
    await pumpScreen(
      t,
      BlocProvider.value(value: c, child: child),
      height: height,
    );
    await shot(t, name);
  }

  group('signed in', () {
    setUp(() => setUpGoldenEnv(prefs: {'auth.session': 'u_1'}));

    testWidgets('hotel detail', (t) async {
      final c = await loaded(t);
      await page(t, c, const HotelDetailPage(), 'hotel_detail', height: 2607);
    });

    testWidgets('hotel sub pages', (t) async {
      final c = await loaded(t);
      final h = c.state.hotel!;
      await page(t, c, GalleryPage(title: h.name, groups: h.photos), 'hotel_gallery', height: 1672);
      await page(t, c, const FacilitiesPage(), 'hotel_facilities');
      await page(t, c, ReviewsPage(title: 'Hotel review', reviews: h.reviews), 'hotel_reviews', height: 817);
      await page(t, c, const HotelLocationPage(), 'hotel_location');
      await page(t, c, const NearbyPage(), 'hotel_nearby', height: 817);
    });

    testWidgets('room pages', (t) async {
      final c = await loaded(t);
      final room = c.state.hotel!.rooms.first;
      await page(t, c, const RoomListPage(), 'hotel_rooms', height: 1797);
      await page(t, c, RoomDetailPage(roomId: room.id), 'room_detail', height: 1679);
      await page(t, c, RoomGalleryPage(roomId: room.id), 'room_gallery');
    });
  });

  group('guest', () {
    setUp(setUpGoldenEnv);

    testWidgets('hotel detail guest', (t) async {
      final c = await loaded(t);
      await page(t, c, const HotelDetailPage(), 'hotel_detail_guest', height: 2691);
      await page(t, c, const RoomListPage(), 'hotel_rooms_guest', height: 1893);
    });

    testWidgets('login required', (t) async {
      await pumpScreen(t, BlocProvider(create: (_) => sl<LoginCubit>(), child: const LoginPage(required: true)));
      await shot(t, 'login_required');
    });
  });
}
