import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/usecases/auth_usecases.dart';
import '../../domain/entities/hotel.dart';
import '../../domain/repositories/hotel_repository.dart';
import '../../domain/usecases/hotel_usecases.dart';

class HotelDetailState extends Equatable {
  const HotelDetailState({this.hotel, this.wished = false, this.signedIn = false, this.error});

  final Hotel? hotel;
  final bool wished;

  /// Guests get the "Log in for get benefit" banners and blurred reviews.
  final bool signedIn;
  final String? error;

  bool get loading => hotel == null && error == null;

  @override
  List<Object?> get props => [hotel, wished, signedIn, error];
}

class HotelDetailCubit extends Cubit<HotelDetailState> {
  HotelDetailCubit(this._getHotel, this._toggle, this._repo, this._currentUser) : super(const HotelDetailState());

  final GetHotel _getHotel;
  final ToggleWishlist _toggle;
  final HotelRepository _repo;
  final GetCurrentUser _currentUser;

  Future<void> load(String id) async {
    final user = await _currentUser();
    final wishlist = await _repo.wishlistIds();
    final r = await _getHotel(id);
    emit(
      r.fold(
        (f) => HotelDetailState(error: f.message, signedIn: user != null),
        (h) => HotelDetailState(hotel: h, wished: wishlist.contains(h.id), signedIn: user != null),
      ),
    );
  }

  /// Returns `true` when the hotel was added.
  Future<bool> toggleWishlist() async {
    final h = state.hotel;
    if (h == null) return false;
    final added = (await _toggle(h.id)).fold((_) => false, (v) => v);
    emit(HotelDetailState(hotel: h, wished: added, signedIn: state.signedIn));
    return added;
  }
}
