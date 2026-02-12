import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:pinput/pinput.dart';

import '../styles/colorsRes.dart';

class OtpTextField extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String)? onCompleted;

  const OtpTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final pixel = MediaQuery.of(context).size;

    // Define the common theme with bottom border only
    final underlinePinTheme = PinTheme(
      height: pixel.height * 0.085,
      width: pixel.width * 0.160,
      textStyle: context.textFieldTextStyle.copyWith(
          color: context.appColor.blackColor,
          fontWeight:FontWeight.bold,
          fontSize: 18.sp),
      decoration: BoxDecoration(
        color: ColorsRes.offWhite,
        borderRadius: BorderRadius.all(Radius.circular(6))
      ),
    );

    return Pinput(
      controller: controller,
      onChanged: onChanged,
      onCompleted: onCompleted,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      length: 4,
      pinAnimationType: PinAnimationType.scale,
      focusedPinTheme: underlinePinTheme.copyWith(
        decoration: underlinePinTheme.decoration?.copyWith(
          border: Border(
            bottom: BorderSide(
              color: ColorsRes.appColor, // Color when focused
              width: 2.0,
            ),
          ),
        ),
      ),
      submittedPinTheme: underlinePinTheme.copyWith(
        decoration: underlinePinTheme.decoration?.copyWith(
          border: Border(
            bottom: BorderSide(
              color: ColorsRes.appColor, // Color when focused
              width: 2.0,
            ),
          ),
        ),
      ),
      defaultPinTheme: underlinePinTheme,
    );
  }
}
