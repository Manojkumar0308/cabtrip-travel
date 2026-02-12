import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:loader_overlay/loader_overlay.dart';

extension ResponsiveExt on BuildContext {
  /// Returns true if the current running device is a mobile device
  bool get isMobile => MediaQuery.of(this).size.shortestSide < 600;
}

extension IntExt on int {
  String formatAsK() {
    if (this >= 1000000) {
      return this % 1000000 == 0
          ? '${(this / 1000000).toStringAsFixed(0)}M'
          : '${(this / 1000000).toStringAsFixed(1)}M';
    } else if (this >= 1000) {
      return this % 1000 == 0
          ? '${(this / 1000).toStringAsFixed(0)}K'
          : '${(this / 1000).toStringAsFixed(1)}K';
    } else {
      return toString();
    }
  }
}

extension StringExtensions on String {
  String isCapitalizeFirst() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}

extension ThemeExt on BuildContext {
  /// Theme extensions
  TextStyle get titleStyle => TextStyle(
      fontFamily: 'PoppinsFont',
      color: appColor.blackColor,
      fontSize: 16.sp,
      fontWeight: FontWeight.w500);

  TextStyle get titleStyleRegular => TextStyle(
      fontFamily: 'PoppinsFont',
      color: appColor.blackColor,
      fontSize: 19.sp,
      fontWeight: FontWeight.w600);

  TextStyle get subTitleStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        fontWeight: FontWeight.w500,
        color: appColor.greyColor400,
        fontSize: 14.sp,
      );

  TextStyle get subTitleTextStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        fontWeight: FontWeight.w400,
        color: appColor.blackColor,
        fontSize: 11.sp,
      );
  TextStyle get dropdowntext => TextStyle(
        fontFamily: 'PoppinsFont',
        fontWeight: FontWeight.w100,
        color: const Color(0xff7E7E7E),
        fontSize: 16.sp,
      );
  TextStyle get hinttext2 => TextStyle(
        fontFamily: 'PoppinsFont',
        fontWeight: FontWeight.w400,
        color: const Color(0xff7E7E7E),
        fontSize: 12.sp,
      );

  TextStyle get subTitleTxtStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        fontWeight: FontWeight.w600,
        color: appColor.blackColor,
        fontSize: 14.sp,
      );

  TextStyle get bodyTxtStyle => TextStyle(
      fontFamily: 'PoppinsFont', fontSize: 14.sp, color: appColor.greyColor600);

  TextStyle get bodyTxtStyleTwo => TextStyle(
      fontFamily: 'PoppinsFont',
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      color: appColor.blackColor,
      decoration: TextDecoration.underline,
      decorationColor: appColor.primary);

  TextStyle get textFieldTextStyle => TextStyle(
      fontFamily: 'PoppinsFont',
      color: appColor.blackColor,
      fontSize: 16.sp,
      fontWeight: FontWeight.w500);

  TextStyle get buttonDeActiveTxtStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        color: appColor.greyColor500,
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
      );

  TextStyle get buttonActiveTxtStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        color: appColor.whiteColor,
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      );

  TextStyle get bottomNavTextStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        fontSize: 9.sp,
        color: appColor.blackColor,
        fontWeight: FontWeight.w500,
      );

  TextStyle get headingTextStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        fontSize: 20.sp,
        color: appColor.blackColor,
        fontWeight: FontWeight.w500,
      );

  TextStyle get mainHeadingTextStyle => TextStyle(
        fontFamily: 'PoppinsFont',
        fontSize: 24.sp,
        color: appColor.blackColor,
        fontWeight: FontWeight.w600,
      );

  BoxDecoration get boxDecorationStyle => BoxDecoration(
      border: Border.all(
        color: Colors.grey.shade300,
        width: 1.5,
      ),
      borderRadius: const BorderRadius.all(Radius.circular(10)));
}

/// Build context extensions
extension ContextExtension on BuildContext {
  void to({required Widget screen}) {
    Navigator.push(
        this,
        MaterialPageRoute(
          builder: (context) => screen,
        ));
  }

  ///Pops all screen until last screen then replaces it with the required screen
  void clearAndPush(
      {required String routePath, Map<String, String> args = const {}, required Map extra}) {
    while (GoRouter.of(this).canPop()) {
      GoRouter.of(this).pop();
    }
    pushReplacementNamed(routePath, pathParameters: args);
  }

