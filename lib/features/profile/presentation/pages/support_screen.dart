import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/profile/presentation/cubit/support_tickets_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_tickets_state.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_state.dart';
import 'package:sparko/features/profile/presentation/widgets/support_tabs.dart';
import 'package:sparko/features/profile/presentation/widgets/support_ticket_card.dart';
import 'package:sparko/features/profile/presentation/widgets/support_chat_bubble.dart';
import 'package:sparko/features/profile/presentation/widgets/support_chat_composer.dart';
import 'package:sparko/generated/l10n.dart';
import 'package:sparko/features/profile/presentation/pages/ticket_details_screen.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  int _selectedTabIndex = 0; // 0: Tickets, 1: Chat
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isRtl(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  void _sendMessage() {
    final String text = _messageController.text.trim();
    if (text.isEmpty) return;

    context.read<SupportChatCubit>().sendMessage(text);
    _messageController.clear();
  }

  void _selectTab(int index) {
    if (_selectedTabIndex == index) {
      return;
    }

    final wasChatSelected = _selectedTabIndex == 1;
    setState(() {
      _selectedTabIndex = index;
    });

    if (wasChatSelected && index != 1) {
      unawaited(context.read<SupportChatCubit>().disconnect());
    }

    if (index == 1) {
      context.read<SupportChatCubit>().initialize();
      _scrollToBottom();
    }
  }

  String _formatTime(DateTime time) {
    final int hour = time.hour > 12
        ? time.hour - 12
        : (time.hour == 0 ? 12 : time.hour);
    final String minutes = time.minute.toString().padLeft(2, '0');
    final String amPm = time.hour >= 12 ? 'PM' : 'AM';
    return "$hour:$minutes $amPm";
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
                      SupportTabs(
                        isRtl: isRtl,
                        selectedIndex: _selectedTabIndex,
                        onTabChanged: (index) {
                          _selectTab(index);
                        },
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
                          child: _selectedTabIndex == 0
                              ? BlocBuilder<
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
                                    return ListView(
                                      children: [
                                        for (final ticket in state.tickets) ...[
                                          SupportTicketCard(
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
                                            onTap: () async {
                                              final result =
                                                  await Navigator.pushNamed(
                                                    context,
                                                    AppRoutes
                                                        .supportTicketDetails,
                                                    arguments: TicketDetailsArgs(
                                                      ticketId: ticket.id,
                                                      title: ticket.displayType(
                                                        S.of(context),
                                                      ),
                                                      date: ticket.displayDate,
                                                      status: ticket
                                                          .displayStatus(
                                                            S.of(context),
                                                          ),
                                                      description:
                                                          ticket.description,
                                                      attachments: ticket
                                                          .attachments
                                                          .map(
                                                            (item) => item
                                                                .toDetailsMap(),
                                                          )
                                                          .toList(
                                                            growable: false,
                                                          ),
                                                      response: ticket.response,
                                                    ),
                                                  );
                                              if (result == 'chat' &&
                                                  context.mounted) {
                                                _selectTab(1);
                                              }
                                            },
                                          ),
                                          SizedBox(height: 16.h),
                                        ],
                                      ],
                                    );
                                  },
                                )
                              : _buildChatBody(context),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      _selectedTabIndex == 0
                          ? CustomButton(
                              onPressed: () async {
                                final created = await Navigator.pushNamed(
                                  context,
                                  AppRoutes.createTicket,
                                );
                                if (created == 'chat' && context.mounted) {
                                  _selectTab(1);
                                } else if (created == true && context.mounted) {
                                  context
                                      .read<SupportTicketsCubit>()
                                      .loadTickets();
                                }
                              },
                              text: S.of(context).createNewTicket,
                              height: 48.h,
                              borderRadius: 14.r,
                              backgroundColor: AppColors.primary,
                            )
                          : SupportChatComposer(
                              isRtl: isRtl,
                              controller: _messageController,
                              onSend: _sendMessage,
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

  Widget _buildChatBody(BuildContext context) {
    return BlocConsumer<SupportChatCubit, SupportChatState>(
      listenWhen: (prev, curr) => prev.messages.length != curr.messages.length,
      listener: (context, state) {
        _scrollToBottom();
      },
      builder: (context, state) {
        if (state.status == SupportChatStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == SupportChatStatus.failure &&
            state.messages.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 32.sp,
                    color: AppColors.error,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    state.errorMessage ?? '',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.medium14(
                      context,
                    ).copyWith(color: AppColors.error),
                  ),
                  SizedBox(height: 8.h),
                  TextButton(
                    onPressed: () {
                      context.read<SupportChatCubit>().initialize();
                    },
                    child: Text(S.of(context).technicalSupport),
                  ),
                ],
              ),
            ),
          );
        }

        final messages = state.messages;

        return Column(
          children: [
            // Mock Date Label
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.gray1,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  S.of(context).mockDate,
                  style: AppTextStyles.medium12(context).copyWith(
                    color: AppColors.gray4,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            // Messages list
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  final roomId = context.read<SupportChatCubit>().roomId;
                  final isUserMessage =
                      message.isUser ||
                      (roomId != null && message.isSentBy(roomId));
                  return SupportChatBubble(
                    text: message.messageText,
                    isUser: isUserMessage,
                    timeStr: _formatTime(message.sentAt),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
