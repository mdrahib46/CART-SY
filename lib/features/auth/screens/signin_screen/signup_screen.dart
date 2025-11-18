
import 'package:cartsy/common/widgets/app_padding.dart';
import 'package:cartsy/common/button/social_media_login_button.dart';
import 'package:cartsy/features/auth/screens/signin_screen/widgets/app_signup_form.dart';
import 'package:cartsy/utils/app_constraints/app_items_sizes.dart';
import 'package:cartsy/utils/helpers/app_helper_function.dart';
import 'package:flutter/material.dart';



class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunction.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPadding.appScreenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Let's Get you Registered",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppItemSizes.spaceBtwSection),

              /// Form
              AppSignUpForm(),
              const SizedBox(height: AppItemSizes.spaceBtwSection / 2),

              /// Social Login Button
              SocialLoginButton(dark: isDark, title: 'Or Sign In With'),
            ],
          ),
        ),
      ),
    );
  }


}


