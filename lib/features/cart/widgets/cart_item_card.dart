import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../data/models/cart_model.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.item,
    required this.isUpdating,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  final CartItemModel item;
  final bool isUpdating;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  Widget _counterButton(
    BuildContext context,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: isUpdating ? null : onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: context.palette.border.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 18, color: context.palette.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.palette.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item.imageCover,
              width: 94,
              height: 106,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 94,
                height: 106,
                color: context.palette.background,
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 18,
                          color: context.palette.text,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: isUpdating ? null : onRemove,
                      customBorder: const CircleBorder(),
                      child: Icon(
                        Icons.highlight_off,
                        size: 24,
                        color: context.palette.text,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'EGP ${item.price}',
                  style: TextStyle(
                    fontSize: 16,
                    color: context.palette.text,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    _counterButton(context, Icons.add, onIncrease),
                    SizedBox(
                      width: 44,
                      child: isUpdating
                          ? const Center(
                              child: SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            )
                          : Text(
                              item.count.toString().padLeft(2, '0'),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.nunitoSans(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.9,
                                color: context.palette.text,
                              ),
                            ),
                    ),
                    _counterButton(context, Icons.remove, onDecrease),
                    const Spacer(),
                    Text(
                      'EGP ${item.total}',
                      style: TextStyle(
                        fontSize: 16,
                        color: context.palette.text,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
