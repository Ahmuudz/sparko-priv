import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/orders_tracking_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/orders_tracking_state.dart';
import '../widgets/order_card.dart';

class OrdersTrackingScreen extends StatelessWidget {
  const OrdersTrackingScreen({super.key});

  static const List<_OrderData> _orders = <_OrderData>[
    _OrderData(
      title: '(stc) شركة الاتصالات السعودية',
      subtitle: 'تم التقديم: قبل يومين',
      initials: 'STC',
      statusLabel: 'مقبول',
      statusColor: AppColors.accent,
      selectedMessage: 'تهانينا! تمت الموافقة على طلبك.',
    ),
    _OrderData(
      title: 'أرامكو السعودية',
      subtitle: 'تم التقديم: قبل يومين',
      initials: 'AR',
      statusLabel: 'قيد المراجعة',
      statusColor: AppColors.warning,
      selectedMessage: 'طلبك قيد المراجعة حالياً.',
    ),
    _OrderData(
      title: 'وزارة الاتصالات وتقنية المعلومات',
      subtitle: 'تم التقديم: قبل يومين',
      initials: 'MC',
      statusLabel: 'مرفوض',
      statusColor: AppColors.error,
      selectedMessage: 'نأسف، تم رفض الطلب.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrdersTrackingCubit>(
      create: (_) => OrdersTrackingCubit(),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: AppColors.gray1,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 8.h),
                  Center(
                    child: Text(
                      'متابعة الطلبات',
                      style: AppTextStyles.semiBold20(context),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'حالة طلباتك',
                      style: AppTextStyles.semiBold14(context),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Expanded(
                    child:
                        BlocBuilder<OrdersTrackingCubit, OrdersTrackingState>(
                          builder:
                              (
                                BuildContext context,
                                OrdersTrackingState state,
                              ) {
                                return ListView(
                                  children: List.generate(_orders.length, (
                                    index,
                                  ) {
                                    final _OrderData order = _orders[index];
                                    return OrderCard(
                                      title: order.title,
                                      subtitle: order.subtitle,
                                      initials: order.initials,
                                      statusLabel: order.statusLabel,
                                      statusColor: order.statusColor,
                                      isSelected:
                                          state.selectedCardIndex == index,
                                      selectedMessage: order.selectedMessage,
                                      selectedMessageColor: order.statusColor,
                                      onTap: () => context
                                          .read<OrdersTrackingCubit>()
                                          .selectCard(index),
                                      onDetails: () {},
                                    );
                                  }),
                                );
                              },
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderData {
  const _OrderData({
    required this.title,
    required this.subtitle,
    required this.initials,
    required this.statusLabel,
    required this.statusColor,
    required this.selectedMessage,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String statusLabel;
  final Color statusColor;
  final String selectedMessage;
}
