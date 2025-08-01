import 'package:ecommerce_mobile_app/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_mobile_app/common/widgets/custom_shapes/curved_edges/curved_edge_widget.dart';
import 'package:ecommerce_mobile_app/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce_mobile_app/common/widgets/images/rounded_image.dart';
import 'package:ecommerce_mobile_app/common/widgets/images/t_rounded_image.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/section_heading.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/product_details/widgets/bottom_add_to_cart_widget.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/constants/image_strings.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

import 'widgets/product_detail_image_slider.dart';
import 'widgets/rating_and_share_widget.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return  Scaffold(
      bottomNavigationBar: const BottomAddToCartWidget(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 1 - Product Image Slider
            const ProductImageSlider(),

            /// 2 - Product details
            Padding(
                padding: const EdgeInsets.only(right: TSizes.defaultSpace, left: TSizes.defaultSpace, bottom: TSizes.defaultSpace),
              child:  Column(
                children: [
                  ///Rating & share
                  const RatingAndShare(),
                  ///Price, title, stack, brand
                  const ProductMetaData(),
                  ///Attributes
                  const ProductAttributes(),
                  const SizedBox(height: TSizes.spaceBtwSections,),

                  ///Checkout button
                  SizedBox(width: double.infinity,child: ElevatedButton(onPressed: (){}, child: const Text('Checkout')),),
                  const SizedBox(height: TSizes.spaceBtwSections,),

                  ///Description
                  const SectionHeading(title: 'Description', showActionButton: false,),
                  const SizedBox(height: TSizes.spaceBtwItems,),
                  const ReadMoreText(
                    'This artisanal leather tote bag is handcrafted by skilled artisans using ethically sourced, premium leather. Its classic design makes it a versatile accessory for any outfit. With a spacious interior and sturdy construction, it’s perfect for daily use or travel.',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'Show more',
                    trimExpandedText: 'Less',
                    moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                    lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  ///Reviews
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwItems,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SectionHeading(title: 'Reviews(100)', showActionButton: false,),
                      IconButton(onPressed: () => Get.to(() => const ProductReviewsScreen()) , icon: const Icon(Iconsax.arrow_right_3, size: 18,))
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections,)

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}



