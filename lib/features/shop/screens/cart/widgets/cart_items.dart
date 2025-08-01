import 'package:ecommerce_mobile_app/common/widgets/products/cart/add_remove_quantity_buttons.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/product_price_text.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../../utils/constants/sizes.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key,this.showAddRemoveButtons = true,this.physic = false});

  final bool showAddRemoveButtons;
  final bool physic;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: physic ? const NeverScrollableScrollPhysics() : null,
      itemCount: 14,
      separatorBuilder: (_, __) => const SizedBox(
        height: TSizes.defaultSpace,
      ),
      itemBuilder: (_, index) => Column(
        children: [
          const CartItem(),
          if (showAddRemoveButtons) const SizedBox(
            height: TSizes.spaceBtwItems,
          ),
          if (showAddRemoveButtons) const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  //Extra space
                  SizedBox(width: 70,),
                  //Add remove button
                  ProductQuantityWithAddAndRemoveButton(),
                ],
              ),
              ProductPriceText(price: "232")
            ],
          )
        ],
      ),
    );
  }
}
