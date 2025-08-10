import 'package:dokan_bazar/screens/onboarding_screen.dart';
import 'package:dokan_bazar/screens/signin_screen.dart';
import 'package:dokan_bazar/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

import 'core/constants/app_colors.dart';

void main() {
  runApp(
      DevicePreview(
        enabled: true,
        builder: (context) => MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        primaryColor: AppColors.primaryGreen,
      ),
      //home: SplashScreen(),
      //home: OnboardingScreen(),
      home: SigninScreen(),
      routes: {
        '/home': (context) => OnboardingScreen(),
        '/sign_in': (context) => SigninScreen(),
      },
    );
  }
}