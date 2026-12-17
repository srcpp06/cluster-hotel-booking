import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/hotel.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:flutter/material.dart';

/// Backend bo'lmagani uchun demo ma'lumotlar manbai.
/// Real loyihada bu yerda Dio/http orqali API chaqiriladi.
class HotelMockDataSource {
  static const _img = 'assets/images';

  static const pool = Facility('Swimming pool', Icons.pool_outlined);
  static const smoking = Facility('Smoking area', Icons.smoking_rooms_outlined);
  static const wifi = Facility('WiFi', Icons.wifi_rounded);
  static const tv = Facility('Television', Icons.tv_outlined);
  static const ac = Facility('AC', Icons.ac_unit_rounded);
  static const shower = Facility('Shower', Icons.shower_outlined);
  static const parking = Facility('Parking', Icons.directions_car_outlined);
  static const fridge = Facility('Refrigerator', Icons.kitchen_outlined);
  static const gym = Facility('Gym', Icons.fitness_center_outlined);
  static const restaurant = Facility('Restaurant', Icons.restaurant_outlined);
  static const spa = Facility('Spa', Icons.spa_outlined);
  static const laundry = Facility(
    'Laundry',
    Icons.local_laundry_service_outlined,
  );

  static const _bedroom = [
    Facility('King bed', Icons.bed_outlined),
    tv,
    wifi,
    fridge,
    ac,
    Facility('Mineral water', Icons.water_drop_outlined),
  ];
  static const _bathroom = [
    shower,
    Facility('Bathtub', Icons.bathtub_outlined),
    Facility('Water heater', Icons.hot_tub_outlined),
    Facility('Sink', Icons.wash_outlined),
    Facility('Towel', Icons.dry_cleaning_outlined),
    Facility('Tissue', Icons.receipt_outlined),
    Facility('Toothpaste', Icons.brush_outlined),
    Facility('Soap & Shampoo', Icons.soap_outlined),
  ];

  static const _text =
      'Great stay! The room was clean and spacious, staff were very friendly '
      'and helpful. Breakfast had many options and the pool area was '
      'beautiful. Would definitely come back again.';

  static const _reviews = [
    Review(
      author: 'John Doe',
      avatar: '$_img/reviewer.jpg',
      joined: 'Join 1 month ago',
      rating: 4.5,
      text: _text,
      photos: ['$_img/review_1.jpg', '$_img/review_2.jpg', '$_img/hotel_4.jpg'],
      postedAgo: '3 days ago',
      roomName: 'Deluxe room',
    ),
    Review(
      author: 'Anna Smith',
      avatar: '$_img/avatar.jpg',
      joined: 'Join 6 months ago',
      rating: 5,
      text:
          'Amazing location near the beach. Quiet at night and the '
          'bed was very comfortable. Highly recommended for families.',
      photos: ['$_img/hotel_5.jpg', '$_img/hotel_6.jpg'],
      postedAgo: '1 week ago',
      roomName: 'Suite',
    ),
    Review(
      author: 'Michael Lee',
      avatar: '$_img/reviewer.jpg',
      joined: 'Join 1 year ago',
      rating: 4,
      text:
          'Nice hotel for business trip. Fast WiFi and a good '
          'meeting room. Check-in took a little longer than expected.',
      photos: [],
      postedAgo: '2 weeks ago',
      roomName: 'Deluxe room',
    ),
    Review(
      author: 'Sara Kim',
      avatar: '$_img/avatar.jpg',
      joined: 'Join 3 months ago',
      rating: 3,
      text:
          'Room was good but the air conditioner was noisy. Staff '
          'fixed it quickly after we reported.',
      photos: ['$_img/hotel_8.jpg'],
      postedAgo: '1 month ago',
      roomName: 'Deluxe room',
    ),
  ];

