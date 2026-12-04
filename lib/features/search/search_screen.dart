import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_back_button.dart';
import '../../core/widgets/app_text_button.dart';
import '../cart/cubit/cart_cubit.dart';
import '../wishlist/cubit/wishlist_cubit.dart';
import '../wishlist/cubit/wishlist_state.dart';
import 'cubit/search_cubit.dart';
import 'cubit/search_state.dart';
import 'widgets/search_product_card.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  void _show(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 12, 24, 0),
              child: AppBackButton(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(21, 20, 21, 16),
              child: TextField(
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: context.read<SearchCubit>().search,
                style: TextStyle(
                  fontSize: 15,
                  color: context.palette.text,
                ),
                decoration: InputDecoration(
                  hintText: 'Search Store',
                  hintStyle: TextStyle(
                    fontSize: 15,
                    color: context.palette.subText,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: context.palette.text,
                  ),
                  filled: true,
                  fillColor: context.palette.surface,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: context.palette.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  switch (state) {
                    case SearchLoading():
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      );
                    case SearchError(:final message):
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
                              onPressed: () =>
                                  context.read<SearchCubit>().loadProducts(),
                            ),
                          ],
                        ),
                      );
                    case SearchLoaded(:final results):
                      if (results.isEmpty) {
                        return Center(
                          child: Text(
                            'No results found',
                            style: TextStyle(
                              fontSize: 18,
                              color: context.palette.subText,
                            ),
                          ),
                        );
                      }
                      return BlocBuilder<WishlistCubit, WishlistState>(
                        builder: (context, _) {
                          final wishlist = context.read<WishlistCubit>();
                          return GridView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                            itemCount: results.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 14,
                              childAspectRatio: 160 / 275,
                            ),
                            itemBuilder: (context, index) {
                              final product = results[index];
                              return SearchProductCard(
                                product: product,
                                isBookmarked:
                                    wishlist.isInWishlist(product.id),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.productDetailsScreen,
                                  arguments: product,
                                ),
                                onBookmark: () async => _show(
                                  context,
                                  await wishlist.toggle(product),
                                ),
                                onBuy: () async => _show(
                                  context,
                                  await context
                                      .read<CartCubit>()
                                      .addToCart(product.id),
                                ),
                              );
                            },
                          );
                        },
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
