import 'package:cartsy/common/widgets/appbar/custom_appbar.dart';
import 'package:cartsy/common/widgets/custom_shapes/app_bg_container.dart';
import 'package:cartsy/common/widgets/products/cart_counter_icon.dart';
import 'package:cartsy/common/widgets/search_bar/custom_search_bar_widget.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/app_constraints/app_items_sizes.dart';

class AppStorePrimaryHeader extends StatelessWidget {
  const AppStorePrimaryHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: AppItemSizes.storePrimaryContainerHeight + 10),
        AppBackground(
          height: AppItemSizes.storePrimaryContainerHeight,
          child: CustomAppBar(
            title: Text('Store', style: Theme.of(context).textTheme.headlineMedium!.apply(color: AppColors.whiteColor),),
            actions: [
              CartCounterIconButton()
            ],
          ),
        ),

        CustomSearchBarWidget()

      ],
    );
  }
}