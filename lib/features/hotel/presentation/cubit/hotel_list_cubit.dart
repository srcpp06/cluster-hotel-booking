import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/hotel.dart';
import '../../domain/entities/hotel_filter.dart';
import '../../domain/entities/search_query.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../../domain/usecases/hotel_usecases.dart';

class HotelListState extends Equatable {
  const HotelListState({
    this.loading = true,
    this.hotels = const [],
    this.wishlist = const {},
    this.keyword = '',
    this.filter = const HotelFilter(),
    this.error,
  });

  final bool loading;
  final List<Hotel> hotels;
  final Set<String> wishlist;
  final String keyword;
  final HotelFilter filter;
  final String? error;

  List<Hotel> get visible => hotels.where(filter.matches).toList();

  HotelListState copyWith({
    bool? loading,
    List<Hotel>? hotels,
    Set<String>? wishlist,
    String? keyword,
    HotelFilter? filter,
    String? Function()? error,
  }) => HotelListState(
    loading: loading ?? this.loading,
    hotels: hotels ?? this.hotels,
    wishlist: wishlist ?? this.wishlist,
    keyword: keyword ?? this.keyword,
    filter: filter ?? this.filter,
    error: error != null ? error() : this.error,
  );

  @override
  List<Object?> get props => [loading, hotels, wishlist, keyword, filter, error];
}

class HotelListCubit extends Cubit<HotelListState> {
  HotelListCubit(this._search, this._toggle, this._repo) : super(const HotelListState());

  final SearchHotels _search;
  final ToggleWishlist _toggle;
  final HotelRepository _repo;

  Future<void> load(SearchQuery query) async {
    emit(state.copyWith(loading: true, error: () => null));
    final wishlist = await _repo.wishlistIds();
    final r = await _search((query: query, keyword: state.keyword));
    emit(
      r.fold(
        (f) => state.copyWith(loading: false, error: () => f.message),
        (hotels) => state.copyWith(loading: false, hotels: hotels, wishlist: wishlist),
      ),
    );
  }

  Future<void> search(SearchQuery query, String keyword) async {
    emit(state.copyWith(keyword: keyword));
    await load(query);
  }

  /// Wishlist page: lists the saved hotels.
  Future<void> loadWishlist() async {
    final hotels = await _repo.wishlist();
    emit(state.copyWith(loading: false, hotels: hotels, wishlist: hotels.map((h) => h.id).toSet()));
  }

  void applyFilter(HotelFilter f) => emit(state.copyWith(filter: f));

  /// Returns `true` when the hotel was added.
  Future<bool> toggleWishlist(Hotel h) async {
    final added = (await _toggle(h.id)).fold((_) => false, (v) => v);
    final ids = {...state.wishlist};
    added ? ids.add(h.id) : ids.remove(h.id);
    emit(state.copyWith(wishlist: ids));
    return added;
  }
}
