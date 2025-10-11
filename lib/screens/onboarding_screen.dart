import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';
import '../core/constants/app_text.dart';
import '../core/constants/app_text_styles.dart';
import '../core/utils/local_storage.dart';
import '../core/widgets/common/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            /// Icon
            Image.asset(
              ImagePath.icon,
              height: screenHeight * 0.072,
              width: screenWidth * 0.13,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 30),
            /// Welcome Text
            Text(AppText.welcome, style: MyTextStyle.textStyle30WhiteW600,),
            const SizedBox(height: 5),
            /// Sub Text
            Text(AppText.getGroceries, style: MyTextStyle.textStyle15WhiteW400,),
            const SizedBox(height: 30),
            /// Button
            InkWell(
              onTap: () async {
                await LocalStorage.setOnboardingDone();
                Navigator.pushReplacementNamed(context, '/sign_in');
              },
              child: CustomButton(text: AppText.getStarted),
            ),
            SizedBox(height: screenHeight * 0.084),
          ],
        ),
      ),
    );
  }
}
