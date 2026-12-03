import '../../domain/entities/destination.dart';
import '../../domain/entities/hotel.dart';

/// Offline catalogue standing in for a hotel API.
abstract final class HotelCatalog {
  static const _img = 'assets/images';
  static const _lorem =
      'lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet ipsum dolor sit amet '
      'ipsum dolor sit amet ipsum dolor sit amet';

  static const _review = Review(
    author: 'John Doe',
    avatar: '$_img/avatars/reviewer_1.jpg',
    memberSince: 'Join 1 month ago',
    rating: 4.5,
    comment: _lorem,
    postedAgo: '3 days ago',
    roomName: 'Deluxe room',
    photos: ['$_img/hotels/hotel_8.jpg', '$_img/rooms/standard.jpg', '$_img/hotels/lounge.jpg'],
  );

  static const _review2 = Review(
    author: 'Jane Cooper',
    avatar: '$_img/avatars/reviewer_2.jpg',
    memberSince: 'Join 3 months ago',
    rating: 5,
    comment: _lorem,
    postedAgo: '1 week ago',
    roomName: 'Suite room',
  );

  static const _nearby = [
    NearbyPlace(name: 'Veranda Restaurant', category: 'Restaurants', type: PlaceCategory.restaurant, distance: '5m'),
    NearbyPlace(name: 'Prinsesse Resort Ciloto', category: 'Landmarks', type: PlaceCategory.landmark, distance: '524m'),
    NearbyPlace(
      name: 'Rabbit Village',
      category: 'Entertainment & games',
      type: PlaceCategory.entertainment,
      distance: '2.4km',
    ),
    NearbyPlace(name: 'Sanur Beach', category: 'Beaches', type: PlaceCategory.beach, distance: '650m'),
    NearbyPlace(name: 'Icon Bali Mall', category: 'Shopping', type: PlaceCategory.shopping, distance: '1.2km'),
  ];

  static const _photos = [
    PhotoGroup('Exterior', [
      '$_img/hotels/hotel_4.jpg',
      '$_img/hotels/hotel_2.jpg',
      '$_img/hotels/hotel_3.jpg',
      '$_img/hotels/hotel_8.jpg',
      '$_img/hotels/hotel_5.jpg',
    ]),
    PhotoGroup('Lobby', [
      '$_img/hotels/lobby.jpg',
      '$_img/hotels/hotel_9.jpg',
      '$_img/hotels/lounge.jpg',
      '$_img/hotels/courtyard.jpg',
      '$_img/rooms/living_room.jpg',
    ]),
    PhotoGroup('Bedroom', [
      '$_img/rooms/bedroom_white.jpg',
      '$_img/rooms/bedroom_white_2.jpg',
      '$_img/rooms/bedroom_grey.jpg',
      '$_img/rooms/deluxe.jpg',
      '$_img/rooms/suite.jpg',
    ]),
    PhotoGroup('Bathroom', [
      '$_img/rooms/bathtub.jpg',
      '$_img/rooms/bathtub_2.jpg',
      '$_img/rooms/deluxe_2.jpg',
      '$_img/rooms/standard.jpg',
      '$_img/rooms/chair.jpg',
    ]),
    PhotoGroup('Swimming pool', [
      '$_img/hotels/sanur_resort.jpg',
      '$_img/hotels/hotel_6.jpg',
      '$_img/hotels/hotel_7.jpg',
      '$_img/hotels/hotel_3.jpg',
      '$_img/hotels/hotel_5.jpg',
    ]),
  ];

  static const _roomPhotos = [
    PhotoGroup('Bedroom', [
      '$_img/rooms/bedroom_white.jpg',
      '$_img/rooms/deluxe.jpg',
      '$_img/rooms/deluxe_2.jpg',
      '$_img/rooms/bedroom_view.jpg',
      '$_img/rooms/bedroom_grey.jpg',
      '$_img/rooms/suite.jpg',
      '$_img/rooms/standard.jpg',
    ]),
    PhotoGroup('Bathroom', [
      '$_img/rooms/bathtub.jpg',
      '$_img/rooms/bathtub_2.jpg',
      '$_img/rooms/deluxe_2.jpg',
      '$_img/rooms/standard.jpg',
      '$_img/rooms/chair.jpg',
      '$_img/rooms/living_room.jpg',
      '$_img/rooms/living_room_2.jpg',
    ]),
  ];

