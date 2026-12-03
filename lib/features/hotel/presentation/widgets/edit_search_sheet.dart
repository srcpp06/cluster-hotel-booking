import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/sheet_card.dart';
import '../../domain/entities/search_query.dart';
import '../cubit/search_cubit.dart';
import 'search_form.dart';

/// "Book - hotel/edit": change the stay without leaving the results.
/// Resolves to `true` when the user pressed Search.
Future<bool?> showEditSearchSheet(BuildContext context) {
  final cubit = context.read<SearchCubit>();
  return showAppBottomSheet<bool>(
    context,
    plain: true,
    builder: (ctx) => BlocProvider.value(
      value: cubit,
      child: SheetCard(
        title: 'Booking',
        child: BlocBuilder<SearchCubit, SearchQuery>(
          builder: (ctx, q) => SearchForm(
            query: q,
            onLocation: () => ctx.push(Routes.searchLocation),
            onDate: () => ctx.push(Routes.searchCheckIn),
            onNights: () => ctx.push(Routes.searchDuration),
            onGuests: () => ctx.push(Routes.searchGuests),
            onSearch: () => Navigator.of(ctx).pop(true),
          ),
        ),
      ),
    ),
  );
}
