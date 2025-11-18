import 'package:cartsy/common/widgets/appbar/customTabBar.dart';
import 'package:cartsy/common/widgets/brands/brand_card.dart';
import 'package:cartsy/common/widgets/texts/app_section_heading.dart';
import 'package:cartsy/features/shop/screen/store_screen/widgets/app_store_primary_header.dart';
import 'package:cartsy/features/shop/screen/store_screen/widgets/category_tabs.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  final List<Tab> _tabs = const [
    Tab(text: 'Sports'),
    Tab(text: 'Mobile'),
    Tab(text: 'Computer'),
    Tab(text: 'Camera'),
    Tab(text: 'Fashion'),
  ];

  final List<String> _imageList = const [
    AppImages.product15Images,
    AppImages.productImage31,
    AppImages.productImage32,
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = AppHelperFunction.isDarkMode(context);

    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                expandedHeight: 340,
                floating: false,
                pinned: true,
                backgroundColor: isDark
                    ? AppColors.blackColor
                    : AppColors.whiteColor,
                flexibleSpace: SingleChildScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      const AppStorePrimaryHeader(),
                      const SizedBox(height: AppItemSizes.spaceBetween),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppItemSizes.defaultSpace,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppSectionHeading(
                              title: 'Brands',
                              onPressed: () {},
                            ),
                            const SizedBox(
                              height: AppItemSizes.spaceBetween / 2,
                            ),
                            SizedBox(
                              height: AppItemSizes.brandCardHeight,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: 10,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(
                                      width: AppItemSizes.spaceBetween,
                                    ),
                                itemBuilder: (context, index) =>
                                    SizedBox(
                                        width: AppItemSizes.brandCardWidth,
                                        child: const BrandCard()),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                bottom: CustomTaBar(tabs: _tabs),
              ),
            ];
          },
          body: TabBarView(
            children: [
              AppCategoryTab(imageList: _imageList),
              AppCategoryTab(imageList: _imageList),
              AppCategoryTab(imageList: _imageList),
              AppCategoryTab(imageList: _imageList),
              AppCategoryTab(imageList: _imageList),


            ],
          ),
        ),
      ),
    );
  }
}


