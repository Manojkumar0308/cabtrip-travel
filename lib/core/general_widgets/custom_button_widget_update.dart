
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/styles/colorsRes.dart';

class CustomButtonWidgetUpdate extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color color;
  final double width;
  final double height;
  final double borderRadius;
  final OutlinedBorder? shape;
  final Color? shadowColor;
  final EdgeInsets? padding;
  final Color? borderColor;
  final Color? overlayColor;

  const CustomButtonWidgetUpdate(
      {super.key,
      required this.child,
      this.onTap,
      this.shadowColor,
      required this.color,
      this.width = double.infinity,
      this.height = 40,
      this.shape,
      this.padding,
      this.borderColor,
      this.borderRadius = 25,
      this.overlayColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.all(0),
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            disabledBackgroundColor: color,
            shadowColor: shadowColor ?? Colors.grey,
            surfaceTintColor: ColorsRes.appColor,
            // overlayColor: overlayColor,
            elevation: 0,
            side: BorderSide(color: borderColor ?? context.appColor.whiteColor),
            minimumSize: Size(width, height.h),
            shape: shape ??
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(borderRadius.r),
                ),
          ),
          onPressed: onTap,
          child: child),
    );
  }
}
