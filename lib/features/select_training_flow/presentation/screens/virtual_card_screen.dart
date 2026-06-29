import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_warning_card.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/virtual_card_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/virtual_card_state.dart';

class VirtualCardScreen extends StatelessWidget {
  const VirtualCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: BlocConsumer<VirtualCardCubit, VirtualCardState>(
          listener: (context, state) {
            if (state.status == VirtualCardStatus.photoUploaded) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم رفع الصورة بنجاح')),
              );
            }
            if (state.status == VirtualCardStatus.error &&
                state.message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message!)),
              );
            }
          },
          builder: (context, state) {
            if (state.status == VirtualCardStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == VirtualCardStatus.error &&
                state.card == null) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.message ?? 'تعذر تحميل بيانات البطاقة.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.regular14(context),
                      ),
                      SizedBox(height: 16.h),
                      CustomButton(
                        onPressed: () {
                          context.read<VirtualCardCubit>().loadCard();
                        },
                        text: 'إعادة المحاولة',
                        backgroundColor: AppColors.primary,
                        borderRadius: 12.r,
                        height: 48.h,
                        textStyle:
                            AppTextStyles.semiBold16(context).copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final card = state.card;
            final isActive = card?.isActive ?? true;

            return Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 24.h),

                    // Student Virtual Card
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: isActive
                              ? const [Color(0xFF39C499), Color(0xFF037B47)]
                              : const [Color(0xFF334155), Color(0xFF292D32)],
                        ),
                        borderRadius: BorderRadius.circular(24.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Header Row: Logo & STC Company Info
                          Padding(
                            padding: EdgeInsets.only(
                              left: 20.w,
                              right: 20.w,
                              top: 20.h,
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                // Sparko Logo on the left
                                SvgIcon(
                                  asset: AppAssets.logo,
                                  width: 80.w,
                                  height: 24.h,
                                  color: Colors.white,
                                ),

                                // Organization Container on the right
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      card?.organizationName ??
                                          'شركة الاتصالات السعودية (stc)',
                                      textDirection: TextDirection.rtl,
                                      style: AppTextStyles.semiBold12(
                                              context)
                                          .copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Container(
                                      width: 36.w,
                                      height: 36.w,
                                      decoration: BoxDecoration(
                                        color:
                                            Colors.white.withOpacity(0.1),
                                        borderRadius:
                                            BorderRadius.circular(14.r),
                                        border: Border.all(
                                          color: Colors.white
                                              .withOpacity(0.2),
                                          width: 1,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        _organizationInitials(
                                            card?.organizationName ?? ''),
                                        style: AppTextStyles.semiBold14(
                                                context)
                                            .copyWith(
                                                color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 16.h),

                          // Center Content: Avatar & Name
                          Column(
                            children: [
                              // Avatar Container — tap to upload photo
                              GestureDetector(
                                onTap: () => _pickAndUploadPhoto(context),
                                child: Stack(
                                  children: [
                                    Container(
                                      width: 58.w,
                                      height: 58.w,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 1.w,
                                        ),
                                        image: _avatarDecoration(
                                            card?.photoUrl),
                                      ),
                                      child: state.status ==
                                              VirtualCardStatus
                                                  .uploadingPhoto
                                          ? Center(
                                              child: SizedBox(
                                                width: 24.w,
                                                height: 24.w,
                                                child:
                                                    const CircularProgressIndicator(
                                                  color: Colors.white,
                                                  strokeWidth: 2,
                                                ),
                                              ),
                                            )
                                          : null,
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                        width: 20.w,
                                        height: 20.w,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: isActive
                                                ? const Color(0xFF39C499)
                                                : const Color(0xFF334155),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.camera_alt,
                                          size: 12.sp,
                                          color: isActive
                                              ? const Color(0xFF037B47)
                                              : const Color(0xFF292D32),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                card?.traineeName ?? '',
                                style: AppTextStyles.semiBold18(context)
                                    .copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                card?.roleTitle ?? '',
                                style: AppTextStyles.regular14(context)
                                    .copyWith(
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 24.h),

                          // Details Row: Official Verification QR & SPK ID
                          Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: 20.w),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // Left side: Official Verification QR placeholder
                                Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 54.w,
                                      height: 54.w,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                      ),
                                      alignment: Alignment.center,
                                      child: Icon(
                                        Icons.qr_code_2_rounded,
                                        color: AppColors.darkBlack,
                                        size: 44.sp,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'التحقق الرسمي',
                                      style:
                                          AppTextStyles.regular10(context)
                                              .copyWith(
                                                  color: Colors.white),
                                    ),
                                  ],
                                ),

                                // Right side: SPK ID
                                Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'SPK ID',
                                      style:
                                          AppTextStyles.semiBold16(context)
                                              .copyWith(
                                                  color: Colors.white),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      card?.spkId ?? '',
                                      style:
                                          AppTextStyles.regular16(context)
                                              .copyWith(
                                                  color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 16.h),

                          // Footer Bar
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.2),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(24.r),
                                bottomRight: Radius.circular(24.r),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                // Active/Expired Tag
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? const Color(0x3300D492)
                                        : AppColors.error
                                            .withOpacity(0.08),
                                    borderRadius:
                                        BorderRadius.circular(100.r),
                                    border: Border.all(
                                      color: isActive
                                          ? const Color(0x6600D492)
                                          : AppColors.error,
                                      width: 0.6,
                                    ),
                                  ),
                                  child: Text(
                                    isActive ? 'نشط' : 'منتهي',
                                    style: AppTextStyles.semiBold10(
                                            context)
                                        .copyWith(
                                      color: isActive
                                          ? AppColors.accent
                                          : AppColors.error,
                                    ),
                                  ),
                                ),

                                // Brand title text
                                Text(
                                  'SPARKO DIGITAL ID',
                                  style: AppTextStyles.regular12(context)
                                      .copyWith(
                                    color:
                                        Colors.white.withOpacity(0.7),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Warning Banner Below Card
                    CustomWarningCard(
                      title:
                          'تُستخدم بطاقة Sparko عند دخولك إلى الجهة المستضيفة للتدريب الميداني، وتظل سارية طوال مدة البرنامج المعتمد.',
                      iconOnRight: true,
                      textDirection: TextDirection.rtl,
                      borderRadius: 14.r,
                      backgroundColor: AppColors.warningYellowBg,
                      borderColor: AppColors.warning,
                      textColor: AppColors.warning,
                      iconColor: AppColors.warning,
                    ),

                    const Spacer(),

                    // Bottom Button
                    CustomButton(
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.dashboard,
                          (route) => false,
                        );
                      },
                      text: 'ابدأ رحلتك المهنية الآن',
                      backgroundColor: AppColors.primary,
                      borderRadius: 12.r,
                      height: 48.h,
                      textStyle:
                          AppTextStyles.semiBold16(context).copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  DecorationImage? _avatarDecoration(String? photoUrl) {
    if (photoUrl != null && photoUrl.isNotEmpty) {
      return DecorationImage(
        image: NetworkImage(photoUrl),
        fit: BoxFit.cover,
      );
    }
    return const DecorationImage(
      image: AssetImage(AppAssets.majedPic),
      fit: BoxFit.cover,
    );
  }

  String _organizationInitials(String name) {
    final cleanName = name.trim();
    if (cleanName.isEmpty) return 'SP';
    final englishLetters = RegExp(r'[A-Za-z]+')
        .allMatches(cleanName)
        .map((match) => match.group(0)!)
        .toList();
    if (englishLetters.isNotEmpty) {
      return englishLetters
          .take(2)
          .map((word) => word.substring(0, 1).toUpperCase())
          .join();
    }
    final words =
        cleanName.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    return words.take(2).map((word) => word.substring(0, 1)).join();
  }

  Future<void> _pickAndUploadPhoto(BuildContext context) async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (result != null && result.files.isNotEmpty) {
      if (context.mounted) {
        context.read<VirtualCardCubit>().uploadPhoto(result.files.first);
      }
    }
  }
}
