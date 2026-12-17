import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/blur_bottom_sheet.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/repositories/hotel_repository.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_list_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/screens/hotel_map_screen.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/filter_sheet.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HotelListScreen extends StatelessWidget {
  final String location;

  const HotelListScreen({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => HotelListCubit(
        repository: c.read<HotelRepository>(),
        location: location,
      )..load(),
      child: _HotelListView(location: location),
    );
  }
}

class _HotelListView extends StatefulWidget {
  final String location;

  const _HotelListView({required this.location});

  @override
  State<_HotelListView> createState() => _HotelListViewState();
}

class _HotelListViewState extends State<_HotelListView> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String get _title => 'Hotel in ${widget.location.split(',').first}';

  Future<void> _openFilter() async {
    final cubit = context.read<HotelListCubit>();
    final result = await showBlurBottomSheet<HotelFilter>(
      context: context,
      showHandle: false,
      builder: (_) => FilterSheet(initial: cubit.state.filter),
    );
    if (result != null) cubit.applyFilter(result);
  }

  @override
  Widget build(BuildContext context) {
    final q = context.select((SearchCubit c) => c.state.query);
    final state = context.watch<HotelListCubit>().state;
    final colors = context.appColors;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 0),
                  child: Column(
                    children: [
                      AppHeader(
                        title: _title,
                        actions: [
                          IconButton(
                            onPressed: () => Navigator.pushNamed(
                              context,
                              AppRoutes.wishlist,
                            ),
                            icon: Icon(
                              Icons.favorite_border_rounded,
                              color: colors.greyscale75,
                            ),
                          ),
                          IconButton(
                            onPressed: _openFilter,
                            icon: Badge(
                              isLabelVisible: state.filter.isActive,
                              backgroundColor: colors.accent,
                              smallSize: 8,
                              child: Icon(
                                Icons.tune,
                                color: colors.greyscale75,
                              ),
                            ),
                          ),
                        ],
                      ),
                      DateSummaryBar(
                        checkIn: q.checkIn,
                        nights: q.nights,
                        rooms: q.rooms,
                        attached: true,
                        onTap: () =>
                            Navigator.pushNamed(context, AppRoutes.checkInDate),
                      ),
                      Gap(16.h),
                      TextField(
                        controller: _search,
                        textInputAction: TextInputAction.search,
                        onSubmitted: context.read<HotelListCubit>().search,
                        onChanged: (v) {
                          if (v.isEmpty) {
                            context.read<HotelListCubit>().search('');
                          }
                        },
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        decoration: InputDecoration(
                          hintText: 'Search hotel or city',
                          prefixIcon: Icon(
                            Icons.search,
                            color: colors.greyscale75,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () => context
                                .read<HotelListCubit>()
                                .search(_search.text),
                            icon: Icon(
                              Icons.arrow_forward,
                              color: colors.greyscale75,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(child: _body(context, state)),
              ],
            ),
            if (state.status == LoadStatus.success && state.hotels.isNotEmpty)
              Positioned(
                bottom: 16.h,
                left: 0,
                right: 0,
                child: Center(
                  child: AppButton(
                    text: 'View in Map',
                    width: 150.w,
                    icon: const Icon(Icons.map_outlined, size: 20),
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.hotelMap,
                      arguments: HotelMapArgs(
                        title: _title,
                        hotels: state.hotels,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context, HotelListState state) {
    switch (state.status) {
      case LoadStatus.loading:
        return ListView.separated(
          padding: EdgeInsets.all(24.r),
          itemCount: 3,
          separatorBuilder: (_, _) => Gap(24.h),
          itemBuilder: (_, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonBox(height: 160.h, radius: 16.r),
              Gap(12.h),
              SkeletonBox(width: 160.w, height: 18.h, radius: 6.r),
              Gap(8.h),
              SkeletonBox(width: 100.w, height: 14.h, radius: 6.r),
            ],
          ),
        );
      case LoadStatus.failure:
        return EmptyState(
          icon: Icons.cloud_off_outlined,
          title: 'Something went wrong',
          message: state.error ?? '',
          action: AppButton(
            text: 'Try again',
            width: 140.w,
            onPressed: context.read<HotelListCubit>().load,
          ),
        );
      case LoadStatus.success:
        if (state.hotels.isEmpty) {
          return EmptyState(
            icon: Icons.hotel_outlined,
            title: 'No hotel found',
            message: 'Try another city, keyword or reset the filter.',
            action: AppButton.outline(
              text: 'Reset filter',
              width: 140.w,
              onPressed: () {
                _search.clear();
                context.read<HotelListCubit>()
                  ..applyFilter(const HotelFilter())
                  ..search('');
              },
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: context.read<HotelListCubit>().load,
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 90.h),
            itemCount: state.hotels.length,
            separatorBuilder: (_, _) => Gap(24.h),
            itemBuilder: (_, i) => HotelCard(
              hotel: state.hotels[i],
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.hotelDetail,
                arguments: state.hotels[i],
              ),
            ),
          ),
        );
    }
  }
}
