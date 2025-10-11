import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

class GroceriesCard extends StatelessWidget {
  final String name;
  final String image;

  const GroceriesCard({
    super.key,
    required this.name,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    // final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: 100,
      width: 230,
      margin: EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: AppColors.bgItem,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              //border: Border.all(width: 0.1),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(name, style: MyTextStyle.textStyle18blackW600,),
        ],
      ),
    );
  }
}