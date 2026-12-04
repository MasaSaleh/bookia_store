import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_back_button.dart';
import '../profile/data/models/order_model.dart';
import 'orders_screen.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.order});

  final OrderModel order;

  TextStyle _style({
    double size = 15,
    FontWeight weight = FontWeight.normal,
    Color color = const Color(0xFF303030),
  }) {
    return GoogleFonts.nunitoSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(label, style: _style(weight: bold ? FontWeight.bold : FontWeight.normal)),
          const Spacer(),
          Text(value, style: _style(weight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 12),
            Row(
              children: [
                const AppBackButton(),
                Expanded(
                  child: Text(
                    '#${order.id}',
                    textAlign: TextAlign.center,
                    style: _style(size: 18, weight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 41),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              'Delivery Address',
              style: _style(size: 18, weight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              order.city,
              style: _style(size: 16, weight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              '${order.details}\n${order.phone}',
              style: _style(size: 13, color: const Color(0xFFA7A7A7)),
            ),
            const SizedBox(height: 8),
            Text(
              'Ordered on ${formatDate(order.createdAt)}',
              style: _style(size: 13, color: const Color(0xFFA7A7A7)),
            ),
            const SizedBox(height: 16),
            const Divider(color: AppColors.border),
            for (final item in order.items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.imageCover,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          width: 56,
                          height: 56,
                          color: AppColors.background,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _style(size: 16, weight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'EGP ${item.price}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text('x${item.count}', style: _style(size: 16)),
                  ],
                ),
              ),
            const Divider(color: AppColors.border),
            const SizedBox(height: 16),
            Text(
              'Payment Summary',
              style: _style(size: 18, weight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _row('Price', 'EGP ${order.itemsPrice}'),
            _row('Delivery Fee', 'EGP ${order.shippingPrice}'),
            _row('Tax', 'EGP ${order.taxPrice}'),
            const Divider(color: AppColors.border),
            _row('Total', 'EGP ${order.totalOrderPrice}', bold: true),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: AppColors.primaryColor,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      order.paymentMethod == 'cash' ? 'Cash on delivery' : order.paymentMethod,
                      style: _style(size: 15, weight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    order.isDelivered
                        ? 'Delivered'
                        : (order.isPaid ? 'Paid' : 'Processing'),
                    style: _style(
                      size: 14,
                      weight: FontWeight.w600,
                      color: order.isDelivered
                          ? const Color(0xFF1BC47D)
                          : AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
