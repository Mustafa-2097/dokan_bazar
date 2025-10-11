import 'package:dokan_bazar/core/utils/app_utils.dart';
import 'package:dokan_bazar/core/widgets/common/custom_icon_button.dart';
import 'package:dokan_bazar/models/product_model.dart';
import 'package:dokan_bazar/screens/product_detail_screen/controllers/product_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../core/constants/app_text_styles.dart';
import '../../../../../../core/widgets/common/custom_button.dart';
import '../../../../../../core/widgets/favourite/controllers/favourite_controller.dart';
import '../../../../../../models/fav_item_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel item;
  const ProductDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final pdController = Get.put(ProductDetailController(item));
    final favController = Get.find<FavouriteController>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: AppColors.bgGrey,),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                // Product Image
                Container(
                  height: screenHeight * 0.28,
                  decoration: BoxDecoration(
                    color: AppColors.bgGrey,
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(30),
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Hero(
                      tag: 'product-${item.id}',
                      child: Image.asset(item.image, height: screenHeight * 0.21, width: screenWidth * 0.77, fit: BoxFit.contain),),
                  ),
                ),
                const SizedBox(height: 5),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Name + Fav Icon
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.name, style: MyTextStyle.textStyle25blackW500),
                            // add to favorite page
                            IconButton(
                              icon: Obx(() =>
                                  Icon(
                                    favController.isInFav(item.id) ? Icons.favorite : Icons.favorite_border,
                                    color: favController.isInFav(item.id) ? Colors.red : Colors.black, size: screenHeight * 0.04,
                                  ),
                              ),
                              onPressed: () {
                                favController.toggleFav(FavItemModel(product: item),);
                              },
                            ),
                          ],
                        ),

                        // Quantity text
                        Obx(() => Text(pdController.displayQuantity, style: MyTextStyle.textStyle14blackW400),), // 1 state change
                        const SizedBox(height: 20),

                        // Counter + Price
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                InkWell(
                                  onTap: () => pdController.decrease(),
                                  child: CustomIconButton(icon: Icons.remove, bgColor: AppColors.white, color: AppColors.primaryGreen,),
                                ),
                                const SizedBox(width: 15),
                                // Text(item.count.toString(), style: MyTextStyle.textStyle18blackW600), // 2 state change
                                Obx(() => Text(pdController.count.toString(), style: MyTextStyle.textStyle18blackW600),),
                                const SizedBox(width: 15),
                                InkWell(
                                  onTap: () => pdController.increase(),
                                  child: CustomIconButton(icon: Icons.add, bgColor: AppColors.white, color: AppColors.primaryGreen,),
                                ),
                              ],
                            ),
                            Obx(() =>  Text("\$${pdController.totalPrice.toStringAsFixed(2)}", style: MyTextStyle.textStyle25blackW500,),), // 3 state change
                          ],
                        ),
                        const SizedBox(height: 30),

                        // Expansion Tiles
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                ExpansionTile(
                                  title: Text("Product Detail",style: MyTextStyle.textStyle14blackW800),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(item.description, style: MyTextStyle.textStyle14blackW400,),
                                    )
                                  ],
                                ),
                                ExpansionTile(
                                  title: Text("Nutrition", style: MyTextStyle.textStyle14blackW800),
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text("100g", style: MyTextStyle.textStyle14blackW400),
                                    )
                                  ],
                                ),
                                ExpansionTile(
                                  title: Text("Review", style: MyTextStyle.textStyle14blackW800),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: List.generate(5, (index) => const Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                          size: 20,
                                        ),),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Add to Cart Button
          InkWell(
            onTap: () {
              if (pdController.cartController.isInCart(item.id)) {
                // Item already exists
                pdController.addToCart();
                AppUtils.showSuccess(context, "${item.name} updated in cart!");
              } else {
                // First time add
                pdController.addToCart();
                AppUtils.showSuccess(context, "${item.name} added to cart!");
              }
            },
            child: const CustomButton(text: "Add to Cart"),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
