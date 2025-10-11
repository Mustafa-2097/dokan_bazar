import 'package:dokan_bazar/core/widgets/cards/favourite_item_card.dart';
import 'package:flutter/material.dart';
import '../../../constants/app_text.dart';
import '../../../constants/app_text_styles.dart';
import '../../common/custom_button.dart';

class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Favourite
          Text(AppText.favourite, style: MyTextStyle.textStyle20blackW500,),
          const SizedBox(height: 10),
          Divider(height: 1, thickness: 2, color: Colors.grey[300],),
          // Item List
          FavouriteItemCard(),
          // Add all Button
          InkWell(
            //onTap: () => Navigator.pushReplacementNamed(context, '/'),
            child: CustomButton(text: AppText.addCart),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}