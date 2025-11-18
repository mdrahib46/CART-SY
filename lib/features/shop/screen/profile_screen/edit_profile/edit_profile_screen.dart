import 'package:cartsy/common/widgets/app_padding.dart';
import 'package:cartsy/common/widgets/appbar/custom_appbar.dart';
import 'package:cartsy/common/widgets/texts/app_section_heading.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'widgets/user_profile_with_edit_icon.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showBackArrow: true,
        title: Text(
          'Edit Profile',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: AppPadding.appScreenPadding,
          child: Column(
            children: [
              AppUserProfileWithEditIcon(),
              const SizedBox(height: AppItemSizes.spaceBtwSection),

              Divider(),
              const SizedBox(height: AppItemSizes.spaceBetween),

              AppSectionHeading(title: 'Account Settings', showActionButton: false,),


              UserDetailsRow(
                title: 'Name',
                value: 'Monirujjaman Nahid',
                onTap: () {},
              ),
              UserDetailsRow(
                title: 'User Name',
                value: 'rahib007',
                onTap: () {},
              ),
              const SizedBox(height: AppItemSizes.spaceBetween),

              Divider(),
              const SizedBox(height: AppItemSizes.spaceBetween),

              AppSectionHeading(title: 'Profile Settings', showActionButton: false,),

              UserDetailsRow(
                title: 'User Id',
                value: '64645646464',
                onTap: () {},
              ),
              UserDetailsRow(
                title: 'Email',
                value: 'nahid.pidilite@gmail.com',
                onTap: () {},
              ),
              UserDetailsRow(
                title: 'Phone Number',
                value: '+880 1632-428604',
                onTap: () {},
              ),
              UserDetailsRow(
                title: 'Gender',
                value: 'Male',
                onTap: () {},
              ),
              const SizedBox(height: AppItemSizes.spaceBetween),

              Divider(),
              const SizedBox(height: AppItemSizes.spaceBtwSection),

              SizedBox(width: double.maxFinite, child: OutlinedButton(onPressed: (){}, child: Text('Close Account', style: TextStyle(color: Colors.red),)))
            ],
          ),
        ),
      ),
    );
  }
}

class UserDetailsRow extends StatelessWidget {
  const UserDetailsRow({
    super.key,
    required this.title,
    required this.value,
    this.icon = Iconsax.arrow_right_34,
    required this.onTap,
  });

  final String title, value;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppItemSizes.spaceBetween / 1.5,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 5,
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(child: Icon(icon, size: AppItemSizes.iconSmall)),
          ],
        ),
      ),
    );
  }
}
