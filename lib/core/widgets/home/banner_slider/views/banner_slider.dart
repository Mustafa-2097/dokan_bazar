import 'package:dokan_bazar/core/widgets/home/banner_slider/views/widgets/build_banner.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../controllers/banner_slider_controller.dart';

class BannerSlider extends StatelessWidget {
  const BannerSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BannerSliderController());
    final screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      height: screenHeight * 0.14,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          /// Banner Slides (infinite loop)
          PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.updatePage,
            itemBuilder: (context, index) {
              final banner = controller.banners[index % controller.banners.length]; // infinite loop
              return BuildBanner(
                bg: banner['bg']!,
                img: banner['img']!,
                title: banner['title']!,
                subtitle: banner['subtitle']!,
              );
            },
          ),

          /// Dot Indicator
          Positioned(
            bottom: 12,
            child: SmoothPageIndicator(
              controller: controller.pageController,
              count: controller.banners.length,
              effect: WormEffect(
                activeDotColor: Colors.green,
                dotColor: Colors.grey.shade400,
                dotHeight: 8,
                dotWidth: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
