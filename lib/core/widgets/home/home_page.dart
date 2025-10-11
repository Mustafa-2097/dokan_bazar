import 'package:dokan_bazar/core/widgets/home/banner_slider/views/banner_slider.dart';
import 'package:dokan_bazar/core/widgets/home/best_selling_section.dart';
import 'package:dokan_bazar/core/widgets/home/exclusive_offer_section.dart';
import 'package:dokan_bazar/core/widgets/home/groceries_section.dart';
import 'package:dokan_bazar/models/cart_item_model.dart';
import 'package:flutter/material.dart';
import '../../../models/dummy_data.dart';
import '../../../models/product_model.dart';
import '../../../screens/product_detail_screen/views/product_detail_screen.dart';
import '../../constants/app_images.dart';
import '../../constants/app_text.dart';
import '../../constants/app_text_styles.dart';
import '../common/custom_search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Search Query
  String searchQuery = "";
  List<ProductModel> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = DummyData.products;
  }

  void _onSearchChanged(String value) {
    setState(() {
      searchQuery = value;
      if (searchQuery.isEmpty) {
        filteredProducts = DummyData.products;
      } else {
        filteredProducts = DummyData.products
            .where((p) => p.name.toLowerCase().contains(searchQuery.toLowerCase()))
            .toList();
      }
    });
  }

  // for category UI render
  List<Map<String, String>> groceriesCategories = [
    {'name': 'Pulses', 'image': ImagePath.pulses},
    {'name': 'Rice', 'image': ImagePath.rice},
  ];

  // 3. Cart State
  List<CartItemModel> cart = [];

  @override
  Widget build(BuildContext context) {
    // 2. Product Lists
    final List<ProductModel> products = DummyData.products;

    final exclusiveItems = products.where((p) => p.isExclusive).toList();
    final bestSellingItems = products.where((p) => p.isBestSelling).toList();
    final groceriesProducts = products.where((p) => p.isGroceries).toList();

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          /// Logo + Location
          SliverToBoxAdapter(
            child: Column(
              children: [
                /// Logo
                Center(child: Image.asset(ImagePath.colorIcon, height: 30, width: 25, fit: BoxFit.cover)),
                const SizedBox(height: 10),
                /// Location
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(ImagePath.location, height: 20, width: 15, fit: BoxFit.cover),
                    const SizedBox(width: 10),
                    Text(AppText.location, style: MyTextStyle.textStyle18blackW500),
                  ],
                ),
              ],
            ),
          ),

          /// Sticky Searchbar
          SliverAppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,
            pinned: true,
            elevation: 0,
            toolbarHeight: 70,
            flexibleSpace: CustomSearchBar(onChanged: _onSearchChanged),
          ),

          /// Content
          SliverToBoxAdapter(
            child: searchQuery.isNotEmpty
                ? (filteredProducts.isEmpty
                ? Center(child: const Text("No results found"))
                : ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(item: product,),
                      ),
                    );
                  },
                  child: ListTile(
                    leading: Hero(
                      tag: product.id,
                      child: Image.asset(product.image, height: screenHeight * 0.06, width: screenWidth * 0.21, fit: BoxFit.fitHeight),
                    ),
                    title: Text(product.name),
                    subtitle: Text("\$${product.price}"),
                  ),
                );
              },
            )) : Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Column(
                children: [
                  /// Page Flipper
                  const BannerSlider(),
                  const SizedBox(height: 20),
                  ///
                  ExclusiveOfferSection(items: exclusiveItems),
                  const SizedBox(height: 20),
                  ///
                  BestSellingSection(items: bestSellingItems),
                  const SizedBox(height: 20),
                  ///
                  GroceriesSection(
                    groceriesItems: groceriesCategories,
                    items: groceriesProducts,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
