import 'package:flutter/material.dart';

class BoxShadows {
  static List<BoxShadow> defaultShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      blurRadius: 10,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Colors.grey.withOpacity(0.15),
      blurRadius: 6,
      spreadRadius: 1,
      offset: const Offset(0, 2),
    ),
  ];
}
