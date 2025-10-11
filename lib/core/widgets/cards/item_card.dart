import 'package:dokan_bazar/core/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/cart_item_model.dart';
import '../../../models/product_model.dart';
import '../../../screens/product_detail_screen/views/product_detail_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../cart/controllers/cart_controller.dart';
import '../common/custom_icon_button.dart';

class ItemCard extends StatelessWidget {
  final ProductModel product;
  const ItemCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CartController>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      //height: screenHeight * 0.28,
      width: screenWidth * 0.45,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
      decoration: BoxDecoration(
        border: Border.all(width: 0.4, color: Colors.grey),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image, Name, Quantity
          InkWell(
            onTap: () => Get.to(ProductDetailScreen(item: product,)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Image
                Center(
                  child: Hero(
                    tag: 'product-${product.id}',
                    child: Image.asset(product.image, height: screenHeight * 0.07, width: screenWidth * 0.24, fit: BoxFit.contain,),),
                ),
                SizedBox(height: screenHeight * 0.023),
                /// Name
                MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaleFactor: 0.95),
                  child: Text(product.name, style: MyTextStyle.textStyle18black(context)),
                ),
                const SizedBox(height: 5),
                /// Quantity
                Text(product.quantity, style: MyTextStyle.textStyle14blackW400),
              ],
            ),
          ),
          const Spacer(),
          /// Price & Add Button
          Row(
            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${product.price.toStringAsFixed(2)}",
                style: MyTextStyle.textStyle18blackW600,
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  if (controller.isInCart(product.id)) {
                    AppUtils.showWarning(context, "${product.name} is already in the cart!");
                  } else {
                    controller.addToCart(CartItemModel(product: product, count: 1));
                    AppUtils.showSuccess(context, "${product.name} added to cart!");
                  }
                },
                child: const CustomIconButton(icon: Icons.add, bgColor: AppColors.primaryGreen, color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
