import 'package:cartsy/common/widgets/app_elevated_button.dart';
import 'package:cartsy/common/widgets/app_padding.dart';
import 'package:cartsy/features/auth/screens/forget_password/reset_password.dart';
import 'package:cartsy/utils/app_constraints/AppText.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPadding.appScreenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Forget password',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection / 2),
              Text(
                AppTexts.forgetSubPassTitle,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection * 2),
              Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Iconsax.direct_right),
                      labelText: 'Email',
                    ),
                  ),
                  const SizedBox(height: AppItemSizes.spaceBtwSection),
                  AppElevatedButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> ResetPasswordScreen()));
                    },
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
