import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/profile/presentation/cubit/ticket_details_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/ticket_details_state.dart';
import 'package:sparko/generated/l10n.dart';

class TicketDetailsArgs {
  final String ticketId;
  final String title;
  final String date;
  final String status;
  final String description;
  final List<Map<String, String>> attachments;
  final String response;

  const TicketDetailsArgs({
    required this.ticketId,
    required this.title,
    required this.date,
    required this.status,
    required this.description,
    required this.attachments,
    required this.response,
  });
}

class TicketDetailsScreen extends StatelessWidget {
  const TicketDetailsScreen({super.key, required this.args});

  final TicketDetailsArgs args;

  bool _isRtl(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  void _openLiveChat(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(
      '/support-chat', // AppRoutes.supportChat
    );
  }

  void _onDownloadAttachment(BuildContext context, String fileName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          S.of(context).downloading(fileName),
          textAlign: TextAlign.right,
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = _isRtl(context);

    return BlocProvider<TicketDetailsCubit>(
      create: (_) =>
          sl<TicketDetailsCubit>(param1: args.ticketId)..loadTicket(),
      child: BlocBuilder<TicketDetailsCubit, TicketDetailsState>(
        builder: (context, state) {
          final ticket = state.ticket;
          final title = ticket?.displayType(S.of(context)) ?? args.title;
          final date = ticket?.displayDate ?? args.date;
          final description = ticket?.description ?? args.description;
          final attachments =
              ticket?.attachments
                  .map((attachment) => attachment.toDetailsMap())
                  .toList(growable: false) ??
              args.attachments;
          final response = ticket?.response ?? args.response;

          return Directionality(
            textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
            child: Scaffold(
              backgroundColor: AppColors.gray1,
              body: SafeArea(
                child: Column(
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
                      child: _TicketDetailsTabs(
                        isRtl: isRtl,
                        onLiveChatTap: () => _openLiveChat(context),
                        onTicketsTap: () => Navigator.of(context).pop(),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    if (state.status == TicketDetailsStatus.loading &&
                        ticket == null)
                      const Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (state.status == TicketDetailsStatus.failure &&
                        ticket == null)
                      Expanded(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              state.errorMessage ?? '',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.medium14(
                                context,
                              ).copyWith(color: AppColors.error),
                            ),
                          ),
                        ),
                      )
                    else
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
                                // Ticket Type Header
                                Text(
                                  '${S.of(context).ticketType} - $title',
                                  style: AppTextStyles.semiBold16(context)
                                      .copyWith(
                                        color: AppColors.darkBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: 16.h),

                                // Ticket Date Line
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      S.of(context).ticketDateLabel,
                                      style: AppTextStyles.medium14(
                                        context,
                                      ).copyWith(color: AppColors.darkBlack),
                                    ),
                                    Text(
                                      date,
                                      style: AppTextStyles.medium14(context)
                                          .copyWith(
                                            color: AppColors.darkBlack
                                                .withValues(alpha: 0.4),
                                          ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.h),

                                // Description Box
                                Text(
                                  S.of(context).descriptionLabel,
                                  style: AppTextStyles.semiBold14(context)
                                      .copyWith(
                                        color: AppColors.darkBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: 12.h),
                                Container(
                                  width: double.infinity,
                                  constraints: BoxConstraints(minHeight: 101.h),
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.gray1,
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Text(
                                    description,
                                    style: AppTextStyles.medium14(context)
                                        .copyWith(
                                          color: const Color(0xFF6B7280),
                                          height: 1.5,
                                        ),
                                  ),
                                ),
                                SizedBox(height: 16.h),

                                // Attachments Section
                                Text(
                                  S.of(context).attachmentsTitle,
                                  style: AppTextStyles.semiBold14(context)
                                      .copyWith(
                                        color: const Color(0xFF334155),
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: 12.h),
                                if (attachments.isEmpty)
                                  Container(
                                    height: 52.h,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14.r),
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
                                  )
                                else
                                  Column(
                                    children: attachments.map((attachment) {
                                      final name = attachment['name'] ?? '';
                                      final size = attachment['size'] ?? '';
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 12.h),
                                        child: Container(
                                          padding: EdgeInsets.all(9.w),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12.r,
                                            ),
                                            border: Border.all(
                                              color: const Color(0xFFF1F5F9),
                                              width: 1.w,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              // Left: File Icon Container
                                              Container(
                                                width: 48.w,
                                                height: 48.w,
                                                decoration: BoxDecoration(
                                                  color: AppColors.primary
                                                      .withValues(alpha: 0.08),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        12.r,
                                                      ),
                                                ),
                                                child: Center(
                                                  child: SvgIcon(
                                                    asset: AppAssets.file,
                                                    width: 24.w,
                                                    height: 24.h,
                                                    color: AppColors.primary,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 16.w),

                                              // Middle: Name & Size
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    name,
                                                    style:
                                                        AppTextStyles.medium14(
                                                          context,
                                                        ).copyWith(
                                                          color: const Color(
                                                            0xFF1E293B,
                                                          ),
                                                        ),
                                                  ),
                                                  SizedBox(height: 4.h),
                                                  Text(
                                                    size,
                                                    style:
                                                        AppTextStyles.regular12(
                                                          context,
                                                        ).copyWith(
                                                          color: const Color(
                                                            0xFF94A3B8,
                                                          ),
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              const Spacer(),

                                              // Right: Download Button
                                              GestureDetector(
                                                onTap: () =>
                                                    _onDownloadAttachment(
                                                      context,
                                                      name,
                                                    ),
                                                child: Container(
                                                  width: 32.w,
                                                  height: 32.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.gray1,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8.r,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: SvgIcon(
                                                      asset: AppAssets
                                                          .downloadIcon,
                                                      width: 20.w,
                                                      height: 20.h,
                                                      color: const Color(
                                                        0xFF64748B,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                SizedBox(height: 16.h),

                                // Reply / Response Section
                                Text(
                                  S.of(context).ticketResponse,
                                  style: AppTextStyles.semiBold14(context)
                                      .copyWith(
                                        color: AppColors.darkBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: 12.h),
                                Container(
                                  width: double.infinity,
                                  constraints: BoxConstraints(minHeight: 101.h),
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: AppColors.gray1,
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Text(
                                    response,
                                    style: AppTextStyles.medium14(context)
                                        .copyWith(
                                          color: const Color(0xFF6B7280),
                                          height: 1.5,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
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

class _TicketDetailsTabs extends StatelessWidget {
  const _TicketDetailsTabs({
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
          SizedBox(width: 24.w),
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
        ],
      ),
    );
  }
}
