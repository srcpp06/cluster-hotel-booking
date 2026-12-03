import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../../domain/entities/hotel.dart';
import '../cubit/hotel_detail_cubit.dart';
import '../widgets/detail_sections.dart';
import '../widgets/facility_grid.dart';
import '../widgets/image_carousel.dart';
import '../widgets/review_widgets.dart';
import 'hotel_detail_page.dart';

/// Top bar + scrolling body + "Choose room" footer shared by hotel sub pages.
class HotelSubPage extends StatelessWidget {
  const HotelSubPage({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.showChooseRoom = true,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final bool showChooseRoom;

  @override
  Widget build(BuildContext context) {
    final hotel = context.read<HotelDetailCubit>().state.hotel!;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.w),
          children: [
            PageTopBar(title: title, subtitle: subtitle ?? hotel.name),
            SizedBox(height: 16.w),
            ...children,
          ],
        ),
      ),
      bottomNavigationBar: showChooseRoom
          ? BottomActionBar(label: 'Choose room', onPressed: () => pushHotelPage(context, Routes.hotelRooms(hotel.id)))
          : null,
    );
  }
}

/// "Book - hotel/detail/image" and "Book - room/detail/image".
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key, required this.title, required this.groups, this.showChooseRoom = true});

  final String title;
  final List<PhotoGroup> groups;
  final bool showChooseRoom;

  @override
  Widget build(BuildContext context) {
    return HotelSubPage(
      title: title,
      subtitle: 'Image preview',
      showChooseRoom: showChooseRoom,
      children: [
        for (final (i, g) in groups.indexed) ...[if (i > 0) SizedBox(height: 16.w), _GalleryGroup(group: g)],
      ],
    );
  }
}

class _GalleryGroup extends StatefulWidget {
  const _GalleryGroup({required this.group});

  final PhotoGroup group;

  @override
  State<_GalleryGroup> createState() => _GalleryGroupState();
}

class _GalleryGroupState extends State<_GalleryGroup> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final g = widget.group;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(g.title, style: AppTextStyles.title1)),
            Text('${_page + 1}/${g.images.length}', style: AppTextStyles.paragraph1),
          ],
        ),
        SizedBox(height: 16.w),
        ImageCarousel(images: g.images, onPageChanged: (i) => setState(() => _page = i)),
      ],
    );
  }
}

/// "Book - hotel/detail/facilities".
class FacilitiesPage extends StatelessWidget {
  const FacilitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.read<HotelDetailCubit>().state.hotel!;
    return HotelSubPage(
      title: 'Hotel facilities',
      children: [
        Text('Popular', style: AppTextStyles.title1),
        SizedBox(height: 16.w),
        FacilityGrid.facilities(h.facilities),
        for (final g in h.amenities) ...[
          SizedBox(height: 16.w),
          Text(g.title, style: AppTextStyles.title1),
          SizedBox(height: 16.w),
          FacilityGrid.labels(g.items),
        ],
      ],
    );
  }
}

/// "Book - hotel/detail/review" and "Book - room/detail/review".
class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key, required this.title, required this.reviews, this.subtitle, this.rating = 4.9});

  final String title;
  final String? subtitle;
  final List<Review> reviews;
  final double rating;

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  int? _stars;
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    var list = [
      for (final r in widget.reviews)
        if (_stars == null || r.rating.floor() == _stars) r,
    ];
    if (!_newestFirst) list = list.reversed.toList();
    return HotelSubPage(
      title: widget.title,
      subtitle: widget.subtitle,
      children: [
        _ReviewHeader(
          rating: widget.rating,
          count: 100,
          selected: _stars,
          onSort: () => setState(() => _newestFirst = !_newestFirst),
          onSelect: (s) => setState(() => _stars = _stars == s ? null : s),
        ),
        for (final r in list) ...[SizedBox(height: 16.w), ReviewCard(review: r)],
        if (list.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 32.w),
            child: Text(
              'No review with $_stars stars yet',
              textAlign: TextAlign.center,
              style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75),
            ),
          ),
      ],
    );
  }
}

class _ReviewHeader extends StatelessWidget {
  const _ReviewHeader({
    required this.rating,
    required this.count,
    required this.selected,
    required this.onSelect,
    required this.onSort,
  });

  final double rating;
  final int count;
  final int? selected;
  final ValueChanged<int> onSelect;
  final VoidCallback onSort;

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(16.r);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.greyscale0,
        borderRadius: r,
        boxShadow: AppShadows.medium,
        image: const DecorationImage(image: AssetImage(AppAssets.reviewBackground), fit: BoxFit.cover),
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: r,
        border: Border.all(color: AppColors.greyscale15),
      ),
      padding: EdgeInsets.fromLTRB(0, 24.w, 0, 16.w),
      child: Column(
        children: [
          RatingHeadline(rating: rating, badge: false),
          SizedBox(height: 4.w),
          Text('$count rating', style: AppTextStyles.paragraph1.copyWith(color: AppColors.greyscale75)),
          SizedBox(height: 24.w),
          SizedBox(
            height: 37.w,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                _Chip(onTap: onSort, child: const AppIcon(AppIcons.sortAz, size: 20)),
                SizedBox(width: 12.w),
                for (var s = 5; s >= 1; s--) ...[
                  if (s < 5) SizedBox(width: 6.w),
                  _Chip(
                    selected: selected == s,
                    onTap: () => onSelect(s),
                    child: Row(
                      children: [
                        AppIcon(
                          AppIcons.star,
                          size: 20,
                          color: selected == s ? AppColors.greyscale0 : AppColors.greyscale75,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          '$s',
                          style: AppTextStyles.title2.copyWith(
                            color: selected == s ? AppColors.greyscale0 : AppColors.greyscale75,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.child, required this.onTap, this.selected = false});

  final Widget child;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.greyscale150 : AppColors.greyscale5,
          borderRadius: BorderRadius.circular(1000.r),
          border: selected ? null : Border.all(color: AppColors.greyscale30),
        ),
        child: child,
      ),
    );
  }
}

/// "Book - hotel/detail/location": map with the hotel marker.
class HotelLocationPage extends StatelessWidget {
  const HotelLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.read<HotelDetailCubit>().state.hotel!;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset(AppAssets.map, fit: BoxFit.cover)),
          Center(
            child: Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(color: AppColors.greyscale100, borderRadius: BorderRadius.circular(8.r)),
              child: const AppIcon(AppIcons.home, color: AppColors.greyscale0),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: PageTopBar(title: 'Location', subtitle: h.name),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        label: 'Choose room',
        onPressed: () => pushHotelPage(context, Routes.hotelRooms(h.id)),
      ),
    );
  }
}

/// "Book - hotel/detail/nearby".
class NearbyPage extends StatelessWidget {
  const NearbyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.read<HotelDetailCubit>().state.hotel!;
    return HotelSubPage(
      title: 'Cool place nearby',
      children: [NearbySection(places: h.nearby, map: true)],
    );
  }
}
