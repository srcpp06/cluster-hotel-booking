import 'dart:math';

import 'package:cluster_hotel_booking_app/cores/utils/app_formatters.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/booking.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/entities/payment_card.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:cluster_hotel_booking_app/features/hotel/data/datasources/hotel_mock_data_source.dart';

/// Demo: bronlar xotirada (in-memory) saqlanadi va bir nechta namunaviy
/// bron bilan boshlanadi.
class BookingRepositoryImpl implements BookingRepository {
  final List<Booking> _bookings = [];
  final _random = Random();

  BookingRepositoryImpl() {
    final hotels = HotelMockDataSource.hotels;
    const card = PaymentCard(
      id: 'c1',
      number: '4111 1111 1111 1234',
      holder: 'John Doe',
      expiry: '12/27',
      cvv: '123',
    );
    const guest = GuestInfo(
      firstName: 'John',
      lastName: 'Doe',
      email: 'johndoe@gmail.com',
      phone: '+10987654321',
      guestName: 'John Doe',
    );
    final today = AppFormatters.dateOnly(DateTime.now());
    Booking make(int i, int hotel, int dayOffset, BookingStatus status) {
      final h = hotels[hotel];
      return Booking(
        id: '12345678${90 + i}',
        hotel: h,
        room: h.rooms.first,
        offer: h.rooms.first.offers.first,
        checkIn: today.add(Duration(days: dayOffset)),
        nights: 1,
        rooms: 1,
        roomNumber: '0${i + 3}',
        guest: guest,
        payment: i.isEven
            ? const PaymentMethod.card(card)
            : const PaymentMethod.paypal('johndoe@gmail.com'),
        status: status,
      );
    }

    _bookings.addAll([
      make(0, 0, 3, BookingStatus.waitingCheckIn),
      make(1, 1, 0, BookingStatus.checkedIn),
      make(2, 0, -20, BookingStatus.completed),
      make(3, 2, -45, BookingStatus.completed),
    ]);
  }

  Future<void> _delay() =>
      Future<void>.delayed(const Duration(milliseconds: 500));

  @override
  Future<List<Booking>> getBookings() async {
    await _delay();
    return List.unmodifiable(_bookings);
  }

  @override
  Future<Booking> createBooking(Booking booking) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    final created = Booking(
      id: '${1000000000 + _random.nextInt(899999999)}',
      hotel: booking.hotel,
      room: booking.room,
      offer: booking.offer,
      checkIn: booking.checkIn,
      nights: booking.nights,
      rooms: booking.rooms,
      roomNumber: (_random.nextInt(40) + 1).toString().padLeft(2, '0'),
      guest: booking.guest,
      payment: booking.payment,
      status: BookingStatus.waitingCheckIn,
    );
    _bookings.insert(0, created);
    return created;
  }

  @override
  Future<Booking> updateBooking(Booking booking) async {
    await _delay();
    final i = _bookings.indexWhere((b) => b.id == booking.id);
    if (i != -1) _bookings[i] = booking;
    return booking;
  }
}

class PaymentRepositoryImpl implements PaymentRepository {
  final List<PaymentCard> _cards = [
    const PaymentCard(
      id: 'c1',
      number: '4111 1111 1111 1234',
      holder: 'John Doe',
      expiry: '12/27',
      cvv: '123',
    ),
    const PaymentCard(
      id: 'c2',
      number: '5555 5555 5555 1234',
      holder: 'John Doe',
      expiry: '12/27',
      cvv: '123',
    ),
  ];
  String? _paypal;

  @override
  List<PaymentCard> getCards() => List.unmodifiable(_cards);

  @override
  Future<PaymentCard> addCard(PaymentCard card) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (_cards.length >= PaymentRepository.maxCards) {
      throw Exception('Maximum limit is ${PaymentRepository.maxCards} card');
    }
    _cards.add(card);
    return card;
  }

  @override
  Future<void> removeCard(String id) async =>
      _cards.removeWhere((c) => c.id == id);

  @override
  String? getPaypal() => _paypal;

  @override
  Future<void> savePaypal(String? email) async => _paypal = email;
}
