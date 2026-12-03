import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/sign_up_cubit.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/legal/presentation/pages/legal_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/onboarding/presentation/pages/splash_page.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/hotel/presentation/cubit/hotel_list_cubit.dart';
import '../../features/hotel/presentation/cubit/location_search_cubit.dart';
import '../../features/hotel/presentation/cubit/search_cubit.dart';
import '../../features/hotel/presentation/pages/check_in_date_page.dart';
import '../../features/hotel/presentation/pages/duration_page.dart';
import '../../features/hotel/presentation/pages/guest_room_page.dart';
import '../../features/hotel/presentation/pages/hotel_list_page.dart';
import '../../features/hotel/presentation/pages/hotel_map_page.dart';
import '../../features/hotel/presentation/pages/location_search_page.dart';
import '../di/injection.dart';
import 'routes.dart';

final appRouter = GoRouter(
  initialLocation: Routes.splash,
  routes: [
    GoRoute(path: Routes.splash, builder: (_, _) => const SplashPage()),
    GoRoute(path: Routes.onboarding, builder: (_, _) => const OnboardingPage()),
    GoRoute(
      path: Routes.login,
      builder: (_, _) => BlocProvider(create: (_) => sl<LoginCubit>(), child: const LoginPage()),
    ),
    GoRoute(
      path: Routes.forgotPassword,
      builder: (_, _) => BlocProvider(create: (_) => sl<ForgotPasswordCubit>(), child: const ForgotPasswordPage()),
    ),
    GoRoute(
      path: Routes.signUp,
      builder: (_, _) => BlocProvider(create: (_) => sl<SignUpCubit>(), child: const SignUpPage()),
    ),
    GoRoute(
      path: Routes.terms,
      builder: (_, _) => const LegalPage(document: LegalDocument.terms),
    ),
    GoRoute(
      path: Routes.privacy,
      builder: (_, _) => const LegalPage(document: LegalDocument.privacy),
    ),
    GoRoute(
      path: Routes.home,
      builder: (_, _) => BlocProvider(create: (_) => sl<HomeCubit>()..load(), child: const HomePage()),
    ),

    // Search
    GoRoute(
      path: Routes.searchLocation,
      builder: (_, _) =>
          BlocProvider(create: (_) => sl<LocationSearchCubit>()..load(), child: const LocationSearchPage()),
    ),
    GoRoute(path: Routes.searchDuration, builder: (_, _) => const DurationPage()),
    GoRoute(path: Routes.searchGuests, builder: (_, _) => const GuestRoomPage()),
    GoRoute(path: Routes.searchCheckIn, builder: (_, _) => const CheckInDatePage()),

    // Hotels
    GoRoute(
      path: Routes.hotels,
      builder: (_, _) => BlocProvider(
        create: (ctx) => sl<HotelListCubit>()..load(ctx.read<SearchCubit>().state),
        child: const HotelListPage(),
      ),
    ),
    GoRoute(
      path: Routes.hotelMap,
      builder: (_, state) => BlocProvider.value(value: state.extra! as HotelListCubit, child: const HotelMapPage()),
    ),
    GoRoute(
      path: Routes.wishlist,
      builder: (_, _) => BlocProvider(create: (_) => sl<HotelListCubit>()..loadWishlist(), child: const WishlistPage()),
    ),
    GoRoute(path: '/hotel/:id', builder: (_, _) => const _ComingSoon('Hotel detail')),
    GoRoute(path: Routes.myBookings, builder: (_, _) => const _ComingSoon('My booking')),
    GoRoute(path: '/bookings/:id', builder: (_, _) => const _ComingSoon('Booking detail')),
  ],
);

class _ComingSoon extends StatelessWidget {
  const _ComingSoon(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: Center(child: Text(title)),
  );
}
