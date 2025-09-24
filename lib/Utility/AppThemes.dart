import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'ColorConstants.dart';
import 'LATS.dart';


class AppThemes {
  static ThemeData lightTheme({String? fontFamily}) {
    return ThemeData(
      fontFamily: fontFamily ?? 'Gilroy',  // Default font if not provided
      appBarTheme: AppBarTheme(
        color: ColorConstants.surface,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: ColorConstants.primary.withAlpha(45), // Also change status bar
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      primaryColor: ColorConstants.primary,
      scaffoldBackgroundColor: ColorConstants.surface,
      colorScheme: ColorScheme(
        primary: ColorConstants.primary,
        onPrimary: ColorConstants.background,
        error: ColorConstants.error,
        onError: ColorConstants.error,
        background: ColorConstants.background,
        onBackground: ColorConstants.text,
        secondary: ColorConstants.text,
        onSecondary: ColorConstants.subText,
        surface: ColorConstants.surface,
        onSurface: ColorConstants.onSurface,
        brightness: Brightness.light,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        selectionHandleColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        errorStyle: TextStyle(
          fontSize: 12.px,
          fontFamily: fontFamily,
          fontWeight: FontWeight.w400,
          color: ColorConstants.error,
          decoration: TextDecoration.none,
        ),
      ),
      cardTheme: CardThemeData(color: ColorConstants.bGF),
      textTheme: LATT().textStyle(fontFamily: fontFamily),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7.px),
          ),
          foregroundColor: ColorConstants.background,
          backgroundColor: ColorConstants.primary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorConstants.background,
          foregroundColor: ColorConstants.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.px),
          ),
          minimumSize: Size(320.px, 46.px),
        ),
      ),
    );
  }
}
