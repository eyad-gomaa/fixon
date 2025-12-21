import 'package:fixon/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';

class ThemeManager {
  static ThemeData get lightTheme => ThemeData(
    fontFamily: GoogleFonts.cairo().fontFamily!,
    colorScheme: ColorScheme.light(primary: Color(0xFFFF9807)),
    scaffoldBackgroundColor: ColorManager.white,
    appBarTheme: AppBarTheme(backgroundColor: Color(0xFFFFFFFF), elevation: 0),
    textTheme: _textTheme(
      Color(0xFF000000),
      Color(0xFF000000),
      GoogleFonts.cairo().fontFamily!,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: Colors.white),
    splashColor: ColorManager.primary.withValues(alpha: 0.1),
    highlightColor: ColorManager.primary.withValues(alpha: 0.05),
    hoverColor: ColorManager.primary.withValues(alpha: 0.08),
    focusColor: ColorManager.primary.withValues(alpha: 0.12),
  );

  static TextTheme _textTheme(
    Color textColor,
    Color subTextColor,
    String fontFamily,
  ) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.25,
      ),
      displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontSize: 36, fontWeight: FontWeight.w600),
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
      headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
    );
  }

  static TextStyle getSubTextTheme(BuildContext context) {
    if (context.isDarkMode) {
      return TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: ColorManager.subText,
      );
    }
    return TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: ColorManager.subText,
    );
  }

  static Color getSecondaryTextColor(BuildContext context) {
    if (context.isDarkMode) {
      return ColorManager.secondaryText;
    }
    return ColorManager.secondaryText;
  }
}
