
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:customer/core/extensions/style_extension.dart';

class CustomDropDownWidget extends StatelessWidget {
  final List<DropdownMenuItem<dynamic>>? list;
  final Function(dynamic) onChanged;
  final String? value;
  final String? hintText;
  final String? labelText;
  final Color? styleColor;
  final double? styleSize;
  final Color? hintStyleColor;
  final Color? labelStyleColor;
  final Widget? prefix;
  final Widget? suffix;
  final FontWeight? styleWeight;
  final Color? borderColor;
  final Widget? icon;
  final String? Function(dynamic)? validator;
  final EdgeInsets? padding;

  const CustomDropDownWidget({
    super.key,
    this.list,
    required this.onChanged,
    required this.value,
    this.hintText,
    this.labelText,
    this.styleColor,
    this.hintStyleColor,
    this.labelStyleColor,
    this.prefix,
    this.suffix,
    this.validator,
    this.styleSize,
    this.padding,
    this.styleWeight,
    this.borderColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: value,
      icon: icon,
      isDense: true,
      isExpanded: true,
      style: context.textFieldTextStyle.copyWith(
          color: styleColor ?? context.appColor.blackColor,
          fontWeight: styleWeight ?? FontWeight.w600,
          fontSize: styleSize ?? 14.sp),
      alignment: AlignmentDirectional.centerStart,
      decoration: InputDecoration(
        contentPadding: padding,
        prefixIcon: prefix,
        suffixIcon: suffix,
        hintText: hintText,
        hintStyle: context.textFieldTextStyle.copyWith(
          color: hintStyleColor ?? context.appColor.greyColor500,
        ),
        labelText: labelText,
        labelStyle: context.textFieldTextStyle.copyWith(
          color: labelStyleColor ?? context.appColor.greyColor500,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide:
          BorderSide(color: borderColor ?? context.appColor.greyColor500),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide:
          BorderSide(color: borderColor ?? context.appColor.greyColor500),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: context.appColor.redColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: context.appColor.redColor),
        ),
      ),
      items: list,
      onChanged: onChanged,
      validator: validator,
    );
  }
}
