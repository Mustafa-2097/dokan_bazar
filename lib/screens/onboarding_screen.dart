import 'package:dokan_bazar/core/constants/app_colors.dart';
import 'package:dokan_bazar/screens/signin_screen.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';
import '../core/constants/app_text.dart';
import '../core/constants/app_text_styles.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImagePath.imgBg),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Icon
              Container(
                height: 60,
                width: 50,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(ImagePath.icon),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Welcome Text
              Text(AppText.welcome, style: MyTextStyle.textStyle30WhiteW600,),
              const SizedBox(height: 5),
              // Sub Text
              Text(AppText.getGroceries, style: MyTextStyle.textStyle15WhiteW400,),
              const SizedBox(height: 30),
              // Button
              InkWell(
                onTap: () => Navigator.pushNamed(context, '/sign_in'),
                child: Container(
                  height: 70,
                  width: 340,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(child: Text(AppText.getStarted, style: MyTextStyle.textStyle15WhiteW400,)),
                ),
              ),
              const SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }
}
