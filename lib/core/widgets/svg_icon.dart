import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgIcon extends StatelessWidget {
  const SvgIcon({
    super.key,
    required this.asset,
    this.color,
    this.width,
    this.height,
  });
  final String asset;
  final Color? color;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final double resolvedWidth = width ?? 20.sp;
    final double resolvedHeight = height ?? 20.sp;

    return SizedBox(
      width: resolvedWidth,
      height: resolvedHeight,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SvgPicture.asset(
          asset,
          width: resolvedWidth,
          height: resolvedHeight,
          colorFilter: color != null
              ? ColorFilter.mode(color!, BlendMode.srcIn)
              : null,
        ),
      ),
    );
  }
}