  static const _nearby = [
    NearbyPlace('Veranda Restaurant', 'Restaurants', '5m', 0xFFF0B726),
    NearbyPlace('Prinsesse Resort Ciloto', 'Landmarks', '524m', 0xFF8E44EC),
    NearbyPlace('Rabbit Village', 'Entertainment & games', '2.4km', 0xFFCC725D),
    NearbyPlace('Sanur Beach', 'Beach', '800m', 0xFF4A90E2),
    NearbyPlace('Bali Mall', 'Shopping', '3.1km', 0xFF6F9585),
  ];

  static List<RoomType> _rooms(String hotelId, double base) => [
    RoomType(
      id: '$hotelId-deluxe',
      name: 'Deluxe',
      images: [
        '$_img/room_1.jpg',
        '$_img/hotel_4.jpg',
        '$_img/hotel_5.jpg',
        '$_img/hotel_8.jpg',
      ],
      size: 24,
      capacity: '2 adults & 1 children',
      bed: 'King bed',
      bedroom: _bedroom,
      bathroom: _bathroom,
      offers: [
        RoomOffer(
          id: '$hotelId-deluxe-1',
          name: 'Deluxe Room',
          breakfast: false,
          refundable: true,
          originalPrice: base + 50,
          price: base,
          roomsLeft: 1,
        ),
        RoomOffer(
          id: '$hotelId-deluxe-2',
          name: 'Deluxe Room with Breakfast',
          breakfast: true,
          refundable: true,
          originalPrice: base + 50,
          price: base + 20,
          roomsLeft: 1,
        ),
      ],
    ),
    RoomType(
      id: '$hotelId-suite',
      name: 'Suite',
      images: ['$_img/room_2.jpg', '$_img/hotel_9.jpg', '$_img/hotel_6.jpg'],
      size: 42,
      capacity: '3 adults & 2 children',
      bed: 'King bed',
      bedroom: _bedroom,
      bathroom: _bathroom,
      offers: [
        RoomOffer(
          id: '$hotelId-suite-1',
          name: 'Suite Room',
          breakfast: false,
          refundable: false,
          originalPrice: base * 1.8,
          price: base * 1.6,
          roomsLeft: 2,
        ),
        RoomOffer(
          id: '$hotelId-suite-2',
          name: 'Suite Room with Breakfast',
          breakfast: true,
          refundable: true,
          originalPrice: base * 1.9,
          price: base * 1.7,
          roomsLeft: 3,
        ),
      ],
    ),
  ];

