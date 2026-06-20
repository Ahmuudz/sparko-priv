import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_info_row.dart';

class TrainingDetailsInfoCard extends StatelessWidget {
  const TrainingDetailsInfoCard({
    super.key,
    required this.header,
    required this.rows,
  });

  final String header;
  final List<MapEntry<String, String>> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.sp),
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.sp),
        border: Border.all(color: AppColors.gray3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              header,
              style: AppTextStyles.semiBold16(
                context,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          for (var entry in rows)
            TrainingDetailsInfoRow(title: entry.key, value: entry.value),
        ],
      ),
    );
  }
}
