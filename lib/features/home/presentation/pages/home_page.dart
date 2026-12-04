import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../booking/presentation/widgets/booking_card.dart';
import '../../../hotel/domain/entities/search_query.dart';
import '../../../hotel/presentation/cubit/search_cubit.dart';
import '../../../hotel/presentation/widgets/search_form.dart';
import '../../../../core/theme/app_shadows.dart';
import '../cubit/home_cubit.dart';
import '../widgets/history_card.dart';
import '../../../../core/utils/text_scale.dart';
import '../widgets/home_skeleton.dart';
import '../widgets/home_top_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, s) => s.loading ? const HomeSkeleton() : _Content(state: s),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.state});

  final HomeState state;

  Future<void> _go(BuildContext context, String route) async {
    await context.push(route);
    if (context.mounted) context.read<HomeCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final query = context.watch<SearchCubit>().state;
    return RefreshIndicator(
      onRefresh: context.read<HomeCubit>().load,
      child: ListView(
        padding: EdgeInsets.only(bottom: 24.w),
        children: [
          _Hero(state: state, query: query, go: (r) => _go(context, r)),
          if (state.history.isNotEmpty) ...[
            SizedBox(height: 16.w),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: const SectionHeader(title: 'Search history'),
            ),
            SizedBox(height: 16.w),
            SizedBox(
              // 60px image; the two text lines (49px) outgrow it at large font sizes.
              height: 92.w + (context.textExtra(49) - 11.w).clamp(0, double.infinity),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                clipBehavior: Clip.none,
                itemCount: state.history.length,
                separatorBuilder: (_, _) => SizedBox(width: 12.w),
                itemBuilder: (_, i) => HistoryCard(
                  hotel: state.history[i],
                  onTap: () => _go(context, Routes.hotelDetail(state.history[i].id)),
                ),
              ),
            ),
          ],
          if (state.latestBooking != null) ...[
            SizedBox(height: 16.w),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SectionHeader(title: 'Latest booking', onViewMore: () => _go(context, Routes.myBookings)),
            ),
            SizedBox(height: 16.w),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: BookingCard(
                booking: state.latestBooking!,
                onTap: () => _go(context, Routes.bookingDetail(state.latestBooking!.id)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Top bar + cover photo + overlapping search card (471px tall in Figma).
class _Hero extends StatelessWidget {
  const _Hero({required this.state, required this.query, required this.go});

  final HomeState state;
  final SearchQuery query;
  final ValueChanged<String> go;

  @override
  Widget build(BuildContext context) {
    // The search card (top 231) sizes the hero, so it grows with the text.
    return Stack(
      children: [
        Positioned(
          top: 51.w,
          left: 0,
          right: 0,
          height: 260.w,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(AppAssets.homeCover, fit: BoxFit.cover),
              ColoredBox(color: Colors.black.withValues(alpha: .1)),
              Positioned(
                left: 24.w,
                top: 55.w,
                right: 24.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Explore and find\nextraordinary place',
                      style: AppTextStyles.headline3.copyWith(color: AppColors.greyscale0),
                    ),
                    SizedBox(height: 12.w),
                    Text(
                      'Book, stay and explore!',
                      style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 24.w,
          right: 24.w,
          child: HomeTopBar(
            user: state.user,
            onLogin: () => context.go(Routes.login),
            onWishlist: () => go(Routes.wishlist),
            onNotifications: () => AppToast.show(context, 'No new notifications'),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(24.w, 231.w, 24.w, 0),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.greyscale0,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: AppShadows.medium,
            ),
            child: SearchForm(
              query: query,
              onLocation: () => go(Routes.searchLocation),
              onDate: () => go(Routes.searchCheckIn),
              onNights: () => go(Routes.searchDuration),
              onGuests: () => go(Routes.searchGuests),
              onSearch: () => go(Routes.hotels),
            ),
          ),
        ),
      ],
    );
  }
}
