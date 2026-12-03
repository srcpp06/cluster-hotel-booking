import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../../domain/entities/hotel.dart';
import '../cubit/hotel_detail_cubit.dart';
import '../cubit/search_cubit.dart';
import '../widgets/detail_sections.dart';
import '../widgets/edit_search_sheet.dart';
import '../widgets/facility_grid.dart';
import '../widgets/image_carousel.dart';
import '../widgets/review_widgets.dart';
import '../widgets/stay_summary_header.dart';
import 'hotel_detail_page.dart';
import 'hotel_sub_pages.dart';

/// Selection handed to checkout.
typedef RoomSelection = ({Hotel hotel, Room room, RoomOffer offer});

/// "Choose" on an offer: guests must log in first.
void chooseOffer(BuildContext context, Room room, RoomOffer offer) {
  final s = context.read<HotelDetailCubit>().state;
  if (!s.signedIn) {
    requireLogin(context);
    return;
  }
  context.push(Routes.checkout, extra: (hotel: s.hotel!, room: room, offer: offer));
}

/// "Book - hotel/detail/room": room types with their rates.
class RoomListPage extends StatelessWidget {
  const RoomListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HotelDetailCubit, HotelDetailState>(
      builder: (context, s) {
        final h = s.hotel!;
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StaySummaryHeader(
                        title: h.name,
                        query: context.watch<SearchCubit>().state,
                        onEdit: () => showEditSearchSheet(context),
                        actions: [
                          TopBarButton(
                            icon: s.wished ? AppIcons.loveSolid : AppIcons.love,
                            color: s.wished ? AppColors.accent : AppColors.greyscale100,
                            onTap: context.read<HotelDetailCubit>().toggleWishlist,
                          ),
                        ],
                      ),
                      if (!s.signedIn) ...[
                        SizedBox(height: 16.w),
                        LoginBenefitCard(onLogin: () => requireLogin(context)),
                      ],
                      SizedBox(height: 16.w),
                      Text('Choose room', style: AppTextStyles.title1),
                    ],
                  ),
                ),
                for (final room in h.rooms) _RoomSection(hotel: h, room: room),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RoomSection extends StatelessWidget {
  const _RoomSection({required this.hotel, required this.room});

  final Hotel hotel;
  final Room room;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.greyscale0, AppColors.greyscale5],
          stops: [0, .4],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ImageCarousel(
            images: room.images,
            height: 160,
            onTap: () => pushHotelPage(context, Routes.roomDetail(hotel.id, room.id)),
          ),
          SizedBox(height: 16.w),
          Row(
            children: [
              Expanded(child: Text(room.name, style: AppTextStyles.headline4)),
              GestureDetector(
                onTap: () => pushHotelPage(context, Routes.roomDetail(hotel.id, room.id)),
                child: Row(
                  children: [
                    Text('Room details', style: AppTextStyles.title2.copyWith(color: AppColors.primary75)),
                    SizedBox(width: 6.w),
                    const AppIcon(AppIcons.chevronRight, size: 20, color: AppColors.primary75),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.w),
          RoomSpecs(room: room, showBed: true),
          for (final o in room.offers) ...[
            SizedBox(height: 16.w),
            OfferCard(offer: o, onChoose: () => chooseOffer(context, room, o)),
          ],
        ],
      ),
    );
  }
}

/// "24 m2 · 2 adults & 1 children · King bed".
class RoomSpecs extends StatelessWidget {
  const RoomSpecs({super.key, required this.room, this.showBed = false});

  final Room room;
  final bool showBed;

  @override
  Widget build(BuildContext context) {
    Widget svg(String a) => SvgPicture.asset(
      a,
      width: 20.r,
      height: 20.r,
      colorFilter: const ColorFilter.mode(AppColors.greyscale75, BlendMode.srcIn),
    );
    Widget item(Widget icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        SizedBox(width: 6.w),
        Text(text, style: AppTextStyles.paragraph2),
      ],
    );
    return Wrap(
      spacing: 12.w,
      runSpacing: 6.w,
      children: [
        item(svg('assets/icons/facilities/room_size.svg'), room.size.replaceAll('m2', 'm²')),
        item(svg(AppIcons.user), room.capacity),
        if (showBed) item(svg('assets/icons/facilities/bed.svg'), room.bed),
      ],
    );
  }
}

