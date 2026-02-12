import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, required this.title, required this.detail, required this.dateTime, required this.child});
final String title;
final String detail;
final String dateTime;
final Widget child;
  @override
  Widget build(BuildContext context) {
    return  Card(
      elevation: 5,
color: Colors.white,

      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            child,
            SizedBox(width: 5,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisSize: MainAxisSize.min,
                children: [

                  CustomText(text: title,fontSize: 14,fontWeight: FontWeight.w600,),
                  const SizedBox(height: 5),
                  CustomText(text: detail,fontSize: 12,fontWeight: FontWeight.w400,maxLines: null,),

                  const SizedBox(height: 5),
                  Align(
                    alignment: Alignment.bottomRight,
                    child:

                    CustomText(text: dateTime,fontSize: 8,fontWeight: FontWeight.w400,),
                  )
                ]

              ),
            )
          ],
        ),
      ),
    );
  }
}