  static const _amenities = [
    AmenityGroup('Health & Beauty', ['Doctor', 'Medicine', 'Salon', 'Barber']),
    AmenityGroup('Business needs', ['Meeting room', 'Business center']),
  ];

  static const _policies = [
    Policy(
      'Required documents',
      'Upon check-in, you are required to bring ID Card. The required documents can be in the form of soft copy.',
    ),
    Policy(
      'Minimum age policy',
      'Minimum age to check-in is 16. Minor guests must be accompanied by adults upon check-in.',
    ),
    Policy('Breakfast', 'Breakfast is available from 06:00 - 10:00 local time.'),
    Policy('Deposit', 'Guests no need to pay a deposit at check-in.'),
    Policy('Smoking', 'Smoking is allowed only in the designated smoking area.'),
    Policy('Alcohol', 'No alcohol drinks allowed.'),
    Policy('Pets', 'Pets are not allowed in the accommodation.'),
  ];

  static const _facilities = [
    Facility.pool,
    Facility.smoking,
    Facility.wifi,
    Facility.tv,
    Facility.ac,
    Facility.shower,
    Facility.parking,
    Facility.refrigerator,
  ];

  static const _bedroom = [
    Facility.kingBed,
    Facility.tv,
    Facility.wifi,
    Facility.refrigerator,
    Facility.ac,
    Facility.mineralWater,
  ];

  static const _bathroom = [
    Facility.shower,
    Facility.bathtub,
    Facility.waterHeater,
    Facility.sink,
    Facility.towel,
    Facility.tissue,
    Facility.toothpaste,
    Facility.soapShampoo,
  ];

  static List<Room> _rooms(String hotelId, int base) => [
    Room(
      id: '$hotelId-deluxe',
      name: 'Deluxe',
      images: const ['$_img/rooms/deluxe.jpg', '$_img/rooms/deluxe_2.jpg', '$_img/rooms/bathtub_2.jpg'],
      size: '24 m2',
      capacity: '2 adults & 1 children',
      bed: 'King bed',
      bedroom: _bedroom,
      bathroom: _bathroom,
      photos: _roomPhotos,
      offers: [
        RoomOffer(
          id: '$hotelId-deluxe-ro',
          name: 'Deluxe Room',
          breakfast: 'No breakfast',
          originalPrice: base + 50,
          price: base,
          roomsLeft: 1,
        ),
        RoomOffer(
          id: '$hotelId-deluxe-bf',
          name: 'Deluxe Room with Breakfast',
          breakfast: '2 pax breakfast',
          originalPrice: base + 50,
          price: base + 20,
          roomsLeft: 1,
        ),
      ],
    ),
    Room(
      id: '$hotelId-suite',
      name: 'Suite',
      images: const ['$_img/rooms/bedroom_view.jpg', '$_img/rooms/suite.jpg', '$_img/rooms/bathtub.jpg'],
      size: '36 m2',
      capacity: '2 adults & 2 children',
      bed: 'King bed',
      bedroom: _bedroom,
      bathroom: _bathroom,
      photos: _roomPhotos,
      refundable: true,
      reschedulable: true,
      offers: [
        RoomOffer(
          id: '$hotelId-suite-ro',
          name: 'Suite Room',
          breakfast: 'No breakfast',
          originalPrice: base + 150,
          price: base + 100,
          roomsLeft: hotelId == 'sanur-resort' ? 0 : 2,
        ),
        RoomOffer(
          id: '$hotelId-suite-bf',
          name: 'Suite Room with Breakfast',
          breakfast: '2 pax breakfast',
          originalPrice: base + 150,
          price: base + 120,
          roomsLeft: hotelId == 'sanur-resort' ? 0 : 2,
        ),
      ],
    ),
  ];

