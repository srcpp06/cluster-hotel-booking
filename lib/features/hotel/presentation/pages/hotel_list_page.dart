import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../../domain/entities/hotel.dart';
import '../../domain/entities/search_query.dart';
import '../cubit/hotel_list_cubit.dart';
import '../cubit/search_cubit.dart';
import '../widgets/edit_search_sheet.dart';
import '../widgets/filter_sheet.dart';
import '../widgets/hotel_card.dart';
import '../widgets/hotel_list_skeleton.dart';
import '../widgets/pill_button.dart';
import '../widgets/stay_summary_header.dart';

/// Shared wishlist toggle with the kit's toast.
Future<void> toggleWishlistWithToast(BuildContext context, Hotel h) async {
  final added = await context.read<HotelListCubit>().toggleWishlist(h);
  if (context.mounted) {
    AppToast.show(context, added ? '${h.name} added to wishlist' : '${h.name} removed from wishlist');
  }
}

/// "Book - hotel/list": results for the current search.
class HotelListPage extends StatefulWidget {
  const HotelListPage({super.key});

  @override
  State<HotelListPage> createState() => _HotelListPageState();
}

class _HotelListPageState extends State<HotelListPage> {
  final _keyword = TextEditingController();

  @override
  void dispose() {
    _keyword.dispose();
    super.dispose();
  }

  Future<void> _edit() async {
    final search = await showEditSearchSheet(context);
    if (search == true && mounted) context.read<HotelListCubit>().load(context.read<SearchCubit>().state);
  }

  Future<void> _filter(HotelListState s) async {
    final f = await showFilterSheet(context, s.filter);
    if (f != null && mounted) context.read<HotelListCubit>().applyFilter(f);
  }

  @override
  Widget build(BuildContext context) {
    final query = context.watch<SearchCubit>().state;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HotelListCubit, HotelListState>(
          builder: (context, s) {
            final hotels = s.visible;
            return Stack(
              children: [
                ListView(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 72.w),
                  children: [
                    StaySummaryHeader(
                      title: 'Hotel in ${query.destination?.region ?? 'Bali'}',
                      query: query,
                      onEdit: _edit,
                      actions: [
                        TopBarButton(icon: AppIcons.love, onTap: () => context.push(Routes.wishlist)),
                        TopBarButton(icon: AppIcons.adjustment, onTap: () => _filter(s)),
                      ],
                    ),
                    SizedBox(height: 16.w),
                    AppTextField(
                      controller: _keyword,
                      hintText: 'Search hotel or city',
                      textInputAction: TextInputAction.search,
                      onSubmitted: (v) => context.read<HotelListCubit>().search(query, v),
                      prefix: GestureDetector(onTap: () => context.pop(), child: const AppIcon(AppIcons.chevronLeft)),
                      suffix: GestureDetector(
                        onTap: () => context.read<HotelListCubit>().search(query, _keyword.text),
                        child: const AppIcon(AppIcons.search, color: AppColors.greyscale75),
                      ),
                    ),
                    SizedBox(height: 16.w),
                    if (s.loading)
                      const HotelListSkeleton()
                    else if (hotels.isEmpty)
                      _Empty(message: s.error ?? 'No hotel matches your search')
                    else
                      for (final (i, h) in hotels.indexed) ...[
                        if (i > 0) SizedBox(height: 16.w),
                        HotelCard(
                          hotel: h,
                          wished: s.wishlist.contains(h.id),
                          onTap: () => context.push(Routes.hotelDetail(h.id)),
                          onWishlist: () => toggleWishlistWithToast(context, h),
                        ),
                      ],
                  ],
                ),
                if (!s.loading && hotels.isNotEmpty)
                  Positioned(
                    bottom: 16.w + MediaQuery.paddingOf(context).bottom,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: FloatingPillButton(
                        icon: AppIcons.map,
                        label: 'View in Map',
                        onTap: () => context.push(Routes.hotelMap, extra: context.read<HotelListCubit>()),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 48.w),
    child: Text(
      message,
      textAlign: TextAlign.center,
      style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75),
    ),
  );
}

/// "Book - home/wishlist".
class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    final SearchQuery query = context.watch<SearchCubit>().state;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HotelListCubit, HotelListState>(
          builder: (context, s) {
            final hotels = [
              for (final h in s.hotels)
                if (s.wishlist.contains(h.id)) h,
            ];
            return ListView(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.w),
              children: [
                StaySummaryHeader(title: 'Wishlist', query: query, onEdit: () => showEditSearchSheet(context)),
                SizedBox(height: 16.w),
                if (s.loading)
                  const HotelListSkeleton()
                else if (hotels.isEmpty)
                  const _Empty(message: 'Your wishlist is empty.\nTap ♡ on a hotel to save it here.')
                else
                  for (final (i, h) in hotels.indexed) ...[
                    if (i > 0) SizedBox(height: 16.w),
                    HotelCard(
                      hotel: h,
                      wished: true,
                      onTap: () => context.push(Routes.hotelDetail(h.id)),
                      onWishlist: () => toggleWishlistWithToast(context, h),
                    ),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }
}
