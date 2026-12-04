import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_text_button.dart';
import 'cubit/cart_cubit.dart';
import 'cubit/cart_state.dart';
import 'widgets/cart_item_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void _show(BuildContext context, String? message) {
    if (message == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: AppColors.error),
      );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 16),
            child: Text(
              'My Cart',
              style: TextStyle(
                fontSize: 24,
                height: 1.3,
                letterSpacing: -0.24,
                color: context.palette.text,
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                final cubit = context.read<CartCubit>();
                switch (state) {
                  case CartInitial() || CartLoading():
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  case CartError(:final message):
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
                            onPressed: cubit.loadCart,
                          ),
                        ],
                      ),
                    );
                  case CartLoaded(:final cart, :final updatingProductId):
                    if (cart.items.isEmpty) {
                      return RefreshIndicator(
                        color: AppColors.primaryColor,
                        onRefresh: cubit.loadCart,
                        child: ListView(
                          children: [
                            const SizedBox(height: 180),
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 70,
                              color: context.palette.hint,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Your cart is empty',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20,
                                color: context.palette.subText,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return Column(
                      children: [
                        Expanded(
                          child: RefreshIndicator(
                            color: AppColors.primaryColor,
                            onRefresh: cubit.loadCart,
                            child: ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              itemCount: cart.items.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final item = cart.items[index];
                                return CartItemCard(
                                  item: item,
                                  isUpdating:
                                      updatingProductId == item.productId,
                                  onIncrease: () async => _show(
                                    context,
                                    await cubit.updateCount(
                                      item.productId,
                                      item.count + 1,
                                    ),
                                  ),
                                  onDecrease: () async => _show(
                                    context,
                                    await cubit.updateCount(
                                      item.productId,
                                      item.count - 1,
                                    ),
                                  ),
                                  onRemove: () async => _show(
                                    context,
                                    await cubit.removeItem(item.productId),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(39, 16, 39, 16),
                          child: Row(
                            children: [
                              Text(
                                'Total:',
                                style: GoogleFonts.nunitoSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: context.palette.subText,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'EGP ${cart.totalCartPrice}',
                                style: GoogleFonts.nunitoSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: context.palette.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                          child: AppTextButton(
                            text: 'Checkout',
                            fontSize: 20,
                            onPressed: () => Navigator.pushNamed(
                              context,
                              AppRoutes.placeOrderScreen,
                            ),
                          ),
                        ),
                      ],
                    );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
