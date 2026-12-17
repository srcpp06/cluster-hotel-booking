import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart' show IconData;

class Facility extends Equatable {
  final String name;
  final IconData icon;

  const Facility(this.name, this.icon);

  @override
  List<Object?> get props => [name];
}

class Review extends Equatable {
  final String author;
  final String avatar;
  final String joined;
  final double rating;
  final String text;
  final List<String> photos;
  final String postedAgo;
  final String roomName;

  const Review({
    required this.author,
    required this.avatar,
    required this.joined,
    required this.rating,
    required this.text,
    required this.photos,
    required this.postedAgo,
    required this.roomName,
  });

  @override
  List<Object?> get props => [author, text, rating, postedAgo];
}

class NearbyPlace extends Equatable {
  final String name;
  final String category;
  final String distance;
  final int colorValue;

  const NearbyPlace(this.name, this.category, this.distance, this.colorValue);

  @override
  List<Object?> get props => [name];
}

/// Xona turi ichidagi taklif: masalan "Deluxe Room" va "Deluxe Room with Breakfast".
class RoomOffer extends Equatable {
  final String id;
  final String name;
  final bool breakfast;
  final bool refundable;
  final double originalPrice;
  final double price;
  final int roomsLeft;

  const RoomOffer({
    required this.id,
    required this.name,
    required this.breakfast,
    required this.refundable,
    required this.originalPrice,
    required this.price,
    required this.roomsLeft,
  });

  @override
  List<Object?> get props => [id];
}

class RoomType extends Equatable {
  final String id;
  final String name;
  final List<String> images;
  final int size;
  final String capacity;
  final String bed;
  final List<Facility> bedroom;
  final List<Facility> bathroom;
  final List<RoomOffer> offers;

  const RoomType({
    required this.id,
    required this.name,
    required this.images,
    required this.size,
    required this.capacity,
    required this.bed,
    required this.bedroom,
    required this.bathroom,
    required this.offers,
  });

  bool get refundable => offers.any((o) => o.refundable);

  @override
  List<Object?> get props => [id];
}

class Hotel extends Equatable {
  final String id;
  final String name;
  final String city;
  final String area;
  final String address;
  final int stars;
  final double rating;
  final int reviewCount;
  final double pricePerNight;
  final int roomsLeft;
  final List<String> images;
  final List<Facility> facilities;
  final List<RoomType> rooms;
  final List<Review> reviews;
  final List<NearbyPlace> nearby;

  /// Xaritadagi joylashuv (0..1 oralig'ida, statik xarita rasmi ustida).
  final double mapX;
  final double mapY;

  const Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.area,
    required this.address,
    required this.stars,
    required this.rating,
    required this.reviewCount,
    required this.pricePerNight,
    required this.roomsLeft,
    required this.images,
    required this.facilities,
    required this.rooms,
    required this.reviews,
    required this.nearby,
    required this.mapX,
    required this.mapY,
  });

  String get location => '$area, $city';
  bool get refundable => rooms.any((r) => r.refundable);

  @override
  List<Object?> get props => [id];
}
