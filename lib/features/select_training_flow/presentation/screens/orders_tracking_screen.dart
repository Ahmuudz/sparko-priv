import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/dashboard/presentation/widgets/custom_floating_nav_bar.dart';
import '../widgets/order_card.dart';

class OrdersTrackingScreen extends StatelessWidget {
  const OrdersTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 8.h),
                  Center(
                    child: Text(
                      'متابعة الطلبات',
                      style: AppTextStyles.semiBold20(context),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      'حالة طلباتك',
                      style: AppTextStyles.semiBold14(context),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.zero,
                      children: [
                        // Outer Container 1 (STC - Accepted)
                        Container(
                          padding: EdgeInsets.all(16.sp),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: AppColors.gray3),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Recommendation Banner
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 8.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.accent.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                alignment: Alignment.centerRight,
                                child: Text(
                                  'توصية البدء بالبرنامج: احضر إثبات هوية في يوم المباشرة',
                                  textAlign: TextAlign.right,
                                  style: AppTextStyles.medium14(
                                    context,
                                  ).copyWith(color: AppColors.accent),
                                ),
                              ),
                              SizedBox(height: 12.h),

                              // Row: Card & Checkmark Circle
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Green Checkmark Circle (Right in RTL, so first child)
                                  Container(
                                    width: 56.w,
                                    height: 56.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.accent,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 1.5,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.check_rounded,
                                      color: AppColors.white,
                                      size: 28.sp,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),

                                  // STC Card (Left in RTL, so second child)
                                  Expanded(
                                    child: OrderCard(
                                      title: 'شركة الاتصالات السعودية (stc)',
                                      subtitle: 'اسم البرنامج',
                                      initials: 'STC',
                                      statusLabel: 'مقبول',
                                      statusColor: AppColors.accent,
                                      borderColor: AppColors.accent,
                                      messageText:
                                          'تهانينا! تمت الموافقة على طلبك.',
                                      messageColor: AppColors.accent,
                                      buttonText: 'عرض التفاصيل',
                                      onButtonClick: () {
                                        Navigator.of(
                                          context,
                                        ).pushNamed(AppRoutes.trainingdetails);
                                      },
                                      onTap: () {
                                        Navigator.of(
                                          context,
                                        ).pushNamed(AppRoutes.trainingdetails);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Divider
                        Container(
                          height: 2.h,
                          color: AppColors.gray3,
                          margin: EdgeInsets.symmetric(vertical: 24.h),
                        ),

                        // Outer Container 2 (Aramco & Ministry)
                        Container(
                          padding: EdgeInsets.all(16.sp),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(color: AppColors.gray3),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Aramco (Under Review)
                              OrderCard(
                                title: 'أرامكو السعودية',
                                subtitle: 'اسم البرنامج',
                                initials: 'AR',
                                statusLabel: 'قيد المراجعة',
                                statusColor: AppColors.warning,
                                borderColor: AppColors.offWhite,
                                onTap: () {
                                  Navigator.of(
                                    context,
                                  ).pushNamed(AppRoutes.trainingdetails);
                                },
                              ),
                              SizedBox(height: 12.h),

                              // Ministry (Rejected)
                              OrderCard(
                                title: 'وزارة الاتصالات وتقنية المعلومات',
                                subtitle: 'اسم البرنامج',
                                initials: 'MC',
                                statusLabel: 'مرفوض',
                                statusColor: AppColors.error,
                                borderColor: AppColors.offWhite,
                                bottomBannerText:
                                    'سبب الاستبعاد: اكتمال المقاعد',
                                onTap: () {
                                  Navigator.of(
                                    context,
                                  ).pushNamed(AppRoutes.trainingdetails);
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 100.h,
                        ), // Extra space for the floating bottom navigation bar
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
