import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/styles/colorsRes.dart';

class CustomTextFormFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType keyBoardType;
  final int maxLines;
  final bool isRead;
  final bool isEnabled;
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
  final String? suffixText;
  final bool? autoFocus;
  final FocusNode? focusNode;
  final FontWeight? styleWeight;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final int? maxLength;
  final TextInputAction textInputAction;
  final TextCapitalization? textCapitalization;
  final EdgeInsets? padding;
  final bool? filled;
  final Color? filledColor;
  final Widget? chip;
  final double borderRadius;
  final bool isUpperCase; // New flag for uppercase input

  const CustomTextFormFieldWidget({
    super.key,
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
    this.suffixText,
    this.isRead = false,
    this.isEnabled = true,
    this.onTap,
    this.validator,
    this.onChanged,
    this.maxLength,
    this.textInputAction = TextInputAction.next,
    this.padding,
    this.styleSize,
    this.styleWeight,
    this.focusNode,
    this.autoFocus,
    this.filled,
    this.filledColor,
    this.chip,
    this.borderRadius = 30,
    this.isUpperCase = false,  this.textCapitalization, // Default is false
  });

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
        fontWeight: styleWeight ?? FontWeight.w400,
        fontSize: styleSize ?? 14.sp,
      ),
      focusNode: focusNode,
      enabled: isEnabled,
      inputFormatters: isUpperCase ? [UpperCaseTextFormatter()] : [],
      textCapitalization: isUpperCase ? TextCapitalization.characters : TextCapitalization.none,
      decoration: InputDecoration(
        contentPadding: padding,
        counterText: "",
        counterStyle: context.bodyTxtStyle,
        prefixIcon: prefix,
        suffixIcon: suffix,
        suffixText: suffixText,
        suffixStyle: context.bodyTxtStyle.copyWith(
          color: ColorsRes.appColorBlack,
        ),
        hintText: hintText,
        hintStyle: context.textFieldTextStyle.copyWith(
          color: hintStyleColor ?? context.appColor.greyColor500,
          fontSize: styleSize ?? 14.sp,
        ),
        labelText: labelText,
        labelStyle: context.textFieldTextStyle.copyWith(
          color: labelStyleColor ?? context.appColor.greyColor500,
        ),
        fillColor: filledColor ?? Colors.white,
        filled: filled,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          borderSide: BorderSide(color: borderColor ?? Colors.grey.shade500, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: borderColor ?? Colors.grey.shade500, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
          borderSide: BorderSide(color: borderColor ?? Colors.grey.shade500, width: 1),
        ),
      ),
      validator: validator,
      onChanged: onChanged,
      maxLength: maxLength,
      textInputAction: textInputAction,
      autofocus: autoFocus ?? false,
    );
  }
}

// Uppercase Formatter
class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
