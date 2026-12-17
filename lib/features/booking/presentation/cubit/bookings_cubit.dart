import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/hotel_list_cubit.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingsState extends Equatable {
  final LoadStatus status;
  final List<Booking> bookings;

  const BookingsState({
    this.status = LoadStatus.loading,
    this.bookings = const [],
  });

  /// Faqat joriy foydalanuvchining bronlari (kontakt email bo'yicha).
  List<Booking> mine(String? email) =>
      bookings.where((b) => b.guest.email == email).toList();

  List<Booking> active(String? email) =>
      mine(email).where((b) => b.status.isActive).toList();

  List<Booking> history(String? email) =>
      mine(email).where((b) => !b.status.isActive).toList();

  Booking? byId(String id) {
    for (final b in bookings) {
      if (b.id == id) return b;
    }
    return null;
  }

  @override
  List<Object?> get props => [status, bookings];
}

class BookingsCubit extends Cubit<BookingsState> {
  final BookingRepository repository;

  BookingsCubit(this.repository) : super(const BookingsState());

  Future<void> load() async {
    final list = await repository.getBookings();
    emit(BookingsState(status: LoadStatus.success, bookings: list));
  }

  Future<Booking> create(Booking booking) async {
    final created = await repository.createBooking(booking);
    await load();
    return created;
  }

  Future<void> _update(Booking booking) async {
    await repository.updateBooking(booking);
    await load();
  }

  Future<void> refund(Booking b) =>
      _update(b.copyWith(status: BookingStatus.refunded));

  Future<void> reschedule(Booking b, DateTime date) =>
      _update(b.copyWith(checkIn: date));

  Future<void> checkIn(Booking b) =>
      _update(b.copyWith(status: BookingStatus.checkedIn));

  Future<void> checkOutEarly(Booking b) =>
      _update(b.copyWith(status: BookingStatus.completed));

  Future<void> rate(Booking b, double rating, String review) =>
      _update(b.copyWith(userRating: rating, userReview: review));
}
