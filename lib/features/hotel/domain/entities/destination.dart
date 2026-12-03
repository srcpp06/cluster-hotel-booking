import 'package:equatable/equatable.dart';

/// A place the user can search hotels in ("Ubud, Bali — Popular with Farms").
class Destination extends Equatable {
  const Destination({required this.name, required this.region, required this.description});

  final String name;
  final String region;
  final String description;

  String get label => '$name, $region';

  @override
  List<Object?> get props => [name, region];
}
