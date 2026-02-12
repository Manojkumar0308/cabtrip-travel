

import 'package:flutter/material.dart';

class ColorsRes {
  static MaterialColor appColor =  MaterialColor(
    0xFF4EB2D9, // Base color
    <int, Color>{
      50: Color(0xFF4EB2D9),  // Lightest shade
      100: Color(0xFF4EB2D9),
      200: Color(0xFF4EB2D9),
      300: Color(0xFF4EB2D9),
      400: Color(0xFF4EB2D9),
      500: Color(0xFF4EB2D9), // Base color
      600: Color(0xFF4EB2D9),
      700: Color(0xFF4EB2D9),
      800: Color(0xFF4EB2D9),
      900: Color(0xFF4EB2D9),  // Darkest shade
    },
  );


  static Color appColorLight = const Color(0xffF9FBFF);
  static Color appColorLightest = const Color(0xffE0EBFF);
  static Color loginBottomBackground = const Color(0xFFF9F1D1);
  static Color borderTextEdit = const Color(0xFFBCB59D);
  static Color buttonColor = const Color(0xFFFABB08);
  static Color mainAppColor =  Color(0xFF4EB2D9);
  static Color driverBg =  Color(0xFFE8F5FF);
  static Color dialogGreen =  Color(0xFF2A9A4C);
  static Color limeGreen =  Color(0xFF4CBB17);
 static Color transacColorGreen = Color(0xFF109D39);
 static Color walletBalGreen = Color(0xFF2A9A4C);











  ///   old color ///////
  static Color appColorDark = const Color(0xff222222);
  static Color appBackgroundColor = const Color(0xffFFFFFF);
  static Color appSecondaryColor = const Color(0xff009973);
  static Color appLightGreenColor = const Color(0xffCEFFDC);
  static Color appColorOrange = const Color(0xffE1B064);
  static Color appLight = const Color(0x85ee9307);
  static Color appCardColor = const Color(0xffEDE5B44D);
  static Color blurBlue = const Color(0xff7EC7FF);

  static Color gradient1 = const Color(0xff3E80FF);
  static Color gradient2 = const Color(0xff174EB6);

  static Color defaultPageInnerCircle = const Color(0x1A999999);
  static Color defaultPageOuterCircle = const Color(0x0d999999);

  static Color mainTextColor = const Color(0xff3B3B3B);
  static Color subTitleMainTextColor = const Color(0x94000000);
  static Color lightTextColor = const Color(0xff777777);

  static Color lightThemeTextColor = const Color(0xff777777);
  static Color darkThemeTextColor = const Color(0xfffefefe);

  static Color subTitleTextColorLight = const Color(0xffAEAEAE);
  static Color subTitleTextColorDark = const Color(0xff7F878E);

  static Color mainIconColor = Colors.white;
  static Color secondaryIconColor = Color(0xff000000);

  static Color bgColorLight = const Color(0xffF7F7F7);
  static Color bgColorDark = const Color(0xff141A1F);

  static Color cardColorLight = const Color(0xffFEFEFE);
  static Color cardColorDark = const Color(0xff202934);

  static Color grey = Colors.grey;
  static Color lightGrey = const Color(0xffb8babb);
  static Color selectedLightColor = const Color(0xffFFF8E4);
  static Color offDarkWhite = const Color(0xffF7F7F7);
  static Color offWhite = const Color(0xffF2F2F2);
  static Color appColorWhite = Colors.white;
  static Color appColorBlack = Colors.black;
  static Color appColorRed = const Color(0xffF3001F);
  static Color appColorBlue = const Color(0xff008FDB);

  static Color greyBox = const Color(0x0a000000);
  static Color lightGreyBox = const Color.fromARGB(9, 213, 212, 212);

  //It will be same for both theme
  static Color shimmerBaseColor = Colors.white;
  static Color shimmerHighlightColor = Colors.white;
  static Color shimmerContentColor = Colors.white;

  //Dark theme shimmer color
  static Color shimmerBaseColorDark = Colors.grey.withOpacity(0.05);
  static Color shimmerHighlightColorDark = Colors.grey.withOpacity(0.005);
  static Color shimmerContentColorDark = Colors.black;

  //Light theme shimmer color
  static Color shimmerBaseColorLight = Colors.black.withOpacity(0.05);
  static Color shimmerHighlightColorLight = Colors.black.withOpacity(0.005);
  static Color shimmerContentColorLight = Colors.white;

  static Color activeRatingColor = const Color(0xffF4CD32);
  static Color deActiveRatingColor = const Color(0xffAEAEAE);

  static ThemeData lightTheme = ThemeData(
    primaryColor: appColor,
    brightness: Brightness.light,
    scaffoldBackgroundColor: bgColorLight,
    cardColor: cardColorLight,
    iconTheme: IconThemeData(
      color: grey,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: grey,
      iconTheme: IconThemeData(
        color: grey,
      ),
    ),
    colorScheme:
        ColorScheme.fromSwatch(primarySwatch: ColorsRes.appColor).copyWith(
      surface: bgColorLight,
      brightness: Brightness.light,
    ),
    cardTheme: CardThemeData(
      color: mainTextColor,
      surfaceTintColor: mainTextColor,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: appColor,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bgColorDark,
    cardColor: cardColorDark,
    iconTheme: IconThemeData(
      color: grey,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: grey,
      iconTheme: IconThemeData(
        color: grey,
      ),
    ),
    colorScheme:
        ColorScheme.fromSwatch(primarySwatch: ColorsRes.appColor).copyWith(
      surface: bgColorDark,
      brightness: Brightness.dark,
    ),
    cardTheme: CardThemeData(
      color: mainTextColor,
      surfaceTintColor: mainTextColor,
    ),
  );
}
