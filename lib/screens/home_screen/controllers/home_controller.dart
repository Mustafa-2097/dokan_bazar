import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/account/views/account_page.dart';
import '../../../core/widgets/cart/views/cart_page.dart';
import '../../../core/widgets/explore/explore_page.dart';
import '../../../core/widgets/favourite/views/favourite_page.dart';
import '../../../core/widgets/home/home_page.dart';

class HomeController extends GetxController {
  RxInt _currentIndex = 0.obs;

  final List<Widget> _pages = [
    HomePage(),
    ExplorePage(),
    CartPage(),
    FavouritePage(),
    AccountPage(),
  ];

  @override
  void onInit() {
    super.onInit();

  }

}
