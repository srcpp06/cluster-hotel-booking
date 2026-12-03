import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../../../../core/widgets/square_icon_button.dart';
import '../../domain/entities/hotel.dart';
import '../cubit/hotel_list_cubit.dart';
import '../cubit/search_cubit.dart';
import '../widgets/edit_search_sheet.dart';
import '../widgets/filter_sheet.dart';
import '../widgets/hotel_card.dart';
import '../widgets/pill_button.dart';
import '../widgets/stay_summary_header.dart';
import 'hotel_list_page.dart';

/// "Book - hotel/map" + "Book - hotel/map/list": price pins on the static
/// map; tapping a pin opens a carousel of the results.
class HotelMapPage extends StatefulWidget {
  const HotelMapPage({super.key});

  @override
  State<HotelMapPage> createState() => _HotelMapPageState();
}

class _HotelMapPageState extends State<HotelMapPage> {
  int? _selected;
  PageController? _pages;

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  void _select(int i) {
    if (_selected == null) {
      _pages?.dispose();
      _pages = PageController(viewportFraction: 316 / 351, initialPage: i);
    } else {
      _pages?.animateToPage(i, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
    setState(() => _selected = i);
  }

  @override
  Widget build(BuildContext context) {
    final query = context.watch<SearchCubit>().state;
    return Scaffold(
      body: BlocBuilder<HotelListCubit, HotelListState>(
        builder: (context, s) {
          final hotels = s.visible;
          final mapSize = 812.w;
          return Stack(
            children: [
              Positioned(
                left: -339.w,
                top: 0,
                width: mapSize,
                height: mapSize,
                child: Image.asset(AppAssets.map, fit: BoxFit.cover),
              ),
              for (final (i, h) in hotels.indexed)
                Positioned(
                  left: -339.w + h.mapPosition.x * mapSize - 37.w,
                  top: h.mapPosition.y * mapSize - 17.w,
                  child: _PricePin(
                    price: h.pricePerNight,
                    pale: _selected != null && _selected != i,
                    onTap: () => _select(i),
                  ),
                ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 16.w),
                  child: Column(
                    children: [
                      StaySummaryHeader(
                        title: 'Hotel in ${query.destination?.region ?? 'Bali'}',
                        query: query,
                        onEdit: () async {
                          final go = await showEditSearchSheet(context);
                          if (go == true && context.mounted) {
                            context.read<HotelListCubit>().load(context.read<SearchCubit>().state);
                          }
                        },
                        actions: [
                          TopBarButton(icon: AppIcons.love, onTap: () => context.push(Routes.wishlist)),
                          TopBarButton(
                            icon: AppIcons.adjustment,
                            onTap: () async {
                              final f = await showFilterSheet(context, s.filter);
                              if (f != null && context.mounted) context.read<HotelListCubit>().applyFilter(f);
                            },
                          ),
                        ],
                      ),
                      const Spacer(),
                      if (_selected != null && hotels.isNotEmpty) ...[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: SquareIconButton(
                            icon: AppIcons.close,
                            iconSize: 20,
                            onPressed: () => setState(() => _selected = null),
                          ),
                        ),
                        SizedBox(height: 12.w),
                        SizedBox(
                          height: 281.w,
                          child: OverflowBox(
                            maxWidth: 375.w,
                            child: Padding(
                              padding: EdgeInsets.only(left: 24.w),
                              child: PageView.builder(
                                controller: _pages,
                                padEnds: false,
                                itemCount: hotels.length,
                                onPageChanged: (i) => setState(() => _selected = i),
                                itemBuilder: (_, i) => Padding(
                                  padding: EdgeInsets.only(right: 16.w),
                                  child: _MapHotelCard(hotel: hotels[i], wished: s.wishlist.contains(hotels[i].id)),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.w),
                      ],
                      FloatingPillButton(icon: AppIcons.menu, label: 'View in List', onTap: () => context.pop()),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PricePin extends StatelessWidget {
  const _PricePin({required this.price, required this.pale, required this.onTap});

  final int price;
  final bool pale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 74.w,
        height: 34.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: pale ? AppColors.accentPale : AppColors.accent,
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: Text(Fmt.price(price), style: AppTextStyles.paragraph2.copyWith(color: AppColors.greyscale0)),
      ),
    );
  }
}

class _MapHotelCard extends StatelessWidget {
  const _MapHotelCard({required this.hotel, required this.wished});

  final Hotel hotel;
  final bool wished;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(Routes.hotelDetail(hotel.id)),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(color: AppColors.greyscale0, borderRadius: BorderRadius.circular(20.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HotelMosaic(images: hotel.images),
            SizedBox(height: 12.w),
            HotelInfo(hotel: hotel, wished: wished, onWishlist: () => toggleWishlistWithToast(context, hotel)),
          ],
        ),
      ),
    );
  }
}
