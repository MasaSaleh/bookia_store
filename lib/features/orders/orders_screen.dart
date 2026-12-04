import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_back_button.dart';
import '../../core/widgets/app_text_button.dart';
import '../profile/cubit/orders_cubit.dart';
import '../profile/cubit/orders_state.dart';
import '../profile/data/models/order_model.dart';

String formatDate(DateTime? date) {
  if (date == null) return '';
  final d = date.toLocal();
  final dd = d.day.toString().padLeft(2, '0');
  final mm = d.month.toString().padLeft(2, '0');
  return '$dd/$mm/${d.year}';
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: Row(
                children: [
                  AppBackButton(),
                  Expanded(
                    child: Text(
                      'My Orders',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: context.palette.text,
                      ),
                    ),
                  ),
                  const SizedBox(width: 41),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  final cubit = context.read<OrdersCubit>();
                  switch (state) {
                    case OrdersLoading():
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      );
                    case OrdersError(:final message):
                      return Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: context.palette.subText,
                              ),
                            ),
                            const SizedBox(height: 20),
                            AppTextButton(
                              text: 'Try again',
                              onPressed: cubit.loadOrders,
                            ),
                          ],
                        ),
                      );
                    case OrdersLoaded(:final orders):
                      if (orders.isEmpty) {
                        return Center(
                          child: Text(
                            'You have no orders yet',
                            style: TextStyle(
                              fontSize: 18,
                              color: context.palette.subText,
                            ),
                          ),
                        );
                      }
                      return RefreshIndicator(
                        color: AppColors.primaryColor,
                        onRefresh: cubit.loadOrders,
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                          itemCount: orders.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) => _OrderCard(
                            order: orders[index],
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.orderDetailsScreen,
                              arguments: orders[index],
                            ),
                          ),
                        ),
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, required this.onTap});

  final OrderModel order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final status = order.isDelivered
        ? 'Delivered'
        : (order.isPaid ? 'Paid' : 'Processing');
    final statusColor = order.isDelivered
        ? const Color(0xFF1BC47D)
        : AppColors.primaryColor;
    return Material(
      color: context.palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: context.palette.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Order No${order.id}',
                      style: GoogleFonts.nunitoSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: context.palette.text,
                      ),
                    ),
                  ),
                  Text(
                    formatDate(order.createdAt),
                    style: GoogleFonts.nunitoSans(
                      fontSize: 14,
                      color: context.palette.subText,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: context.palette.border),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Row(
                children: [
                  Text(
                    '${order.items.length} item(s) · $status',
                    style: GoogleFonts.nunitoSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Total Amount: ',
                    style: GoogleFonts.nunitoSans(
                      fontSize: 15,
                      color: context.palette.subText,
                    ),
                  ),
                  Text(
                    'EGP ${order.totalOrderPrice}',
                    style: GoogleFonts.nunitoSans(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: context.palette.text,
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
}
