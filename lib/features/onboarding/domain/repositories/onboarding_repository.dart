import '../entities/onboarding_slide.dart';

abstract interface class OnboardingRepository {
  List<OnboardingSlide> slides();
  bool isCompleted();
  Future<void> complete();
}
