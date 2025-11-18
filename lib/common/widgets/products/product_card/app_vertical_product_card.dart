import 'package:cartsy/common/widgets/custom_shapes/clipper/App_Rounded_Rectangle_Container.dart';
import 'package:cartsy/common/widgets/icons/circular_icon.dart';
import 'package:cartsy/common/widgets/images/rounded_images.dart';
import 'package:cartsy/common/widgets/style/app_shadow.dart';
import 'package:cartsy/common/widgets/texts/app_product_title_text.dart';
import 'package:cartsy/common/widgets/texts/brand%20_title_with_verify_icon.dart';
import 'package:cartsy/common/widgets/texts/product_price_text.dart';
import 'package:cartsy/features/shop/screen/product_details/product_details_screen.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AppVerticalProductCard extends StatelessWidget {
  const AppVerticalProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return GestureDetector(
      onTap: _moveToProductDetailsScreen,
      child: Container(
        width: 180,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: AppShadow.verticalProductShadow,
          borderRadius: BorderRadius.circular(AppItemSizes.productImageRadius),
          color: isDark ? AppColors.darkGreyColor : AppColors.whiteColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppRoundedRectangleContainer(
              width: 180,
              padding: EdgeInsets.all(AppItemSizes.small),
              backgroundColor: isDark
                  ? AppColors.darkColor
                  : AppColors.lightColor,
              child: Stack(
                children: [
                  const SizedBox(height: 24),
                  AppRoundedRectangleImage(imageUrl: AppImages.product15Images),
                  Positioned(
                    top: 4,
                    child: AppRoundedRectangleContainer(
                      radius: AppItemSizes.small,
                      backgroundColor: AppColors.yellowColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppItemSizes.small,
                        vertical: AppItemSizes.extraSmall,
                      ),
                      child: Text(
                        '20%',
                        style: Theme.of(context).textTheme.labelLarge!.apply(
                          color: AppColors.blackColor,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: AppCircularIcon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppItemSizes.spaceBetween),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppItemSizes.small),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  AppProductTitleText(
                    productTitle: 'iPhone 10',
                    smallSize: true,
                  ),
                  SizedBox(height: AppItemSizes.spaceBetween / 2),
                  AppBrandTitleWithVerifyIcon(title: 'Apple'),
                  SizedBox(height: 15),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: AppItemSizes.small),
                  child: ProductPriceText(price: '170.5'),
                ),
                Container(
                  width: AppItemSizes.iconLarge * 1.2,
                  height: AppItemSizes.iconLarge * 1.2,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppItemSizes.productImageRadius),
                      bottomRight: Radius.circular(
                        AppItemSizes.productImageRadius,
                      ),
                    ),
                  ),
                  child: Icon(Iconsax.add, color: AppColors.whiteColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _moveToProductDetailsScreen(){
    Get.to(()=> ProductDetailsScreen());
  }


}
