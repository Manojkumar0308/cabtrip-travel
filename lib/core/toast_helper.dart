import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

/// Toast control flags to prevent multiple toasts at once
bool _isToastShowing = false;


void showSuccessToast(BuildContext context, String message) {
  if (_isToastShowing) return;

  _isToastShowing = true;

  toastification.show(
    context: context,
    title: const Text('Cab Travel Trip'),
    description: RichText(
      text: TextSpan(
        text: message,
        style: const TextStyle(color: Colors.black),
      ),
    ),
    autoCloseDuration: const Duration(seconds: 3),
    style: ToastificationStyle.minimal,
    type: ToastificationType.success,
    showIcon: true,
    primaryColor: Colors.green,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
  );

  // Reset the flag after the toast duration
  Future.delayed(const Duration(seconds: 3), () {
    _isToastShowing = false;
  });
}

void showSuccessToastProfile(BuildContext context, String message) {
  if (_isToastShowing) return;

  _isToastShowing = true;

  toastification.show(
    context: context,
    title: const Text('Cab Travel Trip'),
    description: RichText(
      text: TextSpan(
        text: message,
        style: const TextStyle(color: Colors.black),
      ),
    ),
    autoCloseDuration: const Duration(seconds: 10),
    style: ToastificationStyle.minimal,
    type: ToastificationType.success,
    showIcon: true,
    primaryColor: Colors.green,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
  );

  Future.delayed(const Duration(seconds: 10), () {
    _isToastShowing = false;
  });
}

void showErrorToast(BuildContext context, String message) {
  if (_isToastShowing) return;

  _isToastShowing = true;

  toastification.show(
    context: context,
    title: Text('Cab Travel Trip'),
    description: RichText(
      text: TextSpan(
        text: message,
        style: const TextStyle(color: Colors.black),
      ),
    ),
    autoCloseDuration: const Duration(seconds: 3),
    style: ToastificationStyle.minimal,
    type: ToastificationType.error,
    showIcon: true,
    primaryColor: Colors.red,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
  );

  Future.delayed(const Duration(seconds: 3), () {
    _isToastShowing = false;
  });
}



/// Mask last 4 digits of a mobile number
String maskMobileNumber(String number) {
  if (number.length >= 10) {
    return number.replaceRange(number.length - 4, number.length, '****');
  } else {
    return number;
  }
}
