import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../screens/product_detail_screen/views/product_detail_screen.dart';
import '../../constants/app_text_styles.dart';
import '../favourite/controllers/favourite_controller.dart';

class FavouriteItemCard extends StatelessWidget {
  const FavouriteItemCard({super.key});

  @override
  Widget build(BuildContext context) {
    final favController = Get.find<FavouriteController>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Expanded(
      child: Obx(() {
        if (favController.items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 60, color: Colors.grey),
                const SizedBox(height: 16),
                Text("No favourites yet", style: MyTextStyle.textStyle18blackW600,),
                const SizedBox(height: 8),
                Text("Browse products and add them to your favourites", style: MyTextStyle.textStyle14greenW500(context)),
              ],
            ),
          );
        } else {
          return ListView.builder(
            itemCount: favController.items.length,
            itemBuilder: (context, index) {
              final item = favController.items[index];
              return InkWell(
                onTap: () => Get.to(ProductDetailScreen(item: item.product)),
                child: Container(
                  height: screenHeight * 0.12,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(width: 0.4, color: Colors.grey)),
                  ),
                  child: Row( // ListTile will be practicing for that
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Product Image
                      Image.asset(item.product.image, height: screenHeight * 0.06, width: screenWidth * 0.21, fit: BoxFit.fitHeight),
                      const SizedBox(width: 20),
                      // Product Name, Quantity
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.product.name, style: MyTextStyle.textStyle18blackW600,),
                            const SizedBox(width: 20),
                            Text(item.product.quantity, style: MyTextStyle.textStyle14blackW400),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Price
                      Text("\$${item.product.price.toStringAsFixed(2)}", style: MyTextStyle.textStyle18blackW600,),
                    ],
                  ),
                ),
              );
            },
          );
        }
      })
    );
  }
}