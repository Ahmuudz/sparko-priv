import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Identity colors
  static const Color primary = Color(0xFFFF5500);
  static const Color secondary = Color(0xFF0107FF);
  static const Color accent = Color(0xFF34DEA7);
  static const Color gradientTealEnd = Color(0xFF18956D);
  static const Color warning = Color(0xFFDBD300);
  static const Color error = Color(0xFFEF4444);

  // Dark colors
  static const Color darkBlack = Color(0xFF121212);
  static const Color neutralBlack = Color(0xff121212);

  // Grey scale
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFE2E8F0);
  static const Color gray1 = Color(0xFFF8FAFC);
  static const Color gray2 = Color(0xFFF0F2F4);
  static const Color gray3 = Color(0xFFEAECF0);
  static const Color gray4 = Color(0xFFA8B0BA);

  // Design system specific colors
  static const Color slateBlack = Color(0xFF0F172B);
  static const Color successGreen = Color(0xFF059669);
  static const Color successGreenBg = Color(0xFFECFDF5);
  static const Color warningYellowBg = Color(0xFFFEFCE8);
  static const Color slateGrey = Color(0xFF334155);
}

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({required this.helper, required this.warning});

  final Color helper;
  final Color warning;

  @override
  AppSemanticColors copyWith({Color? helper, Color? warning}) {
    return AppSemanticColors(
      helper: helper ?? this.helper,
      warning: warning ?? this.warning,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      helper: Color.lerp(helper, other.helper, t) ?? helper,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
    );
  }
}
