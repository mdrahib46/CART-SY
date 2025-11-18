import 'package:carousel_slider/carousel_slider.dart';
import 'package:cartsy/common/widgets/images/rounded_images.dart';
import 'package:cartsy/features/shop/controller/home/home_controller.dart';
import 'package:cartsy/features/shop/screen/home_screen/widget/carousel_slider_dot_indicator.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';


class HomeCarouselSlider extends StatelessWidget {
  const HomeCarouselSlider({super.key, required this.bannerList});

  final List<String> bannerList;

  @override
  Widget build(BuildContext context) {
    final controller = HomeCarouselController.instance;
    return Column(
      children: [
        CarouselSlider(
          carouselController: controller.carouseController,
          items: bannerList
              .map((banner) => AppRoundedRectangleImage(imageUrl: banner))
              .toList(),
          options: CarouselOptions(viewportFraction: 1.0, onPageChanged: (index, reason) => controller.onPageChanged(index) ),
        ),
        const SizedBox(height: AppItemSizes.spaceBetween),
        HomeCarouselSliderDotIndicator(),
      ],
    );
  }
}
