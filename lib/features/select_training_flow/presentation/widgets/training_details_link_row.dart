import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:url_launcher/url_launcher.dart';

/// A row that renders [title] on the left and a tappable blue [linkLabel]
/// on the right. Tapping opens [url] in the default map / browser app.
class TrainingDetailsLinkRow extends StatelessWidget {
  const TrainingDetailsLinkRow({
    super.key,
    required this.title,
    required this.linkLabel,
    required this.url,
  });

  final String title;
  final String linkLabel;
  final String url;

  Future<void> _open() async {
    if (url.isEmpty) return;
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.sp),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 140.sp,
            child: Text(
              title,
              textAlign: TextAlign.start,
              style: AppTextStyles.semiBold14(
                context,
              ).copyWith(color: AppColors.gray4, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(width: 12.sp),
          Expanded(
            child: GestureDetector(
              onTap: _open,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      linkLabel,
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.regular14(context).copyWith(
                        color: AppColors.secondary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      
                        
                      ),
                    ),
                  ),
                  SizedBox(width: 4.sp),
                  SvgPicture.asset(AppAssets.open),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
