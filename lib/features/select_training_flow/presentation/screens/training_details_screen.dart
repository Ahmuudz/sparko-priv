import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';

class TrainingDetailsScreen extends StatelessWidget {
  const TrainingDetailsScreen({super.key});

  Widget _infoRow(BuildContext context, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.sp),
      child: Row(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140.sp,
            child: Text(
              title,
              textAlign: TextAlign.right,
              style: AppTextStyles.semiBold14(
                context,
              ).copyWith(color: AppColors.gray4, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(width: 12.sp),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.left,
              style: AppTextStyles.regular14(
                context,
              ).copyWith(color: AppColors.gray4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(
    BuildContext context,
    String header,
    List<MapEntry<String, String>> rows,
  ) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16.sp),
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.sp),
        border: Border.all(color: AppColors.gray3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              header,
              style: AppTextStyles.semiBold16(
                context,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          for (var entry in rows) _infoRow(context, entry.key, entry.value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.gray1,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
            child: Column(
              children: [
                const CustomAppBar(showLogo: false, title: 'تفاصيل التدريب'),
                SizedBox(height: 16.sp),

                // Top company card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.sp),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.sp),
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [AppColors.accent, const Color(0xFF17B89C)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(.12),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // STC badge — explicit left side (we control position ourselves)
                      Container(
                        width: 64.sp,
                        height: 64.sp,
                        decoration: BoxDecoration(
                          color: AppColors.white.withOpacity(.14),
                          borderRadius: BorderRadius.circular(12.sp),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'STC',
                          style: AppTextStyles.semiBold16(
                            context,
                          ).copyWith(color: AppColors.white),
                        ),
                      ),
                      SizedBox(width: 12.sp),
                      // Text column — takes remaining space, text aligned right
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                'شركة الاتصالات السعودية (stc)',
                                textAlign: TextAlign.right,
                                style: AppTextStyles.semiBold16(
                                  context,
                                ).copyWith(color: AppColors.white),
                              ),
                            ),
                            SizedBox(height: 6.sp),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                'إدارة هندسة البرمجيات',
                                textAlign: TextAlign.right,
                                style: AppTextStyles.regular13(context)
                                    .copyWith(
                                      color: AppColors.white.withOpacity(.9),
                                    ),
                              ),
                            ),
                            SizedBox(height: 8.sp),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.sp,
                                  vertical: 6.sp,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(.16),
                                  borderRadius: BorderRadius.circular(20.sp),
                                ),
                                child: Text(
                                  'مقبول',
                                  style: AppTextStyles.medium12(
                                    context,
                                  ).copyWith(color: AppColors.white),
                                ),
                              ),
                            ),
                          ],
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
                        _infoCard(context, 'المعلومات الأساسية', [
                          MapEntry('نوع البرنامج', 'تدريب تعاوني'),
                          MapEntry('الجهة الأساسية', 'جامعة الملك سعود'),
                          MapEntry(
                            'الجهة المستضيفة',
                            'شركة الاتصالات السعودية',
                          ),
                          MapEntry('اسم البرنامج', 'هندسة برمجيات'),
                        ]),
                        _infoCard(context, 'تفاصيل التوقيت', [
                          MapEntry('تاريخ بدء التدريب', '01/03/2026'),
                          MapEntry('تاريخ الانتهاء', '01/06/2026'),
                          MapEntry('المدة الإجمالية', '3 أشهر'),
                        ]),
                        _infoCard(context, 'الموقع والمشرف', [
                          MapEntry(
                            'الدولة / المدينة',
                            'المملكة العربية السعودية / الرياض',
                          ),
                          MapEntry(
                            'العنوان',
                            'برج المملكة، طريق الملك فهد، الرياض',
                          ),
                          MapEntry('المشرف المباشر', 'م. خالد الشمري'),
                        ]),
                        SizedBox(height: 80.sp),
                      ],
                    ),
                  ),
                ),

                // Bottom actions — primary "أكمل الدفع" on the right in RTL
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Expanded(
                      child: CustomButton(
                        onPressed: () {},
                        text: 'أكمل الدفع',
                        backgroundColor: AppColors.primary,
                        textColor: AppColors.white,
                        borderRadius: 12.sp,
                        height: 52.sp,
                      ),
                    ),
                    SizedBox(width: 12.sp),
                    Expanded(
                      child: CustomButton(
                        onPressed: () {},
                        text: 'إلغاء القبول',
                        backgroundColor: AppColors.white,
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
      ),
    );
  }
}
