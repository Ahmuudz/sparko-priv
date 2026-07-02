import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class CustomCheckRadio extends StatelessWidget {
  const CustomCheckRadio({
    super.key,
    required this.isSelected,
    this.size = 22,
    this.selectedAsset = AppAssets.checkSelected,
    this.unselectedAsset = AppAssets.checkEmpty,
    this.selectedColor,
    this.unselectedColor = AppColors.gray3,
  });

  final bool isSelected;
  final double size;
  final String selectedAsset;
  final String unselectedAsset;
  final Color? selectedColor;
  final Color unselectedColor;

  @override
  Widget build(BuildContext context) {
    return SvgIcon(
      asset: isSelected ? selectedAsset : unselectedAsset,
      width: size.sp,
      height: size.sp,
      color: isSelected ? selectedColor : unselectedColor,
    );
  }
}
