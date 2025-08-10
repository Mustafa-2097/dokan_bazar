import 'package:dokan_bazar/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';
import '../core/constants/app_text.dart';
import '../core/constants/app_text_styles.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Image
          Container(
            height: 375,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(ImagePath.imgSignin),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Get your groceries Text
                Text(AppText.getGroceriesWith, style: MyTextStyle.textStyle25blackW500,),
                const SizedBox(height: 20),
                // Number Input
                Row(
                  children: [
                    Container(
                      height: 15,
                      width: 20,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(ImagePath.bdFlag),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(AppText.numCode, style: MyTextStyle.textStyle18blackW400,),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () => Navigator.pushNamed(context, '/sign_in'),
                      child: Text(
                        AppText.enterNum, style: MyTextStyle.textStyle14blackW400,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Center(child: Text(AppText.connectWith, style: MyTextStyle.textStyle14blackW400,)),
                const SizedBox(height: 30),
                // Google Button
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 70,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryPurple,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(ImagePath.google),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(AppText.continueWithGoogle, style: MyTextStyle.textStyle15WhiteW400,)
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Facebook Button
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: 70,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 25,
                          width: 25,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(ImagePath.fb),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(AppText.continueWithFacebook, style: MyTextStyle.textStyle15WhiteW400,)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      )
    );
  }
}
