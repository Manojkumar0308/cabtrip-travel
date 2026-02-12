import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';

import '../../../core/styles/colorsRes.dart';

class TopUpAmountContainer extends StatelessWidget {
  const TopUpAmountContainer({super.key, required this.amount, required this.color});
  final String amount;
  final Color color;


  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    return  Container(

      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: color

      ),
      child: Center(child: CustomText(text: amount,fontWeight: FontWeight.w500,fontSize: 14,)),
    );
  }
}
