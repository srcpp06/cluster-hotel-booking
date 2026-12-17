import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/repositories/hotel_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum LoadStatus { loading, success, failure }

class HotelListState extends Equatable {
  final LoadStatus status;
  final List<Hotel> hotels;
  final String keyword;
  final HotelFilter filter;
  final String? error;

  const HotelListState({
    this.status = LoadStatus.loading,
    this.hotels = const [],
    this.keyword = '',
    this.filter = const HotelFilter(),
    this.error,
  });

  HotelListState copyWith({
    LoadStatus? status,
    List<Hotel>? hotels,
    String? keyword,
    HotelFilter? filter,
    String? error,
  }) => HotelListState(
    status: status ?? this.status,
    hotels: hotels ?? this.hotels,
    keyword: keyword ?? this.keyword,
    filter: filter ?? this.filter,
    error: error,
  );

  @override
  List<Object?> get props => [status, hotels, keyword, filter, error];
}

class HotelListCubit extends Cubit<HotelListState> {
  final HotelRepository repository;
  final String location;

  HotelListCubit({required this.repository, required this.location})
    : super(const HotelListState());

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final hotels = await repository.searchHotels(
        location: location,
        keyword: state.keyword,
        filter: state.filter,
      );
      if (isClosed) return;
      emit(state.copyWith(status: LoadStatus.success, hotels: hotels));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(status: LoadStatus.failure, error: e.toString()));
    }
  }

  void search(String keyword) {
    emit(state.copyWith(keyword: keyword));
    load();
  }

  void applyFilter(HotelFilter filter) {
    emit(state.copyWith(filter: filter));
    load();
  }
}
