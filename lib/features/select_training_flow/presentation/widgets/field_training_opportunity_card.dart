import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';

class FieldTrainingOpportunity {
  const FieldTrainingOpportunity({
    required this.id,
    required this.companyName,
    required this.programName,
    required this.initials,
    required this.seatsCount,
    required this.location,
  });

  final String id;
  final String companyName;
  final String programName;
  final String initials;
  final int seatsCount;
  final String location;

  factory FieldTrainingOpportunity.fromProgram(
    AvailableTrainingProgram program,
  ) {
    return FieldTrainingOpportunity(
      id: program.id,
      companyName: program.branchName.isNotEmpty
          ? program.branchName
          : program.name,
      programName: program.name,
      initials: _initials(
        program.branchName.isNotEmpty ? program.branchName : program.name,
      ),
      seatsCount: program.seatsCount,
      location: program.branchName,
    );
  }

  static String _initials(String value) {
    final words = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) {
      return 'SP';
    }
    return words.take(2).map((word) => word.characters.first).join();
  }
}

class FieldTrainingOpportunityCard extends StatelessWidget {
  const FieldTrainingOpportunityCard({
    super.key,
    required this.opportunity,
    required this.isSelected,
    required this.onTap,
  });

  final FieldTrainingOpportunity opportunity;
  final bool isSelected;
  final VoidCallback onTap;

  Widget _buildCheckbox() {
    if (isSelected) {
      return Container(
        width: 24.sp,
        height: 24.sp,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        alignment: Alignment.center,
        child: Icon(Icons.check, color: AppColors.white, size: 16.sp),
      );
    } else {
      return Container(
        width: 24.sp,
        height: 24.sp,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.offWhite, width: 1.sp),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color borderColor = isSelected
        ? AppColors.primary
        : AppColors.offWhite;
    final Color backgroundColor = isSelected
        ? AppColors.primary.withOpacity(0.08)
        : AppColors.white;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(13.sp),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: borderColor, width: 1.sp),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Row: Initials (right/start), Title & Program (middle), Checkbox (left/end)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 40.sp,
                    height: 40.sp,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withOpacity(0.12)
                          : AppColors.offWhite.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary.withOpacity(0.4)
                            : AppColors.gray3,
                        width: 1.sp,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      opportunity.initials,
                      style: AppTextStyles.semiBold14(context).copyWith(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.darkBlack,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.sp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          opportunity.companyName,
                          textAlign: TextAlign.start,
                          style: AppTextStyles.semiBold14(context).copyWith(
                            color: AppColors.darkBlack,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.sp),
                        Text(
                          opportunity.programName,
                          textAlign: TextAlign.start,
                          style: AppTextStyles.medium12(context).copyWith(
                            color: AppColors.darkBlack.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.sp),
                  _buildCheckbox(),
                ],
              ),
              SizedBox(height: 12.sp),
              // Bottom Row: Location & Seats chip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgIcon(
                        asset: AppAssets.location,
                        width: 20.sp,
                        height: 20.sp,
                        color: AppColors.darkBlack.withOpacity(0.5),
                      ),
                      SizedBox(width: 4.sp),
                      Text(
                        opportunity.location,
                        style: AppTextStyles.medium14(
                          context,
                        ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.sp,
                      vertical: 4.sp,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(
                        color: const Color(0xFFBFDBFE),
                        width: 0.6.sp,
                      ),
                    ),
                    child: Text(
                      '${opportunity.seatsCount} مقاعد',
                      style: AppTextStyles.medium12(context).copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
