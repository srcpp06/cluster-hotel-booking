import 'package:equatable/equatable.dart';

class OnboardingSlide extends Equatable {
  const OnboardingSlide({required this.image, required this.title, required this.description, this.imageAlignment});

  final String image;
  final String title;
  final String description;

  /// Horizontal focal point of the hero image (-1 … 1), as cropped in Figma.
  final double? imageAlignment;

  @override
  List<Object?> get props => [image, title, description, imageAlignment];
}
