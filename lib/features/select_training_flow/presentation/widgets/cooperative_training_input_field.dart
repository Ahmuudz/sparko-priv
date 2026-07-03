import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class CooperativeTrainingInputField extends StatefulWidget {
  const CooperativeTrainingInputField({
    super.key,
    required this.label,
    required this.hint,
    // Tappable-row mode (bottom sheet / custom picker)
    this.onTap,
    // Dropdown mode — renders an overlay anchored below the field
    this.items,
    this.onChanged,
    this.value,
    this.icon = Icons.keyboard_arrow_left_rounded,
    this.errorText,
  }) : assert(
         items != null || onTap != null,
         'Provide either items (dropdown) or onTap (custom picker)',
       );

  final String label;
  final String hint;
  final String? value;
  final VoidCallback? onTap;
  final List<String>? items;
  final ValueChanged<String?>? onChanged;
  final IconData icon;
  final String? errorText;

  @override
  State<CooperativeTrainingInputField> createState() =>
      _CooperativeTrainingInputFieldState();
}

class _CooperativeTrainingInputFieldState
    extends State<CooperativeTrainingInputField> {
  final GlobalKey _fieldKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) setState(() => _isOpen = false);
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _removeOverlay();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    final RenderBox renderBox =
        _fieldKey.currentContext!.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (overlayContext) => Stack(
        children: [
          // Transparent barrier — tapping outside closes the dropdown
          Positioned.fill(
            child: GestureDetector(
              onTap: _removeOverlay,
              behavior: HitTestBehavior.translucent,
              child: const SizedBox.expand(),
            ),
          ),
          // The dropdown menu itself
          Positioned(
            left: offset.dx,
            top: offset.dy + size.height + 4,
            width: size.width,
            child: Material(
              elevation: 6,
              shadowColor: Colors.black26,
              borderRadius: BorderRadius.circular(16.r),
              color: AppColors.white,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 280.sp),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 6.sp),
                    shrinkWrap: true,
                    itemCount: widget.items!.length,
                    itemBuilder: (_, index) {
                      final item = widget.items![index];
                      final isSelected = item == widget.value;
                      return InkWell(
                        onTap: () {
                          widget.onChanged?.call(item);
                          _removeOverlay();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.sp,
                            vertical: 12.sp,
                          ),
                          color: Colors.transparent,
                          child: Text(
                            item,
                            textAlign: TextAlign.start,
                            style: AppTextStyles.medium14(overlayContext)
                                .copyWith(
                              color:  AppColors.darkBlack,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  @override
  Widget build(BuildContext context) {
    final bool hasValue =
        widget.value != null && widget.value!.trim().isNotEmpty;
    final bool hasError =
        widget.errorText != null && widget.errorText!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.label,
          textAlign: TextAlign.start,
          style: AppTextStyles.semiBold13(
            context,
          ).copyWith(color: AppColors.darkBlack),
        ),
        SizedBox(height: AppSpacing.xs.sp),
        if (widget.items != null)
          _buildDropdownTrigger(context, hasValue, hasError)
        else
          _buildTappableRow(context, hasValue, hasError),
        if (hasError) ...[
          SizedBox(height: AppSpacing.xs.sp),
          Text(
            widget.errorText!,
            textAlign: TextAlign.start,
            style: AppTextStyles.regular12(
              context,
            ).copyWith(color: AppColors.error),
          ),
        ],
      ],
    );
  }

  // ── Dropdown trigger ───────────────────────────────────────────────────────
  Widget _buildDropdownTrigger(
      BuildContext context, bool hasValue, bool hasError) {
    return Material(
      key: _fieldKey,
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: _toggleDropdown,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
          decoration: BoxDecoration(
            border: Border.all(
              color: hasError ? AppColors.error : AppColors.gray3,
            ),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  hasValue ? widget.value! : widget.hint,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.medium14(context).copyWith(
                    color: hasValue ? AppColors.darkBlack : AppColors.gray4,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.md.sp),
              AnimatedRotation(
                turns: _isOpen ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.gray4,
                  size: 20.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Tappable-row (existing behaviour — used by scope / other pickers) ──────
  Widget _buildTappableRow(
      BuildContext context, bool hasValue, bool hasError) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final IconData effectiveIcon =
        widget.icon == Icons.keyboard_arrow_left_rounded
            ? (isRtl
                ? Icons.keyboard_arrow_left_rounded
                : Icons.keyboard_arrow_right_rounded)
            : widget.icon;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: widget.onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
          decoration: BoxDecoration(
            border: Border.all(
              color: hasError ? AppColors.error : AppColors.gray3,
            ),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  hasValue ? widget.value! : widget.hint,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.medium14(context).copyWith(
                    color: hasValue ? AppColors.darkBlack : AppColors.gray4,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.md.sp),
              Icon(effectiveIcon, color: AppColors.gray4, size: 20.sp),
            ],
          ),
        ),
      ),
    );
  }
}
