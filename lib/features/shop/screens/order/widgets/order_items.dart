import 'package:ecommerce_mobile_app/common/widgets/containers/rounded_container.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OrderItems extends StatelessWidget {
  const OrderItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 14,
      separatorBuilder: (_,__) => const SizedBox(height: TSizes.spaceBtwItems,),
      itemBuilder:(_, index) => TRoundedContainer(
        showBorder: true,
        backgroundColor: dark ? TColors.black : TColors.light,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //Row 1
            Row(
              children: [
                const Icon(Iconsax.ship),
                const SizedBox(width: TSizes.spaceBtwItems / 2,),

                //Status and date
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Processing", style: Theme.of(context).textTheme.bodyLarge!.apply(color: TColors.primary, fontWeightDelta: 1),overflow: TextOverflow.ellipsis, // Add this
                        maxLines: 1, ),
                      Text("12 AVR 2023", style: Theme.of(context).textTheme.headlineSmall,overflow: TextOverflow.ellipsis, // Add this
                        maxLines: 1, )
                    ],
                  ),
                ),

                // Icon
                IconButton(onPressed: (){}, icon: const Icon(Iconsax.arrow_right_34, size: TSizes.iconSm,))

              ],
            ),
            const SizedBox(height: TSizes.spaceBtwItems,),
            //Row 2
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Iconsax.tag),
                      const SizedBox(width: TSizes.spaceBtwItems / 2,),

                      //Status and date
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Order", style: Theme.of(context).textTheme.labelMedium,overflow: TextOverflow.ellipsis, // Add this
                              maxLines: 1, ),
                            Text("[#34323]", style: Theme.of(context).textTheme.titleMedium,overflow: TextOverflow.ellipsis, // Add this
                              maxLines: 1, )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Iconsax.calendar),
                      const SizedBox(width: TSizes.spaceBtwItems / 2,),

                      //Status and date
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Shipping date", style: Theme.of(context).textTheme.labelMedium,overflow: TextOverflow.ellipsis, // Add this
                              maxLines: 1, ),
                            Text("22 Nov 2023", style: Theme.of(context).textTheme.titleMedium,overflow: TextOverflow.ellipsis, // Add this
                              maxLines: 1, )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
