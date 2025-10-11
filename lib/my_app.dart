import 'package:device_preview/device_preview.dart';
import 'package:dokan_bazar/screens/home_screen/views/home_screen.dart';
import 'package:dokan_bazar/screens/onboarding_screen.dart';
import 'package:dokan_bazar/screens/order_accepted_screen.dart';
import 'package:dokan_bazar/screens/phone_input_screen.dart';
import 'package:dokan_bazar/screens/signin_screen.dart';
import 'package:dokan_bazar/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/constants/app_colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      builder: (context, child) {
        /// DevicePreview + TextScale clamp
        final app = DevicePreview.appBuilder(context, child);
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(
              mediaQuery.textScaler.scale(0.95).clamp(0.95, 1.05),
            ),
          ),
          child: app,
        );
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        primaryColor: AppColors.primaryGreen,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(),
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/sign_in': (context) => const SigninScreen(),
        '/num_input': (context) => const PhoneInputScreen(),
        '/home': (context) => const HomeScreen(),
        '/order_accept': (context) => const OrderAcceptedScreen(),
      },
    );
  }
}