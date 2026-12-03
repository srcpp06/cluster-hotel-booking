import '../entities/booking.dart';

abstract interface class BookingRepository {
  /// Bookings of the signed-in user, newest first.
  Future<List<Booking>> bookings();
}
