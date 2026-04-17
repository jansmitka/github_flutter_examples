import 'package:fantarise/src/settings/theme/colors.dart';
import 'package:fantarise/src/settings/theme/page_transition_builder_theme.dart';
import 'package:fantarise/src/settings/theme/text_styles.dart';
import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  brightness: Brightness.light,
  fontFamily: 'Helvetica Neue',
  scaffoldBackgroundColor: FAColors.generalBg,
  textTheme: const TextTheme(
    headlineLarge: FATextStyles.heading1,
    headlineMedium: FATextStyles.heading2,
    headlineSmall: FATextStyles.heading3,
    bodyLarge: FATextStyles.body1,
    bodyMedium: FATextStyles.body2,
    bodySmall: FATextStyles.body3,
    labelLarge: FATextStyles.labelBtn,
    labelMedium: FATextStyles.label1,
    labelSmall: FATextStyles.label2,
    titleLarge: FATextStyles.titleLarge,
    titleMedium: FATextStyles.titleMedium,
    titleSmall: FATextStyles.titleSmall,
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: FAColors.generalBg, // text color
      backgroundColor: FAColors.primaryColor, // background
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: FAColors.generalBg, // text color
      backgroundColor: FAColors.primaryColor, // background
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
    ),
  ),
  sliderTheme: SliderThemeData(
    activeTrackColor: FAColors.secondaryColor,
    inactiveTrackColor: FAColors.greySecondary,
    thumbColor: FAColors.primaryColor,
    thumbShape: const RoundSliderThumbShape(
      enabledThumbRadius: 10,
    ),
    overlayColor: FAColors.primaryColor.withValues(alpha: 0.2),
    trackHeight: 8.0,
  ),
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: WhiteFlashPageTransitionsBuilder(),
      TargetPlatform.iOS: WhiteFlashPageTransitionsBuilder(),
    },
  ),
);
