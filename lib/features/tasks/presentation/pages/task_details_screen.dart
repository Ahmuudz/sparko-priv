import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'tasks_screen.dart';

class TaskDetails {
  const TaskDetails({
    required this.goal,
    required this.steps,
    required this.deliverable,
    required this.deadline,
    required this.statusText,
    required this.statusColor,
    required this.statusBgColor,
  });

  final String goal;
  final List<String> steps;
  final String deliverable;
  final String deadline;
  final String statusText;
  final Color statusColor;
  final Color statusBgColor;
}

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  final TaskItem task;

  static TaskDetails getDetailsFor(TaskItem task) {
    if (task.id == "2" || task.title.contains("تصميم واجهة Mock")) {
      return TaskDetails(
        goal: "إنشاء نموذج تصميمي بسيط لخدمة طلب رقمي داخلي يعكس فهمك لتجربة المستخدم في البيئة الداخلية.",
        steps: [
          "1. تحديد خدمة رقمية داخلية مناسبة للتصميم.",
          "2. رسم مخطط تدفق المستخدم (User Flow) يدوياً أو رقمياً.",
          "3. إنشاء wireframe للشاشات الرئيسية (3-5 شاشات).",
          "4. إضافة تعليقات توضيحية على التصميم.",
          "5. مشاركة التصميم مع المشرف للحصول على ملاحظات.",
        ],
        deliverable: "ملفات wireframe (PDF أو Figma) مع ملاحظات توضيحية لكل شاشة.",
        deadline: "02:00 م",
        statusText: task.isCompleted ? "مكتملة" : "قيد العمل",
        statusColor: task.isCompleted ? AppColors.successGreen : AppColors.warning,
        statusBgColor: task.isCompleted ? AppColors.successGreenBg : AppColors.warningYellowBg,
      );
    }
    
    // Default task details for other tasks so they always have realistic, pixel-perfect content
    return TaskDetails(
      goal: "إنجاز العمل المطلوب وتوثيقه بشكل تفصيلي للرجوع إليه عند الحاجة وضمان الجودة والامتثال.",
      steps: [
        "1. مراجعة المتمتطلبات الأساسية والمراجع الفنية.",
        "2. إعداد خطة العمل المبدئية وتحديد الأولويات.",
        "3. البدء في التنفيذ والتحقق من صحة النتائج تدريجياً.",
        "4. مراجعة وتدقيق العمل مع زملاء الفريق أو المشرف.",
        "5. تقديم التقرير النهائي أو المخرج المطلوب بصورته النهائية.",
      ],
      deliverable: "تقرير فني تفصيلي أو المخرج النهائي المطلوب بصيغة رقمية مناسبة.",
      deadline: task.time,
      statusText: task.isCompleted ? "مكتملة" : "قيد العمل",
      statusColor: task.isCompleted ? AppColors.successGreen : AppColors.warning,
      statusBgColor: task.isCompleted ? AppColors.successGreenBg : AppColors.warningYellowBg,
    );
  }

  @override
  Widget build(BuildContext context) {
    final details = getDetailsFor(task);

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              // App Bar (رجوع on right, title in center)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomAppBar(
                  
                  showBackButton: true,
                  rightArrow: false, // Naturally place on right under RTL!
                  showLogo: false,
                  title: "تفاصيل المهمة",
                  centerTitle: true,
                  onBack: () => Navigator.of(context).pop(),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Task Category Badge & Title Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         
                         

                          // Title
                          Expanded(
                            child: Text(
                              task.title,
                              style: AppTextStyles.semiBold20(context).copyWith(
                                color: AppColors.slateBlack,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                           SizedBox(width: 12.w),
                           // Badge (e.g. "تطبيقية") - RTL rendering
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              task.category,
                              style: AppTextStyles.semiBold12(context).copyWith(
                                color: AppColors.primary,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20.h),

                      // Section 1: هدف المهمة
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: AppColors.offWhite,
                            width: 1.w,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "هدف المهمة",
                              style: AppTextStyles.medium12(context).copyWith(
                                color: AppColors.gray4,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              details.goal,
                              style: AppTextStyles.semiBold14(context).copyWith(
                                color: AppColors.slateBlack,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.6,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            
                            // Deadline & Status Columns
                            Row(
                              children: [
                                // Deadline (الموعد النهائي)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "الموعد النهائي",
                                        style: AppTextStyles.medium12(context).copyWith(
                                          color: AppColors.gray4,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        details.deadline,
                                        style: AppTextStyles.semiBold14(context).copyWith(
                                          color: AppColors.slateBlack,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Status (الحالة)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "الحالة",
                                        style: AppTextStyles.medium12(context).copyWith(
                                          color: AppColors.gray4,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                      SizedBox(height: 6.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                                        decoration: BoxDecoration(
                                          color: details.statusBgColor,
                                          borderRadius: BorderRadius.circular(100.r),
                                        ),
                                        child: Text(
                                          details.statusText,
                                          style: AppTextStyles.semiBold12(context).copyWith(
                                            color: details.statusColor,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Section 2: خطوات التنفيذ
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: AppColors.offWhite,
                            width: 1.w,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "خطوات التنفيذ",
                              style: AppTextStyles.medium12(context).copyWith(
                                color: AppColors.gray4,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            ...details.steps.map((step) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Text(
                                step,
                                style: AppTextStyles.medium14(context).copyWith(
                                  color: AppColors.slateGrey,
                                  fontSize: 14.sp,
                                  height: 1.6,
                                ),
                              ),
                            )).toList(),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Section 3: المخرج المتوقع
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: AppColors.offWhite,
                            width: 1.w,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "المخرج المتوقع",
                              style: AppTextStyles.medium12(context).copyWith(
                                color: AppColors.gray4,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              details.deliverable,
                              style: AppTextStyles.semiBold14(context).copyWith(
                                color: AppColors.slateBlack,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Warning alert box (CustomNoteContainer)
                      if (!task.isCompleted) ...[
                        const CustomNoteContainer(
                          text: "تتبقى ساعتان فقط على موعد التسليم النهائي، يرجى الإسراع في إكمال المهمة.",
                          icon: Icons.lightbulb_outline_rounded,
                        ),
                        SizedBox(height: 24.h),
                      ],

                      // Bottom Button
                      CustomButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.taskSubmission,
                            arguments: task,
                          );
                        },
                        text: "رفع / تسليم المهمة",
                        backgroundColor: AppColors.primary,
                        borderRadius: 16.r,
                        height: 56.h,
                      ),
                      
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
