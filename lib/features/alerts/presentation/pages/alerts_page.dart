import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/alerts/presentation/widgets/alert_item_tile.dart';
import 'package:sparko/features/alerts/presentation/widgets/alerts_filter_bar.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_cubit.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_state.dart';
import 'package:sparko/features/alerts/domain/entities/notification_entity.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  bool _showUnreadOnly = false;

  void _markAllAsRead() {
    context.read<AlertsCubit>().markAllAsRead();
    AppSnackBar.show(
      context,
      "تم تعيين جميع التنبيهات كمقروءة",
      type: AppSnackBarType.success,
    );
  }

  void _markAsRead(NotificationEntity alert) {
    if (!alert.isRead) {
      context.read<AlertsCubit>().markAsRead(alert.id);
      AppSnackBar.show(
        context,
        "تم وضع علامة مقروء على التنبيه",
        type: AppSnackBarType.success,
      );
    }
  }

  List<NotificationEntity> _getFilteredAlerts(List<NotificationEntity> list) {
    if (_showUnreadOnly) {
      return list.where((item) => !item.isRead).toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            // Custom App Bar (centered title, back button on the right)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomAppBar(
                showBackButton: true,
                rightArrow: false, // In RTL, rightArrow = false places back button on the right
                showLogo: false,
                title: "التنبيهات",
                centerTitle: true,
                onBack: () => Navigator.of(context).pop(),
              ),
            ),

            SizedBox(height: 24.h),

            // Bloc Builder for notifications count and data
            Expanded(
              child: BlocBuilder<AlertsCubit, AlertsState>(
                builder: (context, state) {
                  if (state.status == AlertsStatus.loading ||
                      state.status == AlertsStatus.initial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    );
                  } else if (state.status == AlertsStatus.error) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              state.errorMessage ?? 'حدث خطأ أثناء تحميل التنبيهات.',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.medium14(context).copyWith(
                                color: AppColors.gray4,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            CustomButton(
                              onPressed: () => context.read<AlertsCubit>().loadNotifications(),
                              text: 'إعادة المحاولة',
                              height: 40.h,
                              borderRadius: 10.r,
                              backgroundColor: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final notifications = state.notifications;
                  final totalCount = notifications.length;
                  final unreadCount = state.unreadCount;
                  final filtered = _getFilteredAlerts(notifications);

                  return Column(
                    children: [
                      // Filters Bar
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: AlertsFilterBar(
                          totalCount: totalCount,
                          unreadCount: unreadCount,
                          showUnreadOnly: _showUnreadOnly,
                          onFilterChanged: (unreadOnly) {
                            setState(() {
                              _showUnreadOnly = unreadOnly;
                            });
                          },
                          onMarkAllRead: _markAllAsRead,
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Scrollable List of Alerts
                      Expanded(
                        child: filtered.isEmpty
                            ? Center(
                                child: Text(
                                  _showUnreadOnly
                                      ? "لا توجد تنبيهات غير مقروءة"
                                      : "لا توجد تنبيهات جديدة",
                                  style: AppTextStyles.regular16(context).copyWith(
                                    color: AppColors.gray4,
                                  ),
                                ),
                              )
                            : ListView.separated(
                                padding: EdgeInsets.only(
                                  left: 16.w,
                                  right: 16.w,
                                  bottom: 32.h,
                                ),
                                physics: const BouncingScrollPhysics(),
                                itemCount: filtered.length,
                                separatorBuilder: (context, index) => SizedBox(height: 12.h),
                                itemBuilder: (context, index) {
                                  final alert = filtered[index];
                                  return AlertItemTile(
                                    title: alert.title,
                                    body: alert.body,
                                    time: alert.relativeTime,
                                    icon: alert.icon,
                                    isRead: alert.isRead,
                                    isSuccessStyle: alert.isSuccessStyle,
                                    onTap: () => _markAsRead(alert),
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
