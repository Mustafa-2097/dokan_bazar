import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';
import '../cart/controllers/cart_controller.dart';
import '../cart/views/checkout_bottom_sheet.dart';
import '../common/custom_button.dart';
import '../common/custom_icon_button.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(() => Column( // Obx in parent widget is bad??
      children: [
        Expanded(
          child: cartController.items.isEmpty
              ? Center(
            child: Text("Your cart is empty", style: MyTextStyle.textStyle18blackW600,),
          ) : ListView.builder(
            itemCount: cartController.items.length,
            itemBuilder: (context, index) {
              final item = cartController.items[index];
              return Container(
                height: screenHeight * 0.18,
                //width: 180,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(width: 0.4, color: Colors.grey,),),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Product Image
                    Image.asset(item.product.image, height: screenHeight * 0.1, width: screenWidth * 0.26, fit: BoxFit.contain),
                    const SizedBox(width: 20),
                    // Product Name, Quantity, Icon
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.product.name, style: MyTextStyle.textStyle18blackW600,),
                          const SizedBox(width: 20),
                          Text(item.displayQuantity, style: MyTextStyle.textStyle14blackW400),
                          const SizedBox(height: 20),
                          // Decrease Icon, Number, Increase Icon
                          Row(
                            children: [
                              InkWell(
                                onTap: () => cartController.decreaseCount(item.product.id), // 1
                                child: CustomIconButton(icon: Icons.remove, bgColor: AppColors.white, color: AppColors.primaryGreen),
                              ),
                              const SizedBox(width: 10),
                              Text(item.count.toString(), style: MyTextStyle.textStyle18blackW600,),
                              const SizedBox(width: 10),
                              InkWell(
                                onTap: () => cartController.increaseCount(item.product.id), // 2
                                child: CustomIconButton(icon: Icons.add, bgColor: AppColors.white, color: AppColors.primaryGreen),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Delete action, Price
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey,),
                          onPressed: () => cartController.removeFromCart(item), // 3
                        ),
                        Text(
                          "\$${(item.product.price * item.count).toStringAsFixed(2)}",
                          style: MyTextStyle.textStyle18blackW600,
                        ),
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        ),
        // Checkout Button with total price
        InkWell(
          onTap: () {
            final totalPrice = cartController.totalPrice;
            if (totalPrice > 0) {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true, // full height use
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => CheckoutBottomSheet(totalPrice: cartController.totalPrice),
              );
            }
          },
          child: Stack(
            children: [
              CustomButton(text: AppText.checkout),
              Positioned(
                right: 25,
                top: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("\$${cartController.totalPrice.toStringAsFixed(2)}", style: MyTextStyle.textStyle15WhiteW400,),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    ));
  }
}
