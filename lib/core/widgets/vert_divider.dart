import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';

class VertDivider extends StatelessWidget {
  const VertDivider({super.key});

  @override
Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 1.sp,
          height: 40.sp,
          color: AppColors.darkBlack.withOpacity(0.1),
        ),
      ],
    );
  }
  
 
}