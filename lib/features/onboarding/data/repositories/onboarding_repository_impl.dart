import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_assets.dart';
import '../../domain/entities/onboarding_slide.dart';
import '../../domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  const OnboardingRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'onboarding.completed';

  @override
  List<OnboardingSlide> slides() => const [
        OnboardingSlide(
          image: AppAssets.onboarding1,
          title: 'Quality time with Family in comfort stay and safe',
          description:
              'Create unforgettable memories with your loved ones in a place that offers both comfort and safety.',
        ),
        OnboardingSlide(
          image: AppAssets.onboarding2,
          title: 'Your Perfect Stay for Every Business Journey',
          description:
              'Enjoy a seamless blend of comfort, convenience, and productivity designed to support your business trip.',
          imageAlignment: .747,
        ),
        OnboardingSlide(
          image: AppAssets.onboarding3,
          title: 'Experience Comfort and Independence',
          description:
              'Relax, recharge, and embrace the freedom of traveling solo with a comfortable and secure environment just for you.',
        ),
      ];

  @override
  bool isCompleted() => _prefs.getBool(_key) ?? false;

  @override
  Future<void> complete() => _prefs.setBool(_key, true);
}
