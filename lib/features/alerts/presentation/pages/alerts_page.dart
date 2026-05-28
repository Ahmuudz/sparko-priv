import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/features/alerts/presentation/widgets/alert_item_tile.dart';
import 'package:sparko/features/alerts/presentation/widgets/alerts_filter_bar.dart';

class AlertItemData {
  AlertItemData({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.isSuccessStyle,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final bool isSuccessStyle;
  bool isRead;
}

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  bool _showUnreadOnly = false;

  late final List<AlertItemData> _alerts = [
    AlertItemData(
      id: "1",
      title: "تم قبول طلب التدريب",
      body: "مبروك! وافقت STC على طلب انضمامك.",
      time: "قبل 12 د",
      icon: Icons.check_circle_outline_rounded,
      isSuccessStyle: true,
      isRead: false,
    ),
    AlertItemData(
      id: "2",
      title: "تذكير بالمهمة اليومية",
      body: "لديك مهمة \"تحليل البيانات\" تنتهي قريباً.",
      time: "منذ 30 دقيقة",
      icon: Icons.assignment_outlined,
      isSuccessStyle: false,
      isRead: true,
    ),
    AlertItemData(
      id: "3",
      title: "تحديث حالة الدفع",
      body: "تم تأكيد عملية الدفع بنجاح. بطاقتك جاهزة.",
      time: "أمس",
      icon: Icons.credit_card_rounded,
      isSuccessStyle: false,
      isRead: true,
    ),
    AlertItemData(
      id: "4",
      title: "تقييم اليوم الأول",
      body: "اطلع على تقييم انجازك",
      time: "منذ ساعة",
      icon: Icons.star_outline_rounded,
      isSuccessStyle: false,
      isRead: false,
    ),
    AlertItemData(
      id: "5",
      title: "تذكير: تحميل التقرير",
      body: "تم اصدار التقرير النهائي ",
      time: "منذ يومين",
      icon: Icons.description_outlined,
      isSuccessStyle: false,
      isRead: true,
    ),
  ];

  int get _totalCount => _alerts.length;
  int get _unreadCount => _alerts.where((item) => !item.isRead).length;

  List<AlertItemData> get _filteredAlerts {
    if (_showUnreadOnly) {
      return _alerts.where((item) => !item.isRead).toList();
    }
    return _alerts;
  }

  void _markAllAsRead() {
    setState(() {
      for (var item in _alerts) {
        item.isRead = true;
      }
    });
    AppSnackBar.show(
      context,
      "تم تعيين جميع التنبيهات كمقروءة",
      type: AppSnackBarType.success,
    );
  }

  void _toggleReadStatus(AlertItemData alert) {
    setState(() {
      alert.isRead = !alert.isRead;
    });
    AppSnackBar.show(
      context,
      alert.isRead ? "تم وضع علامة مقروء على التنبيه" : "تم وضع علامة غير مقروء على التنبيه",
      type: AppSnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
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
  
              // Filters Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: AlertsFilterBar(
                  totalCount: _totalCount,
                  unreadCount: _unreadCount,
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
                child: _filteredAlerts.isEmpty
                    ? Center(
                        child: Text(
                          "لا توجد تنبيهات جديدة",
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
                        itemCount: _filteredAlerts.length,
                        separatorBuilder: (context, index) => SizedBox(height: 12.h),
                        itemBuilder: (context, index) {
                          final alert = _filteredAlerts[index];
                          return AlertItemTile(
                            title: alert.title,
                            body: alert.body,
                            time: alert.time,
                            icon: alert.icon,
                            isRead: alert.isRead,
                            isSuccessStyle: alert.isSuccessStyle,
                            onTap: () => _toggleReadStatus(alert),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
