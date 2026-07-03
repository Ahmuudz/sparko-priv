import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/training_details_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/training_details_state.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_cancellation_dialog.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_info_card.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_info_row.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/training_details_link_row.dart';
import 'package:sparko/generated/l10n.dart';

class TrainingDetailsScreen extends StatelessWidget {
  const TrainingDetailsScreen({super.key, required this.args});

  final TrainingAcceptanceDetailsArgs args;

  void _showCancellationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const TrainingDetailsCancellationDialog(
        actionRoute: AppRoutes.dashboard,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TrainingDetailsCubit>(
      create: (_) => TrainingDetailsCubit(
        applicationId: args.applicationId,
        getDetailsUseCase: sl<GetTrainingAcceptanceDetailsUseCase>(),
        cancelAcceptanceUseCase: sl<CancelTrainingAcceptanceUseCase>(),
        preferenceData: args.preferenceData,
      )..load(),
      child: BlocConsumer<TrainingDetailsCubit, TrainingDetailsState>(
        listener: (context, state) {
          if (state.status == TrainingDetailsStatus.cancelled) {
            _showCancellationDialog(context);
            return;
          }
          if (state.status == TrainingDetailsStatus.error &&
              state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final l10n = S.of(context);
          return Scaffold(
            backgroundColor: AppColors.gray1,
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.sp,
                  vertical: 12.sp,
                ),
                child: Column(
                  children: [
                    CustomAppBar(
                      showLogo: false,
                      title: l10n.trainingDetailsTitle,
                    ),
                    SizedBox(height: 16.sp),
                    Expanded(child: _buildBody(context, state, l10n)),
                    if (state.details != null)
                      _TrainingDetailsActions(
                        details: state.details!,
                        hasPaid: args.hasPaid,
                        isCancelling:
                            state.status == TrainingDetailsStatus.cancelling,
                        onCancel: context
                            .read<TrainingDetailsCubit>()
                            .cancelAcceptance,
                      ),
                    SizedBox(height: 8.sp),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, TrainingDetailsState state, S l10n) {
    if (state.status == TrainingDetailsStatus.loading ||
        state.status == TrainingDetailsStatus.initial) {
      return const Center(child: CircularProgressIndicator());
    }

    final details = state.details;
    if (details == null) {
      return Center(
        child: Text(
          state.message ?? 'لا توجد تفاصيل متاحة لهذا الطلب.',
          textAlign: TextAlign.center,
          style: AppTextStyles.medium14(
            context,
          ).copyWith(color: AppColors.gray4),
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          _TrainingDetailsHeader(details: details),
          SizedBox(height: 16.sp),
          TrainingDetailsInfoCard(
            header: l10n.trainingDetailsBasicInfo,
            rows: [
              MapEntry(l10n.trainingDetailsProgramName, details.programName),
              MapEntry(l10n.trainingDetailsProgramType, details.programType),
              MapEntry(
                l10n.trainingDetailsHostingOrg,
                details.organizationName,
              ),
              MapEntry(l10n.trainingDetailsPrimaryOrg, details.universityName),
            ],
          ),
          TrainingDetailsInfoCard(
            header: l10n.trainingDetailsTimingDetails,
            rows: [
              MapEntry(
                l10n.trainingDetailsStartDate,
                _formatDate(details.startDate),
              ),
              MapEntry(
                l10n.trainingDetailsEndDate,
                _formatDate(details.endDate),
              ),
              MapEntry(l10n.trainingDetailsDuration, details.duration),
            ],
          ),
          _buildLocationCard(context, details, l10n),
          SizedBox(height: 80.sp),
        ],
      ),
    );
  }

  Widget _buildLocationCard(
    BuildContext context,
    TrainingAcceptanceDetails details,
    S l10n,
  ) {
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
              l10n.trainingDetailsLocationSupervisor,
              style: AppTextStyles.semiBold16(
                context,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          TrainingDetailsInfoRow(
            title: l10n.trainingDetailsCountryCity,
            value: details.countryCity,
          ),
          TrainingDetailsLinkRow(
            title: l10n.trainingDetailsLocation,
            linkLabel: 'اضغط للوصول',
            url: details.trainingLocationLink,
          ),
          TrainingDetailsInfoRow(
            title: l10n.trainingDetailsSupervisor,
            value: details.supervisorName,
          ),
          TrainingDetailsInfoRow(
            title: 'المقيّم',
            value: details.evaluatorName,
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) {
      return '';
    }
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }
}

class _TrainingDetailsHeader extends StatelessWidget {
  const _TrainingDetailsHeader({required this.details});

  final TrainingAcceptanceDetails details;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 20.sp),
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
              color: AppColors.white.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(24.sp),
              border: Border.all(
                color: AppColors.white.withValues(alpha: .22),
                width: 1,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              details.organizationInitials,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.semiBold16(context).copyWith(
                color: AppColors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: 12.sp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  details.organizationName,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.semiBold16(context).copyWith(
                    color: AppColors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6.sp),
                Text(
                  details.programName,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.regular13(context).copyWith(
                    color: AppColors.white.withValues(alpha: .95),
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.sp),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 8.sp),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999.sp),
            ),
            child: Text(
              S.of(context).trainingDetailsAcceptStatus,
              style: AppTextStyles.semiBold16(context).copyWith(
                color: AppColors.white,
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrainingDetailsActions extends StatelessWidget {
  const _TrainingDetailsActions({
    required this.details,
    required this.hasPaid,
    required this.isCancelling,
    required this.onCancel,
  });

  final TrainingAcceptanceDetails details;
  final bool hasPaid;
  final bool isCancelling;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    // Cancel button
    final cancelButton = Expanded(
      child: CustomButton(
        onPressed: isCancelling ? () {} : onCancel,
        text: isCancelling
            ? 'جاري الإلغاء...'
            : l10n.trainingDetailsCancelAcceptance,
        textStyle: AppTextStyles.semiBold16(context).copyWith(
          color: hasPaid ? AppColors.white : AppColors.gray4,
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
        ),
        backgroundColor: hasPaid ? AppColors.primary : AppColors.gray2,
        textColor: hasPaid ? AppColors.white : AppColors.neutralBlack,
        borderRadius: 12.sp,
        height: 52.sp,
      ),
    );

    // Payment button
    final paymentButton = Expanded(
      child: CustomButton(
        onPressed: hasPaid
            ? () {}
            : () {
                Navigator.of(context).pushNamed(
                  AppRoutes.paymentDetails,
                  arguments: PaymentDetailsArgs(
                    applicationId: details.applicationId,
                    programType: details.programType,
                    duration: details.duration,
                  ),
                );
              },
        text: l10n.trainingDetailsContinuePayment,
        textStyle: AppTextStyles.medium14(context).copyWith(
          color: hasPaid
              ? AppColors.darkBlack.withValues(alpha: 0.5)
              : AppColors.white,
          fontSize: hasPaid ? 14.sp : 16.sp,
          fontWeight: hasPaid ? FontWeight.w500 : FontWeight.w700,
        ),
        backgroundColor: hasPaid ? AppColors.gray2 : AppColors.primary,
        textColor: hasPaid ? AppColors.neutralBlack : AppColors.white,
        borderRadius: 12.sp,
        height: 52.sp,
      ),
    );

    return Row(
      children: [
        paymentButton,
        SizedBox(width: 12.sp),
        cancelButton,
      ],
    );
  }
}
