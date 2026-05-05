


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/widgets/arrow_back_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.showBackButton = true});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 52.sp), // Placeholder for spacing
        SvgIcon(
         asset:  'assets/images/Group.svg',
          height: 40.sp,
          width: 84.56.sp,
          color: AppColors.primary,
        ),

        if (showBackButton)
          ArrowBackButton(
            onTap: () => Navigator.pop(context),
          )

      
      ],
    );
  }
}