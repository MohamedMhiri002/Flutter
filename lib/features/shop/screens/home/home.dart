import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_mobile_app/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_mobile_app/common/widgets/containers/circular_container.dart';
import 'package:ecommerce_mobile_app/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_mobile_app/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:ecommerce_mobile_app/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:ecommerce_mobile_app/common/widgets/custom_shapes/curved_edges/curved_edge_widget.dart';
import 'package:ecommerce_mobile_app/common/widgets/custom_shapes/curved_edges/curved_edges.dart';
import 'package:ecommerce_mobile_app/common/widgets/image_text_widgets/vertical_image_text.dart';
import 'package:ecommerce_mobile_app/common/widgets/images/rounded_image.dart';
import 'package:ecommerce_mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_mobile_app/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:ecommerce_mobile_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/section_heading.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/all_products/all_products.dart';
import 'package:ecommerce_mobile_app/utils/constants/colors.dart';
import 'package:ecommerce_mobile_app/utils/constants/image_strings.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:ecommerce_mobile_app/utils/constants/text_strings.dart';
import 'package:ecommerce_mobile_app/utils/device/device_utility.dart';
import 'package:ecommerce_mobile_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'widgets/home_app_bar.dart';
import 'widgets/home_categories.dart';
import 'widgets/promo_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //Header
            const PrimaryHeaderContainer(
              child: Column(
                children: [
                  //AppBar
                  HomeAppBar(),
                  SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  //SearchBar
                  SearchContainer(
                    text: "Search here ...",
                  ),
                  SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),
                  //Categories
                  Padding(
                    padding: EdgeInsets.only(left: TSizes.defaultSpace),
                    child: Column(
                      children: [
                        //Heading
                        SectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: TColors.white,
                        ),
                        SizedBox(
                          height: TSizes.spaceBtwItems,
                        ),

                        //Categories Scroll horizontal
                        HomeCategories()
                      ],
                    ),
                  ),
                  SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),
                ],
              ),
            ),

            //Body
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                children: [
                  //Promo slider
                  const PromoSlider(banners: [
                    TImages.bannerHome1,
                    TImages.bannerHome2,
                    TImages.bannerHome3
                  ],),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),
                  SectionHeading(title: "Popular Product", onPressed: () => Get.to(() => const AllProducts()),),
                  const SizedBox(height: TSizes.spaceBtwItems,),
                  //Popular Product
                  GridLayout(itemCount: 2, itemBuilder: (_, index) => const ProductCardVertical(),)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
