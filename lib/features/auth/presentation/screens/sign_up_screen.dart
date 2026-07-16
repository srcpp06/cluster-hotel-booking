import 'package:cluster_hotel_booking_app/cores/theme/app_theme.dart';
import 'package:cluster_hotel_booking_app/cores/validators/app_validators.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/login_from_bloc/login_from_bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/login_from_bloc/login_from_event.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/login_from_bloc/login_from_state.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_event.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/obsure_text_bloc/obsure_text_state.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/tabbar_bloc/bloc.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/tabbar_bloc/tabbar_event.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/bloc/tabbar_bloc/tabbar_state.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/screens/tabbar_enum.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/widgets/custom_country_selector_navigator.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/widgets/input_widget.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/widgets/social_login_button.dart';
import 'package:cluster_hotel_booking_app/features/auth/presentation/widgets/step_tabbar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:svg_flutter/svg_flutter.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late TextEditingController emailController;
  late TextEditingController nameController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  final emailKey = GlobalKey<FormFieldState>();
  final phoneKey = GlobalKey<FormFieldState>();
  final passwordKey = GlobalKey<FormFieldState>();
  final confirmPasswordKey = GlobalKey<FormFieldState>();
  final nameKey = GlobalKey<FormFieldState>();
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appColors.greyscale0,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 24.w),
          child: CustomScrollView(
            slivers: [
              SliverGap(24.h),
              // Logo with Close Button
              SliverToBoxAdapter(
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/logo/app_logo.svg',
                      width: 32.r,
                      height: 32.r,
                    ),
                    Gap(6.w),
                    Text(
                      'Cluster',
                      style: context.textStyles.headline4.copyWith(
                        color: context.appColors.greyscale100,
                      ),
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.appColors.greyscale0,
                        shadowColor: context.appColors.greyscale100,
                        padding: EdgeInsets.zero,
                        minimumSize: Size(40.r, 40.r),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Icon(
                        Icons.close,
                        size: 20.r,
                        color: context.appColors.greyscale100,
                      ),
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              //Sign Up text
              SliverToBoxAdapter(
                child: Text(
                  'Sign Up',
                  style: context.textStyles.headline3.copyWith(
                    color: context.appColors.greyscale100,
                  ),
                ),
              ),
              SliverGap(16.h),

              // Tabbar Items
              SliverToBoxAdapter(
                child: Row(
                  spacing: 8.w,
                  children: [
                    StepTabItem(
                      color: context.appColors.greyscale30,
                      text: 'Account',
                    ),
                    StepTabItem(
                      color: context.appColors.greyscale30,
                      text: 'Review',
                    ),
                    StepTabItem(
                      color: context.appColors.greyscale30,
                      text: 'Verification',
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // Email or Phone Tabbar
              SliverToBoxAdapter(
                child: Container(
                  width: double.infinity,
                  height: 49.h,
                  decoration: BoxDecoration(
                    color: context.appColors.greyscale15,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  padding: EdgeInsets.all(6.r),
                  child: Row(
                    children: [
                      Expanded(
                        child:
                            BlocSelector<TabbarBloc, TabbarState, SelectedItem>(
                              builder: (context, state) => GestureDetector(
                                onTap: () {
                                  context.read<TabbarBloc>().add(
                                    SelectedIndexEvent(
                                      selectedItem: SelectedItem.item1,
                                    ),
                                  );
                                  context.read<LoginFromBloc>().add(
                                    OnChangedEmailEvent(
                                      value: emailController.text.isNotEmpty
                                          ? emailKey.currentState!.validate()
                                          : false,
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.r),
                                    color: state == SelectedItem.item1
                                        ? context.appColors.greyscale0
                                        : Colors.transparent,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Email',
                                    style: context.textStyles.title2.copyWith(
                                      color: state == SelectedItem.item1
                                          ? context.appColors.greyscale100
                                          : context.appColors.greyscale75,
                                    ),
                                  ),
                                ),
                              ),
                              selector: (state) => state.selectedItem,
                            ),
                      ),
                      Gap(6.w),
                      Expanded(
                        child:
                            BlocSelector<TabbarBloc, TabbarState, SelectedItem>(
                              builder: (context, state) => GestureDetector(
                                onTap: () {
                                  context.read<TabbarBloc>().add(
                                    SelectedIndexEvent(
                                      selectedItem: SelectedItem.item2,
                                    ),
                                  );
                                  context.read<LoginFromBloc>().add(
                                    OnChangedEmailEvent(
                                      value: emailController.text.isNotEmpty
                                          ? emailKey.currentState!.validate()
                                          : false,
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.r),
                                    color: state == SelectedItem.item2
                                        ? context.appColors.greyscale0
                                        : Colors.transparent,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Phone',
                                    style: context.textStyles.title2.copyWith(
                                      color: state == SelectedItem.item2
                                          ? context.appColors.greyscale100
                                          : context.appColors.greyscale75,
                                    ),
                                  ),
                                ),
                              ),
                              selector: (state) => state.selectedItem,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverGap(16.h),

              // Name Input
              SliverToBoxAdapter(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Name',
                      style: context.textStyles.paragraph1.copyWith(
                        color: context.appColors.greyscale100,
                      ),
                    ),
                    Gap(6.h),
                    InputWidget(
                      fieldKey: nameKey,
                      controller: nameController,
                      validator: AppValidators.validateName,
                      onChanged: (value) {
                        context.read<LoginFromBloc>().add(
                          OnChangedEmailEvent(
                            value: nameKey.currentState!.validate(),
                          ),
                        );
                      },
                      hintText: 'Input your name',
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // Email or Phone Input
              SliverToBoxAdapter(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: .start,
                  children: [
                    BlocSelector<TabbarBloc, TabbarState, SelectedItem>(
                      selector: (state) => state.selectedItem,
                      builder: (context, state) => Text(
                        state == SelectedItem.item1 ? 'Email' : 'Phone',
                        style: context.textStyles.paragraph1.copyWith(
                          color: context.appColors.greyscale100,
                        ),
                      ),
                    ),
                    Gap(6.h),
                    BlocBuilder<TabbarBloc, TabbarState>(
                      buildWhen: (previous, current) =>
                          previous.selectedItem != current.selectedItem,
                      builder: (context, state) =>
                          state.selectedItem == SelectedItem.item1
                          ? InputWidget(
                              fieldKey: emailKey,
                              controller: emailController,
                              validator: AppValidators.email,
                              onChanged: (value) {
                                context.read<LoginFromBloc>().add(
                                  OnChangedEmailEvent(
                                    value: emailKey.currentState!.validate(),
                                  ),
                                );
                              },
                              hintText: 'Input your email',
                            )
                          : PhoneFormField(
                              key: phoneKey,
                              onChanged: (value) {
                                context.read<LoginFromBloc>().add(
                                  OnChangedEmailEvent(
                                    value: phoneKey.currentState!.validate(),
                                  ),
                                );
                              },
                              validator: PhoneValidator.compose([
                                PhoneValidator.required(context),
                                PhoneValidator.validMobile(context),
                              ]),

                              countryButtonStyle: CountryButtonStyle(
                                flagSize: 24.r,
                                dropdownIconColor:
                                    context.appColors.greyscale75,
                                textStyle: context.textStyles.paragraph1
                                    .copyWith(
                                      color: context.appColors.greyscale100,
                                    ),
                              ),
                              countrySelectorNavigator:
                                  CustomCountrySelectorNavigator(
                                    searchAutofocus: true,
                                  ),
                              style: context.textStyles.paragraph1.copyWith(
                                color: context.appColors.greyscale100,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Input your phone',
                              ),
                            ),
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // Password Input
              SliverToBoxAdapter(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Password',
                      style: context.textStyles.paragraph1.copyWith(
                        color: context.appColors.greyscale100,
                      ),
                    ),
                    Gap(6.h),
                    BlocSelector<ObsureTextBloc, ObsureTextState, bool>(
                      builder: (context, state) => InputWidget(
                        OnPressed: () {
                          context.read<ObsureTextBloc>().add(ObsureStateEvent1());
                        },
                        fieldKey: passwordKey,
                        state: state,
                        controller: passwordController,
                        validator: AppValidators.password,
                        onChanged: (value) {
                          context.read<LoginFromBloc>().add(
                            OnChangedPasswordEvent(
                              value: passwordKey.currentState!.validate(),
                            ),
                          );
                        },
                        hintText: 'Input your password',
                        isPasswordField: true,
                      ),
                      selector: (state) {
                        if (state is ObsureTextState1) return state.obsureText;
                        return true;
                      },
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // Confirm Password Input
              SliverToBoxAdapter(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Confirm Password',
                      style: context.textStyles.paragraph1.copyWith(
                        color: context.appColors.greyscale100,
                      ),
                    ),
                    Gap(6.h),
                    BlocSelector<ObsureTextBloc, ObsureTextState, bool>(
                      builder: (context, state) => InputWidget(
                        OnPressed: () {
                          context.read<ObsureTextBloc>().add(ObsureStateEvent2());
                        },
                        fieldKey: confirmPasswordKey,
                        state: state,
                        controller: confirmPasswordController,
                        validator: AppValidators.password,
                        onChanged: (value) {
                          context.read<LoginFromBloc>().add(
                            OnChangedPasswordEvent(
                              value: passwordKey.currentState!.validate(),
                            ),
                          );
                        },
                        hintText: 'Input your password',
                        isPasswordField: true,
                      ),
                      selector: (state) {
                        if (state is ObsureTextState2) return state.obsureText;
                        return true;
                      },
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // Sign Up Button
              SliverToBoxAdapter(
                child: BlocSelector<LoginFromBloc, LoginFromState, bool>(
                  builder: (context, state) => ElevatedButton(
                    onPressed: state ? () {} : null,
                    style: ElevatedButton.styleFrom(
                      disabledBackgroundColor: context.appColors.greyscale50,
                      disabledForegroundColor: context.appColors.greyscale75,
                      backgroundColor: context.appColors.primary65,
                      foregroundColor: context.appColors.greyscale0,
                    ),
                    child: Text('Sign Up', style: context.textStyles.title1),
                  ),
                  selector: (state) => state.isButtonEnabled,
                ),
              ),
              SliverGap(16.h),

              // Or divider
              SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        height: 1,
                        color: context.appColors.greyscale30,
                        endIndent: 12.w,
                      ),
                    ),
                    Text(
                      'or',
                      style: context.textStyles.paragraph1.copyWith(
                        color: context.appColors.greyscale400,
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        height: 1,
                        color: context.appColors.greyscale30,
                        indent: 12.w,
                      ),
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              //Social Buttons
              SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SocialLoginButton(
                      imageUrl: 'assets/icons/google.svg',
                      onPressed: () {},
                    ),
                    SocialLoginButton(
                      imageUrl: 'assets/icons/facebook.svg',
                      onPressed: () {},
                    ),
                    SocialLoginButton(
                      imageUrl: 'assets/icons/apple.svg',
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // No have account Divider
              SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        height: 1,
                        color: context.appColors.greyscale30,
                        endIndent: 12.w,
                      ),
                    ),
                    Text(
                      'No have account?',
                      style: context.textStyles.paragraph1.copyWith(
                        color: context.appColors.greyscale400,
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        height: 1,
                        color: context.appColors.greyscale30,
                        indent: 12.w,
                      ),
                    ),
                  ],
                ),
              ),
              SliverGap(16.h),

              // Log In button
              SliverToBoxAdapter(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.appColors.greyscale0,
                    foregroundColor: context.appColors.greyscale100,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12.r),
                      side: BorderSide(color: context.appColors.greyscale30),
                    ),
                  ),
                  child: Text('Log In', style: context.textStyles.title1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
