import 'package:flutter/material.dart';

import '../../../core/theme/app_palette.dart';
import '../../home/data/models/product_model.dart';

class WishlistCard extends StatelessWidget {
  const WishlistCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onRemove,
  });

  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final price = product.priceAfterDiscount ?? product.price;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: context.palette.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.network(
                    product.imageCover,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: context.palette.background,
                      child: const Icon(Icons.image_not_supported_outlined),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 18, color: context.palette.text),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'EGP $price',
                    style: TextStyle(
                      fontSize: 16,
                      color: context.palette.text,
                    ),
                  ),
                ),
                InkWell(
                  onTap: onRemove,
                  customBorder: const CircleBorder(),
                  child: Icon(
                    Icons.highlight_off,
                    size: 24,
                    color: context.palette.text,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
