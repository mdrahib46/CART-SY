
import 'package:cartsy/common/widgets/app_elevated_button.dart';
import 'package:cartsy/common/widgets/app_padding.dart';
import 'package:cartsy/features/auth/screens/login_screen/login_screen.dart';
import 'package:cartsy/utils/app_constraints/AppText.dart';
import 'package:cartsy/utils/app_constraints/app_images.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/device_helpers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountCreatedScreen extends StatefulWidget {
  const AccountCreatedScreen({super.key});

  @override
  State<AccountCreatedScreen> createState() =>
      _AccountCreatedScreenState();
}

class _AccountCreatedScreenState extends State<AccountCreatedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: _leftFormScreen, icon: Icon(Icons.clear)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPadding.appScreenPadding,
          child: Column(
            children: [
              Image.asset(
                AppImages.emailPanImage,
                height: AppDeviceHelper.getScreenHeight(context) * 0.4,
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection),
              Text(
                AppTexts.accountCreatedTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppItemSizes.spaceBetween),
              Text(
                AppTexts.sampleEmailText,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: AppItemSizes.spaceBetween),
              Text(
                AppTexts.verifyEmailSubTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection),
              AppElevatedButton(
                onPressed: _moveToNextScreen,
                child: Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _moveToNextScreen() {
    // Get.to(() => AccountCreatedScreen());
  }

  void _leftFormScreen() {
    Get.offAll(() => LoginScreen());
  }
}
