import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_buttons.dart';
import 'package:cluster_hotel_booking_app/cores/widgets/app_header.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

/// Kalendar qayta ishlatiladi: args == null bo'lsa qidiruvning check-in
/// sanasini o'zgartiradi, aks holda tanlangan sanani natija sifatida qaytaradi
/// (masalan, bronni ko'chirish — reschedule).
class CalendarArgs {
  final String title;
  final DateTime initial;

  const CalendarArgs({required this.title, required this.initial});
}

class CheckInDateScreen extends StatefulWidget {
  final CalendarArgs? args;

  const CheckInDateScreen({super.key, this.args});

  @override
  State<CheckInDateScreen> createState() => _CheckInDateScreenState();
}

class _CheckInDateScreenState extends State<CheckInDateScreen> {
  late DateTime _selected =
      widget.args?.initial ?? context.read<SearchCubit>().state.query.checkIn;
  late DateTime _month = DateTime(_selected.year, _selected.month);
  final DateTime _today = AppFormatters.dateOnly(DateTime.now());

  /// Demo: har oyning ba'zi kunlari "Sold out".
  bool _soldOut(DateTime d) => d.day % 11 == 5;

  void _pick(DateTime d) {
    setState(() => _selected = d);
  }

  void _save() {
    if (widget.args == null) {
      context.read<SearchCubit>().setCheckIn(_selected);
      Navigator.pop(context);
    } else {
      Navigator.pop(context, _selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final firstDay = DateTime(_month.year, _month.month);
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final offset = firstDay.weekday % 7; // Yakshanba = 0
    final canGoBack = _month.isAfter(DateTime(_today.year, _today.month));

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
          child: Column(
            children: [
              AppHeader(title: widget.args?.title ?? 'Check-in date'),
              Gap(16.h),
              Row(
                children: [
                  AppIconButton(
                    icon: Icons.chevron_left_rounded,
                    onTap: canGoBack
                        ? () => setState(
                            () => _month = DateTime(
                              _month.year,
                              _month.month - 1,
                            ),
                          )
                        : null,
                    color: canGoBack ? null : colors.greyscale50,
                  ),
                  Expanded(
                    child: Text(
                      '${AppFormatters.monthsFull[_month.month - 1]} ${_month.year}',
                      textAlign: TextAlign.center,
                      style: context.textStyles.title1.copyWith(
                        color: colors.greyscale100,
                      ),
                    ),
                  ),
                  AppIconButton(
                    icon: Icons.chevron_right_rounded,
                    onTap: () => setState(
                      () => _month = DateTime(_month.year, _month.month + 1),
                    ),
                  ),
                ],
              ),
              Gap(16.h),
              Row(
                children: [
                  for (final (i, d) in [
                    'S',
                    'M',
                    'T',
                    'W',
                    'T',
                    'F',
                    'S',
                  ].indexed)
                    Expanded(
                      child: Text(
                        d,
                        textAlign: TextAlign.center,
                        style: context.textStyles.title2.copyWith(
                          color: i == 0 ? colors.error90 : colors.greyscale100,
                        ),
                      ),
                    ),
                ],
              ),
              Divider(height: 24.h, color: colors.greyscale30),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: offset + daysInMonth,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisExtent: 50.h,
                ),
                itemBuilder: (_, i) {
                  if (i < offset) return const SizedBox();
                  final day = DateTime(
                    _month.year,
                    _month.month,
                    i - offset + 1,
                  );
                  final past = day.isBefore(_today);
                  final sold = !past && _soldOut(day);
                  final selected = day == _selected;
                  final isToday = day == _today;
                  final disabled = past || sold;
                  return GestureDetector(
                    onTap: disabled ? null : () => _pick(day),
                    child: Center(
                      child: Container(
                        width: 42.r,
                        height: 42.r,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected
                              ? colors.primary90
                              : sold
                              ? colors.error10
                              : isToday
                              ? colors.greyscale30
                              : null,
                        ),
                        child: Text(
                          '${day.day}',
                          style: context.textStyles.paragraph1.copyWith(
                            color: selected
                                ? colors.greyscale0
                                : past
                                ? colors.greyscale50
                                : day.weekday == DateTime.sunday
                                ? colors.error90
                                : colors.greyscale100,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              Gap(8.h),
              Row(
                children: [
                  _Legend('Today', colors.greyscale30),
                  Gap(12.w),
                  _Legend('Sold out', colors.error10),
                  Gap(12.w),
                  _Legend('Selected', colors.primary0),
                ],
              ),
              const Spacer(),
              Text(
                'Check-in: ${AppFormatters.date(_selected)}',
                style: context.textStyles.paragraph1.copyWith(
                  color: colors.greyscale75,
                ),
              ),
              Gap(12.h),
              AppButton(text: 'Save & Continue', onPressed: _save),
              Gap(8.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final String text;
  final Color color;

  const _Legend(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Text(
        text,
        style: context.textStyles.paragraph1.copyWith(
          color: context.appColors.greyscale100,
        ),
      ),
    );
  }
}
