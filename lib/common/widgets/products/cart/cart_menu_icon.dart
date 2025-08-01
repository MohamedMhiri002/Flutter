import 'package:ecommerce_mobile_app/features/shop/screens/cart/cart.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';


class CartCounterIcon extends StatelessWidget {
  const CartCounterIcon({
    super.key, required this.onPressed,
  });

  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Stack(
      children: [
        IconButton(onPressed: () => Get.to(() => const CartScreen()) , icon: Icon(Iconsax.shopping_bag, color: dark ? TColors.white : TColors.white,)),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
                color: dark ? TColors.black.withOpacity(0.5) : TColors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(100)
            ),
            child: Center(
              child: Text("2", style: Theme.of(context).textTheme.labelLarge?.apply(color: dark ? TColors.black : TColors.white, fontSizeFactor: 0.8),),
            ),
          ),
        )

      ],
    );
  }
}
