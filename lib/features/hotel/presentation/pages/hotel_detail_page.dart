import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/square_icon_button.dart';
import '../../domain/entities/hotel.dart';
import '../cubit/hotel_detail_cubit.dart';
import '../cubit/search_cubit.dart';
import '../widgets/detail_sections.dart';
import '../widgets/edit_search_sheet.dart';
import '../widgets/facility_grid.dart';
import '../widgets/image_carousel.dart';
import '../widgets/review_widgets.dart';
import '../widgets/stay_summary_header.dart';

/// Opens a hotel sub page sharing this page's [HotelDetailCubit].
void pushHotelPage(BuildContext context, String location) =>
    context.push(location, extra: context.read<HotelDetailCubit>());

/// Guests are sent to log in (with the "You must log in" banner); the hotel
/// reloads as signed-in when they come back.
Future<void> requireLogin(BuildContext context) async {
  final cubit = context.read<HotelDetailCubit>();
  final ok = await context.push<bool>(Routes.login, extra: true);
  if (ok == true) await cubit.load(cubit.state.hotel!.id);
}

/// "Book - hotel/detail" (signed-in and guest variants).
class HotelDetailPage extends StatelessWidget {
  const HotelDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HotelDetailCubit, HotelDetailState>(
      builder: (context, s) {
        final h = s.hotel;
        if (h == null) {
          return Scaffold(
            body: Center(
              child: s.error == null
                  ? const CircularProgressIndicator(color: AppColors.primary75)
                  : Text(s.error!, style: AppTextStyles.paragraph1),
            ),
          );
        }
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: ListView(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 20.w),
              children: [
                StaySummaryHeader(
                  title: 'Hotel detail',
                  query: context.watch<SearchCubit>().state,
                  onEdit: () => showEditSearchSheet(context),
                ),
                if (!s.signedIn) ...[SizedBox(height: 16.w), LoginBenefitCard(onLogin: () => requireLogin(context))],
                SizedBox(height: 16.w),
                Text(h.name, style: AppTextStyles.headline4),
                SizedBox(height: 16.w),
                ImageCarousel(images: h.gallery, onTap: () => pushHotelPage(context, Routes.hotelGallery(h.id))),
                SizedBox(height: 16.w),
                Text('Popular Facilities', style: AppTextStyles.title1),
                SizedBox(height: 16.w),
                FacilityGrid.facilities(h.facilities.take(8).toList()),
                SizedBox(height: 16.w),
                AppButton.secondary(
                  label: 'View more',
                  labelStyle: AppTextStyles.label,
                  onPressed: () => pushHotelPage(context, Routes.hotelFacilities(h.id)),
                ),
                SizedBox(height: 16.w),
                SectionCard(
                  child: ReviewsSection(
                    rating: 4.9,
                    count: h.reviewCount,
                    reviews: h.reviews,
                    locked: !s.signedIn,
                    onLogin: () => requireLogin(context),
                    onViewMore: () => pushHotelPage(context, Routes.hotelReviews(h.id)),
                  ),
                ),
                SizedBox(height: 16.w),
                LocationSection(hotel: h, onViewMap: () => pushHotelPage(context, Routes.hotelLocation(h.id))),
                SizedBox(height: 16.w),
                NearbySection(
                  places: h.nearby.take(3).toList(),
                  onViewMore: () => pushHotelPage(context, Routes.hotelNearby(h.id)),
                ),
                SizedBox(height: 16.w),
                PolicySection(hotel: h),
              ],
            ),
          ),
          bottomNavigationBar: BottomActionBar(
            label: 'Choose room',
            onPressed: () => pushHotelPage(context, Routes.hotelRooms(h.id)),
            trailing: WishlistButton(hotel: h, wished: s.wished),
          ),
        );
      },
    );
  }
}

class WishlistButton extends StatelessWidget {
  const WishlistButton({super.key, required this.hotel, required this.wished});

  final Hotel hotel;
  final bool wished;

  @override
  Widget build(BuildContext context) {
    return SquareIconButton(
      size: 48,
      iconSize: 20,
      icon: wished ? AppIcons.loveSolid : AppIcons.love,
      iconColor: wished ? AppColors.accent : AppColors.greyscale100,
      onPressed: () async {
        final added = await context.read<HotelDetailCubit>().toggleWishlist();
        if (context.mounted) {
          AppToast.show(context, added ? '${hotel.name} added to wishlist' : '${hotel.name} removed from wishlist');
        }
      },
    );
  }
}
