import 'package:flutter/material.dart';

class CustomButtonContainer extends StatelessWidget {
  const CustomButtonContainer({super.key, required this.child, required this.color});
final Widget child;
final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 15,vertical: 15),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(13),color: color),
      child: Center(child: child),
    );
  }
}
