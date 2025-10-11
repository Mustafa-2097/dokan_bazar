import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BannerSliderController extends GetxController {
  static BannerSliderController get instance => Get.find();
  final PageController pageController = PageController();
  RxInt currentPage = 0.obs;
  late Timer _timer;

  final List<Map<String, String>> banners = [
    {
      "bg": "images/flipper/bg_01.png",
      "img": "images/flipper/img_01.png",
      "title": "Fresh Vegetables",
      "subtitle": "Special Offer",
    },
    {
      "bg": "images/flipper/bg_01.png",
      "img": "images/products/bakery_snacks.png",
      "title": "Bakery & Snacks",
      "subtitle": "20% OFF",
    },
    {
      "bg": "images/flipper/bg_01.png",
      "img": "images/products/meat_fish.png",
      "title": "Meat & Fish",
      "subtitle": "Best Price",
    },
  ];

  void updatePage(index) {
    currentPage.value = index;
    stopAutoScroll(); // timer cancel for manual swipe
    startAutoScroll(); // auto scroll start after swipe
  }

  @override
  void onInit() {
    super.onInit();
    startAutoScroll();
  }

  void startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (pageController.hasClients) { // for pageController is initialize
        currentPage.value++;
        pageController.animateToPage(
          currentPage.value,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void stopAutoScroll() {
    _timer.cancel();
  }

  @override
  void onClose() {
    pageController.dispose();
    stopAutoScroll();
    super.onClose();
  }

}