import 'package:ecommerce_mobile_app/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_mobile_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SortableProduct extends StatelessWidget {
  const SortableProduct({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Drop Down
        DropdownButtonFormField(
          decoration:
          const InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value) {},
          items: [
            "Name",
            "Higher Price",
            "Lower Price",
            "Newest",
            "Popularity"
          ]
              .map((option) =>
              DropdownMenuItem(value: option, child: Text(option)))
              .toList(),
        ),
        const SizedBox(height: TSizes.spaceBtwSections,),
        //Products
        GridLayout(itemCount: 8, itemBuilder: (_, index) => const ProductCardVertical())

      ],
    );
  }
}
