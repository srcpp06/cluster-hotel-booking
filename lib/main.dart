import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/login_from_bloc/login_from_bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/tabbar_bloc/bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: Size(375, 812),
      splitScreenMode: true,
      child: ClusterHotelBookingApp(),
      builder: (context, child) => child!,
    ),
  );
}
class ClusterHotelBookingApp extends StatelessWidget {
  const ClusterHotelBookingApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TabbarBloc>(create: (context) => TabbarBloc()),
        BlocProvider<ObsureTextBloc>(create: (context) => ObsureTextBloc()),
        BlocProvider<LoginFromBloc>(create: (context) => LoginFromBloc())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.light,
        home: SignUpScreen(),
      ),
    );
  }
}