  /// Get color scheme
  ColorScheme get appColor => Theme.of(this).colorScheme;

  /// Get current height of the screen
  double get height => MediaQuery.of(this).size.height;

  /// Get current height of the screen
  double get width => MediaQuery.of(this).size.width;

  /// Provides safe context
  BuildContext? getSafeContext() {
    if (mounted) {
      return this;
    } else {
      return null;
    }
  }

  /// show global loader
  void showLoader({bool show = true}) {
    if (mounted) {
      if (show) {
        loaderOverlay.show();
      } else {
        loaderOverlay.hide();
      }
    }
  }
}

extension DateTimeExtension on DateTime? {
  bool? isAfterOrEqualTo(DateTime dateTime) {
    final date = this;
    if (date != null) {
      final isAtSameMomentAs = dateTime.isAtSameMomentAs(date);
      return isAtSameMomentAs | date.isAfter(dateTime);
    }
    return null;
  }

  String getFormattedDate({String pattern = "dd/MM/yyyy"}) {
    if (this != null) {
      return DateFormat(pattern).format(this!.toLocal());
    }
    return "";
  }

  bool? isBeforeOrEqualTo(DateTime dateTime) {
    final date = this;
    if (date != null) {
      final isAtSameMomentAs = dateTime.isAtSameMomentAs(date);
      return isAtSameMomentAs | date.isBefore(dateTime);
    }
    return null;
  }

  bool? isBetween(
    DateTime fromDateTime,
    DateTime toDateTime,
  ) {
    final date = this;
    if (date != null) {
      final isAfter = date.isAfterOrEqualTo(fromDateTime) ?? false;
      final isBefore = date.isBeforeOrEqualTo(toDateTime) ?? false;
      return isAfter && isBefore;
    }
    return null;
  }
}

/// Color scheme extensions

extension ColorExtension on String {
  toColor() {
    var hexColor = replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    }
  }
}

extension ColorExt on ColorScheme {
  Color get blackColor =>
      brightness == Brightness.light ? Colors.black87 : Colors.white38;

  Color get greyColor600 =>
      brightness == Brightness.light ? Colors.grey.shade600 : Colors.white30;

  Color get greyColor500 =>
      brightness == Brightness.light ? Colors.grey.shade500 : Colors.white30;

  Color get greyColor400 =>
      brightness == Brightness.light ? Colors.grey.shade400 : Colors.white30;

  Color get greyColor200 =>
      brightness == Brightness.light ? Colors.grey.shade200 : Colors.white12;

  Color get greyColor300 =>
      brightness == Brightness.light ? Colors.grey.shade300 : Colors.white12;

  Color get greyColor100 =>
      brightness == Brightness.light ? Colors.grey.shade100 : Colors.white12;

  Color get greyColor50 =>
      brightness == Brightness.light ? Colors.grey.shade50 : Colors.white12;

  Color get lightBlackColor =>
      brightness == Brightness.light ? Colors.black26 : Colors.white30;

  Color get whiteColor =>
      brightness == Brightness.light ? Colors.white : Colors.black;

  Color get backgroundColor =>
      brightness == Brightness.dark ? const Color(0xFF0F0E17) : Colors.white;

  Color get transparent => Colors.transparent;

  Color get redColor => Colors.red;

  Color get reviewColor =>
      brightness == Brightness.dark ? Colors.green : const Color(0xff006D60);

  Color get successColor =>
      brightness == Brightness.light ? Colors.green : Colors.green;

  Color get blueColor => brightness == Brightness.light
      ? const Color(0xff010144)
      : Colors.lightBlue;

  Color get lightBlueColor => brightness == Brightness.light
      ? Colors.lightBlue
      : const Color(0xff010144);

  Color get smallTextColor => brightness == Brightness.light
      ? const Color(0xFF6A6A6A)
      : const Color(0xFF6A6A6A);

  Color get borderColor => brightness == Brightness.light
      ? const Color(0xFFE2E2E2)
      : const Color(0xFFE2E2E2);

  Color get lightOrange => brightness == Brightness.light
      ? const Color(0xffFFC27E)
      : const Color(0xffee830c);
}
