import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Show zar dialog
showCustomDialog(BuildContext context,
    {required Widget child,
    bool cancellable = false,
    Color backgroundColor = Colors.white,
    Color? borderColor}) {
  showDialog(
    context: context,
    builder: (_) => _CustomBuzzDialog(
      cancellable: cancellable,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      child: child,
    ),
  );
}

/// Custom dialog
class _CustomBuzzDialog extends StatelessWidget {
  const _CustomBuzzDialog(
      {Key? key,
      required this.child,
      this.cancellable = false,
      this.backgroundColor = Colors.white,
      this.borderColor})
      : super(key: key);
  final Widget child;
  final bool cancellable;
  final Color backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
        content: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: backgroundColor),
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 30.h),
            child: child),
        surfaceTintColor: backgroundColor,
      ),
      onWillPop: () async => cancellable,
    );
  }
}
