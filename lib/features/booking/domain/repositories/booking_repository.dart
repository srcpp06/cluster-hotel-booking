import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';

abstract class BookingRepository {
  Future<List<Booking>> getBookings();
  Future<Booking> createBooking(Booking booking);
  Future<Booking> updateBooking(Booking booking);
}

abstract class PaymentRepository {
  static const maxCards = 3;

  List<PaymentCard> getCards();
  Future<PaymentCard> addCard(PaymentCard card);
  Future<void> removeCard(String id);
  String? getPaypal();
  Future<void> savePaypal(String? email);
}
