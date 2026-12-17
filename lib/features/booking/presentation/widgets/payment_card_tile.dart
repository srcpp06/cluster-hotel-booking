import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CardBrandLogo extends StatelessWidget {
  final CardBrand brand;
  final double? size;

  const CardBrandLogo({super.key, required this.brand, this.size});

  @override
  Widget build(BuildContext context) {
    if (brand == CardBrand.visa) {
      return Text(
        'VISA',
        style: TextStyle(
          fontSize: (size ?? 14).sp,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          color: const Color(0xFF1A1F71),
        ),
      );
    }
    final d = (size ?? 14).r * 1.4;
    return SizedBox(
      width: d * 1.6,
      height: d,
      child: Stack(
        children: [
          CircleAvatar(radius: d / 2, backgroundColor: const Color(0xFFEB001B)),
          Positioned(
            left: d * .6,
            child: CircleAvatar(
              radius: d / 2,
              backgroundColor: const Color(0xFFF79E1B).withValues(alpha: .9),
            ),
          ),
        ],
      ),
    );
  }
}

/// Saqlangan karta (tanlanadigan).
class PaymentCardTile extends StatelessWidget {
  final PaymentCard card;
  final bool selected;
  final VoidCallback? onTap;

  const PaymentCardTile({
    super.key,
    required this.card,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 240.w,
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: selected ? colors.primary0 : colors.greyscale05,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: selected ? colors.primary90 : colors.greyscale30,
          ),
        ),
        child: Row(
          children: [
            CardBrandLogo(brand: card.brand, size: 12),
            Gap(14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.masked,
                    style: context.textStyles.paragraph1.copyWith(
                      color: colors.greyscale100,
                    ),
                  ),
                  Text(
                    card.holder,
                    style: context.textStyles.paragraph2.copyWith(
                      color: colors.greyscale75,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle, size: 20.r, color: colors.primary90),
          ],
        ),
      ),
    );
  }
}
