import 'dart:async';
import 'package:dokan_bazar/core/constants/app_colors.dart';
import 'package:dokan_bazar/core/constants/app_text.dart';
import 'package:dokan_bazar/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start a timer to simulate a loading process
    Timer(Duration(seconds: 4), () => Navigator.pushReplacementNamed(context, '/home'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              height: 65,
              width: 55,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(ImagePath.icon),
                  fit: BoxFit.cover,
                ),
              ),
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