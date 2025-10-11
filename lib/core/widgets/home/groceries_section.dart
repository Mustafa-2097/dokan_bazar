import 'package:flutter/material.dart';
import '../../../models/dummy_data.dart';
import '../../../models/product_model.dart';
import '../../../screens/product_list_screen.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';
import '../cards/groceries_card.dart';
import '../cards/item_card.dart';

class GroceriesSection extends StatelessWidget {
  final List<Map<String, String>> groceriesItems;
  final List<ProductModel> items;

  const GroceriesSection({super.key, required this.groceriesItems, required this.items});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      //decoration: BoxDecoration(border: Border.all(width: 0.1),),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Groceries Text
          Container(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppText.groceries, style: MyTextStyle.textStyle25blackW500),
                InkWell(
                    onTap: () {
                      final groceries  = DummyData.products
                          .where((product) => product.isGroceries == true)
                          .toList();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductListScreen(
                            categoryName: "Exclusive Offer",
                            items: groceries,
                          ),
                        ),
                      );
                    },
                    child: Text(AppText.seeAll, style: MyTextStyle.textStyle14greenW500(context))),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Groceries Items
          Container(
            height: screenHeight * 0.12,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: groceriesItems.length,
              itemBuilder: (context, index) {
                final item = groceriesItems[index];
                return GroceriesCard(
                  name: item['name']!,
                  image: item['image']!,
                );
              },
            ),
          ),
          const SizedBox(height: 15),
          // Items
          Container(
            height: screenHeight * 0.28,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ItemCard(product: items[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
