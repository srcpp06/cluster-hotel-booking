import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';

class SocialLoginButton extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onPressed;
  const SocialLoginButton({
    super.key,
    required this.imageUrl,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: context.appColors.greyscale0,
        overlayColor: context.appColors.greyscale100,
        minimumSize: Size(101.w, 52.h),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color:context.appColors.greyscale30, 
            width: 1
          ),
          borderRadius: BorderRadiusGeometry.circular(100.r)
        )
      ),
      child: SvgPicture.asset(imageUrl, width: 24.r, fit: BoxFit.cover),
    );
  }
}
