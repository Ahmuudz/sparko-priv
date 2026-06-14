import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_cancellation_dialog.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_info_card.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_info_row.dart';
import 'package:sparko/generated/l10n.dart';

class TrainingDetailsScreen extends StatelessWidget {
  const TrainingDetailsScreen({super.key});

  void _showCancellationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const TrainingDetailsCancellationDialog(
        actionRoute: '/',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
          child: Column(
            children: [
              CustomAppBar(showLogo: false, title: l10n.trainingDetailsTitle),
              SizedBox(height: 16.sp),

              // Top company card
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 16.sp,
                  vertical: 20.sp,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.sp),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.accent, AppColors.gradientTealEnd],
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 84.sp,
                      height: 84.sp,
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(.08),
                        borderRadius: BorderRadius.circular(24.sp),
                        border: Border.all(
                          color: AppColors.white.withOpacity(.22),
                          width: 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'STC',
                        style: AppTextStyles.semiBold16(context).copyWith(
                          color: AppColors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    SizedBox(width: 12.sp),
                    // Text column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.trainingDetailsCompanyStc,
                            textAlign: TextAlign.start,
                            style: AppTextStyles.semiBold16(context).copyWith(
                              color: AppColors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 6.sp),
                          Text(
                            l10n.trainingDetailsEngineeringDept,
                            textAlign: TextAlign.start,
                            style: AppTextStyles.regular13(context).copyWith(
                              color: AppColors.white.withOpacity(.95),
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 12.sp),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.sp,
                        vertical: 8.sp,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(999.sp),
                      ),
                      child: Text(
                        l10n.trainingDetailsAcceptStatus,
                        style: AppTextStyles.semiBold16(context).copyWith(
                          color: AppColors.white,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.sp),

              // Info cards
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TrainingDetailsInfoCard(
                        header: l10n.trainingDetailsBasicInfo,
                        rows: [
                          MapEntry(
                            l10n.trainingDetailsProgramName,
                            l10n.trainingDetailsSoftwareEng,
                          ),
                          MapEntry(
                            l10n.trainingDetailsProgramType,
                            l10n.trainingDetailsCooperative,
                          ),
                          MapEntry(
                            l10n.trainingDetailsHostingOrg,
                            l10n.trainingDetailsSaudiTelecom,
                          ),
                          MapEntry(
                            l10n.trainingDetailsPrimaryOrg,
                            l10n.trainingDetailsKingSaud,
                          ),
                        ],
                      ),
                      TrainingDetailsInfoCard(
                        header: l10n.trainingDetailsTimingDetails,
                        rows: [
                          MapEntry(
                            l10n.trainingDetailsStartDate,
                            l10n.trainingDetailsStartDateValue,
                          ),
                          MapEntry(
                            l10n.trainingDetailsEndDate,
                            l10n.trainingDetailsEndDateValue,
                          ),
                          MapEntry(
                            l10n.trainingDetailsDuration,
                            l10n.trainingDetailsDurationValue,
                          ),
                        ],
                      ),
                      Container(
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
                                l10n.trainingDetailsLocationSupervisor,
                                style: AppTextStyles.semiBold16(
                                  context,
                                ).copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TrainingDetailsInfoRow(
                              title: l10n.trainingDetailsCountryCity,
                              value: l10n.trainingDetailsCountryValue,
                            ),
                            TrainingDetailsInfoRow(
                              title: l10n.trainingDetailsAddress,
                              value: l10n.trainingDetailsAddressValue,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.sp),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 140.sp,
                                    child: Text(
                                      l10n.trainingDetailsLocation,
                                      textAlign: TextAlign.start,
                                      style: AppTextStyles.semiBold14(context)
                                          .copyWith(
                                            color: AppColors.gray4,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  SizedBox(width: 12.sp),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(width: 4.sp),
                                        Text(
                                          l10n.trainingDetailsTapToAccess,
                                          textAlign: TextAlign.end,
                                          style: AppTextStyles.medium12(context)
                                              .copyWith(
                                                color: AppColors.secondary,
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                        Icon(
                                          Icons.open_in_new,
                                          size: 17.sp,
                                          color: AppColors.secondary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TrainingDetailsInfoRow(
                              title: l10n.trainingDetailsSupervisor,
                              value: l10n.trainingDetailsSupervisorValue,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 80.sp),
                    ],
                  ),
                ),
              ),

              // Bottom actions
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.paymentDetails);
                      },
                      text: l10n.trainingDetailsContinuePayment,
                      textStyle: AppTextStyles.semiBold16(context).copyWith(
                        color: AppColors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      backgroundColor: AppColors.primary,
                      textColor: AppColors.white,
                      borderRadius: 12.sp,
                      height: 52.sp,
                    ),
                  ),
                  SizedBox(width: 12.sp),
                  Expanded(
                    child: CustomButton(
                      onPressed: () => _showCancellationDialog(context),
                      text: l10n.trainingDetailsCancelAcceptance,
                      textStyle: AppTextStyles.medium14(context).copyWith(
                        color: AppColors.gray4,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      backgroundColor: AppColors.gray2,
                      textColor: AppColors.neutralBlack,
                      borderRadius: 12.sp,
                      height: 52.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.sp),
            ],
          ),
        ),
      ),
    );
  }
}