  static Hotel _hotel({
    required String id,
    required String name,
    required String area,
    required int price,
    required List<String> images,
    required String cover,
    required ({double x, double y}) pin,
    String region = 'Bali',
    double rating = 5.0,
    int roomsLeft = 2,
    int stars = 5,
    bool refundable = true,
  }) => Hotel(
    stars: stars,
    refundable: refundable,
    id: id,
    name: name,
    area: area,
    region: region,
    country: 'Indonesia',
    address: 'Jl. Bypass Ngurah Rai No.452, $area, Denpasar Selatan, Kota Denpasar, $region 80227',
    cover: cover,
    images: images,
    gallery: const [
      '$_img/hotels/sanur_resort.jpg',
      '$_img/hotels/hotel_9.jpg',
      '$_img/hotels/lobby.jpg',
      '$_img/rooms/bedroom_white.jpg',
      '$_img/rooms/bathtub.jpg',
    ],
    pricePerNight: price,
    rating: rating,
    reviewCount: 100,
    roomsLeft: roomsLeft,
    facilities: _facilities,
    rooms: _rooms(id, price),
    reviews: const [_review, _review2, _review, _review2],
    nearby: _nearby,
    mapPosition: pin,
    photos: _photos,
    amenities: _amenities,
    policies: _policies,
  );

  static final hotels = <Hotel>[
    _hotel(
      id: 'sanur-resort',
      name: 'Sanur Resort',
      area: 'Sanur',
      price: 500,
      cover: '$_img/hotels/hotel_4.jpg',
      images: const ['$_img/rooms/living_room_2.jpg', '$_img/rooms/chair.jpg', '$_img/rooms/bedroom_grey.jpg'],
      pin: (x: .586, y: .541),
    ),
    _hotel(
      id: 'sanur-garden',
      name: 'Sanur Garden Hotel',
      area: 'Sanur',
      price: 350,
      cover: '$_img/hotels/hotel_2.jpg',
      images: const ['$_img/hotels/hotel_2.jpg', '$_img/hotels/hotel_7.jpg', '$_img/hotels/hotel_8.jpg'],
      pin: (x: .522, y: .398),
    ),
    _hotel(
      id: 'ubud-villas',
      name: 'Ubud Pool Villas',
      area: 'Ubud',
      price: 350,
      cover: '$_img/hotels/hotel_3.jpg',
      images: const ['$_img/hotels/hotel_3.jpg', '$_img/hotels/hotel_5.jpg', '$_img/hotels/hotel_6.jpg'],
      pin: (x: .46, y: .68),
      rating: 4.8,
      stars: 4,
    ),
    _hotel(
      id: 'kuta-courtyard',
      name: 'Kuta Courtyard',
      area: 'Kuta',
      price: 200,
      cover: '$_img/hotels/courtyard.jpg',
      images: const ['$_img/hotels/courtyard.jpg', '$_img/hotels/lounge.jpg', '$_img/rooms/bedroom_white_2.jpg'],
      pin: (x: .804, y: .232),
      rating: 4.7,
      roomsLeft: 5,
      stars: 3,
      refundable: false,
    ),
  ];

  static const destinations = [
    Destination(name: 'Ubud', region: 'Bali', description: 'Popular with Farms'),
    Destination(name: 'Denpasar', region: 'Bali', description: 'Downtown'),
    Destination(name: 'Kintamani', region: 'Bali', description: 'Popular with Lake'),
    Destination(name: 'Gianyar', region: 'Bali', description: 'Popular with Farms'),
    Destination(name: 'Buleleng', region: 'Bali', description: 'Popular with Mountain'),
    Destination(name: 'Kuta', region: 'Bali', description: 'Popular with Beach'),
    Destination(name: 'Sanur', region: 'Bali', description: 'Popular with Beach'),
    Destination(name: 'Bandung', region: 'West Java', description: 'Downtown'),
    Destination(name: 'Jakarta Pusat', region: 'Jakarta', description: 'Downtown'),
    Destination(name: 'Jakarta Barat', region: 'Jakarta', description: 'Downtown'),
    Destination(name: 'Jakarta Timur', region: 'Jakarta', description: 'Downtown'),
    Destination(name: 'Jakarta Selatan', region: 'Jakarta', description: 'Downtown'),
    Destination(name: 'Jakarta Utara', region: 'Jakarta', description: 'Downtown'),
  ];

  /// What "Nearby location" resolves to (no GPS in the demo).
  static const currentLocation = Destination(
    name: 'Kintamani',
    region: 'Bali',
    description: "find out what's around you",
  );
}
