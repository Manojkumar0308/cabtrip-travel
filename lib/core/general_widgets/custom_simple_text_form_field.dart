
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:customer/core/extensions/style_extension.dart';

class CustomSimpleTextFormFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType keyBoardType;
  final int maxLines;
  final bool isRead;
  final VoidCallback? onTap;
  final String? hintText;
  final String? labelText;
  final Color? styleColor;
  final double? styleSize;
  final Color? hintStyleColor;
  final Color? labelStyleColor;
  final Color? borderColor;
  final Widget? prefix;
  final Widget? suffix;
  final FontWeight? styleWeight;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final int? maxLength;
  final TextInputAction textInputAction;
  final EdgeInsets? padding;
  final String? counterText;

  const CustomSimpleTextFormFieldWidget(
      {Key? key,
      this.controller,
      this.hintText,
      this.labelText,
      this.styleColor,
      this.hintStyleColor,
      this.labelStyleColor,
      this.borderColor,
      this.keyBoardType = TextInputType.text,
      this.maxLines = 1,
      this.prefix,
      this.suffix,
      this.isRead = false,
      this.onTap,
      this.validator,
      this.onChanged,
      this.maxLength,
      this.textInputAction = TextInputAction.next,
      this.padding,
      this.styleSize,
      this.styleWeight,
      this.counterText})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyBoardType,
      maxLines: maxLines,
      readOnly: isRead,
      onTap: onTap,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      style: context.textFieldTextStyle.copyWith(
          color: styleColor ?? context.appColor.blackColor,
          fontWeight: styleWeight ?? FontWeight.w600,
          fontSize: styleSize ?? 16.sp),
      decoration: InputDecoration(
        contentPadding: padding,
        // counterText: counterText ?? "",
        counterStyle: context.bodyTxtStyle,
        prefix: prefix,
        suffixIcon: suffix,
        hintText: hintText,
        hintStyle: context.textFieldTextStyle.copyWith(
          color: hintStyleColor ?? context.appColor.greyColor500,
        ),
        labelText: labelText,
        labelStyle: context.textFieldTextStyle.copyWith(
          color: labelStyleColor ?? context.appColor.greyColor500,
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? context.appColor.greyColor300, width: 1.5),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? context.appColor.greyColor300, width: 1.5),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: context.appColor.redColor, width: 1.5),
        ),
        focusedErrorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: context.appColor.redColor, width: 1.5),
        ),
      ),
      validator: validator,
      onChanged: onChanged,
      maxLength: maxLength,
      textInputAction: textInputAction,
    );
  }
}
