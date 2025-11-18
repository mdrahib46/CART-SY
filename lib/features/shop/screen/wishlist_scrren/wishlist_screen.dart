import 'package:cartsy/common/widgets/appbar/custom_appbar.dart';
import 'package:cartsy/common/widgets/icons/circular_icon.dart';
import 'package:cartsy/common/widgets/layouts/app_grid_layout.dart';
import 'package:cartsy/common/widgets/products/product_card/app_vertical_product_card.dart';
import 'package:cartsy/features/bottom_nav_screen/bottom_nav_screen.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Text('Wishlist'),
        actions: [
          AppCircularIcon(icon: Iconsax.add, onPressed: onTapHomeScreen),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppItemSizes.defaultSpace),
          child: AppProductGridLayout(
            itemCount: 10,
            itemBuilder: (context, index) => AppVerticalProductCard(),
          ),
        ),
      ),
    );
  }

  void onTapHomeScreen() {
    BottomNavigationController.instance.selectedIndex.value = 0;
  }
}
