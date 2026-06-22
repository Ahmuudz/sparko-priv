import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/orders_tracking_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/orders_tracking_state.dart';

import '../widgets/order_card.dart';

class OrdersTrackingScreen extends StatelessWidget {
  const OrdersTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrdersTrackingCubit>(
      create: (_) => OrdersTrackingCubit(
        getDashboardUseCase: sl<GetTrainingDashboardUseCase>(),
      )..loadDashboard(),
      child: Scaffold(
        backgroundColor: AppColors.gray1,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                SizedBox(height: 24.h),
                Center(
                  child: Text(
                    'متابعة الطلبات',
                    style: AppTextStyles.semiBold20(
                      context,
                    ).copyWith(color: AppColors.darkBlack),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'حالة طلباتك',
                  style: AppTextStyles.semiBold16(
                    context,
                  ).copyWith(color: AppColors.darkBlack),
                ),
                SizedBox(height: 12.h),
                Expanded(
                  child: BlocBuilder<OrdersTrackingCubit, OrdersTrackingState>(
                    builder: (context, state) {
                      if (state.status == OrdersTrackingStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state.status == OrdersTrackingStatus.error) {
                        return Center(
                          child: Text(
                            state.message ?? 'تعذر تحميل حالة الطلبات.',
                            textAlign: TextAlign.center,
                          ),
                        );
                      }
                      final preferences =
                          state.dashboard?.preferences ??
                          const <TrainingPreference>[];
                      if (preferences.isEmpty) {
                        return const Center(
                          child: Text('لا توجد طلبات حالياً.'),
                        );
                      }
                      return ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(bottom: 120.h),
                        itemBuilder: (context, index) {
                          return _PreferenceCard(
                            applicationId: state.dashboard?.applicationId ?? '',
                            preference: preferences[index],
                          );
                        },
                        separatorBuilder: (_, _) => SizedBox(height: 12.h),
                        itemCount: preferences.length,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PreferenceCard extends StatelessWidget {
  const _PreferenceCard({
    required this.applicationId,
    required this.preference,
  });

  final String applicationId;
  final TrainingPreference preference;

  @override
  Widget build(BuildContext context) {
    final style = _PreferenceStatusStyle.fromStatus(preference);
    return OrderCard(
      title: preference.organizationName.isNotEmpty
          ? preference.organizationName
          : preference.programName,
      subtitle: preference.programName,
      initials: _initials(preference.organizationName),
      statusLabel: style.label,
      statusColor: style.color,
      statusBackgroundColor: style.backgroundColor,
      borderColor: style.borderColor,
      recommendationText: style.recommendation,
      messageText: style.message,
      reasonText: style.reason,
      buttonText: style.showDetailsButton ? 'عرض التفاصيل' : null,
      onButtonClick: () => _openDetails(context),
      onTap: style.showDetailsButton ? () => _openDetails(context) : null,
    );
  }

  void _openDetails(BuildContext context) {
    if (applicationId.isEmpty) {
      return;
    }
    Navigator.of(context).pushNamed(
      AppRoutes.trainingdetails,
      arguments: TrainingAcceptanceDetailsArgs(applicationId: applicationId),
    );
  }

  String _initials(String value) {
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

class _PreferenceStatusStyle {
  const _PreferenceStatusStyle({
    required this.label,
    required this.color,
    required this.backgroundColor,
    required this.borderColor,
    this.recommendation,
    this.message,
    this.reason,
    this.showDetailsButton = false,
  });

  final String label;
  final Color color;
  final Color backgroundColor;
  final Color borderColor;
  final String? recommendation;
  final String? message;
  final String? reason;
  final bool showDetailsButton;

  factory _PreferenceStatusStyle.fromStatus(TrainingPreference preference) {
    switch (preference.status) {
      case PreferenceStatus.pendingPayment:
        return _PreferenceStatusStyle(
          label: 'مقبول',
          color: AppColors.accent,
          backgroundColor: AppColors.accent.withValues(alpha: 0.08),
          borderColor: AppColors.accent,
          recommendation: preference.recommendationNotes.isNotEmpty
              ? 'توصية البدء بالبرنامج: ${preference.recommendationNotes}'
              : null,
          message: preference.recommendationNotes.isNotEmpty
              ? 'تهانينا! تمت الموافقة على طلبك.'
              : 'تهانينا! تمت الموافقة على طلبك.',
          showDetailsButton: true,
        );
      case PreferenceStatus.approved:
        return _PreferenceStatusStyle(
          label: 'مقبول',
          color: AppColors.accent,
          backgroundColor: AppColors.accent.withValues(alpha: 0.08),
          borderColor: AppColors.accent,
          recommendation: preference.recommendationNotes.isNotEmpty
              ? 'توصية البدء بالبرنامج: ${preference.recommendationNotes}'
              : null,
          message: 'تهانينا! تمت الموافقة على طلبك.',
          showDetailsButton: true,
        );
      case PreferenceStatus.rejected:
        return _PreferenceStatusStyle(
          label: 'مرفوض',
          color: AppColors.error,
          backgroundColor: AppColors.error.withValues(alpha: 0.08),
          borderColor: AppColors.error,
          reason: preference.rejectionReason.isNotEmpty
              ? 'سبب الاستبعاد: ${preference.rejectionReason}'
              : null,
        );
      case PreferenceStatus.pending:
        return _PreferenceStatusStyle(
          label: 'قيد المراجعة',
          color: AppColors.warning,
          backgroundColor: AppColors.warning.withValues(alpha: 0.12),
          borderColor: AppColors.offWhite,
        );
    }
  }
}
