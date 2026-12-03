import 'package:equatable/equatable.dart';

/// A facility shown in the "Popular Facilities" / room amenity grids.
enum Facility {
  pool('Swimming pool'),
  wifi('WiFi'),
  ac('AC'),
  parking('Parking'),
  smoking('Smoking area'),
  tv('Television'),
  shower('Shower'),
  refrigerator('Refrigerator'),
  kingBed('King bed'),
  mineralWater('Mineral water'),
  waterHeater('Water heater'),
  towel('Towel'),
  toothpaste('Toothpaste'),
  bathtub('Bathtub'),
  sink('Sink'),
  tissue('Tissue'),
  soapShampoo('Soap & Shampoo');

  const Facility(this.label);
  final String label;
}

/// A titled set of photos ("Exterior", "Lobby", "Bedroom"…).
class PhotoGroup extends Equatable {
  const PhotoGroup(this.title, this.images);

  final String title;
  final List<String> images;

  @override
  List<Object?> get props => [title, images];
}

/// A titled list of text-only amenities ("Health & Beauty": Doctor, Salon…).
class AmenityGroup extends Equatable {
  const AmenityGroup(this.title, this.items);

  final String title;
  final List<String> items;

  @override
  List<Object?> get props => [title, items];
}

/// "Accommodation policy" entry.
class Policy extends Equatable {
  const Policy(this.title, this.description);

  final String title;
  final String description;

  @override
  List<Object?> get props => [title, description];
}

enum PlaceCategory { restaurant, landmark, entertainment, beach, shopping }

class NearbyPlace extends Equatable {
  const NearbyPlace({required this.name, required this.category, required this.type, required this.distance});

  final String name;
  final String category;
  final PlaceCategory type;

  /// Pre-formatted straight-line distance ("5m", "2.4km").
  final String distance;

  @override
  List<Object?> get props => [name, category, distance];
}

class Review extends Equatable {
  const Review({
    required this.author,
    required this.avatar,
    required this.memberSince,
    required this.rating,
    required this.comment,
    required this.postedAgo,
    required this.roomName,
    this.photos = const [],
  });

  final String author;
  final String avatar;
  final String memberSince;
  final double rating;
  final String comment;
  final String postedAgo;
  final String roomName;
  final List<String> photos;

  @override
  List<Object?> get props => [author, rating, comment, postedAgo, roomName];
}

/// One bookable rate of a room type ("Deluxe Room", "Deluxe Room with Breakfast").
class RoomOffer extends Equatable {
  const RoomOffer({
    required this.id,
    required this.name,
    required this.breakfast,
    required this.originalPrice,
    required this.price,
    required this.roomsLeft,
    this.refundable = true,
  });

  final String id;
  final String name;

  /// "No breakfast" / "2 pax breakfast".
  final String breakfast;
  final bool refundable;
  final int originalPrice;
  final int price;
  final int roomsLeft;

  @override
  List<Object?> get props => [id];
}

class Room extends Equatable {
  const Room({
    required this.id,
    required this.name,
    required this.images,
    required this.size,
    required this.capacity,
    required this.bed,
    required this.bedroom,
    required this.bathroom,
    required this.offers,
    required this.photos,
    this.refundable = false,
    this.reschedulable = false,
  });

  final String id;

  /// Room type ("Deluxe", "Suite").
  final String name;
  final List<String> images;

  /// "24 m2".
  final String size;

  /// "2 adults & 1 children".
  final String capacity;
  final String bed;
  final List<Facility> bedroom;
  final List<Facility> bathroom;
  final List<RoomOffer> offers;

  /// "Bedroom" / "Bathroom" photo sets for the room image preview.
  final List<PhotoGroup> photos;
  final bool refundable;
  final bool reschedulable;

  int get fromPrice => offers.map((o) => o.price).reduce((a, b) => a < b ? a : b);

  @override
  List<Object?> get props => [id];
}

class Hotel extends Equatable {
  const Hotel({
    required this.id,
    required this.name,
    required this.area,
    required this.region,
    required this.country,
    required this.address,
    required this.cover,
    required this.images,
    required this.gallery,
    required this.pricePerNight,
    required this.rating,
    required this.reviewCount,
    required this.roomsLeft,
    required this.facilities,
    required this.rooms,
    required this.reviews,
    required this.nearby,
    required this.mapPosition,
    required this.photos,
    required this.amenities,
    required this.policies,
    this.stars = 5,
    this.refundable = true,
    this.checkIn = '14:00-23:59',
    this.checkOut = '12:00',
  });

  final String id;
  final String name;

  /// "Sanur".
  final String area;

  /// "Bali".
  final String region;
  final String country;
  final String address;

  /// Square thumbnail (search history, map list, bookings).
  final String cover;

  /// The three photos of the list card (big + two small).
  final List<String> images;

  /// Detail page photo carousel.
  final List<String> gallery;
  final int pricePerNight;
  final double rating;
  final int reviewCount;
  final int roomsLeft;
  final List<Facility> facilities;
  final List<Room> rooms;
  final List<Review> reviews;
  final List<NearbyPlace> nearby;

  /// Relative (0..1) position of the hotel pin on the static map artwork.
  final ({double x, double y}) mapPosition;

  /// Grouped photos for the "Image preview" page.
  final List<PhotoGroup> photos;

  /// Extra amenity sections of the facilities page.
  final List<AmenityGroup> amenities;
  final List<Policy> policies;

  /// Hotel class (1–5 stars).
  final int stars;

  /// Whether rates allow refund & reschedule.
  final bool refundable;
  final String checkIn;
  final String checkOut;

  String get location => '$area, $region';

  @override
  List<Object?> get props => [id];
}
