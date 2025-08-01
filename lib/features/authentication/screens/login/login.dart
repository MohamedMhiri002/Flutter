import 'package:ecommerce_mobile_app/app.dart';
import 'package:ecommerce_mobile_app/common/widgets/login_signup/form_divider.dart';
import 'package:ecommerce_mobile_app/common/widgets/login_signup/social_buttons_widget.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/constants/text_strings.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/styles/spacing_styles.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import 'widgets/login_form.dart';
import 'widgets/login_header.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            //Logo, title & subtitle
            children: [
              //Logo, title & subtitle
              LoginHeader(dark: dark),
              const LoginForm(),

              ///Divider
             TFormDivider(dividerText: TTexts.orSignInWith.capitalize!),
              const SizedBox(height: TSizes.spaceBtwSections,),
              ///Footer
             const SocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}



