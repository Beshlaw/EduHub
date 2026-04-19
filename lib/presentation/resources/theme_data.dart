import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/font_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

ThemeData getAppTheme(BuildContext context) {
  return ThemeData(
    scaffoldBackgroundColor: kFrameBackground,
    drawerTheme: DrawerThemeData(backgroundColor: kWhite),
    appBarTheme: AppBarThemeData(
      elevation: .6,
      backgroundColor: kWhite,
      shadowColor: kBlack,
    ),
    textTheme: TextTheme(
      headlineLarge: StyleManger.getBoldStyle(FontSizeManger.s24),
      titleLarge: StyleManger.getBoldStyle(FontSizeManger.s20),
      bodyMedium: StyleManger.getSemiBoldStyle(FontSizeManger.s16),
      bodySmall: StyleManger.getRegularStyle(FontSizeManger.s16),
      displayLarge: StyleManger.getBoldStyle(FontSizeManger.s14),
      displayMedium: StyleManger.getSemiBoldStyle(FontSizeManger.s14),
      displaySmall: StyleManger.getRegularStyle(FontSizeManger.s14),
      labelLarge: StyleManger.getBoldStyle(FontSizeManger.s12),
      labelSmall: StyleManger.getRegularStyle(FontSizeManger.s12),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      iconSize: 32.w,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
      backgroundColor: kFrameBackground,
      foregroundColor: kPrimaryColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: kDescription,
      suffixIconColor: kDescription,
      hintStyle: StyleManger.getRegularStyle(FontSizeManger.s14),
      fillColor: kFrameBackground,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: kGrey, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: kGrey, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: kPrimaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: kError, width: 2),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 4,
        shadowColor: kPrimaryColor.withAlpha(175),
        backgroundColor: kPrimaryColor,
        minimumSize: Size(double.infinity, 56.h),
        foregroundColor: kFrameBackground,
        textStyle: context.textTheme.bodyMedium!.copyWith(
          color: kFrameBackground,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
    ),
  );
}
