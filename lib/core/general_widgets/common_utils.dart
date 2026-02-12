import 'dart:math' as math;

import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/snackbar_top.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Hides soft keyboard if already shown
void hideKeyBoard() {
  FocusManager.instance.primaryFocus?.unfocus();
}

/// Show snackBar
void showSnackBar(
    {required BuildContext context,
    required String message,
    bool? success,
    bool canDismiss = true,
    bool sticky = false,
    SnackBarBehavior behaviour = SnackBarBehavior.floating}) {
  if (!context.mounted) return;
  //Clear snack bars
  ScaffoldMessenger.of(context).clearSnackBars();

  // Snack bar
  final snackBar = SnackBar(
    behavior: behaviour,
    padding: EdgeInsets.zero,
    elevation: 3,
    content: Container(
      // padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
      color:
          //(success != null) ? (success ?? false) ? context.appColor.successColor :
          context.appColor.whiteColor,
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: context.buttonActiveTxtStyle
            .copyWith(fontSize: 14.sp, color: Colors.black),
      ),
    ),
    duration: sticky ? const Duration(days: 365) : const Duration(seconds: 3),
    dismissDirection:
        canDismiss ? DismissDirection.down : DismissDirection.none,
  );

// Find the ScaffoldMessenger in the widget tree
// and use it to show a SnackBar.
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

void showTopSnackBar({
  required BuildContext context,
  required String message,
  Color backgroundColor = Colors.white,
  Duration duration = const Duration(seconds: 3),
}) {
  final overlay = Overlay.of(context);
  if (overlay == null) return;

  late OverlayEntry entry;

  entry = OverlayEntry(
    builder: (context) => TopSnackBar(
      message: message,
      backgroundColor: backgroundColor,
      duration: duration,
      onDismissed: () => entry.remove(),
    ),
  );

  overlay.insert(entry);
}



// Format File Size
String getFileSizeString({required int bytes, int decimals = 0}) {
  if (bytes <= 0) {
    return "0";
  }
  const suffixes = ["b", "kb", "mb", "gb", "tb"];
  var i = (math.log(bytes) / math.log(1024)).floor();
  return "${(bytes / math.pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}";
}
