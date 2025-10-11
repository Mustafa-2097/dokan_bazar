import 'package:dokan_bazar/core/constants/app_images.dart';
import 'package:dokan_bazar/core/constants/app_text.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_text_styles.dart';
import '../core/widgets/common/custom_button.dart';

class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Center(
            child: Column(
              children: [
                const Spacer(),
                Container(
                  height: screenHeight * 0.29,
                  width: screenWidth * 0.65,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(ImagePath.orderAccept),
                      fit: BoxFit.contain, //
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.05),
                Text(AppText.acceptedOrder, style: MyTextStyle.textStyle25blackW500,textAlign: TextAlign.center,),
                const SizedBox(height: 15),
                Text(AppText.onWayOrder, style: MyTextStyle.textStyle14blackW400,textAlign: TextAlign.center,),
                const Spacer(),
                /// Track order, Back home Button
                InkWell(
                  onTap: () {
                    // Future:
                  },
                  child: CustomButton(text: AppText.trackOrder),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () => Navigator.pushNamed(context, '/home'),
                  child: Text(AppText.backHome, style: MyTextStyle.textStyle18blackW600,),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
