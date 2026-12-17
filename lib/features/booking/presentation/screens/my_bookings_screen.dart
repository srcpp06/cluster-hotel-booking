import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/common_widgets.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/widgets/booking_card.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_list_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Faol bronlar yoki tarix ([history] = true).
class MyBookingsScreen extends StatelessWidget {
  final bool history;

  const MyBookingsScreen({super.key, this.history = false});

  @override
  Widget build(BuildContext context) {
    final email = context.select((AuthCubit c) => c.state.user?.email);
    final state = context.watch<BookingsCubit>().state;
    final list = history ? state.history(email) : state.active(email);
    final colors = context.appColors;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: AppHeader(
                      title: history ? 'Booking history' : 'Active bookings',
                      actions: [
                        IconButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRoutes.helpCenter,
                          ),
                          icon: Icon(
                            Icons.help_outline,
                            color: colors.greyscale100,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!history) ...[
                    Gap(12.w),
                    AppIconButton(
                      icon: Icons.history,
                      size: 56.h,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.bookingHistory,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: state.status == LoadStatus.loading
                  ? const Center(child: CircularProgressIndicator())
                  : list.isEmpty
                  ? EmptyState(
                      icon: Icons.luggage_outlined,
                      title: history ? 'No history yet' : 'No active booking',
                      message: 'Find a hotel and book your next stay.',
                      action: AppButton(
                        text: 'Find hotel',
                        width: 140.w,
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.hotelList,
                          arguments: 'Bali',
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: context.read<BookingsCubit>().load,
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                        itemCount: list.length,
                        separatorBuilder: (_, _) => Gap(16.h),
                        itemBuilder: (_, i) => BookingCard(
                          booking: list[i],
                          showStatus:
                              !history ||
                              list[i].status == BookingStatus.refunded,
                          footer:
                              history &&
                                  list[i].status == BookingStatus.completed &&
                                  list[i].userRating == null
                              ? RateStayTile(booking: list[i])
                              : null,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "★ Rating and review — Share your stay experience >"
class RateStayTile extends StatelessWidget {
  final Booking booking;

  const RateStayTile({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AppCard(
      shadow: false,
      borderColor: colors.warning50,
      onTap: () => showRatingDialog(context, booking),
      child: Row(
        children: [
          Icon(Icons.star_rounded, color: colors.warning90, size: 24.r),
          Gap(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rating and review',
                  style: context.textStyles.title2.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colors.greyscale100,
                  ),
                ),
                Text(
                  'Share your stay experience',
                  style: context.textStyles.paragraph2.copyWith(
                    color: colors.greyscale75,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: colors.greyscale100),
        ],
      ),
    );
  }
}

Future<void> showRatingDialog(BuildContext context, Booking booking) async {
  var rating = 5.0;
  final text = TextEditingController();
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: Text('Rate ${booking.hotel.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 1; i <= 5; i++)
                  IconButton(
                    onPressed: () => setState(() => rating = i.toDouble()),
                    icon: Icon(
                      i <= rating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color: ctx.appColors.warning90,
                      size: 32,
                    ),
                  ),
              ],
            ),
            TextField(
              controller: text,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Write your experience',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Submit'),
          ),
        ],
      ),
    ),
  );
  if (result == true && context.mounted) {
    await context.read<BookingsCubit>().rate(booking, rating, text.text.trim());
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thank you for your review!')),
      );
    }
  }
  text.dispose();
}
