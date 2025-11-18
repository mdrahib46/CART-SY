import 'package:cartsy/features/shop/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:get/get.dart';



class HomeCarouselSliderDotIndicator extends StatelessWidget {
  const HomeCarouselSliderDotIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = HomeCarouselController.instance;
    return Obx(
        ()=> SmoothPageIndicator(
        controller: PageController(initialPage: controller.currentIndex.value),
        count: 5,
        effect: ExpandingDotsEffect(dotHeight: 6.0),
      ),
    );
  }
}