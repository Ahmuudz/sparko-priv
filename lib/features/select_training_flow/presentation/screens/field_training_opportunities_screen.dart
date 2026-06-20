import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/routes/app_routes.dart';

import '../widgets/field_training_opportunity_card.dart';
import '../widgets/field_training_opportunity_search.dart';
import '../widgets/field_training_opportunity_alert.dart';

class FieldTrainingOpportunitiesScreen extends StatefulWidget {
  const FieldTrainingOpportunitiesScreen({super.key});

  @override
  State<FieldTrainingOpportunitiesScreen> createState() =>
      _FieldTrainingOpportunitiesScreenState();
}

class _FieldTrainingOpportunitiesScreenState
    extends State<FieldTrainingOpportunitiesScreen> {
  final List<FieldTrainingOpportunity> _opportunities = const [
    FieldTrainingOpportunity(
      id: '1',
      companyName: 'شركة الاتصالات السعودية',
      programName: 'اسم البرنامج',
      initials: 'STC',
      seatsCount: 5,
      location: 'الرياض، السعودية',
    ),
    FieldTrainingOpportunity(
      id: '2',
      companyName: 'أرامكو السعودية',
      programName: 'اسم البرنامج',
      initials: 'AR',
      seatsCount: 3,
      location: 'جدة، السعودية',
    ),
    FieldTrainingOpportunity(
      id: '3',
      companyName: 'وزارة الاتصالات وتقنية المعلومات',
      programName: 'اسم البرنامج',
      initials: 'MC',
      seatsCount: 8,
      location: 'المدينة المنورة، السعودية',
    ),
    FieldTrainingOpportunity(
      id: '4',
      companyName: 'البنك الاهلي السعودي',
      programName: 'اسم البرنامج',
      initials: 'SN',
      seatsCount: 5,
      location: 'جدة، السعودية',
    ),
    FieldTrainingOpportunity(
      id: '5',
      companyName: 'أرامكو السعودية',
      programName: 'اسم البرنامج',
      initials: 'SN',
      seatsCount: 5,
      location: 'الاحساء، السعودية',
    ),
  ];

  late final Set<String> _selectedOpportunityIds;
  late final TextEditingController _searchController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Default selection matching Figma: STC, Aramco (Jeddah), Ministry of Communications
    _selectedOpportunityIds = {'1', '2', '3'};
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FieldTrainingOpportunity> get _filteredOpportunities {
    if (_searchQuery.trim().isEmpty) {
      return _opportunities;
    }
    final query = _searchQuery.toLowerCase();
    return _opportunities.where((opportunity) {
      return opportunity.companyName.toLowerCase().contains(query) ||
          opportunity.initials.toLowerCase().contains(query);
    }).toList();
  }

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedOpportunityIds.contains(id)) {
        _selectedOpportunityIds.remove(id);
      } else {
        _selectedOpportunityIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = _filteredOpportunities;

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl.sp),
              child: const CustomAppBar(
                showBackButton: true,
                showLogo: false,
                title: 'اختر فرص التدريب الميداني',
                centerTitle: true,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl.sp),
                child: Center(
                  child: SizedBox(
                    width: 398.sp,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 16.sp),
                        // Search bar
                        FieldTrainingOpportunitySearch(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                        ),
                        SizedBox(height: 16.sp),
                        // Selection counter
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '${_selectedOpportunityIds.length} / ${_opportunities.length}',
                              style: AppTextStyles.semiBold16(context).copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4.sp),
                            Text(
                              'تم اختيار :',
                              style: AppTextStyles.medium16(
                                context,
                              ).copyWith(color: AppColors.darkBlack),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.sp),
                        // Opportunities list
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final opportunity in filteredList) ...[
                              FieldTrainingOpportunityCard(
                                opportunity: opportunity,
                                isSelected: _selectedOpportunityIds.contains(
                                  opportunity.id,
                                ),
                                onTap: () => _toggleSelection(opportunity.id),
                              ),
                              SizedBox(height: 12.sp),
                            ],
                          ],
                        ),
                        SizedBox(height: 4.sp),
                        // Alert Box
                        const FieldTrainingOpportunityAlert(),
                        SizedBox(height: 20.sp),
                        // Action Button
                        CustomButton(
                          height: 48.sp,
                          backgroundColor: AppColors.primary,
                          borderRadius: 12.sp,
                          onPressed: () {
                            Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.sortPreferences);
                          },
                          text: 'حفظ و متابعة',
                          textStyle: AppTextStyles.semiBold16(context).copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20.sp),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
