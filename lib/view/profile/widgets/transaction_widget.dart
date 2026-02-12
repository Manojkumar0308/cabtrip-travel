import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/styles/colorsRes.dart';

class TransactionWidget extends StatelessWidget {
  const TransactionWidget({super.key, required this.title, required this.amount, required this.dateTime, required this.type});
  final String title;
  final String amount;
  final String dateTime;
  final String type;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorsRes.buttonColor.withOpacity(0.23),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7.0),
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorsRes.buttonColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Image.asset(
                        'assets/bottomNav/wallet.png',
                        height: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,

                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: title,
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: Colors.black,
                          ),
                          Spacer(),
                          // Icon(
                          //   LucideIcons.download,
                          //   color: ColorsRes.appColor,
                          //   size: 16,
                          // ),

                          Icon(type =='credit'?Icons.add:Icons.remove, size: 12),
                          SizedBox(width: 5),
                          CustomText(
                            text: '₹ ',
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Colors.black,
                          ),
                          CustomText(
                            text: amount,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Colors.black,
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: dateTime,
                            fontWeight: FontWeight.w400,
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          Spacer(),


                          CustomText(
                            text: type,
                            fontWeight: FontWeight.w500,
                            fontSize: 10,
                            color: type == 'credit'?ColorsRes.transacColorGreen:Colors.red,
                          ),

                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
