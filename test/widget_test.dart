import 'package:cluster_hotel_booking_app/app.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:cluster_hotel_booking_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cluster_hotel_booking_app/features/hotel/data/datasources/hotel_mock_data_source.dart';
import 'package:cluster_hotel_booking_app/features/hotel/data/repositories/hotel_repository_impl.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/entities/search_query.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('AppValidators', () {
    test('email', () {
      expect(AppValidators.email('john@gmail.com'), isNull);
      expect(AppValidators.email('john@'), isNotNull);
    });
    test('card number and cvv', () {
      expect(AppValidators.cardNumber('4111 1111 1111 1234'), isNull);
      expect(AppValidators.cardNumber('4111'), isNotNull);
      expect(AppValidators.cvv('12'), isNotNull);
    });
    test('confirm password', () {
      final v = AppValidators.confirmPassword(() => '123456');
      expect(v('123456'), isNull);
      expect(v('654321'), 'Password is not match');
    });
  });

  group('AuthRepository', () {
    late AuthRepository repo;
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      repo = AuthRepositoryImpl(
        AuthLocalDataSource(await SharedPreferences.getInstance()),
      );
    });

    test('demo account logs in, wrong password fails', () async {
      final user = await repo.checkCredentials('johndoe@gmail.com', '123456');
      expect(user.firstName, 'John');
      expect(
        () => repo.checkCredentials('johndoe@gmail.com', 'wrong'),
        throwsA(isA<AuthException>()),
      );
    });

    test('otp verification', () async {
      expect(await repo.verifyOtp(AuthRepositoryImpl.demoOtp), isTrue);
      expect(await repo.verifyOtp('000000'), isFalse);
    });
  });

  test('hotel search filters by location and stars', () async {
    final repo = HotelRepositoryImpl(HotelMockDataSource());
    final sanur = await repo.searchHotels(location: 'Sanur, Bali');
    expect(sanur.every((h) => h.area == 'Sanur'), isTrue);
    final fiveStars = await repo.searchHotels(
      location: 'Bali',
      filter: const HotelFilter(stars: {5}),
    );
    expect(fiveStars.every((h) => h.stars == 5), isTrue);
  });

  testWidgets('app starts on splash and opens onboarding', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(ClusterHotelBookingApp(prefs: prefs));
    expect(find.text('Cluster'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Log in or Sign up'), findsOneWidget);
  });
}
