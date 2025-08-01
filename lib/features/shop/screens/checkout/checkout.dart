import 'package:ecommerce_mobile_app/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_mobile_app/common/widgets/containers/rounded_container.dart';
import 'package:ecommerce_mobile_app/common/widgets/products/cart/coupon_widget.dart';
import 'package:ecommerce_mobile_app/common/widgets/success_screen/success_screen.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/checkout/widgets/billing_method_section.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:ecommerce_mobile_app/navigation_menu.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/constants/image_strings.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: TAppBar(
          showBackArrow: true,
          title: Text(
            'Order Review',
            style: Theme.of(context).textTheme.headlineSmall,
          )),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              //--- Items Cart
              const CartItems(
                showAddRemoveButtons: false,
                physic: true,
              ),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // coupons textField
              const CouponCode(),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              /// -- Billing Section
              TRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(TSizes.md),
                backgroundColor: dark ? TColors.dark : TColors.white,
                child: const Column(
                  children: [
                    //Pricing
                    BillingPaymentSection(),
                    SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),
                    //Divider
                    Divider(),
                    SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),
                    //Payment Methods
                    BillingMethodSection(),
                    SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),
                    //Address
                    BillingAddressSection()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(
            onPressed: () => Get.to(() => SuccessScreen(
                image: TImages.successfulPaymentIcon,
                title: 'Payment Successful',
                subtitle: 'Your item will be shipped',
                onPressed: () => Get.to(() => const NavigationMenu()))),
            child: const Text('Pay Now')),
      ),
    );
  }
}
