import 'package:cartsy/features/auth/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingScreenController extends GetxController {
  static OnBoardingScreenController get instance => Get.find();

  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;

  void updatePageIndicator(int index) {
    currentIndex.value = index;
  }

  void dotNavigationClick(int index) {
    currentIndex.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void nextPage() {
    if (currentIndex.value == 2) {
      Get.offAll(() => const LoginScreen());
      return;
    }

    currentIndex.value++;
    // ✅ Delay to ensure PageView is attached before navigating
    Future.delayed(const Duration(milliseconds: 100), () {
      if (pageController.hasClients) {
        pageController.animateToPage(
          currentIndex.value,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void skipPage() {
    currentIndex.value = 2;
    if (pageController.hasClients) {
      pageController.animateToPage(
        currentIndex.value,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