  static final List<Hotel> hotels = [
    Hotel(
      id: 'h1',
      name: 'Sanur Resort',
      city: 'Bali',
      area: 'Sanur',
      address:
          'Jl. Bypass Ngurah Rai No.452, Sanur, Denpasar Selatan, Kota Denpasar, Bali 80227',
      stars: 5,
      rating: 4.9,
      reviewCount: 100,
      pricePerNight: 500,
      roomsLeft: 2,
      images: [
        '$_img/hotel_10.jpg',
        '$_img/hotel_1.jpg',
        '$_img/hotel_4.jpg',
        '$_img/hotel_5.jpg',
        '$_img/hotel_11.jpg',
      ],
      facilities: const [
        pool,
        smoking,
        wifi,
        tv,
        ac,
        shower,
        parking,
        fridge,
        gym,
        restaurant,
        spa,
        laundry,
      ],
      rooms: _rooms('h1', 500),
      reviews: _reviews,
      nearby: _nearby,
      mapX: .37,
      mapY: .52,
    ),
    Hotel(
      id: 'h2',
      name: 'Sanur Beach Villa',
      city: 'Bali',
      area: 'Sanur',
      address: 'Jl. Danau Tamblingan No.89, Sanur, Denpasar, Bali 80228',
      stars: 4,
      rating: 4.7,
      reviewCount: 86,
      pricePerNight: 350,
      roomsLeft: 2,
      images: [
        '$_img/hotel_2.jpg',
        '$_img/hotel_6.jpg',
        '$_img/hotel_7.jpg',
        '$_img/hotel_11.jpg',
      ],
      facilities: const [pool, wifi, tv, ac, shower, parking, restaurant],
      rooms: _rooms('h2', 350),
      reviews: _reviews.sublist(1),
      nearby: _nearby.sublist(1),
      mapX: .22,
      mapY: .36,
    ),
    Hotel(
      id: 'h3',
      name: 'Ubud Jungle Retreat',
      city: 'Bali',
      area: 'Ubud',
      address: 'Jl. Raya Sayan, Ubud, Gianyar, Bali 80571',
      stars: 5,
      rating: 4.8,
      reviewCount: 214,
      pricePerNight: 620,
      roomsLeft: 4,
      images: [
        '$_img/hotel_3.jpg',
        '$_img/hotel_8.jpg',
        '$_img/hotel_9.jpg',
        '$_img/hotel_1.jpg',
      ],
      facilities: const [pool, wifi, ac, shower, spa, restaurant, gym],
      rooms: _rooms('h3', 620),
      reviews: _reviews,
      nearby: _nearby,
      mapX: .62,
      mapY: .18,
    ),
    Hotel(
      id: 'h4',
      name: 'Kuta Beach Hotel',
      city: 'Bali',
      area: 'Kuta',
      address: 'Jl. Pantai Kuta No.1, Kuta, Badung, Bali 80361',
      stars: 3,
      rating: 4.2,
      reviewCount: 58,
      pricePerNight: 120,
      roomsLeft: 6,
      images: ['$_img/hotel_11.jpg', '$_img/hotel_5.jpg', '$_img/hotel_6.jpg'],
      facilities: const [wifi, tv, ac, shower, parking],
      rooms: _rooms('h4', 120),
      reviews: _reviews.sublist(2),
      nearby: _nearby.sublist(2),
      mapX: .3,
      mapY: .7,
    ),
    Hotel(
      id: 'h5',
      name: 'Denpasar City Inn',
      city: 'Bali',
      area: 'Denpasar',
      address: 'Jl. Gajah Mada No.12, Denpasar, Bali 80112',
      stars: 3,
      rating: 3.9,
      reviewCount: 41,
      pricePerNight: 85,
      roomsLeft: 3,
      images: ['$_img/hotel_7.jpg', '$_img/hotel_9.jpg', '$_img/hotel_4.jpg'],
      facilities: const [wifi, tv, ac, shower, smoking],
      rooms: _rooms('h5', 85),
      reviews: _reviews.sublist(3),
      nearby: _nearby,
      mapX: .18,
      mapY: .24,
    ),
    Hotel(
      id: 'h6',
      name: 'Kintamani Lake View',
      city: 'Bali',
      area: 'Kintamani',
      address: 'Jl. Raya Penelokan, Kintamani, Bangli, Bali 80652',
      stars: 4,
      rating: 4.6,
      reviewCount: 73,
      pricePerNight: 260,
      roomsLeft: 1,
      images: ['$_img/hotel_1.jpg', '$_img/hotel_3.jpg', '$_img/hotel_10.jpg'],
      facilities: const [wifi, ac, shower, parking, restaurant, fridge],
      rooms: _rooms('h6', 260),
      reviews: _reviews.sublist(1),
      nearby: _nearby.sublist(0, 3),
      mapX: .72,
      mapY: .42,
    ),
  ];

  static const suggestions = [
    LocationSuggestion('Ubud, Bali', 'Popular with Farms'),
    LocationSuggestion('Denpasar, Bali', 'Downtown'),
    LocationSuggestion('Kintamani, Bali', 'Popular with Lake'),
    LocationSuggestion('Sanur, Bali', 'Popular with Beach'),
    LocationSuggestion('Kuta, Bali', 'Popular with Beach'),
    LocationSuggestion('Gianyar, Bali', 'Popular with Farms'),
    LocationSuggestion('Buleleng, Bali', 'Popular with Mountain'),
  ];

  /// Tarmoq so'rovini taqlid qiladi (loading holatini ko'rsatish uchun).
  Future<List<Hotel>> fetchHotels() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return hotels;
  }
}
