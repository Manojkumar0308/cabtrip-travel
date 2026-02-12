import 'package:flutter/material.dart';

import '../../../core/styles/colorsRes.dart';

class CommonContainer extends StatelessWidget {
  final Widget child;
  const CommonContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
      height:size.height*0.15,
      decoration: BoxDecoration(color: ColorsRes.loginBottomBackground,border: Border.all(color:ColorsRes.buttonColor),borderRadius: BorderRadius.circular(15)),
      child:Center(child: child) ,
    );
  }
}