class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer, required this.onChoose});

  final RoomOffer offer;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    final o = offer;
    final soldOut = o.roomsLeft == 0;
    final link = soldOut ? AppColors.greyscale75 : AppColors.primary75;
    final r = BorderRadius.circular(16.r);
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: AppColors.greyscale0, borderRadius: r, boxShadow: AppShadows.small),
      foregroundDecoration: BoxDecoration(
        borderRadius: r,
        border: Border.all(color: AppColors.greyscale15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(o.name, style: AppTextStyles.title1.copyWith(color: soldOut ? AppColors.greyscale75 : null)),
          SizedBox(height: 12.w),
          FeatureLine(label: o.breakfast, included: o.breakfast != 'No breakfast'),
          SizedBox(height: 6.w),
          FeatureLine(label: 'Refund & Reschedule', included: o.refundable),
          SizedBox(height: 12.w),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Fmt.price(o.originalPrice),
                      style: AppTextStyles.paragraph2.copyWith(
                        color: AppColors.greyscale75,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: AppColors.greyscale75,
                      ),
                    ),
                    Text(Fmt.price(o.price), style: AppTextStyles.title1.copyWith(color: AppColors.accent)),
                    Text('1 room, 1 night', style: AppTextStyles.helper1),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    soldOut ? 'SOLD OUT' : '${o.roomsLeft} room left',
                    style: AppTextStyles.paragraph2.copyWith(color: AppColors.error90),
                  ),
                  SizedBox(height: 4.w),
                  GestureDetector(
                    onTap: soldOut ? null : () => _showPriceDetail(context, o),
                    child: Row(
                      children: [
                        Text('Include tax & fee', style: AppTextStyles.title2.copyWith(color: link)),
                        SizedBox(width: 6.w),
                        AppIcon(AppIcons.chevronRight, size: 20, color: link),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12.w),
          AppButton(label: 'Choose', onPressed: soldOut ? null : onChoose, labelStyle: AppTextStyles.title2),
        ],
      ),
    );
  }

  void _showPriceDetail(BuildContext context, RoomOffer o) {
    final tax = (o.price * .1).round();
    showAppBottomSheet<void>(
      context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Price detail', style: AppTextStyles.title1),
          SizedBox(height: 16.w),
          _PriceRow('Room price (1 night)', Fmt.price(o.price)),
          SizedBox(height: 8.w),
          _PriceRow('Tax & service fee', Fmt.price(tax)),
          SizedBox(height: 12.w),
          const Divider(height: 1, color: AppColors.greyscale30),
          SizedBox(height: 12.w),
          _PriceRow('Total', Fmt.price(o.price + tax), bold: true),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(label, style: bold ? AppTextStyles.title2 : AppTextStyles.paragraph1)),
      Text(value, style: bold ? AppTextStyles.title2 : AppTextStyles.paragraph1),
    ],
  );
}

/// "Book - room/detail".
class RoomDetailPage extends StatelessWidget {
  const RoomDetailPage({super.key, required this.roomId});

  final String roomId;

  @override
  Widget build(BuildContext context) {
    final s = context.read<HotelDetailCubit>().state;
    final h = s.hotel!;
    final room = h.rooms.firstWhere((r) => r.id == roomId);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.w),
          children: [
            PageTopBar(title: '${room.name} room', subtitle: h.name),
            SizedBox(height: 16.w),
            ImageCarousel(images: room.images, onTap: () => pushHotelPage(context, Routes.roomGallery(h.id, room.id))),
            SizedBox(height: 16.w),
            RoomSpecs(room: room),
            SizedBox(height: 16.w),
            Text('Bedroom', style: AppTextStyles.title1),
            SizedBox(height: 16.w),
            FacilityGrid.facilities(room.bedroom),
            SizedBox(height: 16.w),
            Text('Bathroom', style: AppTextStyles.title1),
            SizedBox(height: 16.w),
            FacilityGrid.facilities(room.bathroom),
            SizedBox(height: 16.w),
            Text('Accommodation policy', style: AppTextStyles.title1),
            SizedBox(height: 16.w),
            Row(
              children: [
                Expanded(
                  child: _PolicyTile(label: 'Refund', allowed: room.refundable),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _PolicyTile(label: 'Reschedule', allowed: room.reschedulable),
                ),
              ],
            ),
            SizedBox(height: 16.w),
            SectionCard(
              child: ReviewsSection(
                rating: 4.9,
                count: h.reviewCount,
                reviews: h.reviews,
                locked: !s.signedIn,
                onLogin: () => requireLogin(context),
                onViewMore: () => pushHotelPage(context, Routes.roomReviews(h.id, room.id)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(label: 'Choose room', onPressed: () => context.pop()),
    );
  }
}

class _PolicyTile extends StatelessWidget {
  const _PolicyTile({required this.label, required this.allowed});

  final String label;
  final bool allowed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greyscale30),
      ),
      child: FeatureLine(label: label, included: allowed),
    );
  }
}

/// Room image preview (no "Choose room" re-entry loop: it pops back).
class RoomGalleryPage extends StatelessWidget {
  const RoomGalleryPage({super.key, required this.roomId});

  final String roomId;

  @override
  Widget build(BuildContext context) {
    final h = context.read<HotelDetailCubit>().state.hotel!;
    final room = h.rooms.firstWhere((r) => r.id == roomId);
    return GalleryPage(title: h.name, groups: room.photos);
  }
}
