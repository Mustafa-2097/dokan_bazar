import 'package:dokan_bazar/models/product_model.dart';
import 'package:flutter/material.dart';
import '../../../models/dummy_data.dart';
import '../../../screens/product_list_screen.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';
import '../cards/item_card.dart';

class ExclusiveOfferSection extends StatelessWidget {
  final List<ProductModel> items;
  const ExclusiveOfferSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Column(
      children: [
        // Exclusive Offer Text
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppText.exOffer, style: MyTextStyle.textStyle25blackW500),
              InkWell(
                  onTap: () {
                    final exclusiveProducts = DummyData.products
                        .where((product) => product.isExclusive == true)
                        .toList();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductListScreen(
                          categoryName: "Exclusive Offer",
                          items: exclusiveProducts,
                        ),
                      ),
                    );
                  },
                  child: Text(AppText.seeAll, style: MyTextStyle.textStyle14greenW500(context))),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // ListView items
        SizedBox(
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
    );
  }
}
