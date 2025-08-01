import 'package:ecommerce_mobile_app/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_mobile_app/common/widgets/brands/brand_card.dart';
import 'package:ecommerce_mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/section_heading.dart';
import 'package:ecommerce_mobile_app/features/shop/screens/brand/brand_products.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TAppBar(
        title: Text('Brand'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              ///Heading
              const SectionHeading(title: "Brands"),
              const SizedBox(
                height: TSizes.spaceBtwItems,
              ),

              ///Brands
              GridLayout(
                  itemCount: 10,
                  mainAxisExtends: 80,
                  itemBuilder: (context, index) =>
                      BrandCard(showBorder: true, onTap: () => Get.to(() => const BrandProducts()),),
              )
            ],
          ),
        ),
      ),
    );
  }
}
