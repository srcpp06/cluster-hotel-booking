import 'dart:ui';

import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Orqa fonni xiralashtirib (blur) pastdan chiqadigan sheet.
/// Figma'dagi barcha bottom sheet'lar (Log Out, Language, Filter) shu ko'rinishda.
Future<T?> showBlurBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool showHandle = true,
  double? maxHeightFactor,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: .3),
    builder: (sheetContext) {
      final maxHeight =
          MediaQuery.sizeOf(sheetContext).height * (maxHeightFactor ?? .9);
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              bottom: 16.h + MediaQuery.viewInsetsOf(sheetContext).bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxHeight),
              child: Material(
                color: sheetContext.appColors.greyscale0,
                borderRadius: BorderRadius.circular(20.r),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showHandle)
                      Container(
                        margin: EdgeInsets.only(top: 12.h),
                        width: 60.w,
                        height: 5.h,
                        decoration: BoxDecoration(
                          color: sheetContext.appColors.greyscale30,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                    Flexible(child: builder(sheetContext)),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
