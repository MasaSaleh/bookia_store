import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onSearch});

  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(13, 10, 13, 10),
      child: Row(
        children: [
          const Icon(Icons.menu_book_rounded, color: AppColors.primaryColor),
          const SizedBox(width: 7),
          const Text(
            'Bookia',
            style: TextStyle(fontSize: 22, color: AppColors.darkColor),
          ),
          const Spacer(),
          IconButton(
            onPressed: onSearch,
            icon: const Icon(Icons.search, color: AppColors.darkColor),
          ),
        ],
      ),
    );
  }
}
