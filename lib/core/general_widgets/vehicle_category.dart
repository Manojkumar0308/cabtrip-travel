import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/styles/colorsRes.dart';
import '../../utils/headings.dart';
import '../../view/home/widgets/network_image.dart';


class VehicleCategoryCard extends StatelessWidget {
  final String categoryName;
  final String imageUrl;

  final String seatingCapacity;
  final VoidCallback onSelect;

  const VehicleCategoryCard({
    super.key,
    required this.categoryName,
    required this.imageUrl,

    required this.seatingCapacity,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        color: ColorsRes.appColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left side with image and category name
            Container(
              width: width * 0.45,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category label
                  Container(
                    width: width * 0.3,
                    decoration:  BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      color: ColorsRes.buttonColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4.0,
                        horizontal: 12.0,
                      ),
                      child: Center(
                        child: CustomText(
                          text: categoryName,
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),

                  // Vehicle image
                  CustomCachedNetworkImage(
                    height: 60,
                    width: 120,
                    fit: BoxFit.contain,
                    imageUrl: imageUrl,
                  ),
                ],
              ),
            ),

            // Right side with details
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: 10),

                // Rating
                Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.sofa,color: Colors.white,),
                      SizedBox(width:5),
                      Icon(LucideIcons.sofa,color: Colors.white,),
                    ],
                  ),
                ),
                const SizedBox(height: 5),

                // Seating Capacity
                Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: CustomText(
                    text: 'Seating Capacity: $seatingCapacity',
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),

                // Select Button
                InkWell(
                  onTap: onSelect,
                  child: Container(
                    width: width * 0.3,
                    decoration:  BoxDecoration(
                      color: ColorsRes.buttonColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(5),
                      ),
                    ),
                    child:  Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Center(
                        child: CustomText(
                          text: 'Select',
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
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
