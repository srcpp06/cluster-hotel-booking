import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/list_tile_card.dart';
import '../../../../core/widgets/page_top_bar.dart';
import '../cubit/search_cubit.dart';

/// "Book - home/search/duration": choose 1–7 nights.
class DurationPage extends StatelessWidget {
  const DurationPage({super.key, this.maxNights = 7});

  final int maxNights;

  @override
  Widget build(BuildContext context) {
    final q = context.watch<SearchCubit>().state;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 16.w),
          children: [
            PageTopBar(title: 'Choose duration', subtitle: 'Check-in on ${Fmt.date(q.checkIn)}'),
            SizedBox(height: 12.w),
            for (var n = 1; n <= maxNights; n++) ...[
              if (n > 1) SizedBox(height: 8.w),
              ListTileCard(
                icon: AppIcons.night,
                iconSize: 20,
                title: Fmt.nights(n),
                subtitle: 'Check-out ${Fmt.shortDate(q.copyWith(nights: n).checkOut)}',
                onTap: () {
                  context.read<SearchCubit>().setNights(n);
                  context.pop();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
