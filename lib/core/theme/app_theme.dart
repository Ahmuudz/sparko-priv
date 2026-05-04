import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.secondary,
    onSecondary: AppColors.white,
    tertiary: AppColors.accent,
    onTertiary: AppColors.neutralBlack,
    error: AppColors.warning,
    onError: AppColors.neutralBlack,
    surface: AppColors.white,
    onSurface: AppColors.neutralBlack,
    surfaceContainerHighest: AppColors.gray2,
    onSurfaceVariant: AppColors.gray4,
    outline: AppColors.gray4,
    shadow: AppColors.neutralBlack,
    scrim: AppColors.neutralBlack,
    inverseSurface: AppColors.neutralBlack,
    onInverseSurface: AppColors.gray1,
    inversePrimary: AppColors.primary,
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.secondary,
    onSecondary: AppColors.white,
    tertiary: AppColors.accent,
    onTertiary: AppColors.neutralBlack,
    error: AppColors.warning,
    onError: AppColors.neutralBlack,
    surface: AppColors.darkBlack,
    onSurface: AppColors.gray1,
    surfaceContainerHighest: AppColors.neutralBlack,
    onSurfaceVariant: AppColors.gray3,
    outline: AppColors.gray4,
    shadow: AppColors.darkBlack,
    scrim: AppColors.darkBlack,
    inverseSurface: AppColors.gray1,
    onInverseSurface: AppColors.darkBlack,
    inversePrimary: AppColors.primary,
  );

  static const AppSemanticColors lightSemanticColors = AppSemanticColors(
    helper: AppColors.accent,
    warning: AppColors.warning,
  );

  static const AppSemanticColors darkSemanticColors = AppSemanticColors(
    helper: AppColors.accent,
    warning: AppColors.warning,
  );

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'IBM Plex Sans Arabic',
    colorScheme: lightColorScheme,
    scaffoldBackgroundColor: lightColorScheme.surface,
    textTheme: _textTheme(lightColorScheme),
    appBarTheme: AppBarTheme(
      backgroundColor: lightColorScheme.surface,
      foregroundColor: lightColorScheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: lightColorScheme.surfaceContainerHighest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: lightColorScheme.primary,
      foregroundColor: lightColorScheme.onPrimary,
    ),
    extensions: const <ThemeExtension<dynamic>>[lightSemanticColors],
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    fontFamily: 'IBM Plex Sans Arabic',
    colorScheme: darkColorScheme,
    scaffoldBackgroundColor: darkColorScheme.surface,
    textTheme: _textTheme(darkColorScheme),
    appBarTheme: AppBarTheme(
      backgroundColor: darkColorScheme.surface,
      foregroundColor: darkColorScheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: darkColorScheme.surfaceContainerHighest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: darkColorScheme.primary,
      foregroundColor: darkColorScheme.onPrimary,
    ),
    extensions: const <ThemeExtension<dynamic>>[darkSemanticColors],
  );

  static TextTheme _textTheme(ColorScheme colorScheme) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 57,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.25,
        color: colorScheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        color: colorScheme.onSurface,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        color: colorScheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        color: colorScheme.onSurfaceVariant,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        color: colorScheme.onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: colorScheme.onPrimary,
      ),
    );
  }
}
