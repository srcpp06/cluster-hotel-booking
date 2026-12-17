import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Sevimli mehmonxonalar ro'yxati (yurakcha tugmasi).
class WishlistCubit extends Cubit<List<Hotel>> {
  WishlistCubit() : super(const []);

  bool contains(Hotel hotel) => state.any((h) => h.id == hotel.id);

  /// true qaytsa — qo'shildi, false — olib tashlandi.
  bool toggle(Hotel hotel) {
    if (contains(hotel)) {
      emit(state.where((h) => h.id != hotel.id).toList());
      return false;
    }
    emit([hotel, ...state]);
    return true;
  }
}
