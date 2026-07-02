import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_dropdown_field.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';
import 'package:sparko/features/tasks/presentation/widgets/success_overlay_popup.dart';
import '../cubit/create_ticket_cubit.dart';
import '../cubit/create_ticket_state.dart';

class CreateTicketScreen extends StatelessWidget {
  const CreateTicketScreen({super.key});

  bool _isRtl(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  void _openLiveChat(BuildContext context) {
    Navigator.pop(context, 'chat');
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = _isRtl(context);

    return BlocProvider<CreateTicketCubit>(
      create: (_) => sl<CreateTicketCubit>(),
      child: BlocConsumer<CreateTicketCubit, CreateTicketState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == CreateTicketStatus.success) {
            Future.delayed(const Duration(seconds: 2), () {
              if (context.mounted) {
                Navigator.of(context).pop(true);
              }
            });
          } else if (state.status == CreateTicketStatus.failure &&
              state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!, textAlign: TextAlign.right),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<CreateTicketCubit>();

          final List<String> ticketTypes = [
            S.of(context).supportTicketNeedHelpTitle,
            S.of(context).supportTicketEditDataTitle,
          ];

          return Directionality(
            textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
            child: Scaffold(
              backgroundColor: AppColors.gray1,
              body: SafeArea(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 12.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: CustomAppBar(
                            showBackButton: true,
                            rightArrow: false,
                            showLogo: false,
                            title: S.of(context).support,
                            centerTitle: true,
                            onBack: () => Navigator.of(context).pop(),
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: _CreateTicketTabs(
                            isRtl: isRtl,
                            onLiveChatTap: () => _openLiveChat(context),
                            onTicketsTap: () => Navigator.of(context).pop(),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 16.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24.r),
                                border: Border.all(color: AppColors.gray3),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomDropdownField(
                                    label: S.of(context).ticketType,
                                    hint: S.of(context).ticketTypeHint,
                                    value: state.ticketType.isNotEmpty
                                        ? state.ticketType
                                        : null,
                                    items: ticketTypes,
                                    onSelected: (val) =>
                                        cubit.selectTicketType(val ?? ''),
                                    errorText: state.typeError,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    S.of(context).descriptionLabel,
                                    style: AppTextStyles.semiBold14(context)
                                        .copyWith(
                                          color: AppColors.darkBlack,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  SizedBox(height: 12.h),
                                  TextFormField(
                                    maxLines: 4,
                                    minLines: 3,
                                    textAlign: TextAlign.right,
                                    onChanged: cubit.updateDescription,
                                    decoration: InputDecoration(
                                      hintText: S.of(context).descriptionHint,
                                      errorText: state.descriptionError,
                                      hintStyle: AppTextStyles.medium14(context)
                                          .copyWith(
                                            color: AppColors.darkBlack
                                                .withValues(alpha: 0.5),
                                          ),
                                      filled: true,
                                      fillColor: AppColors.white,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                        vertical: 12.h,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        borderSide: BorderSide(
                                          color: state.descriptionError != null
                                              ? AppColors.error
                                              : const Color(0xFFE2E8F0),
                                          width: 1.w,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        borderSide: const BorderSide(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        borderSide: const BorderSide(
                                          color: AppColors.error,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                        borderSide: const BorderSide(
                                          color: AppColors.error,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    S.of(context).attachmentsTitle,
                                    style: AppTextStyles.medium12(context)
                                        .copyWith(
                                          color: AppColors.darkBlack.withValues(
                                            alpha: 0.5,
                                          ),
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  SizedBox(height: 12.h),
                                  GestureDetector(
                                    onTap: cubit.pickAttachment,
                                    child: CustomPaint(
                                      painter: DashedBorderPainter(
                                        color: const Color(0xFFE2E8F0),
                                        borderRadius: 12.r,
                                        dashLength: 6.w,
                                        gap: 4.w,
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 24.h,
                                        ),
                                        alignment: Alignment.center,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              padding: EdgeInsets.all(12.w),
                                              decoration: BoxDecoration(
                                                color: const Color(
                                                  0xFFDBD300,
                                                ).withValues(alpha: 0.08),
                                                shape: BoxShape.circle,
                                              ),
                                              child: SvgIcon(
                                                asset: AppAssets.export,
                                                width: 24.w,
                                                height: 24.h,
                                                color: const Color(0xFFDBD300),
                                              ),
                                            ),
                                            SizedBox(height: 12.h),
                                            Text(
                                              S
                                                  .of(context)
                                                  .attachDocumentOrImage,
                                              style:
                                                  AppTextStyles.semiBold14(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.slateBlack,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                            SizedBox(height: 4.h),
                                            Text(
                                              S.of(context).clickToBrowseOrDrag,
                                              style:
                                                  AppTextStyles.regular12(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.darkBlack
                                                        .withValues(alpha: 0.5),
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  if (state.attachmentName != null)
                                    Container(
                                      height: 52.h,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 16.w,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
                                        border: Border.all(
                                          color: const Color(0xFFE2E8F0),
                                          width: 1.w,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.check_circle_rounded,
                                            color: AppColors.accent,
                                            size: 20,
                                          ),
                                          SizedBox(width: 8.w),
                                          Expanded(
                                            child: Text(
                                              state.attachmentName!,
                                              style:
                                                  AppTextStyles.medium14(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.slateBlack,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: cubit.removeAttachment,
                                            icon: const Icon(
                                              Icons.delete_outline_rounded,
                                              color: AppColors.error,
                                              size: 20,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  else
                                    Container(
                                      height: 52.h,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
                                        border: Border.all(
                                          color: const Color(0xFFE2E8F0),
                                          width: 1.w,
                                        ),
                                      ),
                                      child: Text(
                                        S.of(context).noAttachments,
                                        style: AppTextStyles.medium14(context)
                                            .copyWith(
                                              color: AppColors.darkBlack
                                                  .withValues(alpha: 0.24),
                                            ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: state.status == CreateTicketStatus.loading
                              ? Container(
                                  width: double.infinity,
                                  height: 48.h,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(14.r),
                                  ),
                                  child: SizedBox(
                                    width: 24.w,
                                    height: 24.h,
                                    child: const CircularProgressIndicator(
                                      color: AppColors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                )
                              : CustomButton(
                                  onPressed: cubit.submitTicket,
                                  text: S.of(context).send,
                                  backgroundColor: AppColors.primary,
                                  borderRadius: 14.r,
                                  height: 48.h,
                                ),
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                    SuccessOverlayPopup(
                      show: state.status == CreateTicketStatus.success,
                      title: S.of(context).ticketSentSuccessTitle,
                      subtitle: S.of(context).ticketSentSuccessSubtitle,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CreateTicketTabs extends StatelessWidget {
  const _CreateTicketTabs({
    required this.isRtl,
    required this.onLiveChatTap,
    required this.onTicketsTap,
  });

  final bool isRtl;
  final VoidCallback onLiveChatTap;
  final VoidCallback onTicketsTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74.h,
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.gray3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        children: [
          Expanded(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onLiveChatTap,
                borderRadius: BorderRadius.circular(14.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  child: Row(
                    textDirection: isRtl
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SvgIcon(
                        asset: AppAssets.support,
                        color: AppColors.gray4,
                        width: 24.w,
                        height: 24.w,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              S.of(context).liveChat,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.semiBold14(
                                context,
                              ).copyWith(color: AppColors.gray4),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              S.of(context).liveChatHours,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.medium11(context).copyWith(
                                color: AppColors.darkBlack.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: GestureDetector(
              onTap: onTicketsTap,
              child: Container(
                height: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.gray1,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.gray3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Text(
                  S.of(context).supportTicketsTab,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.semiBold16(
                    context,
                  ).copyWith(color: AppColors.slateBlack),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashLength;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.gap = 4.0,
    this.dashLength = 6.0,
    this.borderRadius = 12.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
      );

    final dashedPath = Path();
    for (final pathMetric in path.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < pathMetric.length) {
        final length = draw ? dashLength : gap;
        if (draw) {
          dashedPath.addPath(
            pathMetric.extractPath(distance, distance + length),
            Offset.zero,
          );
        }
        distance += length;
        draw = !draw;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
