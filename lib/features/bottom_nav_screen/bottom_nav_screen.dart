
import 'package:cartsy/features/shop/screen/home_screen/home_screen.dart';
import 'package:cartsy/features/shop/screen/profile_screen/profile_screen/profile_screen.dart';
import 'package:cartsy/features/shop/screen/store_screen/store_screen.dart';
import 'package:cartsy/features/shop/screen/wishlist_scrren/wishlist_screen.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  final controller = Get.put(BottomNavigationController());

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Scaffold(
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          elevation: 0,
          backgroundColor: isDark ? AppColors.darkColor : AppColors.lightColor,
          indicatorColor: isDark
              ? AppColors.whiteColor.withValues(alpha: 0.1)
              : AppColors.blackColor.withValues(alpha: 0.1),
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) =>
              controller.selectedIndex.value = index,

          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
            NavigationDestination(
              icon: Icon(Iconsax.heart),
              label: 'Wish list',
            ),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class BottomNavigationController extends GetxController {
  static BottomNavigationController get instance => Get.find();
  RxInt selectedIndex = 0.obs;

  List<Widget> screens = [
    HomeScreen(),
    StoreScreen(),
    WishListScreen(),
    ProfileScreen(),

  ];
}
