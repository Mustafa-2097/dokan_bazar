import 'package:flutter/material.dart';
import '../../../../../constants/app_text_styles.dart';

class BuildBanner extends StatelessWidget {
  final String bg;
  final String img;
  final String title;
  final String subtitle;

  const BuildBanner({super.key, required this.bg, required this.img, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: screenHeight * 0.14,
      margin: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade200, // == AppColors.bgGrey
        image: DecorationImage(
          image: AssetImage(bg),
          fit: BoxFit.contain,
        ),
      ),
      child: Row(
        children: [
          /// Image
          Image.asset(img, height: screenHeight * 0.13, width: screenWidth * 0.29, fit: BoxFit.contain),
          const SizedBox(width: 10),
          /// Title and Subtitle
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 0.95),
                child: Text(title, style: MyTextStyle.textStyle20blackW500),
              ),
              Text(subtitle, style: MyTextStyle.textStyle14greenW500(context)),
            ],
          ),
        ],
      ),
    );
  }
}
