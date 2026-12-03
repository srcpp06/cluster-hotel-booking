import '../../../../core/utils/clock.dart';
import '../../../hotel/data/datasources/hotel_catalog.dart';
import '../../domain/entities/booking.dart';

class BookingLocalDataSource {
  const BookingLocalDataSource(this._clock);

  final Clock _clock;

  /// Demo reservations of the seeded account.
  List<Booking> bookings() {
    final hotel = HotelCatalog.hotels.first;
    final room = hotel.rooms.first;
    final today = _clock.today();
    return [
      Booking(
        id: '1234567890',
        hotel: hotel,
        room: room,
        offer: room.offers.first,
        checkIn: today.add(const Duration(days: 1)),
        nights: 1,
        rooms: 1,
        total: 510,
        status: BookingStatus.waitingCheckIn,
      ),
    ];
  }
}
