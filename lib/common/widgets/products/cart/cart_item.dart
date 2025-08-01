import 'package:ecommerce_mobile_app/common/widgets/images/rounded_image.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/brand_title_with_verified_icon.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/constants/image_strings.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RoundedImage(
          imageUrl: TImages.productImage1,
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(TSizes.sm),
          backgroundColor: THelperFunctions.isDarkMode(context) ? TColors.darkerGrey : TColors.light,
        ),
        const SizedBox(width: TSizes.spaceBtwItems,),
        //Title, price, & Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandTitleWithVerifiedIcon(title: 'nike'),
              const Flexible(child: ProductTitleText(title: 'Black and green shoes eaz  azea azeaze azea ', maxLine: 1,)),
              ///Attribute
              Expanded(
                child: Text.rich(
                    TextSpan(
                        children: [
                          TextSpan(text: 'Color : ', style: Theme.of(context).textTheme.bodySmall),
                          TextSpan(text: 'Green ', style: Theme.of(context).textTheme.bodyLarge),
                          TextSpan(text: 'Size : ', style: Theme.of(context).textTheme.bodySmall),
                          TextSpan(text: '46 ', style: Theme.of(context).textTheme.bodyLarge)
                        ]
                    )
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
