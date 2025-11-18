
import 'package:cartsy/utils/app_constraints/app_colors.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    required this.dark, required this.title,
  });


  final bool dark;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(indent: 40, endIndent: 10, color: dark ? AppColors.darkGreyColor : AppColors.greyColor)),
            Text(
              title,
              style: Theme.of(context).textTheme.labelMedium!.copyWith(color: dark ? AppColors.darkGreyColor : AppColors.greyColor),
            ),
            Expanded(child: Divider(indent: 10, endIndent: 40, color: dark ? AppColors.darkGreyColor : AppColors.greyColor,)),
          ],
        ),
        const SizedBox(height: AppItemSizes.spaceBtwSection),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildAppSocialMediaIconBtn(onPressed: (){}, image: AppImages.googleLogo,),
            const SizedBox(width: AppItemSizes.spaceBetween,),
            buildAppSocialMediaIconBtn(onPressed: (){}, image: AppImages.facebookLogo)

          ],
        ),
      ],
    );
  }

  Container buildAppSocialMediaIconBtn({required VoidCallback onPressed, required String image}) {
    return Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.greyColor),
              borderRadius: BorderRadius.circular(100),
            ),
            child: IconButton(
              onPressed:onPressed,
              icon: SizedBox(
                height: AppItemSizes.iconMedium,
                width: AppItemSizes.iconMedium,
                child: Image.asset(image),),
              ),

          );
  }
}