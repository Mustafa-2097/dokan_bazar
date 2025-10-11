import 'package:dokan_bazar/core/constants/app_text_styles.dart';
import 'package:dokan_bazar/models/product_model.dart';
import 'package:flutter/material.dart';
import '../core/widgets/cards/item_card.dart';

class ProductListScreen extends StatelessWidget {
  final String categoryName;
  final List<ProductModel> items;

  const ProductListScreen({
    super.key,
    required this.categoryName,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(categoryName, style: MyTextStyle.textStyle18blackW600,),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.only(left: 8, top: 8),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 2,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          return ItemCard(product: items[index]);
        },
      ),
    );
  }
}