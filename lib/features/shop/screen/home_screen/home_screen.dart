import 'package:cartsy/common/widgets/appbar/custom_appbar.dart';
import 'package:cartsy/common/widgets/custom_shapes/app_bg_container.dart';
import 'package:cartsy/common/widgets/layouts/app_grid_layout.dart';
import 'package:cartsy/common/widgets/products/cart_counter_icon.dart';
import 'package:cartsy/common/widgets/products/product_card/app_vertical_product_card.dart';
import 'package:cartsy/common/widgets/search_bar/custom_search_bar_widget.dart';
import 'package:cartsy/common/widgets/texts/app_section_heading.dart';
import 'package:cartsy/features/shop/controller/home/home_controller.dart';
import 'package:cartsy/features/shop/screen/home_screen/widget/app_home_categories.dart';
import 'package:cartsy/features/shop/screen/home_screen/widget/home_carousel_slider.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> bannerList = [
    AppImages.banner1,
    AppImages.banner2,
    AppImages.banner3,
    AppImages.banner4,
    AppImages.banner5,
  ];

  @override
  Widget build(BuildContext context) {
    // final isDark = AppHelperFunction.isDarkMode(context);
    Get.put(HomeCarouselController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(height: AppItemSizes.homePrimaryContainerHeight + 10),
                AppBackground(
                  height: AppItemSizes.homePrimaryContainerHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomAppBar(
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Good morning',
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .labelLarge!
                                  .apply(color: AppColors.whiteColor),
                            ),
                            Text(
                              'Monirujjaman Nahid',
                              style: Theme
                                  .of(context)
                                  .textTheme
                                  .headlineSmall!
                                  .apply(color: AppColors.whiteColor),
                            ),
                          ],
                        ),
                        actions: [CartCounterIconButton()],
                      ),
                      const SizedBox(height: AppItemSizes.spaceBtwSection),
                      AppHomeCategories(),
                    ],
                  ),
                ),
                CustomSearchBarWidget(),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(AppItemSizes.defaultSpace),
              child: Column(
                children: [
                  HomeCarouselSlider(bannerList: bannerList),
                  const SizedBox(height: AppItemSizes.spaceBetween),
                  AppSectionHeading(title: "Popular product", onPressed: () {}),
                  AppProductGridLayout(itemCount: 10, itemBuilder: (context, index) => AppVerticalProductCard())

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


