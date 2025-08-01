import 'package:ecommerce_mobile_app/common/widgets/chips/choice_chip.dart';
import 'package:ecommerce_mobile_app/common/widgets/containers/rounded_container.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/product_price_text.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/section_heading.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class ProductAttributes extends StatelessWidget {
  const ProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Column(
      children: [
        ///-- Selected Attribute Pricing & description
        TRoundedContainer(
          backgroundColor: dark ? TColors.darkerGrey : TColors.grey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///Title, Price and Stock Status
              Row(
                children: [
                  const SectionHeading(
                    title: 'Variations',
                    showActionButton: false,
                  ),
                  const SizedBox(
                    width: TSizes.spaceBtwItems,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const ProductTitleText(
                            title: "Price :  ",
                            smallSize: true,
                          ),
                          //Actual price
                          Text(
                            "\$25",
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          const SizedBox(
                            width: TSizes.spaceBtwItems,
                          ),
                          //Sole price
                          const ProductPriceText(price: '20')
                        ],
                      ),

                      ///Stock
                      Row(
                        children: [
                          const ProductTitleText(
                            title: 'Stock : ',
                            smallSize: true,
                          ),
                          Text(
                            'In Stock',
                            style: Theme.of(context).textTheme.titleMedium,
                          )
                        ],
                      )
                    ],
                  )
                ],
              ),

              ///Variation Description
              const ProductTitleText(
                title:
                    'this is the description for the product and it can up to 4 lines',
                smallSize: true,
                maxLine: 4,
              )
            ],
          ),
        ),

        const SizedBox(
          height: TSizes.spaceBtwItems,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(title: 'Colors', showActionButton: false,),
            const SizedBox(
              height: TSizes.spaceBtwItems / 2,
            ),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChipWidget(text: 'Green', selected: false,onSelected: (value){},),
                ChoiceChipWidget(text: 'Blue', selected: true,onSelected: (value){}),
                ChoiceChipWidget(text: 'Yellow', selected: false,onSelected: (value){}),
                ChoiceChipWidget(text: 'Red', selected: false,onSelected: (value){},),
                ChoiceChipWidget(text: 'Black', selected: true,onSelected: (value){}),
                ChoiceChipWidget(text: 'Orange', selected: false,onSelected: (value){}),
              ],
            )
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(title: 'Size', showActionButton: false,),
            const SizedBox(
              height: TSizes.spaceBtwItems / 2,
            ),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChipWidget(text: 'EU 34', selected: true,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 36', selected: false,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 38', selected: false,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 34', selected: true,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 36', selected: false,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 38', selected: false,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 34', selected: true,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 36', selected: false,onSelected: (value){}),
                ChoiceChipWidget(text: 'EU 38', selected: false,onSelected: (value){}),
              ],
            )
          ],
        )
      ],
    );
  }
}
