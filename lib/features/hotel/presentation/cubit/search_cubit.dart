import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/clock.dart';
import '../../domain/entities/destination.dart';
import '../../domain/entities/search_query.dart';

/// App-wide booking search criteria shared by Home, the search sub pages,
/// the hotel list and checkout.
class SearchCubit extends Cubit<SearchQuery> {
  SearchCubit(Clock clock) : super(SearchQuery(checkIn: clock.today().add(const Duration(days: 1))));

  void setDestination(Destination d) => emit(state.copyWith(destination: d));

  void setCheckIn(DateTime d) => emit(state.copyWith(checkIn: DateTime(d.year, d.month, d.day)));

  void setNights(int n) => emit(state.copyWith(nights: n));

  void setGuests({required int rooms, required int adults, required int children, required int babies}) =>
      emit(state.copyWith(rooms: rooms, adults: adults, children: children, babies: babies));
}
