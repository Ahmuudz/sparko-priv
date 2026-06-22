import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../cubit/payment_details_cubit.dart';
import '../cubit/payment_details_state.dart';
import '../widgets/payment_coupon_field.dart';
import '../widgets/payment_summary_card.dart';

const String _paymentCallbackUrl = 'https://api.sparko.com/payment/callback';

class PaymentDetailsScreen extends StatefulWidget {
  const PaymentDetailsScreen({super.key, required this.args});

  final PaymentDetailsArgs args;

  @override
  State<PaymentDetailsScreen> createState() => _PaymentDetailsScreenState();
}

class _PaymentDetailsScreenState extends State<PaymentDetailsScreen> {
  late final TextEditingController _couponController;

  @override
  void initState() {
    super.initState();
    _couponController = TextEditingController();
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  Future<void> _openCheckout(
    BuildContext context,
    PaymentDetailsCubit cubit,
    String checkoutUrl,
  ) async {
    final tapId = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => _PaymentCheckoutScreen(checkoutUrl: checkoutUrl),
      ),
    );
    if (!context.mounted) {
      return;
    }
    if (tapId == null || tapId.isEmpty) {
      cubit.cancelCheckout();
      return;
    }
    await cubit.verifyPayment(tapId);
  }

  Future<void> _showSuccessAndGoDashboard(
    BuildContext context,
    PaymentDetailsState state,
  ) async {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  AppAssets.success,
                  width: 160.w,
                  height: 128.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 16.h),
                Text(
                  'تم الدفع بنجاح',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.semiBold20(context).copyWith(
                    color: AppColors.darkBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if ((state.invoiceNumber ?? '').isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Text(
                    state.invoiceNumber!,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.medium14(
                      context,
                    ).copyWith(color: AppColors.gray4),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!context.mounted) {
      return;
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.dashboard, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PaymentDetailsCubit>(
      create: (_) => PaymentDetailsCubit(
        args: widget.args,
        calculatePriceUseCase: sl<CalculatePaymentPriceUseCase>(),
        initializePaymentUseCase: sl<InitializePaymentUseCase>(),
        verifyPaymentUseCase: sl<VerifyPaymentUseCase>(),
      )..loadPrice(),
      child: BlocConsumer<PaymentDetailsCubit, PaymentDetailsState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.message != current.message,
        listener: (context, state) async {
          final cubit = context.read<PaymentDetailsCubit>();
          if (state.status == PaymentDetailsStatus.checkoutReady &&
              (state.checkoutUrl ?? '').isNotEmpty) {
            await _openCheckout(context, cubit, state.checkoutUrl!);
            return;
          }
          if (state.status == PaymentDetailsStatus.paid) {
            await _showSuccessAndGoDashboard(context, state);
            return;
          }
          if ((state.message ?? '').isNotEmpty &&
              state.status != PaymentDetailsStatus.checkoutReady) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!, textAlign: TextAlign.right),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.gray1,
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg.sp,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 8.sp),
                          const CustomAppBar(
                            showBackButton: true,
                            rightArrow: false,
                            showLogo: false,
                            title: 'بيانات الدفع',
                          ),
                          SizedBox(height: 24.sp),
                          _CongratulationsBox(),
                          SizedBox(height: 24.sp),
                          _CouponSection(
                            controller: _couponController,
                            state: state,
                          ),
                          SizedBox(height: 24.sp),
                          _PaymentSummarySection(
                            state: state,
                            programType: widget.args.programType,
                            duration: widget.args.duration,
                          ),
                          SizedBox(height: 4.sp),
                          _DisclaimerRow(
                            text: 'السعر شامل ضريبة القيمة المضافة VAT',
                          ),
                          SizedBox(height: 24.sp),
                          _PaymentMethodsCard(),
                          SizedBox(height: 4.sp),
                          _DisclaimerRow(
                            text:
                                'سيتم تحويلك إلى صفحة دفع آمنة لإتمام العملية 🔐',
                          ),
                          if (state.hasPaymentFailure &&
                              (state.message ?? '').isNotEmpty) ...[
                            SizedBox(height: 16.sp),
                            _PaymentErrorCard(message: state.message!),
                          ],
                          SizedBox(height: 24.sp),
                        ],
                      ),
                    ),
                  ),
                  _BottomPaymentButton(state: state),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CongratulationsBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        children: [
          Text(
            'تهانينا لك تم قبولك\nهذه بداية مسارك المهني الحقيقي.',
            textAlign: TextAlign.center,
            style: AppTextStyles.semiBold16(
              context,
            ).copyWith(color: AppColors.secondary, height: 1.5),
          ),
          SizedBox(height: 8.sp),
          Text(
            'يرجى التأكد من جاهزيتك للبدء قبل إتمام الدفع،\nحيث أن الرسوم غير قابلة للاسترداد بعد التأكيد.',
            textAlign: TextAlign.center,
            style: AppTextStyles.regular12(context).copyWith(
              color: AppColors.darkBlack.withValues(alpha: 0.6),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CouponSection extends StatelessWidget {
  const _CouponSection({required this.controller, required this.state});

  final TextEditingController controller;
  final PaymentDetailsState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PaymentDetailsCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgIcon(
          asset: AppAssets.creditCard,
          width: 24.w,
          height: 24.h,
          color: AppColors.neutralBlack,
        ),
        SizedBox(height: 12.sp),
        Text(
          'هل لديك كود؟',
          style: AppTextStyles.semiBold16(
            context,
          ).copyWith(color: AppColors.darkBlack, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12.sp),
        PaymentCouponField(
          controller: controller,
          onChanged: cubit.changeCouponCode,
          onApply: state.isBusy ? () {} : cubit.applyCoupon,
        ),
        if (state.isCouponApplied) ...[
          SizedBox(height: 8.sp),
          Text(
            '✓ تم تطبيق الخصم — وفّرت ${_formatAmount(state.discountAmount, state.currency)}',
            style: AppTextStyles.semiBold11(
              context,
            ).copyWith(color: AppColors.accent),
          ),
        ],
      ],
    );
  }
}

class _PaymentSummarySection extends StatelessWidget {
  const _PaymentSummarySection({
    required this.state,
    required this.programType,
    required this.duration,
  });

  final PaymentDetailsState state;
  final String programType;
  final String duration;

  @override
  Widget build(BuildContext context) {
    if (state.isLoadingPrice && !state.hasPrice) {
      return SizedBox(
        height: 152.h,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (!state.hasPrice) {
      return Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.offWhite, width: 1.w),
        ),
        child: Column(
          children: [
            Text(
              state.message ?? 'تعذر تحميل تفاصيل السعر.',
              textAlign: TextAlign.center,
              style: AppTextStyles.medium14(
                context,
              ).copyWith(color: AppColors.gray4),
            ),
            SizedBox(height: 12.h),
            CustomButton(
              onPressed: context.read<PaymentDetailsCubit>().loadPrice,
              text: 'إعادة المحاولة',
              height: 40.h,
              borderRadius: 10.r,
              backgroundColor: AppColors.primary,
            ),
          ],
        ),
      );
    }

    return PaymentSummaryCard(
      originalAmount: state.originalAmount,
      discountAmount: state.discountAmount,
      finalAmount: state.finalAmount,
      isCouponApplied: state.isCouponApplied,
      currency: state.currency,
      description: '$programType ($duration)',
    );
  }
}

