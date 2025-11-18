import 'package:cartsy/common/widgets/images/rounded_images.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 400,
                  child: Padding(
                    padding: EdgeInsets.all(
                      AppItemSizes.productImageRadius * 2,
                    ),
                    child: Image(image: AssetImage(AppImages.productImage32)),
                  ),
                ),

                Positioned(
                  bottom: 30,
                  left: AppItemSizes.defaultSpace,
                  right: 0,
                  child: SizedBox(
                    height: 80,
                    child: ListView.separated(
                      separatorBuilder: (context, index) => SizedBox(width: AppItemSizes.spaceBetween,),
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,

                      itemBuilder: (context, index) =>
                        AppRoundedRectangleImage(
                          width: 80,
                          backgroundColor: isDark
                              ? AppColors.darkColor
                              : AppColors.lightColor,
                          padding: EdgeInsets.all(AppItemSizes.small),
                          border: Border.all(color: AppColors.primaryColor),
                          imageUrl: AppImages.productImage32,
                        ), itemCount: 5,),
                  ),
                )

              ],
            ),

            Container(),
          ],
        ),
      ),
    );
  }
}
