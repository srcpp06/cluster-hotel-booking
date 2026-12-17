import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/widgets/hotel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HotelMapArgs {
  final String title;
  final List<Hotel> hotels;

  const HotelMapArgs({required this.title, required this.hotels});
}

/// Xarita: Google Maps API kaliti talab qilmasligi uchun statik xarita
/// rasmi ustiga narx belgilari (pin) joylashtirilgan.
class HotelMapScreen extends StatefulWidget {
  final HotelMapArgs args;

  const HotelMapScreen({super.key, required this.args});

  @override
  State<HotelMapScreen> createState() => _HotelMapScreenState();
}

class _HotelMapScreenState extends State<HotelMapScreen> {
  Hotel? _selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, c) => Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 3,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/map.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    for (final h in widget.args.hotels)
                      Positioned(
                        left: h.mapX * c.maxWidth - 30.w,
                        top: (0.15 + h.mapY * .7) * c.maxHeight,
                        child: GestureDetector(
                          onTap: () => setState(() => _selected = h),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: _selected?.id == h.id
                                  ? colors.greyscale100
                                  : colors.accent,
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              AppFormatters.money(h.pricePerNight),
                              style: context.textStyles.paragraph2.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 16.h),
                child: Column(
                  children: [
                    AppHeader(
                      title: widget.args.title,
                      subtitle: '${widget.args.hotels.length} hotels',
                    ),
                    const Spacer(),
                    if (_selected != null) ...[
                      AppCard(
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.hotelDetail,
                          arguments: _selected,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: HotelMiniTile(
                                image: _selected!.images.first,
                                title: _selected!.name,
                                subtitle: _selected!.location,
                                extra:
                                    '${AppFormatters.money(_selected!.pricePerNight)} /night',
                              ),
                            ),
                            RatingText(rating: _selected!.rating),
                          ],
                        ),
                      ),
                      Gap(12.h),
                    ],
                    AppButton(
                      text: 'View in List',
                      width: 150.w,
                      icon: const Icon(Icons.menu, size: 20),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