class _PaymentMethodsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.offWhite, width: 1.w),
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          'طرق الدفع المتاحة:\nApple Pay - Visa - مدى',
          textAlign: TextAlign.start,
          style: AppTextStyles.medium14(
            context,
          ).copyWith(color: AppColors.darkBlack, height: 1.6),
        ),
      ),
    );
  }
}

class _DisclaimerRow extends StatelessWidget {
  const _DisclaimerRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SvgIcon(
          asset: AppAssets.lightBulb,
          color: AppColors.warning,
          width: 16.w,
          height: 16.h,
        ),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.medium12(
              context,
            ).copyWith(color: AppColors.darkBlack.withValues(alpha: 0.5)),
          ),
        ),
      ],
    );
  }
}

class _BottomPaymentButton extends StatelessWidget {
  const _BottomPaymentButton({required this.state});

  final PaymentDetailsState state;

  @override
  Widget build(BuildContext context) {
    final isEnabled = state.hasPrice && !state.isBusy;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: CustomButton(
        height: 48.h,
        borderRadius: 12.r,
        backgroundColor: isEnabled ? AppColors.primary : AppColors.gray3,
        onPressed: isEnabled
            ? context.read<PaymentDetailsCubit>().startPayment
            : () {},
        text: _buttonText,
        textStyle: AppTextStyles.semiBold16(
          context,
        ).copyWith(color: AppColors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  String get _buttonText {
    if (state.isInitializing) {
      return 'جاري تجهيز الدفع...';
    }
    if (state.isVerifying) {
      return 'جاري التحقق من الدفع...';
    }
    return 'أكمل الدفع';
  }
}

class _PaymentErrorCard extends StatelessWidget {
  const _PaymentErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.error.withValues(alpha: 0.18),
          width: 1.w,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, color: AppColors.error, size: 18.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              message,
              textAlign: TextAlign.right,
              style: AppTextStyles.medium13(
                context,
              ).copyWith(color: AppColors.error, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentCheckoutScreen extends StatefulWidget {
  const _PaymentCheckoutScreen({required this.checkoutUrl});

  final String checkoutUrl;

  @override
  State<_PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<_PaymentCheckoutScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.gray1)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final tapId = _tapIdFromUrl(request.url);
            if (tapId != null && tapId.isNotEmpty) {
              Navigator.of(context).pop(tapId);
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(
              showBackButton: true,
              rightArrow: false,
              showLogo: false,
              title: 'إتمام الدفع',
            ),
            Expanded(child: WebViewWidget(controller: _controller)),
          ],
        ),
      ),
    );
  }

  String? _tapIdFromUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !url.startsWith(_paymentCallbackUrl)) {
      return null;
    }
    return uri.queryParameters['tap_id'];
  }
}

String _formatAmount(double amount, String currency) {
  final formatted = amount % 1 == 0
      ? amount.toStringAsFixed(0)
      : amount.toStringAsFixed(2);
  final suffix = currency.trim().isEmpty ? '﷼' : currency.trim();
  return '$formatted $suffix';
}
