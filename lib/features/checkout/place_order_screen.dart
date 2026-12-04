import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_back_button.dart';
import '../../core/widgets/app_text_button.dart';
import '../../core/widgets/app_text_form_field.dart';
import '../cart/cubit/cart_cubit.dart';
import '../cart/cubit/cart_state.dart';
import 'cubit/place_order_cubit.dart';
import 'cubit/place_order_state.dart';

class PlaceOrderScreen extends StatefulWidget {
  const PlaceOrderScreen({super.key});

  @override
  State<PlaceOrderScreen> createState() => _PlaceOrderScreenState();
}

class _PlaceOrderScreenState extends State<PlaceOrderScreen> {
  static const _governorates = [
    'Cairo',
    'Giza',
    'Alexandria',
    'Qalyubia',
    'Dakahlia',
    'Sharqia',
    'Gharbia',
    'Monufia',
    'Beheira',
    'Ismailia',
    'Suez',
    'Port Said',
    'Faiyum',
    'Minya',
    'Asyut',
    'Sohag',
    'Luxor',
    'Aswan',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _governorate;

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String? _required(String? value, String field) {
    if ((value ?? '').trim().isEmpty) return '$field is required';
    return null;
  }

  void _submit(String cartId) {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<PlaceOrderCubit>().placeOrder(
          cartId: cartId,
          name: _nameController.text.trim(),
          address: _addressController.text.trim(),
          phone: _phoneController.text.trim(),
          city: _governorate!,
        );
  }

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartState = context.watch<CartCubit>().state;
    final cart = cartState is CartLoaded ? cartState.cart : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocConsumer<PlaceOrderCubit, PlaceOrderState>(
          listener: (context, state) {
            if (state is PlaceOrderSuccess) {
              context.read<CartCubit>().loadCart();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.congratsScreen,
                (route) => false,
              );
            } else if (state is PlaceOrderError) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
            }
          },
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 12),
                          const AppBackButton(),
                          const SizedBox(height: 24),
                          const Text(
                            'Place Your Order',
                            style: TextStyle(
                              fontSize: 30,
                              height: 1.3,
                              letterSpacing: -0.3,
                              color: AppColors.darkColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Please enter your delivery details to complete your order.',
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: AppColors.gray,
                            ),
                          ),
                          const SizedBox(height: 28),
                          AppTextFormField(
                            hintText: 'Full Name',
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            validator: (v) => _required(v, 'Full name'),
                          ),
                          const SizedBox(height: 12),
                          AppTextFormField(
                            hintText: 'Address',
                            controller: _addressController,
                            textInputAction: TextInputAction.next,
                            validator: (v) => _required(v, 'Address'),
                          ),
                          const SizedBox(height: 12),
                          AppTextFormField(
                            hintText: 'Phone',
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            validator: (v) => _required(v, 'Phone'),
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            initialValue: _governorate,
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.gray,
                            ),
                            dropdownColor: AppColors.white,
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.darkColor,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Governorate',
                              hintStyle: const TextStyle(
                                fontSize: 15,
                                color: AppColors.gray,
                              ),
                              filled: true,
                              fillColor: AppColors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 18,
                              ),
                              enabledBorder: _border(AppColors.border),
                              focusedBorder: _border(AppColors.primaryColor),
                              errorBorder: _border(AppColors.error),
                              focusedErrorBorder: _border(AppColors.error),
                            ),
                            items: _governorates
                                .map(
                                  (g) => DropdownMenuItem(
                                    value: g,
                                    child: Text(g),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _governorate = value),
                            validator: (v) =>
                                v == null ? 'Governorate is required' : null,
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(39, 8, 39, 14),
                    child: Row(
                      children: [
                        Text(
                          'Total:',
                          style: GoogleFonts.nunitoSans(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF808080),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'EGP ${cart?.totalCartPrice ?? 0}',
                          style: GoogleFonts.nunitoSans(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF303030),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
                    child: AppTextButton(
                      text: 'Submit Order',
                      fontSize: 20,
                      isLoading: state is PlaceOrderLoading,
                      onPressed: cart == null || cart.items.isEmpty
                          ? null
                          : () => _submit(cart.cartId),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
