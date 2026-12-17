import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/screens/checkout_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/gallery_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/room_detail_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/review_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/wishlist_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Taklifni tanlash: mehmon bo'lsa avval login so'raladi, keyin checkout.
void chooseOffer(
  BuildContext context,
  Hotel hotel,
  RoomType room,
  RoomOffer offer,
) {
  if (!context.read<AuthCubit>().state.isLoggedIn) {
    Navigator.pushNamed(context, AppRoutes.signIn, arguments: true);
    return;
  }
  Navigator.pushNamed(
    context,
    AppRoutes.checkout,
    arguments: CheckoutArgs(hotel: hotel, room: room, offer: offer),
  );
}

class RoomListScreen extends StatelessWidget {
  final Hotel hotel;

  const RoomListScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final q = context.select((SearchCubit c) => c.state.query);
    final loggedIn = context.select((AuthCubit c) => c.state.isLoggedIn);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 0),
              child: Column(
                children: [
                  AppHeader(
                    title: hotel.name,
                    actions: [WishlistButton(hotel: hotel)],
                  ),
                  DateSummaryBar(
                    checkIn: q.checkIn,
                    nights: q.nights,
                    rooms: q.rooms,
                    attached: true,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.checkInDate),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 24.h),
                children: [
                  if (!loggedIn) ...[
                    LoginBenefitBanner(
                      onLogin: () => Navigator.pushNamed(
                        context,
                        AppRoutes.signIn,
                        arguments: true,
                      ),
                    ),
                    Gap(24.h),
                  ],
                  const SectionTitle('Choose room'),
                  Gap(12.h),
                  for (final room in hotel.rooms) ...[
                    _RoomSection(hotel: hotel, room: room, nights: q.nights),
                    Gap(24.h),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomSection extends StatelessWidget {
  final Hotel hotel;
  final RoomType room;
  final int nights;

  const _RoomSection({
    required this.hotel,
    required this.room,
    required this.nights,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImageCarousel(
          images: room.images,
          height: 160.h,
          onTap: (i) => Navigator.pushNamed(
            context,
            AppRoutes.gallery,
            arguments: GalleryArgs(
              title: room.name,
              images: room.images,
              initialIndex: i,
            ),
          ),
        ),
        Gap(12.h),
        Row(
          children: [
            Expanded(
              child: Text(
                room.name,
                style: context.textStyles.headline4.copyWith(
                  fontWeight: FontWeight.w400,
                  color: colors.greyscale100,
                ),
              ),
            ),
            LinkText(
              'Room details',
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.roomDetail,
                arguments: RoomDetailArgs(hotel: hotel, room: room),
              ),
            ),
          ],
        ),
        Gap(8.h),
        RoomSpecs(room: room),
        Gap(12.h),
        for (final offer in room.offers)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: _OfferCard(
              offer: offer,
              nights: nights,
              onChoose: () => chooseOffer(context, hotel, room, offer),
            ),
          ),
      ],
    );
  }
}

/// ⤢ 24 m²   👤 2 adults & 1 children   🛏 King bed
class RoomSpecs extends StatelessWidget {
  final RoomType room;

  const RoomSpecs({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    Widget spec(IconData icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18.r, color: context.appColors.greyscale75),
        Gap(6.w),
        Text(
          text,
          style: context.textStyles.paragraph2.copyWith(
            color: context.appColors.greyscale100,
          ),
        ),
      ],
    );
    return Wrap(
      spacing: 16.w,
      runSpacing: 6.h,
      children: [
        spec(Icons.open_in_full_rounded, '${room.size} m²'),
        spec(Icons.person_outline, room.capacity),
        spec(Icons.bed_outlined, room.bed),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  final RoomOffer offer;
  final int nights;
  final VoidCallback onChoose;

  const _OfferCard({
    required this.offer,
    required this.nights,
    required this.onChoose,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    Widget feature(bool ok, String text) => Padding(
      padding: EdgeInsets.only(top: 6.h),
      child: Row(
        children: [
          Icon(
            ok ? Icons.check_rounded : Icons.close_rounded,
            size: 18.r,
            color: colors.greyscale75,
          ),
          Gap(8.w),
          Text(
            text,
            style: context.textStyles.paragraph2.copyWith(
              color: colors.greyscale100,
            ),
          ),
        ],
      ),
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            offer.name,
            style: context.textStyles.title1.copyWith(
              fontWeight: FontWeight.w500,
              color: colors.greyscale100,
            ),
          ),
          feature(
            offer.breakfast,
            offer.breakfast ? '2 pax breakfast' : 'No breakfast',
          ),
          feature(
            offer.refundable,
            offer.refundable ? 'Refund & Reschedule' : 'Non refundable',
          ),
          Gap(16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppFormatters.money(offer.originalPrice),
                      style: context.textStyles.paragraph2.copyWith(
                        decoration: TextDecoration.lineThrough,
                        color: colors.greyscale75,
                      ),
                    ),
                    Text(
                      AppFormatters.money(offer.price),
                      style: context.textStyles.title1.copyWith(
                        color: colors.accent,
                      ),
                    ),
                    Text(
                      '1 room, 1 night',
                      style: context.textStyles.helper1.copyWith(
                        fontWeight: FontWeight.w400,
                        color: colors.greyscale100,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${offer.roomsLeft} room left',
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.accent,
                    ),
                  ),
                  LinkText(
                    'Include tax & fee',
                    onTap: () => showAppPriceInfo(context, offer, nights),
                  ),
                ],
              ),
            ],
          ),
          Gap(12.h),
          AppButton(text: 'Choose', onPressed: onChoose),
        ],
      ),
    );
  }
}

/// Narx tafsilotlari (soliq bilan) dialogi.
void showAppPriceInfo(BuildContext context, RoomOffer offer, int nights) {
  final room = offer.price * nights;
  final tax = (room * .02).roundToDouble();
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Price detail'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InfoRow(
            label: '${offer.name} x $nights',
            value: AppFormatters.money(room),
          ),
          InfoRow(label: 'Tax & fee (2%)', value: AppFormatters.money(tax)),
          const Divider(),
          InfoRow(
            label: 'Total',
            value: AppFormatters.money(room + tax),
            boldValue: true,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
