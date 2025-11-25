
import 'package:flutter/material.dart';
import 'package:game_on/main.dart';

class AppConstant {
  static const String appName = "Call Break";
  static const String appVersion = '1.0.0';


  static double get fontSizeZero =>
      screenWidth < 500 ? screenWidth / 40 : screenWidth / 50;

  static double get fontSizeOne =>
      screenWidth < 500 ? screenWidth / 33 : screenWidth / 45;

  static double get fontSizeTwo =>
      screenWidth < 500 ? screenWidth / 28 : screenWidth / 38;

  static double get fontSizeThree =>
      screenWidth < 500 ? screenWidth / 23 : screenWidth / 33;

  static double get fontSizeLarge =>
      screenWidth < 500 ? screenWidth / 18 : screenWidth / 28;

  static double get fontSizeHeading =>
      screenWidth < 500 ? screenWidth / 13 : 23;


  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w900;



  static SizedBox width(double factor) => SizedBox(width: screenWidth * factor);
  static SizedBox height(double factor) => SizedBox(height: screenHeight * factor);

  static final spaceWidth3 = width(0.011);
  static final spaceWidth5 = width(0.014);
  static final spaceWidth8 = width(0.023);
  static final spaceWidth10 = width(0.028);
  static final spaceWidth12 = width(0.034);
  static final spaceWidth15 = width(0.042);
  static final spaceWidth18 = width(0.050);
  static final spaceWidth20 = width(0.058);
  static final spaceWidth23 = width(0.065);
  static final spaceWidth25 = width(0.070);

  static final spaceHeight2 = height(0.003);
  static final spaceHeight3 = height(0.006);
  static final spaceHeight5 = height(0.009);
  static final spaceHeight8 = height(0.010);
  static final spaceHeight10 = height(0.013);
  static final spaceHeight12 = height(0.016);
  static final spaceHeight15 = height(0.021);
  static final spaceHeight18 = height(0.023);
  static final spaceHeight20 = height(0.025);
  static final spaceHeight23 = height(0.030);
  static final spaceHeight25 = height(0.035);
  static final spaceHeight30 = height(0.044);

}

class AppBorders {
  static const BorderRadius defaultRadius = BorderRadius.all(Radius.circular(12));
  static const BorderRadius smallRadius = BorderRadius.all(Radius.circular(8));
  static const BorderRadius mediumRadius = BorderRadius.all(Radius.circular(18));
  static const BorderRadius extraSmallRadius = BorderRadius.all(Radius.circular(5));
  static const BorderRadius largeRadius = BorderRadius.all(Radius.circular(35));
  static const BorderRadius btnRadius = BorderRadius.all(Radius.circular(25));
}

class AppPadding {
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: 15,vertical: 10);
  static const EdgeInsets screenPaddingH = EdgeInsets.symmetric(horizontal: 15);
  static const EdgeInsets screenPaddingV = EdgeInsets.symmetric(vertical: 15);
  static const EdgeInsets smallPadding = EdgeInsets.all(8.0);
  static const EdgeInsets extraSmallPadding = EdgeInsets.all(3.0);
  static const EdgeInsets mediumPadding = EdgeInsets.all(16.0);
  static const EdgeInsets largePadding = EdgeInsets.all(24.0);
}

class AppCapital {
  static String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}


