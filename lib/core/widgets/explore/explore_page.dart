import 'package:dokan_bazar/models/dummy_data.dart';
import 'package:flutter/material.dart';
import '../../../models/product_model.dart';
import '../../../screens/product_list_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';
import '../cards/product_card.dart';
import '../common/custom_search_bar.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});
  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String searchText = "";

  List<Map<String, dynamic>> products = [
    {'name': 'Fresh Fruits & Vegetable', 'image': ImagePath.fruitsVeg, 'bgColor': AppColors.bgFruits},
    {'name': 'Cooking Oil & Ghee', 'image': ImagePath.oilGhee, 'bgColor': AppColors.bgOil},
    {'name': 'Meat & Fish', 'image': ImagePath.meatFish, 'bgColor': AppColors.bgMeat},
    {'name': 'Bakery & Snacks', 'image': ImagePath.bakerySnacks, 'bgColor': AppColors.bgBakery},
    {'name': 'Dairy & Eggs', 'image': ImagePath.dairyEggs, 'bgColor': AppColors.bgDairy},
    {'name': 'Beverages', 'image': ImagePath.beverages, 'bgColor': AppColors.bgBeverages},
    {'name': 'Fresh Fruits & Vegetable', 'image': ImagePath.fruitsVeg, 'bgColor': AppColors.bgFruits},
    {'name': 'Cooking Oil & Ghee', 'image': ImagePath.oilGhee, 'bgColor': AppColors.bgOil},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          /// Find Products
          SliverToBoxAdapter(child: Center(child: Text(AppText.findProduct, style: MyTextStyle.textStyle20blackW500,),),),
          /// Sticky Searchbar
          SliverAppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,
            pinned: true,
            elevation: 0,
            toolbarHeight: 70,
            flexibleSpace: CustomSearchBar(),
          ),
          /// GridView Items
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      String selectedCategory = products[index]['name'];
                      // Filter
                      List<ProductModel> filteredProducts = DummyData.products
                          .where((p) => p.category == selectedCategory)
                          .toList();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductListScreen(
                            categoryName: selectedCategory,
                            items: filteredProducts,
                          ),
                        ),
                      );
                    },
                    child: ProductCard(
                      title: products[index]['name']!,
                      image: products[index]['image']!,
                      bgColor: products[index]['bgColor']!,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}