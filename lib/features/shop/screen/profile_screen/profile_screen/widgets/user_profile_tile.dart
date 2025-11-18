
import 'package:cartsy/features/shop/screen/profile_screen/edit_profile/edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';


class UserProfileTile extends StatelessWidget {
  const UserProfileTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text('Monirujjaman Nahid', style: Theme.of(context).textTheme.headlineSmall, ),
      subtitle: Text('nahid.pidilite@gmail.com', style: Theme.of(context).textTheme.bodyMedium,),
      trailing: IconButton(onPressed: _moveToEditProfile, icon: Icon(Iconsax.edit)),
    );
  }



  void _moveToEditProfile(){
    Get.to(() => EditProfileScreen());

  }
}