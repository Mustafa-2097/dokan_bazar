import 'package:dokan_bazar/core/widgets/favourite/views/favourite_page.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/account/views/account_page.dart';
import '../../../core/widgets/cart/views/cart_page.dart';
import '../../../core/widgets/common/custom_bottom_nav.dart';
import '../../../core/widgets/explore/explore_page.dart';
import '../../../core/widgets/home/home_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    ExplorePage(),
    CartPage(),
    FavouritePage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack( /// updated for state preservation with scroll position : like whatsapp
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
