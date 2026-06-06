import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/generated/l10n.dart';

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.time,
    required this.category,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final String time;
  final String category;
  final bool isCompleted;
}

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  List<TaskItem> _getTasks(BuildContext context) {
    return [
      TaskItem(
        id: "1",
        title: S.of(context).task1Title,
        time: S.of(context).task1Time,
        category: S.of(context).task1Category,
        isCompleted: true,
      ),
      TaskItem(
        id: "2",
        title: S.of(context).task2Title,
        time: S.of(context).task2Time,
        category: S.of(context).task2Category,
        isCompleted: true,
      ),
      TaskItem(
        id: "3",
        title: S.of(context).task3Title,
        time: S.of(context).task3Time,
        category: S.of(context).task3Category,
        isCompleted: true,
      ),
      TaskItem(
        id: "4",
        title: S.of(context).task4Title,
        time: S.of(context).task4Time,
        category: S.of(context).task4Category,
        isCompleted: false,
      ),
      TaskItem(
        id: "5",
        title: S.of(context).task5Title,
        time: S.of(context).task5Time,
        category: S.of(context).task5Category,
        isCompleted: false,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _getTasks(context);
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 24.h),

            // Header Page Title (RTL aligned, right side)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                S.of(context).tasksTitle,
                style: AppTextStyles.semiBold24(context).copyWith(
                  color: const Color(0xFF0F172B),
                  fontWeight: FontWeight.bold,
                  fontSize: 24.sp,
                ),
              ),
            ),

            SizedBox(height: 20.h),

            // Scrollable List of Tasks
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.only(
                  left: 16.w,
                  right: 16.w,
                  bottom: 110.h, // Extra spacing to prevent floating nav bar overlay overlap
                ),
                physics: const BouncingScrollPhysics(),
                itemCount: tasks.length,
                separatorBuilder: (context, index) => SizedBox(height: 12.h),
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return TaskItemTile(task: task);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TaskItemTile extends StatelessWidget {
  const TaskItemTile({super.key, required this.task});

  final TaskItem task;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          AppRoutes.taskDetails,
          arguments: task,
        );
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.offWhite, width: 1.w),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Right side check icon: Green outline or Yellow outline
            _buildCheckIcon(),

            SizedBox(width: 12.w),

            // 2. Middle details: category badge + time, task title
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Top row inside details column: Category Badge + Time
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category Badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(
                            0.08,
                          ), // Light blue tint
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Text(
                          task.category,
                          style: AppTextStyles.semiBold10(context).copyWith(
                            color: AppColors.primary,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      SizedBox(width: 8.w),

                      // Time
                      Text(
                        task.time,
                        style: AppTextStyles.regular11(
                          context,
                        ).copyWith(color: AppColors.gray4, fontSize: 11.sp),
                      ),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  // Task Title
                  Text(
                    task.title,
                    style: AppTextStyles.semiBold16(context).copyWith(
                      color: const Color(0xFF0F172B),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 8.w),

            // 3. Left side action indicator: "مكتملة" chip or arrow chevron
            _buildLeftIndicator(context),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckIcon() {
    if (task.isCompleted) {
      // Completed solid/teal circular check
      return Container(
        width: 32.w,
        height: 32.h,
        decoration: const BoxDecoration(
          color: Color(0xFFECFDF5), // Light green background
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgIcon(
            asset:
                AppAssets.tickCircle, // Using tickCircle SVG icon as requested
            width: 24.w,
            height: 24.h,
            // Original green teal fill color
          ),
        ),
      );
    } else {
      // Pending circular check outline (Yellow warning color)
      return Container(
        width: 32.w,
        height: 32.h,
        decoration: const BoxDecoration(
          color: Color(0xFFFEFCE8), // Light yellow background
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgIcon(
            asset: AppAssets.tickCircle,
            width: 24.w,
            height: 24.h,
            color: AppColors.warning, // Colored yellow outline
          ),
        ),
      );
    }
  }

  Widget _buildLeftIndicator(BuildContext context) {
    if (task.isCompleted) {
      // Light green rounded chip "مكتملة"
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: const Color(0xFFECFDF5), // Light green bg
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: Text(
          S.of(context).taskCompletedText,
          style: AppTextStyles.semiBold10(context).copyWith(
            color: const Color(0xFF059669), // Dark green text
            fontSize: 10.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    } else {
      // SvgIcon pointing forward (left in RTL, right in LTR)
      return Transform.scale(
        scaleX: Directionality.of(context) == TextDirection.ltr ? -1 : 1,
        child: SvgIcon(
          asset: AppAssets.arrowLeft,
          width: 20.w,
          height: 20.h,
        ),
      );
    }
  }
}

