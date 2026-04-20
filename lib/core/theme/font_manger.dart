import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FontFamilyManger {
  static String cairo = 'Cairo';
  static String inter = 'Inter';
}

class FontWeightManger {
  static FontWeight get light => FontWeight.w300;
  static FontWeight get regular => FontWeight.w400;
  static FontWeight get medium => FontWeight.w500;
  static FontWeight get semiBold => FontWeight.w600;
  static FontWeight get bold => FontWeight.w700;
}

class FontSizeManger {
  static double get s12 => 12.0.sp;
  static double get s14 => 14.0.sp;
  static double get s16 => 16.0.sp;
  static double get s20 => 20.0.sp;
  static double get s24 => 24.0.sp;
}

class StyleManger {
  static TextStyle _getStyle(double fontSize, FontWeight fontWeight) {
    final isEnglish = kLocale == kEngLocale;
    return TextStyle(
      fontFamily: isEnglish ? FontFamilyManger.inter : FontFamilyManger.cairo,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: kBodyText,
    );
  }

  static TextStyle getLightStyle(double fontSize) {
    return _getStyle(fontSize, FontWeightManger.light);
  }

  static TextStyle getRegularStyle(double fontSize) {
    return _getStyle(fontSize, FontWeightManger.regular);
  }

  static TextStyle getMediumStyle(double fontSize) {
    return _getStyle(fontSize, FontWeightManger.medium);
  }

  static TextStyle getSemiBoldStyle(double fontSize) {
    return _getStyle(fontSize, FontWeightManger.semiBold);
  }

  static TextStyle getBoldStyle(double fontSize) {
    return _getStyle(fontSize, FontWeightManger.bold);
  }
}
