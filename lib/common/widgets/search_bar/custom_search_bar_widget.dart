import 'package:cartsy/common/widgets/style/app_shadow.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class CustomSearchBarWidget extends StatelessWidget {
  const CustomSearchBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      right: AppItemSizes.spaceBtwSection,
      left: AppItemSizes.spaceBtwSection,
      child: Container(
        height: 60,
        padding: EdgeInsets.symmetric(horizontal: AppItemSizes.medium),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppItemSizes.borderRadiusLarge),
            color: AppColors.lightColor,
            boxShadow: AppShadow.searchBarShadow
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: AppColors.darkGreyColor,),
            const SizedBox(width: AppItemSizes.spaceBetween,),
            Text('Search in store', style: Theme.of(context).textTheme.bodySmall,)
          ],
        ),
      ),
    );
  }
}