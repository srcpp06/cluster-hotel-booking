import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/auth_usecases.dart';
import '../../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/sign_up_cubit.dart';
import '../../features/booking/data/datasources/booking_local_data_source.dart';
import '../../features/booking/data/repositories/booking_repository_impl.dart';
import '../../features/booking/domain/repositories/booking_repository.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/hotel/data/datasources/hotel_local_data_source.dart';
import '../../features/hotel/data/repositories/hotel_repository_impl.dart';
import '../../features/hotel/domain/repositories/hotel_repository.dart';
import '../../features/hotel/domain/usecases/hotel_usecases.dart';
import '../../features/hotel/presentation/cubit/hotel_detail_cubit.dart';
import '../../features/hotel/presentation/cubit/hotel_list_cubit.dart';
import '../../features/hotel/presentation/cubit/location_search_cubit.dart';
import '../../features/hotel/presentation/cubit/search_cubit.dart';
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../utils/clock.dart';

final sl = GetIt.instance;

Future<void> configureDependencies({Clock clock = const Clock()}) async {
  final prefs = await SharedPreferences.getInstance();
  sl
    ..registerSingleton<SharedPreferences>(prefs)
    ..registerSingleton<Clock>(clock);

  // Onboarding
  sl.registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(sl()));

  // Auth
  sl
    ..registerLazySingleton(() => AuthLocalDataSource(sl()))
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()))
    ..registerLazySingleton(() => SignIn(sl()))
    ..registerLazySingleton(() => SendOtp(sl()))
    ..registerLazySingleton(() => VerifyOtp(sl()))
    ..registerLazySingleton(() => CheckRegistered(sl()))
    ..registerLazySingleton(() => SignUp(sl()))
    ..registerLazySingleton(() => RequestPasswordReset(sl()))
    ..registerLazySingleton(() => ResetPassword(sl()))
    ..registerLazySingleton(() => GetCurrentUser(sl()))
    ..registerLazySingleton(() => SignOut(sl()))
    ..registerFactory(() => LoginCubit(sl()))
    ..registerFactory(() => ForgotPasswordCubit(sl(), sl()))
    ..registerFactory(() => SignUpCubit(sl(), sl(), sl()));

  // Hotels & search
  sl
    ..registerLazySingleton(() => HotelLocalDataSource(sl(), sl()))
    ..registerLazySingleton<HotelRepository>(() => HotelRepositoryImpl(sl()))
    ..registerLazySingleton(() => SearchHotels(sl()))
    ..registerLazySingleton(() => GetHotel(sl()))
    ..registerLazySingleton(() => ToggleWishlist(sl()))
    ..registerLazySingleton(() => SearchCubit(sl()))
    ..registerFactory(() => LocationSearchCubit(sl()))
    ..registerFactory(() => HotelListCubit(sl(), sl(), sl()))
    ..registerFactory(() => HotelDetailCubit(sl(), sl(), sl(), sl()));

  // Bookings
  sl
    ..registerLazySingleton(() => BookingLocalDataSource(sl()))
    ..registerLazySingleton<BookingRepository>(() => BookingRepositoryImpl(sl()));

  // Home
  sl.registerFactory(() => HomeCubit(sl(), sl(), sl()));
}
