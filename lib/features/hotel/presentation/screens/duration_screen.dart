import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_card.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DurationScreen extends StatelessWidget {
  const DurationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final q = context.read<SearchCubit>().state.query;
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 8.h),
              child: AppHeader(
                title: 'Choose duration',
                subtitle: 'Check-in on ${AppFormatters.date(q.checkIn)}',
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
                itemCount: 14,
                separatorBuilder: (_, _) => Gap(8.h),
                itemBuilder: (_, i) {
                  final n = i + 1;
                  final selected = n == q.nights;
                  return AppCard(
                    shadow: false,
                    padding: EdgeInsets.all(14.r),
                    borderColor: selected ? colors.primary90 : null,
                    color: selected ? colors.primary0 : null,
                    onTap: () {
                      context.read<SearchCubit>().setNights(n);
                      Navigator.pop(context);
                    },
                    child: Row(
                      children: [
                        const IconBox(icon: Icons.nights_stay_outlined),
                        Gap(16.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppFormatters.nights(n),
                              style: context.textStyles.paragraph1.copyWith(
                                color: colors.greyscale100,
                              ),
                            ),
                            Text(
                              'Check-out ${AppFormatters.shortDate(q.checkIn.add(Duration(days: n)))}',
                              style: context.textStyles.paragraph2.copyWith(
                                color: colors.greyscale75,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        if (selected)
                          Icon(Icons.check_rounded, color: colors.primary90),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
