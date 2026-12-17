import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/status_sheet.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Yurakcha: bosilganda Wishlist'ga qo'shadi/olib tashlaydi.
class WishlistButton extends StatelessWidget {
  final Hotel hotel;
  final bool bordered;

  const WishlistButton({super.key, required this.hotel, this.bordered = true});

  @override
  Widget build(BuildContext context) {
    final liked = context.select<WishlistCubit, bool>(
      (c) => c.state.any((h) => h.id == hotel.id),
    );
    return IconButton(
      visualDensity: VisualDensity.compact,
      onPressed: () {
        final added = context.read<WishlistCubit>().toggle(hotel);
        showAppSnack(
          context,
          added ? 'Added to wishlist' : 'Removed from wishlist',
        );
      },
      icon: Icon(
        liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        size: 24.r,
        color: liked ? context.appColors.accent : context.appColors.greyscale75,
      ),
    );
  }
}
