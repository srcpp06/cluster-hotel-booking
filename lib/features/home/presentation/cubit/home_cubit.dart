import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/entities/user.dart';
import '../../../auth/domain/usecases/auth_usecases.dart';
import '../../../booking/domain/entities/booking.dart';
import '../../../booking/domain/repositories/booking_repository.dart';
import '../../../hotel/domain/entities/hotel.dart';
import '../../../hotel/domain/repositories/hotel_repository.dart';

class HomeState extends Equatable {
  const HomeState({this.loading = true, this.user, this.history = const [], this.latestBooking});

  final bool loading;

  /// `null` for guests — the top bar then shows "Log In".
  final User? user;
  final List<Hotel> history;
  final Booking? latestBooking;

  @override
  List<Object?> get props => [loading, user, history, latestBooking];
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._currentUser, this._hotels, this._bookings) : super(const HomeState());

  final GetCurrentUser _currentUser;
  final HotelRepository _hotels;
  final BookingRepository _bookings;

  Future<void> load() async {
    final user = await _currentUser();
    final history = await _hotels.viewedHotels();
    final bookings = user == null ? const <Booking>[] : await _bookings.bookings();
    final active = bookings.where((b) => b.status.isActive);
    emit(HomeState(loading: false, user: user, history: history, latestBooking: active.firstOrNull));
  }
}
