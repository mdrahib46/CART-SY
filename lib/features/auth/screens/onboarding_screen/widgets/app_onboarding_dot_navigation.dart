
import 'package:cartsy/features/auth/controllers/onboarding_screen_controller.dart';
import 'package:cartsy/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class AppOnBoardingDotNavigation extends StatelessWidget {
  const AppOnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingScreenController.instance;
    return Positioned(
      bottom: AppDeviceHelper.getBottomNavigationBarHeight() * 4,
      left: AppDeviceHelper.getScreenWidth(context) / 3,
      right: AppDeviceHelper.getScreenWidth(context) / 3,
      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(dotHeight: 6.0),
      ),
    );
  }
}