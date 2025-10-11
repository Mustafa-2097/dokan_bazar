import 'package:flutter/material.dart';
import '../../constants/app_text_styles.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String image;
  final Color bgColor;

  const ProductCard({
    super.key,
    required this.title,
    required this.image,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: screenHeight * 0.25,
      width: screenWidth * 0.46,
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(width: 0.4, color: Colors.grey),
        borderRadius: BorderRadius.circular(15),
        color: bgColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Product Image
          Container(
            height: screenHeight * 0.1,
            width: screenWidth * 0.256,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Product Name
          Text(title, textAlign: TextAlign.center, style: MyTextStyle.textStyle18blackW600,),
        ],
      ),
    );
  }
}