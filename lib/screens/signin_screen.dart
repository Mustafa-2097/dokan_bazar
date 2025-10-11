import 'package:dokan_bazar/core/constants/app_colors.dart';
import 'package:dokan_bazar/core/utils/app_utils.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_images.dart';
import '../core/constants/app_text.dart';
import '../core/constants/app_text_styles.dart';
import '../services/auth_service.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});
  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          // Image
          Image.asset(ImagePath.imgSignin, height: screenHeight * 0.45, width: double.infinity, fit: BoxFit.cover),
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
                    Image.asset(ImagePath.bdFlag, height: 15, width: 20, fit: BoxFit.cover),
                    const SizedBox(width: 10),
                    Text(AppText.numCode, style: MyTextStyle.textStyle18blackW400,),
                    const SizedBox(width: 10),
                    InkWell(
                      onTap: () => Navigator.pushNamed(context, '/num_input'),
                      child: Text(AppText.enterNum, style: MyTextStyle.textStyle14blackW400,),
                    ),
                  ],
                ),
                Divider(),
                const SizedBox(height: 40),
                Center(child: Text(AppText.connectWith, style: MyTextStyle.textStyle14blackW400,),),
                const SizedBox(height: 30),

                // Google Sign-In Button - Updated for GoogleSignInService
                InkWell(
                  onTap: _isLoading ? null : () async {
                    setState(() => _isLoading = true);

                    try {
                      final userCredential = await GoogleSignInService.signInWithGoogle();

                      if (userCredential != null && userCredential.user != null && mounted) {
                        // Successfully signed in
                        debugPrint('Google Sign-In successful: ${userCredential.user!.displayName}');
                        Navigator.pushReplacementNamed(context, '/home');
                      } else if (mounted) {
                        // Sign-in cancelled or failed
                        AppUtils.showWarning(context, "Google Sign-In is Cancelled!",);
                      }
                    } catch (e) {
                      debugPrint('Sign-in error: $e');
                      if (mounted) {
                        AppUtils.showWarning(context, "Sign-In have problem: ${e.toString()}!",); // $e also same
                      }
                    } finally {
                      if (mounted) {
                        setState(() => _isLoading = false);
                      }
                    }
                  },
                  child: Container(
                    height: screenHeight * 0.084,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: _isLoading
                          ? AppColors.primaryPurple.withOpacity(0.6)
                          : AppColors.primaryPurple,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (_isLoading)
                          const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        else
                          Image.asset(ImagePath.google, height: 25, width: 25, fit: BoxFit.contain),
                        const SizedBox(width: 20),
                        Text(
                          _isLoading ? 'Loading...' : AppText.continueWithGoogle,
                          style: MyTextStyle.textStyle15WhiteW400,
                        )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 15),
                // Facebook Button
                InkWell(
                  onTap: () {},
                  child: Container(
                    height: screenHeight * 0.084,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(ImagePath.fb, height: 25, width: 25, fit: BoxFit.contain),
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
