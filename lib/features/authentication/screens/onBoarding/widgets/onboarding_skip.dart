import 'package:ecommerce_mobile_app/features/authentication/controllers_onboarding/onboarding_controller.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
      top: TDeviceUtils.getAppBarHeight(),
      right: TSizes.defaultSpace,
      child: TextButton(
          style: TextButton.styleFrom(backgroundColor: dark ? TColors.primary : TColors.grey),
          onPressed: () => OnBoardingController.instance.skipPage(),
          child: const Text("Sauter")),
    );
  }
}
