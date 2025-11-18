import 'package:cartsy/common/widgets/texts/app_section_heading.dart';
import 'package:cartsy/features/shop/screen/profile_screen/profile_screen/widgets/app_profile_primary_header.dart';
import 'package:cartsy/features/shop/screen/profile_screen/profile_screen/widgets/settings_menu_tile.dart';
import 'package:cartsy/features/shop/screen/profile_screen/profile_screen/widgets/user_profile_tile.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            AppProfilePrimaryHeader(),
            Padding(
              padding: const EdgeInsets.all(AppItemSizes.defaultSpace),
              child: Column(
                children: [
                  UserProfileTile(),
                  const SizedBox(height: AppItemSizes.spaceBtwSection),

                  AppSectionHeading(
                    title: 'Account Settings',
                    showActionButton: false,
                  ),

                  SettingsMenuTile(
                    title: 'My Address',
                    subTitle: 'Set shopping delivery address',
                    icon: Iconsax.safe_home,
                  ),
                  SettingsMenuTile(
                    title: 'My Cart',
                    subTitle: 'Add or remove products and move to checkout',
                    icon: Iconsax.shopping_cart,
                  ),
                  SettingsMenuTile(
                    title: 'My Orders',
                    subTitle: 'In-progress and completed orders',
                    icon: Iconsax.bag_tick,
                  ),
                  const SizedBox(height: AppItemSizes.spaceBtwSection),
                  SizedBox(
                    width: double.maxFinite,
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text('Logout'),
                    ),
                  ),
                  const SizedBox(height: AppItemSizes.spaceBtwSection),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
