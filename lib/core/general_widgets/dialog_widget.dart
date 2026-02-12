
import 'package:customer/core/extensions/style_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../styles/colorsRes.dart';
import 'custom_button_widget.dart';
import 'global_progress_bar.dart';

/// Widget that shows some info to the user
class CustomInfoWidget extends StatefulWidget {
  final String title;
  final String contentText;
  final String? buttonText;
  final String? button2Text;
  final Color? color;
  final IconData? icon;
  final Color? iconContainerColor;
  final bool iconVisibility;
  final bool isImage;
  final String? imagePath;
  final Function() withoutButtonFunction;
  final VoidCallback? onButtonPressed;
  final Color? backgroundColor;
  final bool buttonVisibility;
  final bool button2Visibility;
  final VoidCallback? on2ButtonPressed;
  final bool progressbarVisible;

  const CustomInfoWidget(
      {required this.title,
      required this.contentText,
      this.buttonText,
      this.color,
      super.key,
      this.backgroundColor,
      this.iconVisibility = false,
      this.buttonVisibility = false,
      this.iconContainerColor,
        this.isImage = false,
        this.progressbarVisible = false,
        this.imagePath,
      this.icon,
      this.onButtonPressed,
      required this.withoutButtonFunction,
      this.button2Visibility = false,
      this.on2ButtonPressed,
      this.button2Text});

  @override
  State<CustomInfoWidget> createState() => _CustomInfoWidgetState();
}

class _CustomInfoWidgetState extends State<CustomInfoWidget> {
  @override
  void initState() {
    if (widget.buttonVisibility == false && widget.button2Visibility == false) {
      Future.delayed(const Duration(seconds: 10)).then((value) {
        widget.withoutButtonFunction();
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.iconVisibility)
          Container(
            height: 100.h,
            width: 100.w,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: widget.iconContainerColor),
            child: Icon(
              widget.icon,
              size: 45.sp,
              color: context.appColor.whiteColor,
            ),
          ),
        if (widget.isImage)
          Container(
            height: 150.h,
            width: 150.w,
            child: Image.asset(
              widget.imagePath!,
            ),
          ),

        if (widget.iconVisibility) Gap(20.h),
        Text(
          widget.title,
          textAlign: TextAlign.center,
          style: context.headingTextStyle
              .copyWith(color: widget.color ?? context.appColor.blackColor),
        ),
        Gap(8.h),
        Text(
          widget.contentText,
          textAlign: TextAlign.center,
          style: context.subTitleTxtStyle,
        ),
        Gap(16.h),
        if(widget.progressbarVisible)  SizedBox(
          height: 50.h,
          child: const RotatingProgressBar(progress: 0.75),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.buttonVisibility)
              CustomButtonWidget(
                  width: 100.w,
                  height: 40,
                  color: context.appColor.whiteColor,
                  onTap: widget.onButtonPressed,
                  borderColor: ColorsRes.appColor,
                  child: Text(
                    widget.buttonText ?? 'Exit',
                    style: context.subTitleTxtStyle,
                  )),
            //Okay==>Exit
            if (widget.buttonVisibility && widget.button2Visibility) Gap(20.w),
            if (widget.button2Visibility)
              CustomButtonWidget(
                  width: 100.w,
                  height: 40,
                  color: ColorsRes.appColor,
                  onTap: widget.on2ButtonPressed,
                  child: Text(
                    widget.button2Text ?? 'Exit',
                    style: context.subTitleTxtStyle.copyWith(
                      color: context.appColor.whiteColor),
                  ))
          ],
        ),
      ],
    );
  }
}
