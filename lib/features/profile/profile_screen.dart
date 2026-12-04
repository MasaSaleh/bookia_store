import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/helpers/cache_helper.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../auth/data/repo/auth_repo.dart';
import '../cart/cubit/cart_cubit.dart';
import '../wishlist/cubit/wishlist_cubit.dart';
import 'widgets/profile_menu_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    context.read<CartCubit>().reset();
    context.read<WishlistCubit>().reset();
    await AuthRepo().logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.onBoardingScreen,
      (route) => false,
    );
  }

  Future<void> _open(String route, {Object? arguments}) async {
    await Navigator.pushNamed(context, route, arguments: arguments);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final name = CacheHelper.userName ?? '';
    final email = CacheHelper.userEmail ?? '';
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 8),
          Row(
            children: [
              const SizedBox(width: 48),
              const Expanded(
                child: Text(
                  'Profile',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    height: 1.3,
                    color: AppColors.darkColor,
                  ),
                ),
              ),
              IconButton(
                onPressed: _logout,
                icon: const Icon(Icons.logout, color: AppColors.darkColor),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: const Color(0xFFD9D9D9),
                child: Text(
                  name.isEmpty ? '?' : name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 32,
                    color: AppColors.darkColor,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        color: AppColors.darkColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.darkGray,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          ProfileMenuItem(
            title: 'My Orders',
            onTap: () => _open(AppRoutes.ordersScreen),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            title: 'Edit Profile',
            onTap: () => _open(AppRoutes.editProfileScreen),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            title: 'Reset Password',
            onTap: () => _open(AppRoutes.changePasswordScreen),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            title: 'FAQ',
            onTap: () => _open(AppRoutes.infoScreen, arguments: 'FAQ'),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            title: 'Contact Us',
            onTap: () => _open(AppRoutes.infoScreen, arguments: 'Contact Us'),
          ),
          const SizedBox(height: 12),
          ProfileMenuItem(
            title: 'Privacy & Terms',
            onTap: () =>
                _open(AppRoutes.infoScreen, arguments: 'Privacy & Terms'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
