import 'package:cartsy/common/widgets/brands/app_brand_showcase.dart';
import 'package:cartsy/common/widgets/layouts/app_grid_layout.dart';
import 'package:cartsy/common/widgets/products/product_card/app_vertical_product_card.dart';
import 'package:cartsy/common/widgets/texts/app_section_heading.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';


class AppCategoryTab extends StatelessWidget {
  const AppCategoryTab({
    super.key,
    required List<String> imageList,
  }) : _imageList = imageList;

  final List<String> _imageList;

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppItemSizes.defaultSpace),
          child: Column(
            children: [
              AppBrandShowCase(images: _imageList),
              AppBrandShowCase(images: _imageList),
              const  SizedBox(height: AppItemSizes.spaceBetween,),
              AppSectionHeading(title: "You might like", onPressed: (){}),
              AppProductGridLayout(itemCount: 4, itemBuilder: (context, index)=> AppVerticalProductCard()),
              SizedBox(height: AppItemSizes.spaceBetween,)
            ],
          ),
        ),
      ],
    );
  }
}