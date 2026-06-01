import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/features/home/presentation/widgets/home_header.dart';
import 'package:sparko/features/home/presentation/widgets/quick_actions_section.dart';
import 'package:sparko/features/home/presentation/widgets/student_id_card.dart';
import 'package:sparko/features/home/presentation/widgets/today_tasks_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    this.hasActiveTraining = true,
  });

  final bool hasActiveTraining;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Top Greeting Header
              HomeHeader(
                name: "ماجد بقشان",
                notificationCount: 1,
                onNotificationPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.alerts);
                },
              ),
              
              SizedBox(height: 24.h),

              // 2. Today's Tasks Blue Card
              TodayTasksCard(
                date: "الأحد، 19 مارس 2026",
                hasActiveTraining: hasActiveTraining,
                completionPercentage: 85,
                totalTasks: 5,
                inProgressTasks: 2,
                completedTasks: 3,
                onStartPressed: () {
                  AppSnackBar.show(
                    context,
                    "جاري تشغيل وإعداد مهام اليوم الخاصة بك...",
                    type: AppSnackBarType.success,
                  );
                },
              ),

              SizedBox(height: 24.h),

              // 3. Green Student ID Card
              StudentIdCard(
                hasActiveTraining: hasActiveTraining,
                studentName: "ماجد بقشان",
                studentId: "SPK-U-2026-01",
                university: "جامعة الملك سعود",
                specialty: "شركة الاتصالات السعودية . هندسة برمجيات",
                statusText: "نشط",
                onCardPressed: () {
                  AppSnackBar.show(
                    context,
                    "عرض البطاقة التعريفية والرمز الرقمي الخاص بك",
                    type: AppSnackBarType.success,
                  );
                },
              ),

              SizedBox(height: 24.h),

              // 4. Quick Actions Container Block
              QuickActionsSection(
                onTrainingPressed: () {
                  AppSnackBar.show(
                    context,
                    "جاري فتح قسم فرص التدريب الميداني المتاحة...",
                    type: AppSnackBarType.success,
                  );
                },
                onCommunityPressed: () {
                  AppSnackBar.show(
                    context,
                    "جاري الانتقال إلى ساحات النقاش والمجتمع...",
                    type: AppSnackBarType.success,
                  );
                },
                onExcusesPressed: () {
                  AppSnackBar.show(
                    context,
                    "جاري فتح صفحة تقديم ومراجعة طلبات الاعتذار...",
                    type: AppSnackBarType.success,
                  );
                },
              ),
              
              // Extra space to prevent bottom navigation bar overlay overlap
              SizedBox(height: 110.h),
            ],
          ),
        ),
      ),
    );
  }
}
