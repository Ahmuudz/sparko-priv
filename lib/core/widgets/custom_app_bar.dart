


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/widgets/arrow_back_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.showBackButton = true, this.rightArrow = false, this.showLogo = true});

  final bool showBackButton;
  final bool rightArrow ;
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (showBackButton && !rightArrow)
        ...[
          ArrowBackButton(
            onTap: () => Navigator.pop(context),
            iconOnRight: rightArrow,
          ),
        ],
          if(rightArrow)
        SizedBox(width: 52.sp), // Placeholder for spacing
        if(showLogo) ...[ 
        SvgIcon(
         asset:  'assets/images/Group.svg',
          height: 40.sp,
          width: 84.56.sp,
          color: AppColors.primary,
        ),
        ],
    if(rightArrow == false)
        SizedBox(width: 52.sp), // Placeholder for spacing
      
        if (showBackButton && rightArrow)
        ...[
         // Placeholder for spacing
          ArrowBackButton(
            onTap: () => Navigator.pop(context),
            iconOnRight: rightArrow,
          )
        ],

      
      
      ],
    );
  }
}