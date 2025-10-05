import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Sizing.dart';

class AppTheme {
  static Rx<ThemeData> themeDataLight = Rx<ThemeData>(ThemeData(
      scaffoldBackgroundColor: AppColors.white,

      // primaryColor: AppColors.primaryTheme,
      // primarySwatch: AppColors.primaryThemeSwatch,
      // brightness: Brightness.light,
      useMaterial3: false,
      appBarTheme: AppBarTheme(
          titleTextStyle: AppTextStyles.titleLargeRegular.copyWith(
            color: AppColors.primaryTheme[50]
          ),
          iconTheme: IconThemeData(size: Sizing.i26px, color: AppColors.primaryTheme[50]),
          actionsIconTheme: IconThemeData(size: Sizing.i26px, color: AppColors.primaryTheme[50])),
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primaryTheme,
        onPrimary: AppColors.white,
        primaryContainer: AppColors.primaryTheme.shade300,
        onPrimaryContainer: AppColors.white,
        secondary: AppColors.primaryTheme,
        onSecondary: AppColors.white,
        tertiary: AppColors.orange,
        onTertiary: AppColors.black,
        error: AppColors.red,
        onError: AppColors.white,
        surface: AppColors.primaryTheme,
        onSurface: AppColors.white,
      ),
      fontFamily: GoogleFonts.nunito().fontFamily,
      textTheme: TextTheme(
        displayLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        displayMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        displaySmall: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        headlineLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        headlineMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        headlineSmall: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        titleLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        titleMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        titleSmall: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        bodyLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        bodyMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        bodySmall: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        labelLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        labelMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
        labelSmall: GoogleFonts.nunito(color: AppColors.primaryTheme[950]),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primaryTheme[300],
        selectionColor: AppColors.primaryTheme[300],
        selectionHandleColor: AppColors.primaryTheme[300],
      ),
      inputDecorationTheme: InputDecorationTheme(
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: Color.fromARGB(
                      AppColors.primaryTheme[300]!.alpha,
                      AppColors.primaryTheme[300]!.red,
                      AppColors.primaryTheme[300]!.green,
                      AppColors.primaryTheme[300]!.blue))),
          border: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: Color.fromARGB(
                      AppColors.primaryTheme[300]!.alpha,
                      AppColors.primaryTheme[300]!.red,
                      AppColors.primaryTheme[300]!.green,
                      AppColors.primaryTheme[300]!.blue)))),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.primaryTheme))),
      sliderTheme: SliderThemeData(
          disabledThumbColor: AppColors.primaryTheme.shade100,
          disabledActiveTrackColor: AppColors.primaryTheme.shade100,
          inactiveTrackColor: AppColors.primaryTheme[300])));

  static Rx<ThemeData> themeDataDark = Rx<ThemeData>(
    ThemeData(
      scaffoldBackgroundColor: AppColors.primaryThemeDark,
      // primaryColor: AppColors.primaryTheme,
      // primarySwatch: AppColors.primaryThemeSwatch,
      // brightness: Brightness.dark,
      useMaterial3: false,
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.primaryThemeDark,
        onPrimary: AppColors.white,
        primaryContainer: AppColors.primaryThemeDark.shade300,
        onPrimaryContainer: AppColors.white,
        secondary: AppColors.white,
        onSecondary: AppColors.primaryTheme,
        tertiary: AppColors.orange,
        onTertiary: AppColors.black,
        error: AppColors.red,
        onError: AppColors.white,
        surface: AppColors.primaryThemeDark,
        onSurface: AppColors.white,
      ),
      appBarTheme: AppBarTheme(
          titleTextStyle: AppTextStyles.titleLargeRegular.copyWith(
            color: AppColors.primaryTheme[50]
          ),
          iconTheme: IconThemeData(size: Sizing.i26px, color: AppColors.primaryTheme[50]),
          actionsIconTheme: IconThemeData(size: Sizing.i26px, color: AppColors.primaryTheme[50])),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        displayMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        displaySmall: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        headlineLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        headlineMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        headlineSmall: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        titleLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        titleMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        titleSmall: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        bodyLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        bodyMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        bodySmall: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        labelLarge: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        labelMedium: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
        labelSmall: GoogleFonts.nunito(color: AppColors.primaryTheme[50]),
      ),
      fontFamily: GoogleFonts.nunito().fontFamily,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primaryThemeDark[300],
        selectionColor: AppColors.primaryThemeDark[300],
        selectionHandleColor: AppColors.primaryThemeDark[300],
      ),
      inputDecorationTheme: InputDecorationTheme(
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: Color.fromARGB(
                      AppColors.primaryTheme[300]!.alpha,
                      AppColors.primaryTheme[300]!.red,
                      AppColors.primaryTheme[300]!.green,
                      AppColors.primaryTheme[300]!.blue))),
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: Color.fromARGB(
                      AppColors.primaryTheme[300]!.alpha,
                      AppColors.primaryTheme[300]!.red,
                      AppColors.primaryTheme[300]!.green,
                      AppColors.primaryTheme[300]!.blue))),
          border: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: Color.fromARGB(
                      AppColors.primaryTheme[300]!.alpha,
                      AppColors.primaryTheme[300]!.red,
                      AppColors.primaryTheme[300]!.green,
                      AppColors.primaryTheme[300]!.blue)))),

      sliderTheme: SliderThemeData(
          thumbColor: AppColors.primaryTheme,
          activeTrackColor: AppColors.primaryTheme,
          inactiveTrackColor: AppColors.primaryTheme[300]),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.white),
              foregroundColor: AppColors.white)),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryTheme,
              foregroundColor: AppColors.white)),

      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryThemeSwatch.shade100)),
      checkboxTheme: CheckboxThemeData(fillColor:
          WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return null;
        }
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryTheme;
        }
        return null;
      })),
      switchTheme: SwitchThemeData(
        thumbColor:
            WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
          if (states.contains(WidgetState.disabled)) {
            return null;
          }
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryTheme;
          }
          return null;
        }),
        trackColor:
            WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
          if (states.contains(WidgetState.disabled)) {
            return null;
          }
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryTheme[300];
          }
          return null;
        }),
      ),
    ),
  );
}
