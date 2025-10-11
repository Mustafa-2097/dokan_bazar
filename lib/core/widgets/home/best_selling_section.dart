import 'package:dokan_bazar/models/product_model.dart';
import 'package:flutter/material.dart';
import '../../../models/dummy_data.dart';
import '../../../screens/product_list_screen.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';
import '../cards/item_card.dart';

class BestSellingSection extends StatelessWidget {
  final List<ProductModel> items;

  const BestSellingSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      //height: screenHeight * 0.355,
      width: double.infinity,
      //decoration: BoxDecoration(border: Border.all(width: 0.1),),
      child: Column(
        children: [
          // Best Selling Text
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppText.bestSell, style: MyTextStyle.textStyle25blackW500),
                InkWell(
                    onTap: () {
                      final bestSelling = DummyData.products
                          .where((product) => product.isBestSelling == true)
                          .toList();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductListScreen(
                            categoryName: "Exclusive Offer",
                            items: bestSelling,
                          ),
                        ),
                      );
                    },
                    child: Text(AppText.seeAll, style: MyTextStyle.textStyle14greenW500(context))),
              ],
            ),
          ),
          const SizedBox(height: 10),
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
