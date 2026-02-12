import 'package:flutter/material.dart';

void showSnackBars({
  Widget? widget,
  required BuildContext context,
  required String message,
  Color backgroundColor = Colors.white,
  Duration duration = const Duration(seconds: 2),
}) {
  final snackBar = SnackBar(
    content: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
       widget ?? SizedBox.shrink(),
        SizedBox(width: 5,),
        Flexible(
          child: Text(
            message,
            style: const TextStyle(color: Colors.black, fontSize: 14),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
    backgroundColor: backgroundColor,
    behavior: SnackBarBehavior.floating,
    duration: duration,
    margin: EdgeInsets.only(
      bottom: MediaQuery.of(context).size.height - 250,
      left: 24,
      right: 24,
    ),
    // shape: RoundedRectangleBorder(
    //   borderRadius: BorderRadius.circular(12),
    // ),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}
