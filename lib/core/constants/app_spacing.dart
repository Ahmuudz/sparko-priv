import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 10;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;

  static const EdgeInsets pageHorizontal = EdgeInsets.symmetric(
    horizontal: xxl,
  );
  static const EdgeInsets pageVertical = EdgeInsets.symmetric(vertical: xxl);
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: xxl);
  static const EdgeInsets fieldContentPadding = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: lg,
  );
  static const EdgeInsets bottomSheetHorizontal = EdgeInsets.symmetric(
    horizontal: xxl,
  );
  static const EdgeInsets bottomSheetFieldPadding = EdgeInsets.symmetric(
    horizontal: lg,
  );
  static const EdgeInsets bottomSheetItemPadding = EdgeInsets.symmetric(
    vertical: lg,
  );
}
