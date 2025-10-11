import 'package:flutter/material.dart';
import '../../../constants/app_text.dart';
import '../../../constants/app_text_styles.dart';
import '../../cards/cart_item_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          /// My Cart
          Text(AppText.myCart, style: MyTextStyle.textStyle20blackW500),
          const SizedBox(height: 10),
          Divider(height: 1, thickness: 2, color: Colors.grey[300]),

          /// Item List, Button
          const Expanded(child: CartItemCard()),
        ],
      ),
    );
  }
}
