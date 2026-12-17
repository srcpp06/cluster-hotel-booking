import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/booking_card.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:svg_flutter/svg_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => context.read<BookingsCubit>().load(),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const _HeroSection(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_SearchHistory(), _LatestBooking()],
              ),
            ),
            Gap(32.h),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        Image.asset(
          'assets/images/home_banner.jpg',
          height: 260.h + top,
          width: double.infinity,
          fit: BoxFit.cover,
          color: Colors.black.withValues(alpha: .25),
          colorBlendMode: BlendMode.darken,
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(24.w, top + 8.h, 24.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _UserHeader(),
              Gap(28.h),
              Text(
                'Explore and find\nextraordinary place',
                style: context.textStyles.headline3.copyWith(
                  height: 1.2,
                  color: Colors.white,
                ),
              ),
              Gap(6.h),
              Text(
                'Book, stay and explore!',
                style: context.textStyles.paragraph1.copyWith(
                  color: Colors.white,
                ),
              ),
              Gap(28.h),
              const _SearchCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class _UserHeader extends StatelessWidget {
  const _UserHeader();

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit c) => c.state.user);
    final colors = context.appColors;
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              user == null ? AppRoutes.signIn : AppRoutes.profile,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 44.r,
                  height: 40.r,
                  child: Stack(
                    children: [
                      Positioned(
                        right: 0,
                        child: user == null
                            ? CircleAvatar(
                                radius: 20.r,
                                backgroundColor: colors.greyscale15,
                                child: Icon(
                                  Icons.person_outline,
                                  color: colors.greyscale75,
                                ),
                              )
                            : const AppImage(
                                'assets/images/avatar.jpg',
                                width: 40,
                                height: 40,
                                radius: 100,
                              ),
                      ),
                      Container(
                        padding: EdgeInsets.all(3.r),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colors.primary90,
                        ),
                        child: SvgPicture.asset(
                          'assets/logo/app_logo.svg',
                          width: 12.r,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cluster',
                      style: context.textStyles.helper1.copyWith(
                        fontWeight: FontWeight.w400,
                        color: colors.greyscale75,
                      ),
                    ),
                    Text(
                      user?.fullName ?? 'Guest · Log In',
                      style: context.textStyles.title2.copyWith(
                        color: colors.greyscale200,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          AppIconButton(
            icon: Icons.favorite_rounded,
            onTap: () => Navigator.pushNamed(context, AppRoutes.wishlist),
          ),
          Gap(8.w),
          Stack(
            children: [
              AppIconButton(
                icon: Icons.notifications_rounded,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.notifications),
              ),
              Positioned(
                right: 6.r,
                top: 6.r,
                child: CircleAvatar(
                  radius: 4.r,
                  backgroundColor: colors.error90,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SearchCard extends StatelessWidget {
  const _SearchCard();

  @override
  Widget build(BuildContext context) {
    final q = context.select((SearchCubit c) => c.state.query);
    final colors = context.appColors;
    final divider = Divider(height: 1, color: colors.greyscale30);

    Widget cell(IconData? icon, String text, bool hint, String route) =>
        InkWell(
          onTap: () => Navigator.pushNamed(context, route),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 20.r, color: colors.greyscale75),
                  Gap(12.w),
                ],
                Expanded(
                  child: Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.paragraph1.copyWith(
                      color: hint ? colors.greyscale75 : colors.greyscale100,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

    return AppCard(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: colors.greyscale05,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: colors.greyscale30),
            ),
            child: Column(
              children: [
                cell(
                  Icons.location_on_outlined,
                  q.location.isEmpty ? 'Choose location or city' : q.location,
                  q.location.isEmpty,
                  AppRoutes.locationSearch,
                ),
                divider,
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: cell(
                          Icons.calendar_today_outlined,
                          AppFormatters.date(q.checkIn),
                          false,
                          AppRoutes.checkInDate,
                        ),
                      ),
                      VerticalDivider(width: 1, color: colors.greyscale30),
                      Expanded(
                        flex: 2,
                        child: cell(
                          null,
                          q.nights == 1 ? '1 Night(s)' : '${q.nights} Night(s)',
                          false,
                          AppRoutes.duration,
                        ),
                      ),
                    ],
                  ),
                ),
                divider,
                cell(
                  Icons.person_outline,
                  q.guestsLabel,
                  false,
                  AppRoutes.roomGuest,
                ),
              ],
            ),
          ),
          Gap(16.h),
          AppButton(
            text: 'Search',
            onPressed: () async {
              var location = q.location;
              if (location.isEmpty) {
                await Navigator.pushNamed(context, AppRoutes.locationSearch);
                if (!context.mounted) return;
                location = context.read<SearchCubit>().state.query.location;
                if (location.isEmpty) return;
              }
              Navigator.pushNamed(
                context,
                AppRoutes.hotelList,
                arguments: location,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SearchHistory extends StatelessWidget {
  const _SearchHistory();

  @override
  Widget build(BuildContext context) {
    final viewed = context.select((SearchCubit c) => c.state.viewedHotels);
    if (viewed.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(24.h),
        const SectionTitle('Search history'),
        Gap(12.h),
        SizedBox(
          height: 92.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: viewed.length,
            separatorBuilder: (_, _) => Gap(12.w),
            itemBuilder: (_, i) => SizedBox(
              width: 280.w,
              child: AppCard(
                shadow: false,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.hotelDetail,
                  arguments: viewed[i],
                ),
                child: HotelMiniTile(
                  image: viewed[i].images.first,
                  title: viewed[i].name,
                  subtitle: viewed[i].location,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LatestBooking extends StatelessWidget {
  const _LatestBooking();

  @override
  Widget build(BuildContext context) {
    final email = context.select((AuthCubit c) => c.state.user?.email);
    final active = context.select((BookingsCubit c) => c.state.active(email));
    if (email == null || active.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(24.h),
        SectionTitle(
          'Latest booking',
          actionText: 'View more',
          onAction: () => Navigator.pushNamed(context, AppRoutes.myBookings),
        ),
        Gap(12.h),
        BookingCard(booking: active.first, showRoomNo: false),
      ],
    );
  }
}
