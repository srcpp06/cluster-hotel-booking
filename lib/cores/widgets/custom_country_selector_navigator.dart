import 'dart:ui';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_country_selector/flutter_country_selector.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phone_form_field/phone_form_field.dart';

/// Davlat tanlash oynasi: fonni xiralashtirib, pastdan chiqadi.
class CustomCountrySelectorNavigator extends CountrySelectorNavigator {
  CustomCountrySelectorNavigator({required super.searchAutofocus});
  @override
  Future<IsoCode?> show(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: .3),
      isScrollControlled: true,
      isDismissible: true,
      context: context,
      builder: (_) {
        return Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: EdgeInsets.all(16),
                height: 500.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.appColors.greyscale0,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                    bottom: Radius.circular(8.r),
                  ),
                ),
                child: CountrySelectorSheet(
                  onCountrySelected: (country) =>
                      Navigator.pop(context, country),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
