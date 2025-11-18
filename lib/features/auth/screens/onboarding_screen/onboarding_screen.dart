import 'package:cartsy/features/auth/controllers/onboarding_screen_controller.dart';
import 'package:cartsy/common/widgets/app_elevated_button.dart';
import 'package:cartsy/features/auth/screens/onboarding_screen/widgets/app_onboarding_dot_navigation.dart';
import 'package:cartsy/features/auth/screens/onboarding_screen/widgets/onboarding_page.dart';
import 'package:cartsy/utils/app_constraints/AppText.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingScreenController());

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppItemSizes.defaultSpace,
          ),
          child: Stack(
            children: [
              // ✅ PageView is now safely mounted before navigation is triggered
              PageView(
                controller: controller.pageController,
                onPageChanged: controller.updatePageIndicator,
                children: const [
                  OnBoardingWidget(
                    animation: AppImages.welcomeAnimationJson,
                    title: AppTexts.onBoardingTitle1,
                    subTitle: AppTexts.onBoardingDesc1,
                  ),
                  OnBoardingWidget(
                    animation: AppImages.cartAnimationJson,
                    title: AppTexts.onBoardingTitle2,
                    subTitle: AppTexts.onBoardingDesc2,
                  ),
                  OnBoardingWidget(
                    animation: AppImages.loadingAnimationJson,
                    title: AppTexts.onBoardingTitle3,
                    subTitle: AppTexts.onBoardingDesc3,
                  ),
                ],
              ),

              const AppOnBoardingDotNavigation(),

              // ✅ Next / Get Started button
              Positioned(
                left: 0,
                right: 0,
                bottom: AppItemSizes.spaceBtwSection,
                child: Obx(
                      () => AppElevatedButton(
                    onPressed: controller.nextPage,
                    child: Text(
                      controller.currentIndex.value == 2
                          ? "Get Started"
                          : "Next",
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
