import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/profile/presentation/cubit/support_tickets_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_tickets_state.dart';
import 'package:sparko/generated/l10n.dart';
import 'package:sparko/features/profile/presentation/pages/ticket_details_screen.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  bool _isRtl(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  void _openLiveChat(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.supportChat);
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = _isRtl(context);

    return BlocProvider<SupportTicketsCubit>(
      create: (_) => sl<SupportTicketsCubit>()..loadTickets(),
      child: Builder(
        builder: (context) {
          return Directionality(
            textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
            child: Scaffold(
              backgroundColor: AppColors.gray1,
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      SizedBox(height: 12.h),
                      CustomAppBar(
                        showBackButton: true,
                        rightArrow: false,
                        showLogo: false,
                        title: S.of(context).support,
                        centerTitle: true,
                        onBack: () => Navigator.of(context).pop(),
                      ),
                      SizedBox(height: 24.h),
                      _SupportTabs(
                        isRtl: isRtl,
                        onLiveChatTap: () => _openLiveChat(context),
                      ),
                      SizedBox(height: 16.h),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12.w),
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
                          child:
                              BlocBuilder<
                                SupportTicketsCubit,
                                SupportTicketsState
                              >(
                                builder: (context, state) {
                                  if (state.status ==
                                      SupportTicketsStatus.loading) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                  if (state.status ==
                                      SupportTicketsStatus.failure) {
                                    return Center(
                                      child: Text(
                                        state.errorMessage ?? '',
                                        textAlign: TextAlign.center,
                                        style: AppTextStyles.medium14(
                                          context,
                                        ).copyWith(color: AppColors.error),
                                      ),
                                    );
                                  }
                                  return Column(
                                    children: [
                                      for (final ticket in state.tickets) ...[
                                        _SupportTicketCard(
                                          isRtl: isRtl,
                                          title: ticket.displayType(
                                            S.of(context),
                                          ),
                                          statusText: ticket.displayStatus(
                                            S.of(context),
                                          ),
                                          isActive: ticket.isActive,
                                          dateLabel: S
                                              .of(context)
                                              .ticketDateLabel,
                                          dateValue: ticket.displayDate,
                                          onTap: () {
                                            Navigator.pushNamed(
                                              context,
                                              AppRoutes.supportTicketDetails,
                                              arguments: TicketDetailsArgs(
                                                ticketId: ticket.id,
                                                title: ticket.displayType(
                                                  S.of(context),
                                                ),
                                                date: ticket.displayDate,
                                                status: ticket.displayStatus(
                                                  S.of(context),
                                                ),
                                                description: ticket.description,
                                                attachments: ticket.attachments
                                                    .map(
                                                      (item) =>
                                                          item.toDetailsMap(),
                                                    )
                                                    .toList(growable: false),
                                                response: ticket.response,
                                              ),
                                            );
                                          },
                                        ),
                                        SizedBox(height: 16.h),
                                      ],
                                      const Spacer(),
                                    ],
                                  );
                                },
                              ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      CustomButton(
                        onPressed: () async {
                          final created = await Navigator.pushNamed(
                            context,
                            AppRoutes.createTicket,
                          );
                          if (created == true && context.mounted) {
                            context.read<SupportTicketsCubit>().loadTickets();
                          }
                        },
                        text: S.of(context).createNewTicket,
                        height: 48.h,
                        borderRadius: 14.r,
                        backgroundColor: AppColors.primary,
                      ),
                      SizedBox(height: 12.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SupportTabs extends StatelessWidget {
  const _SupportTabs({required this.isRtl, required this.onLiveChatTap});

  final bool isRtl;
  final VoidCallback onLiveChatTap;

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
            child: _ActiveSupportTab(title: S.of(context).supportTicketsTab),
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: _LiveChatSupportTab(
              title: S.of(context).liveChat,
              subtitle: S.of(context).liveChatHours,
              onTap: onLiveChatTap,
              isRtl: isRtl,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveSupportTab extends StatelessWidget {
  const _ActiveSupportTab({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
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
        title,
        textAlign: TextAlign.center,
        style: AppTextStyles.semiBold16(
          context,
        ).copyWith(color: AppColors.slateBlack),
      ),
    );
  }
}

class _LiveChatSupportTab extends StatelessWidget {
  const _LiveChatSupportTab({
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.isRtl,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          child: Row(
            textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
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
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.semiBold14(
                        context,
                      ).copyWith(color: AppColors.gray4),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.medium11(context).copyWith(
                        color: AppColors.darkBlack.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SupportTicketCard extends StatelessWidget {
  const _SupportTicketCard({
    required this.isRtl,
    required this.title,
    required this.statusText,
    required this.isActive,
    required this.dateLabel,
    required this.dateValue,
    required this.onTap,
  });

  final bool isRtl;
  final String title;
  final String statusText;
  final bool isActive;
  final String dateLabel;
  final String dateValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsetsDirectional.only(
          start: 16.w,
          end: 16.w,
          top: 8.h,
          bottom: 16.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.gray3),
        ),
        child: Row(
          textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    textDirection: isRtl
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          textAlign: TextAlign.end,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.semiBold14(context).copyWith(
                            color: AppColors.slateBlack,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      _TicketStatusPill(text: statusText, isActive: isActive),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Container(height: 1, color: const Color(0xFFE2E8F0)),
                  SizedBox(height: 12.h),
                  Row(
                    textDirection: isRtl
                        ? ui.TextDirection.rtl
                        : ui.TextDirection.ltr,
                    children: [
                      Text(
                        dateLabel,
                        style: AppTextStyles.medium12(
                          context,
                        ).copyWith(color: AppColors.gray4),
                      ),
                      const Spacer(),
                      Text(
                        dateValue,
                        style: AppTextStyles.medium14(
                          context,
                        ).copyWith(color: AppColors.slateBlack),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Transform.rotate(
              angle: isRtl ? 0 : math.pi,
              child: SvgIcon(
                asset: AppAssets.arrowLeft,
                color: AppColors.neutralBlack.withValues(alpha: 0.8),
                width: 18.w,
                height: 18.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TicketStatusPill extends StatelessWidget {
  const _TicketStatusPill({required this.text, required this.isActive});

  final String text;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 79.w),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFECFDF5) : AppColors.gray1,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.medium12(
          context,
        ).copyWith(color: isActive ? AppColors.accent : AppColors.gray4),
      ),
    );
  }
}
