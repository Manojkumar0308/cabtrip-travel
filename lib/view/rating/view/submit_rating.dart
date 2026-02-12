import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/styles/colorsRes.dart';
import '../../../utils/headings.dart';
import '../bloc/rating_cubit.dart';
import '../services/rating_api_service.dart';

class SubmitRatingDialog extends StatefulWidget {
  const SubmitRatingDialog({super.key, required this.bookingId});
 final String bookingId;

  @override
  State<SubmitRatingDialog> createState() => _SubmitRatingDialogState();
}

class _SubmitRatingDialogState extends State<SubmitRatingDialog> {
  int selectedStars = 0;

  void _onStarTap(int index) {
    setState(() {
      int tappedStar = index + 1;

      // If tapping the same star again and rating > 1 → reduce by one
      if (selectedStars == tappedStar && selectedStars > 1) {
        selectedStars = tappedStar - 1;
      }
      // If tapping same star and rating == 1 → reset to 0
      else if (selectedStars == tappedStar && selectedStars == 1) {
        selectedStars = 0;
      }
      // Otherwise, set to tapped star
      else {
        selectedStars = tappedStar;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             CustomText(
              text:"Rate Your Experience",
           fontWeight: FontWeight.w500,fontSize: 18,
            ),
            const SizedBox(height: 16),
            Image.asset('assets/images/review-image.png',height: 80,width: 80,),
            SizedBox(height:10),
            CustomText(text: 'Your rating matter to us!',fontSize: 14,fontWeight: FontWeight.w500,),
            // CustomText(text: 'Your rating matter to us!',fontSize: 12,fontWeight: FontWeight.w500,color: Colors.grey,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return Expanded(
                  child: IconButton(
                    iconSize: 40,
                    onPressed: () => _onStarTap(index),
                    icon: Icon(
                      index < selectedStars
                          ? Icons.star
                          : Icons.star_border_outlined,
                      color: Colors.amber,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 10),
           Row(
             children: [
               CustomText(text: 'Rating Choosen: ',fontSize: 14,fontWeight: FontWeight.w500,),
               CustomText(text: '$selectedStars ⭐',fontSize: 14,fontWeight: FontWeight.w500,),
             ],
           ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsRes.buttonColor,
                  // minimumSize: const Size(120, 45),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  context.read<RatingCubit>().submitRating( customerId: GlobalUser.userData?.id ?? '', bookingId:  widget.bookingId, rating: selectedStars.toString(), context: context).then((value){
                    Navigator.pop(context);
                  });

                },
                child:  CustomText(text: 'Submit',fontSize: 14,fontWeight: FontWeight.w600,color: Colors.white,),
              ),
            ),

            TextButton(onPressed: (){
              Navigator.pop(context, selectedStars);
            }, child: CustomText(text: 'Not Now',fontSize: 14,fontWeight: FontWeight.w500,color: Colors.grey,),),
          ],
        ),
      ),
    );
  }
}
