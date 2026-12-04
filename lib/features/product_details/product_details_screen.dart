import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_back_button.dart';
import '../../core/widgets/app_text_button.dart';
import '../cart/cubit/cart_cubit.dart';
import '../home/data/models/product_model.dart';
import '../wishlist/cubit/wishlist_cubit.dart';
import '../wishlist/cubit/wishlist_state.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _isAdding = false;

  void _show(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _addToCart() async {
    setState(() => _isAdding = true);
    final message = await context.read<CartCubit>().addToCart(
          widget.product.id,
        );
    if (!mounted) return;
    setState(() => _isAdding = false);
    _show(message);
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final price = product.priceAfterDiscount ?? product.price;
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              child: Row(
                children: [
                  const AppBackButton(),
                  const Spacer(),
                  BlocBuilder<WishlistCubit, WishlistState>(
                    builder: (context, _) {
                      final wishlist = context.read<WishlistCubit>();
                      final isSaved = wishlist.isInWishlist(product.id);
                      return IconButton(
                        onPressed: () async =>
                            _show(await wishlist.toggle(product)),
                        icon: Icon(
                          isSaved ? Icons.bookmark : Icons.bookmark_border,
                          color: isSaved
                              ? AppColors.primaryColor
                              : context.palette.text,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: Image.network(
                        product.imageCover,
                        width: 183,
                        height: 271,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          width: 183,
                          height: 271,
                          color: context.palette.border,
                          child: const Icon(Icons.image_not_supported_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      product.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        height: 1.4,
                        color: context.palette.text,
                      ),
                    ),
                    Text(
                      product.categoryName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.99,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      product.description,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.85,
                        color: context.palette.text,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 22, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'EGP $price',
                      style: TextStyle(
                        fontSize: 24,
                        color: context.palette.text,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 212,
                    child: AppTextButton(
                      text: 'Add To Cart',
                      fontSize: 20,
                      backgroundColor: context.palette.text,
                      textColor: context.palette.surface,
                      isLoading: _isAdding,
                      onPressed: _addToCart,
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
