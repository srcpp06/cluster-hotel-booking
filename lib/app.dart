import 'package:cluster_hotel_booking_app/cores/router/app_routes.dart';
import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:cluster_hotel_booking_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:cluster_hotel_booking_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:cluster_hotel_booking_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/bookings_cubit.dart';
import 'package:cluster_hotel_booking_app/features/booking/presentation/cubit/payment_methods_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/data/datasources/hotel_mock_data_source.dart';
import 'package:cluster_hotel_booking_app/features/hotel/data/repositories/hotel_repository_impl.dart';
import 'package:cluster_hotel_booking_app/features/hotel/domain/repositories/hotel_repository.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/search_cubit.dart';
import 'package:cluster_hotel_booking_app/features/hotel/presentation/cubit/wishlist_cubit.dart';
import 'package:cluster_hotel_booking_app/features/profile/presentation/cubit/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Ilovaning ildizi: bog'liqliklar (DI) shu yerda yig'iladi.
/// Repository'lar -> RepositoryProvider, global holatlar -> BlocProvider.
class ClusterHotelBookingApp extends StatelessWidget {
  final SharedPreferences prefs;

  const ClusterHotelBookingApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) => MultiRepositoryProvider(
        providers: [
          RepositoryProvider<AuthRepository>(
            create: (_) => AuthRepositoryImpl(AuthLocalDataSource(prefs)),
          ),
          RepositoryProvider<HotelRepository>(
            create: (_) => HotelRepositoryImpl(HotelMockDataSource()),
          ),
          RepositoryProvider<BookingRepository>(
            create: (_) => BookingRepositoryImpl(),
          ),
          RepositoryProvider<PaymentRepository>(
            create: (_) => PaymentRepositoryImpl(),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (c) => AuthCubit(c.read<AuthRepository>())),
            BlocProvider(create: (_) => SearchCubit()),
            BlocProvider(create: (_) => WishlistCubit()),
            BlocProvider(
              create: (c) => BookingsCubit(c.read<BookingRepository>())..load(),
            ),
            BlocProvider(
              create: (c) => PaymentMethodsCubit(c.read<PaymentRepository>()),
            ),
            BlocProvider(create: (_) => LanguageCubit(prefs)),
          ],
          child: MaterialApp(
            title: 'Cluster',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.light,
            localizationsDelegates: const [
              ...PhoneFieldLocalization.delegates,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en')],
            initialRoute: AppRoutes.splash,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          ),
        ),
      ),
    );
  }
}
