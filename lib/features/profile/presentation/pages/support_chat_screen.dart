import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/support_chat_state.dart';
import 'package:sparko/generated/l10n.dart';

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<SupportChatCubit>().initialize();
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

  String _formatTime(DateTime time) {
    final int hour = time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
    final String minutes = time.minute.toString().padLeft(2, '0');
    final String amPm = time.hour >= 12 ? 'PM' : 'AM';
    return "$hour:$minutes $amPm";
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Premium Header using Centralized CustomAppBar component
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: CustomAppBar(
                showBackButton: true,
                rightArrow: false, // Places back button on right side under RTL
                showLogo: false,
                title: S.of(context).technicalSupport,
                centerTitle: true,
                trailingAction: IconButton(
                  onPressed: () {
                    // Action menu placeholder
                  },
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: AppColors.neutralBlack,
                    size: 24.sp,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),
            ),

            // Header divider
            Container(
              height: 1.h,
              color: AppColors.gray3,
            ),

            // 2. Chat messages viewport list
            Expanded(
              child: BlocConsumer<SupportChatCubit, SupportChatState>(
                listenWhen: (prev, curr) =>
                    prev.messages.length != curr.messages.length,
                listener: (context, state) {
                  _scrollToBottom();
                },
                builder: (context, state) {
                  if (state.status == SupportChatStatus.loading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (state.status == SupportChatStatus.failure &&
                      state.messages.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.error_outline_rounded,
                              size: 48.sp,
                              color: AppColors.slateGrey,
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              state.errorMessage ?? 'حدث خطأ',
                              style: AppTextStyles.regular14(context).copyWith(
                                color: AppColors.slateGrey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 16.h),
                            TextButton(
                              onPressed: () {
                                context
                                    .read<SupportChatCubit>()
                                    .initialize();
                              },
                              child: Text(S.of(context).technicalSupport),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final messages = state.messages;

                  return ListView.builder(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 20.h),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      return _buildMessageBubble(message);
                    },
                  );
                },
              ),
            ),

            // 3. Bottom chat message composer (matching figma input field and send button)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              child: Row(
                children: [
                  // Send Button Action (renders on the far-right in RTL)
                  BlocBuilder<SupportChatCubit, SupportChatState>(
                    buildWhen: (prev, curr) =>
                        prev.isSending != curr.isSending,
                    builder: (context, state) {
                      return GestureDetector(
                        onTap: state.isSending ? null : _sendMessage,
                        child: Container(
                          width: 48.w,
                          height: 48.h,
                          decoration: BoxDecoration(
                            color: state.isSending
                                ? AppColors.primary.withOpacity(0.5)
                                : AppColors.primary,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: state.isSending
                                ? SizedBox(
                                    width: 18.sp,
                                    height: 18.sp,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.white,
                                    ),
                                  )
                                : Transform.rotate(
                                    angle: isRtl
                                        ? 3.14159
                                        : 0.0, // Rotated send arrow for perfect RTL flow pointing left
                                    child: Icon(
                                      Icons.send_rounded,
                                      color: AppColors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 10.w),
                  // Text Composer field (renders on the left in RTL, taking the remaining space)
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: AppColors.gray2,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: TextField(
                        controller: _messageController,
                        style: AppTextStyles.regular14(context).copyWith(
                          color: AppColors.slateBlack,
                          fontSize: 14.sp,
                        ),
                        decoration: InputDecoration(
                          hintText: S.of(context).writeMessage,
                          hintStyle: AppTextStyles.regular14(context).copyWith(
                            color: AppColors.slateGrey.withOpacity(0.5),
                            fontSize: 14.sp,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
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

  Widget _buildMessageBubble(ChatMessageModel message) {
    return Align(
      alignment: message.isUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: message.isUser ? AppColors.primary : AppColors.gray2,
          borderRadius: message.isUser
              ? BorderRadiusDirectional.only(
                  topStart: Radius.circular(16.r),
                  bottomStart: Radius.circular(16.r),
                  bottomEnd: Radius.circular(16.r),
                )
              : BorderRadiusDirectional.only(
                  topEnd: Radius.circular(16.r),
                  bottomStart: Radius.circular(16.r),
                  bottomEnd: Radius.circular(16.r),
                ),
        ),
        child: Column(
          crossAxisAlignment:
              message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              message.messageText,
              style: AppTextStyles.regular14(context).copyWith(
                color: message.isUser ? AppColors.white : AppColors.slateBlack,
                fontSize: 14.sp,
                height: 1.4,
              ),
            ),
            SizedBox(height: 6.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _formatTime(message.sentAt),
                  style: AppTextStyles.regular14(context).copyWith(
                    color: message.isUser
                        ? AppColors.white.withOpacity(0.7)
                        : AppColors.slateGrey.withOpacity(0.5),
                    fontSize: 10.sp,
                  ),
                ),
                if (message.isUser) ...[
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.done_all_rounded,
                    color: AppColors.white.withOpacity(0.8),
                    size: 14.sp,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
