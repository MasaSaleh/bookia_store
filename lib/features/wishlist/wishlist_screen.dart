import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_text_button.dart';
import 'cubit/wishlist_cubit.dart';
import 'cubit/wishlist_state.dart';
import 'widgets/wishlist_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 16),
            child: Text(
              'Wishlist',
              style: TextStyle(
                fontSize: 24,
                height: 1.3,
                letterSpacing: -0.24,
                color: context.palette.text,
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<WishlistCubit, WishlistState>(
              builder: (context, state) {
                final cubit = context.read<WishlistCubit>();
                switch (state) {
                  case WishlistInitial() || WishlistLoading():
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  case WishlistError(:final message):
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
                            onPressed: cubit.loadWishlist,
                          ),
                        ],
                      ),
                    );
                  case WishlistLoaded(:final items):
                    if (items.isEmpty) {
                      return RefreshIndicator(
                        color: AppColors.primaryColor,
                        onRefresh: cubit.loadWishlist,
                        child: ListView(
                          children: [
                            const SizedBox(height: 180),
                            Icon(
                              Icons.bookmark_border,
                              size: 70,
                              color: context.palette.hint,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Your wishlist is empty',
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
                    return RefreshIndicator(
                      color: AppColors.primaryColor,
                      onRefresh: cubit.loadWishlist,
                      child: GridView.builder(
                        padding: const EdgeInsets.fromLTRB(19, 0, 19, 20),
                        itemCount: items.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 160 / 280,
                        ),
                        itemBuilder: (context, index) {
                          final product = items[index];
                          return WishlistCard(
                            product: product,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.productDetailsScreen,
                              arguments: product,
                            ),
                            onRemove: () async {
                              final messenger = ScaffoldMessenger.of(context);
                              final message = await cubit.toggle(product);
                              messenger
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(content: Text(message)),
                                );
                            },
                          );
                        },
                      ),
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
