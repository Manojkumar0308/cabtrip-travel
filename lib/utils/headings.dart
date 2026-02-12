// custom_text.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;         // The font size
  final FontWeight fontWeight;   // The font weight
  final Color color;             // The text color
  final double letterSpacing;    // Letter spacing
  final double wordSpacing;      // Word spacing
  final double lineHeight;       // Line height (height between lines)
  final TextAlign textAlign;     // Text alignment (left, right, center)
  final TextStyle? customStyle;
  int?maxLines;
  TextOverflow? overflow;
  TextDecoration? decoration;

  CustomText({
    required this.text,
    this.fontSize = 16.0,                 // Default font size
    this.fontWeight = FontWeight.normal,  // Default font weight
    this.color = Colors.black,           // Default color (black)
    this.letterSpacing = 0.0,            // Default letter spacing
    this.wordSpacing = 0.0,              // Default word spacing
    this.lineHeight = 1.2,               // Default line height
    this.textAlign = TextAlign.left,     // Default alignment (left)
    this.customStyle,
    this.maxLines,
    this.overflow,
    this.decoration
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.poppins(
        textStyle: customStyle ??
            TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: color,
              decoration:decoration,
              letterSpacing: letterSpacing,
              wordSpacing: wordSpacing,
              height: lineHeight,
            ),
      ),
      textAlign: textAlign,               // Apply text alignment
    );
  }
}
