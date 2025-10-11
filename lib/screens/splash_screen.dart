import 'dart:async';
import 'package:dokan_bazar/core/constants/app_colors.dart';
import 'package:dokan_bazar/core/constants/app_text.dart';
import 'package:dokan_bazar/core/constants/app_text_styles.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';
import '../core/utils/local_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 1), () async {
      final isOnboarded = await LocalStorage.isOnboardingDone();
      final user = FirebaseAuth.instance.currentUser;

      if (!mounted) return;

      if (!isOnboarded) {
        /// first time → onboarding
        Navigator.pushReplacementNamed(context, '/onboarding');
      } else if (user != null) {
        /// already signed in
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        /// not signed in
        Navigator.pushReplacementNamed(context, '/sign_in');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Image.asset(
              ImagePath.icon,
              height: screenHeight * 0.078,
              width: screenWidth * 0.14,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppText.appName, style: MyTextStyle.textStyle30WhiteW600,),
                Text(AppText.appTag, style: MyTextStyle.textStyle15WhiteW400,),
              ],
            ),
          ],
        ),
      ),
    );
  }
}