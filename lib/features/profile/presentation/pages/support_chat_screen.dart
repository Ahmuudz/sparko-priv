import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/generated/l10n.dart';

class SupportMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  SupportMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  // Initial mockup messages matching figma exactly
  late List<SupportMessage> _messages;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _messages = [
        SupportMessage(
          text: S.of(context).firstMockMessage,
          isUser: true,
          timestamp: DateTime(2026, 3, 20, 23, 8),
        ),
        SupportMessage(
          text: S.of(context).secondMockMessage,
          isUser: true,
          timestamp: DateTime(2026, 3, 20, 23, 8),
        ),
        SupportMessage(
          text: S.of(context).thirdMockMessage,
          isUser: false,
          timestamp: DateTime(2026, 3, 20, 23, 11),
        ),
      ];
      _isInitialized = true;
    }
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

    setState(() {
      _messages.add(
        SupportMessage(
          text: text,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
    });

    _messageController.clear();
    _scrollToBottom();

    // Trigger mock auto-reply after 1.5 seconds to show API readiness
    Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          SupportMessage(
            text: S.of(context).supportAutoReply,
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
      });
      _scrollToBottom();
    });
  }

  String _formatTime(DateTime time) {
    final int hour = time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
    final String minutes = time.minute.toString().padLeft(2, '0');
    final String amPm = time.hour >= 12 ? 'PM' : 'AM';
    return "$hour:$minutes $amPm";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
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
                child: ListView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  children: [
                    // Mock Date Label
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Text(
                          S.of(context).mockDate,
                          style: AppTextStyles.medium12(context).copyWith(
                            color: AppColors.slateGrey.withOpacity(0.6),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Render list of reactive messages
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final message = _messages[index];
                        return Align(
                          alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: EdgeInsets.only(bottom: 12.h),
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width * 0.75,
                            ),
                            decoration: BoxDecoration(
                              color: message.isUser ? AppColors.primary : AppColors.gray2,
                              borderRadius: message.isUser
                                  ? BorderRadius.only(
                                      topLeft: Radius.circular(16.r),
                                      bottomLeft: Radius.circular(16.r),
                                      bottomRight: Radius.circular(16.r),
                                    )
                                  : BorderRadius.only(
                                      topRight: Radius.circular(16.r),
                                      bottomLeft: Radius.circular(16.r),
                                      bottomRight: Radius.circular(16.r),
                                    ),
                            ),
                            child: Column(
                              crossAxisAlignment: message.isUser
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                              children: [
                                Text(
                                  message.text,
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
                                      _formatTime(message.timestamp),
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
                      },
                    ),
                  ],
                ),
              ),

              // 3. Bottom chat message composer (matching figma input field and send button)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Row(
                  children: [
                    // Send Button Action (renders on the far-right in RTL)
                    GestureDetector(
                      onTap: _sendMessage,
                      child: Container(
                        width: 48.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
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
                          child: Transform.rotate(
                            angle: 3.14159, // Rotated send arrow for perfect RTL flow pointing left
                            child: Icon(
                              Icons.send_rounded,
                              color: AppColors.white,
                              size: 20.sp,
                            ),
                          ),
                        ),
                      ),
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
      ),
    );
  }
}
