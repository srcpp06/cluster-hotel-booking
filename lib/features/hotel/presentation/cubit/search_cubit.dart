import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchState extends Equatable {
  final SearchQuery query;
  final List<String> recentLocations;
  final List<Hotel> viewedHotels;

  const SearchState({
    required this.query,
    this.recentLocations = const ['Bandung, West Java'],
    this.viewedHotels = const [],
  });

  SearchState copyWith({
    SearchQuery? query,
    List<String>? recentLocations,
    List<Hotel>? viewedHotels,
  }) => SearchState(
    query: query ?? this.query,
    recentLocations: recentLocations ?? this.recentLocations,
    viewedHotels: viewedHotels ?? this.viewedHotels,
  );

  @override
  List<Object?> get props => [query, recentLocations, viewedHotels];
}

/// Qidiruv parametrlari (joy, sana, tunlar, mehmonlar) va tarix.
class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchState(query: SearchQuery.initial()));

  void setLocation(String location) {
    final recent = [
      location,
      ...state.recentLocations.where((l) => l != location),
    ].take(5).toList();
    emit(
      state.copyWith(
        query: state.query.copyWith(location: location),
        recentLocations: recent,
      ),
    );
  }

  void removeRecent(String location) => emit(
    state.copyWith(
      recentLocations: state.recentLocations
          .where((l) => l != location)
          .toList(),
    ),
  );

  void setCheckIn(DateTime date) =>
      emit(state.copyWith(query: state.query.copyWith(checkIn: date)));

  void setNights(int nights) =>
      emit(state.copyWith(query: state.query.copyWith(nights: nights)));

  void setGuests({
    required int rooms,
    required int adults,
    required int children,
    required int babies,
  }) => emit(
    state.copyWith(
      query: state.query.copyWith(
        rooms: rooms,
        adults: adults,
        children: children,
        babies: babies,
      ),
    ),
  );

  /// Ko'rilgan mehmonxonalar — bosh sahifadagi "Search history".
  void addViewed(Hotel hotel) => emit(
    state.copyWith(
      viewedHotels: [
        hotel,
        ...state.viewedHotels.where((h) => h.id != hotel.id),
      ].take(6).toList(),
    ),
  );
}
