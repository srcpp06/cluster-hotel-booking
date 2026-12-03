import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/destination.dart';
import '../../domain/repositories/hotel_repository.dart';

class LocationSearchState extends Equatable {
  const LocationSearchState({
    this.keyword = '',
    this.recent = const [],
    this.suggestions = const [],
    this.nearby,
    this.locating = false,
  });

  final String keyword;
  final List<Destination> recent;
  final List<Destination> suggestions;

  /// Resolved "Nearby location" — once set the page lists nearby places.
  final Destination? nearby;
  final bool locating;

  bool get isSearching => keyword.trim().isNotEmpty;

  LocationSearchState copyWith({
    String? keyword,
    List<Destination>? recent,
    List<Destination>? suggestions,
    Destination? nearby,
    bool? locating,
  }) => LocationSearchState(
    keyword: keyword ?? this.keyword,
    recent: recent ?? this.recent,
    suggestions: suggestions ?? this.suggestions,
    nearby: nearby ?? this.nearby,
    locating: locating ?? this.locating,
  );

  @override
  List<Object?> get props => [keyword, recent, suggestions, nearby, locating];
}

class LocationSearchCubit extends Cubit<LocationSearchState> {
  LocationSearchCubit(this._repo) : super(const LocationSearchState());

  final HotelRepository _repo;

  Future<void> load() async {
    final recent = await _repo.recentDestinations();
    final suggestions = await _repo.destinations();
    emit(state.copyWith(recent: recent, suggestions: suggestions));
  }

  Future<void> keywordChanged(String v) async {
    emit(state.copyWith(keyword: v));
    final list = await _repo.destinations(keyword: v);
    if (state.keyword == v) emit(state.copyWith(suggestions: list));
  }

  Future<void> useCurrentLocation() async {
    emit(state.copyWith(locating: true));
    final d = await _repo.nearbyDestination();
    emit(state.copyWith(nearby: d, locating: false));
  }

  Future<void> select(Destination d) => _repo.addRecentDestination(d);

  Future<void> removeRecent(Destination d) async {
    await _repo.removeRecentDestination(d);
    emit(state.copyWith(recent: await _repo.recentDestinations()));
  }
}
