import 'package:cartsy/features/auth/controllers/onboarding_screen_controller.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppOnBoardingTextButton extends StatelessWidget {
  const AppOnBoardingTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OnBoardingScreenController.instance;
    return Obx(
      () => controller.currentIndex.value == 2
          ? SizedBox()
          : Positioned(
              top: AppItemSizes.appbarHeight,
              right: 0,
              child: TextButton(
                onPressed: controller.skipPage,
                child: Text('Skip'),
              ),
            ),
    );
  }
}
