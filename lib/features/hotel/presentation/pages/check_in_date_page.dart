import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/clock.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../cubit/search_cubit.dart';

/// "Book - home/search/checkin-date": month calendar with today and
/// sold-out markers.
class CheckInDatePage extends StatefulWidget {
  const CheckInDatePage({super.key});

  @override
  State<CheckInDatePage> createState() => _CheckInDatePageState();
}

class _CheckInDatePageState extends State<CheckInDatePage> {
  late final DateTime _today = sl<Clock>().today();
  late DateTime _month = DateTime(_today.year, _today.month);
  Set<DateTime> _soldOut = const {};

  @override
  void initState() {
    super.initState();
    sl<HotelRepository>().soldOutDates().then((v) {
      if (mounted) setState(() => _soldOut = v);
    });
  }

  bool get _canGoBack => _month.isAfter(DateTime(_today.year, _today.month));

  void _shift(int months) => setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<SearchCubit>().state.checkIn;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 16.w),
          children: [
            const PageTopBar(title: 'Check-in date'),
            SizedBox(height: 12.w),
            Row(
              children: [
                _NavButton(icon: AppIcons.chevronLeft, onTap: _canGoBack ? () => _shift(-1) : null),
                Expanded(
                  child: Text(Fmt.month(_month), textAlign: TextAlign.center, style: AppTextStyles.title1),
                ),
                _NavButton(icon: AppIcons.chevronRight, onTap: () => _shift(1)),
              ],
            ),
            SizedBox(height: 12.w),
            _week([
              for (final (i, d) in const ['S', 'M', 'T', 'W', 'T', 'F', 'S'].indexed)
                Text(
                  d,
                  style: AppTextStyles.title2.copyWith(color: i == 0 ? AppColors.accent : AppColors.greyscale100),
                ),
            ]),
            SizedBox(height: 12.w),
            const Divider(height: 1, thickness: 1, color: AppColors.greyscale30),
            SizedBox(height: 12.w),
            ..._grid(selected),
            SizedBox(height: 12.w),
            Row(
              children: [
                const _Legend(label: 'Today', color: AppColors.greyscale30),
                SizedBox(width: 12.w),
                const _Legend(label: 'Sold out', color: AppColors.accentLight),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Six fixed rows so the page height never jumps between months.
  List<Widget> _grid(DateTime selected) {
    final first = DateTime(_month.year, _month.month);
    final lead = first.weekday % 7;
    final days = DateUtils.getDaysInMonth(_month.year, _month.month);
    return [
      for (var row = 0; row < 6; row++) ...[
        if (row > 0) SizedBox(height: 8.w),
        _week([
          for (var col = 0; col < 7; col++)
            () {
              final n = row * 7 + col - lead + 1;
              if (n < 1 || n > days) return const SizedBox.shrink();
              final date = DateTime(_month.year, _month.month, n);
              return _Day(
                day: n,
                isPast: date.isBefore(_today),
                isToday: date == _today,
                isSunday: col == 0,
                isSoldOut: _soldOut.contains(date),
                isSelected: date == selected,
                onTap: () {
                  context.read<SearchCubit>().setCheckIn(date);
                  context.pop();
                },
              );
            }(),
        ]),
      ],
    ];
  }

  Widget _week(List<Widget> cells) => SizedBox(
    height: 42.w,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final c in cells)
          SizedBox(
            width: 42.w,
            child: Center(child: c),
          ),
      ],
    ),
  );
}

class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.isPast,
    required this.isToday,
    required this.isSunday,
    required this.isSoldOut,
    required this.isSelected,
    required this.onTap,
  });

  final int day;
  final bool isPast, isToday, isSunday, isSoldOut, isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = !isPast && !isSoldOut;
    final Color? bg;
    final Color fg;
    if (isSelected) {
      bg = AppColors.primary75;
      fg = AppColors.greyscale0;
    } else if (isSoldOut) {
      bg = AppColors.accentLight;
      fg = AppColors.accent;
    } else if (isToday) {
      bg = AppColors.greyscale30;
      fg = AppColors.greyscale100;
    } else {
      bg = null;
      fg = isPast ? AppColors.greyscale50 : (isSunday ? AppColors.accent : AppColors.greyscale100);
    }
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 42.r,
        height: 42.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        child: Text('$day', style: AppTextStyles.paragraph1.copyWith(color: fg)),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.r,
        height: 40.r,
        decoration: BoxDecoration(
          color: AppColors.greyscale0,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.greyscale30),
          boxShadow: AppShadows.xSmall,
        ),
        child: AppIcon(icon, size: 20, color: onTap == null ? AppColors.greyscale50 : AppColors.greyscale100),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.w),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(57.r)),
      child: Text(label, style: AppTextStyles.paragraph1),
    );
  }
}
