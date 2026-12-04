import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_text_button.dart';
import '../cart/cubit/cart_cubit.dart';
import 'cubit/home_cubit.dart';
import 'cubit/home_state.dart';
import 'widgets/home_header.dart';
import 'widgets/home_slider.dart';
import 'widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _addToCart(BuildContext context, String productId) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = await context.read<CartCubit>().addToCart(productId);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          HomeHeader(
            onSearch: () =>
                Navigator.pushNamed(context, AppRoutes.searchScreen),
          ),
          Expanded(
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                switch (state) {
                  case HomeLoading():
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  case HomeError(:final message):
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
                                context.read<HomeCubit>().loadHome(),
                          ),
                        ],
                      ),
                    );
                  case HomeSuccess(:final products, :final categories):
                    return RefreshIndicator(
                      color: AppColors.primaryColor,
                      onRefresh: () => context.read<HomeCubit>().loadHome(),
                      child: CustomScrollView(
                        slivers: [
                          SliverToBoxAdapter(
                            child: HomeSlider(categories: categories),
                          ),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(19, 24, 19, 16),
                              child: Text(
                                'Best Seller',
                                style: TextStyle(
                                  fontSize: 24,
                                  height: 1.3,
                                  letterSpacing: -0.24,
                                  color: context.palette.text,
                                ),
                              ),
                            ),
                          ),
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(19, 0, 19, 20),
                            sliver: SliverGrid.builder(
                              itemCount: products.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 11,
                                crossAxisSpacing: 10,
                                childAspectRatio: 163 / 281,
                              ),
                              itemBuilder: (context, index) => ProductCard(
                                product: products[index],
                                onAdd: () =>
                                    _addToCart(context, products[index].id),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.productDetailsScreen,
                                  arguments: products[index],
                                ),
                              ),
                            ),
                          ),
                        ],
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
