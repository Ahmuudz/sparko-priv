import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_theme.dart';

class SvgIcon extends StatelessWidget {
  const SvgIcon({super.key, required this.asset, this.color, this.width, this.height});
  final String asset;
  final Color? color;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: width ?? 24,
      height: height ?? 24,
      color: color ?? AppColors.primary,
    );
  }
}
