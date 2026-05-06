import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/theme/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

ThemeData getAppTheme(BuildContext context) {
  return ThemeData(
    scaffoldBackgroundColor: kFrameBackground,
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? kPrimaryColor : null,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: kPrimaryColor,
      contentTextStyle: context.textTheme.bodyMedium!.copyWith(
        color: kFrameBackground,
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      checkColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? kWhite : null,
      ),
      fillColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? kPrimaryColor : null,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
    ),
    drawerTheme: DrawerThemeData(backgroundColor: kWhite),
    appBarTheme: AppBarThemeData(
      elevation: .6,
      backgroundColor: kWhite,
      shadowColor: kBlack,
    ),
    textTheme: TextTheme(
      headlineLarge: StyleManager.getBoldStyle(FontSizeManager.s24),
      titleLarge: StyleManager.getBoldStyle(FontSizeManager.s20),
      bodyMedium: StyleManager.getSemiBoldStyle(FontSizeManager.s16),
      bodySmall: StyleManager.getRegularStyle(FontSizeManager.s16),
      displayLarge: StyleManager.getBoldStyle(FontSizeManager.s14),
      displayMedium: StyleManager.getSemiBoldStyle(FontSizeManager.s14),
      displaySmall: StyleManager.getRegularStyle(FontSizeManager.s14),
      labelLarge: StyleManager.getBoldStyle(FontSizeManager.s12),
      labelSmall: StyleManager.getRegularStyle(FontSizeManager.s12),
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
      hintStyle: StyleManager.getRegularStyle(FontSizeManager.s14),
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
