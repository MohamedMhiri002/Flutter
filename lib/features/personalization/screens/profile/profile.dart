import 'package:ecommerce_mobile_app/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_mobile_app/common/widgets/images/circular_image.dart';
import 'package:ecommerce_mobile_app/common/widgets/texts/section_heading.dart';
import 'package:ecommerce_mobile_app/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:ecommerce_mobile_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/image_strings.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TAppBar(
        showBackArrow: true,
        title: Text("Profile"),
      ),
      body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                ///Profile Picture
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                     const CircularImage(image: TImages.user, width: 80, height: 80,),
                      TextButton(onPressed: (){}, child: const Text('Change Profile Picture'))
                    ],
                  ),
                ),

                ///Details
                const SizedBox(height: TSizes.spaceBtwItems / 2,),
                const Divider(),
                const SizedBox(height: TSizes.spaceBtwItems,),
                const SectionHeading(title: "Profile Information", showActionButton: false,),
                const SizedBox(height: TSizes.spaceBtwItems,),

             ProfileMenu(onPressed: (){}, title: "Name", value: "Mohamed mhiri"),
                ProfileMenu(onPressed: (){}, title: "Username", value: "Mohamedmhiri"),

                const SizedBox(height: TSizes.spaceBtwItems,),
                const Divider(),
                const SizedBox(height: TSizes.spaceBtwItems,),

                ///Heading personal information
                const SectionHeading(title: 'Personal information', showActionButton: false,),
                const SizedBox(height: TSizes.spaceBtwItems,),

                ProfileMenu(onPressed: (){}, title: "User Id", value: "349543"),
                ProfileMenu(onPressed: (){}, title: "E-mail", value: "mhirimaeae@gmail.com"),
                ProfileMenu(onPressed: (){}, title: "Phone Number", value: "+216 94 19 28 17"),
                ProfileMenu(onPressed: (){}, title: "Gender", value: "Male"),
                ProfileMenu(onPressed: (){}, title: "Date of birth", value: "10 October 1987"),
                
                const Divider(),
                const SizedBox(height: TSizes.spaceBtwItems,),
                
                Center(
                  child: OutlinedButton(onPressed: (){}, child: const Text("Close Account",style: TextStyle(color: Colors.red),)),
                )


              ],
            ),
          ),
      ),
    );
  }
}
