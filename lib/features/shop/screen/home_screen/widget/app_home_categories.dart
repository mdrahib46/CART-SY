
import 'package:cartsy/common/widgets/image_text/vertical_image_text_button.dart';
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class AppHomeCategories extends StatelessWidget {
  const AppHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {


    return Padding(
      padding: const EdgeInsets.only(left: AppItemSizes.spaceBtwSection),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular Categories',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.apply(color: AppColors.whiteColor),
          ),
          SizedBox(height: AppItemSizes.spaceBetween / 2),
          SizedBox(
            height: 80,
            child: ListView.separated(
              separatorBuilder: (context, index)=> SizedBox(width: AppItemSizes.spaceBtwSection,),
              itemCount: 20,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return AppVerticalImageText(title: 'Sports Items', image: AppImages.sportsIcon, textColor: AppColors.whiteColor, onTap: (){});
              },
            ),
          ),
        ],
      ),
    );
  }
}


