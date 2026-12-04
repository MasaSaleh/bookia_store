import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';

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
          Text(
            'Bookia',
            style: TextStyle(fontSize: 22, color: context.palette.text),
          ),
          const Spacer(),
          IconButton(
            onPressed: onSearch,
            icon: Icon(Icons.search, color: context.palette.text),
          ),
        ],
      ),
    );
  }
}
