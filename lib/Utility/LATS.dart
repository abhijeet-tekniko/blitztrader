import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'ColorConstants.dart';

class LATS {
  static TextStyle titleLarge(Color color, {String? fontFamily}) {
    return TextStyle(
      fontSize: 18.px,
      fontFamily: fontFamily,
      fontWeight: FontWeight.w700,
      inherit: true,
      color: color,
      decoration: TextDecoration.none,
    );
  }

  static TextStyle titleMedium(Color color, {String? fontFamily}) {
    return TextStyle(
      fontSize: 16.px,
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      inherit: true,
      color: color,
      decoration: TextDecoration.none,
    );
  }

  static TextStyle titleSmall(Color color, {String? fontFamily}) {
    return TextStyle(
      fontSize: 14.px,
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      inherit: true,
      color: color,
      decoration: TextDecoration.none,
    );
  }

  static TextStyle bodyLarge(Color color, {String? fontFamily}) {
    return TextStyle(
      fontSize: 12.px,
      fontFamily: fontFamily,
      fontWeight: FontWeight.w400,
      inherit: true,
      color: color,
      decoration: TextDecoration.none,
    );
  }
}

class LATT {
   TextTheme textStyle({String? fontFamily}) {
    return TextTheme(
      titleLarge: LATS.titleLarge(
        ColorConstants.text,
        fontFamily: fontFamily,
      ),
      titleMedium: LATS.titleMedium(
        ColorConstants.text,
        fontFamily: fontFamily,
      ),
      titleSmall: LATS.titleSmall(
        ColorConstants.text,
        fontFamily: fontFamily,
      ),
      bodyLarge: LATS.bodyLarge(
        ColorConstants.surface,
        fontFamily: fontFamily,
      ),
    );
  }
}


