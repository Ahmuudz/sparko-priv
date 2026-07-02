import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/auth/presentation/widgets/double_circle_progress_indicator.dart';

class PaymentSuccesfullScreen extends StatefulWidget {
  const PaymentSuccesfullScreen({super.key});

  @override
  State<PaymentSuccesfullScreen> createState() =>
      _PaymentSuccesfullScreenState();
}

class _PaymentSuccesfullScreenState extends State<PaymentSuccesfullScreen> {
  bool _isIssuing = false;
  String? _pickedFileName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Stack(
        children: [
          // Overlay shadow backdrop
          Positioned.fill(
            child: Container(color: AppColors.darkBlack.withValues(alpha: 0.25)),
          ),
          // Centered Popup Card
          Center(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 20.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(32.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: _isIssuing
                  ? _buildIssuingState(context)
                  : _buildSuccessState(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          AppAssets.success,
          width: 200.w,
          height: 159.h,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 24.h),
        Text(
          'تم التأكيد بنجاح',
          style: AppTextStyles.semiBold20(
            context,
          ).copyWith(color: AppColors.darkBlack, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4.h),
        Text(
          'أنت الآن تبدأ رحلتك في التدريب الميداني.\nمن هنا تبدأ الخطوة التي تُبنى عليها خبرتك المهنية.',
          textAlign: TextAlign.center,
          style: AppTextStyles.regular12(
            context,
          ).copyWith(color: AppColors.darkBlack.withValues(alpha: 0.5), height: 1.5),
        ),
        SizedBox(height: 24.h),
        Container(
          padding: EdgeInsets.only(bottom: 8.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.gray3, width: 1.w),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'رقم المرجع',
                    style: AppTextStyles.regular16(
                      context,
                    ).copyWith(color: AppColors.darkBlack.withValues(alpha: 0.5)),
                  ),
                  Text(
                    '#INV-2024-001',
                    style: AppTextStyles.medium14(
                      context,
                    ).copyWith(color: AppColors.darkBlack),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'التاريخ',
                    style: AppTextStyles.regular16(
                      context,
                    ).copyWith(color: AppColors.darkBlack.withValues(alpha: 0.5)),
                  ),
                  Text(
                    'Feb 08, 2026',
                    style: AppTextStyles.medium14(
                      context,
                    ).copyWith(color: AppColors.darkBlack),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Container(
          padding: EdgeInsets.all(8.h),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'هل ترغب في إضافة صورتك الشخصية إلى بطاقة التدريب؟',
                textAlign: TextAlign.right,
                style: AppTextStyles.medium14(
                  context,
                ).copyWith(color: AppColors.secondary),
              ),
              SizedBox(height: 10.h),
              GestureDetector(
                onTap: () async {
                  try {
                    final FilePickerResult? result = await FilePicker.pickFiles(
                      type: FileType.image,
                      allowMultiple: false,
                    );
                    if (!context.mounted) return;
                    if (result != null && result.files.isNotEmpty) {
                      setState(() {
                        _pickedFileName = result.files.first.name;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'تم اختيار الصورة: ${_pickedFileName!}',
                            textAlign: TextAlign.right,
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'فشل اختيار الصورة: $e',
                          textAlign: TextAlign.right,
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(
                      color: const Color(0xFFF1F5F9),
                      width: 1.w,
                    ),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Opacity(
                        opacity: 0.4,
                        child: SvgIcon(
                          asset: AppAssets.gallery,
                          width: 16.w,
                          height: 16.h,
                          color: AppColors.darkBlack,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        _pickedFileName ?? 'رفع',
                        style: AppTextStyles.medium12(
                          context,
                        ).copyWith(color: AppColors.darkBlack.withValues(alpha: 0.5)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 44.h),
        CustomButton(
          onPressed: () {
            setState(() {
              _isIssuing = true;
            });
            final navigator = Navigator.of(context);
            Future.delayed(const Duration(seconds: 2), () {
              if (mounted) {
                navigator.pushReplacementNamed(
                  AppRoutes.virtualCard,
                );
              }
            });
          },
          text: 'اصدر البطاقة الآن',
          backgroundColor: AppColors.primary,
          borderRadius: 12.r,
          height: 48.h,
          textStyle: AppTextStyles.semiBold16(
            context,
          ).copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildIssuingState(BuildContext context) {
    return SizedBox(
      height: 211.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const DoubleCircleProgressIndicator(),
          SizedBox(height: 24.h),
          Text(
            'جاري اصدار بطاقتك',
            textAlign: TextAlign.center,
            style: AppTextStyles.semiBold20(
              context,
            ).copyWith(color: AppColors.darkBlack, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 44.h),
          CustomButton(
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.dashboard,
                (route) => false,
              );
            },
            text: 'الذهاب للرئيسية',
            backgroundColor: AppColors.primary,
            borderRadius: 12.r,
            height: 48.h,
            textStyle: AppTextStyles.semiBold16(
              context,
            ).copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
