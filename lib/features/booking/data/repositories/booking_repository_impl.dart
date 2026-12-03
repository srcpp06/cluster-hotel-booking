import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_local_data_source.dart';

class BookingRepositoryImpl implements BookingRepository {
  const BookingRepositoryImpl(this._local);
  final BookingLocalDataSource _local;

  @override
  Future<List<Booking>> bookings() async => _local.bookings();
}
