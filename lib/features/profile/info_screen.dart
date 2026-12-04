import 'package:flutter/material.dart';

import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_back_button.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key, required this.title});

  final String title;

  static const Map<String, List<(String, String)>> _content = {
    'FAQ': [
      (
        'How do I place an order?',
        'Add products to your cart, open the Cart tab, tap Checkout and fill in your delivery details.'
      ),
      (
        'How do I pay?',
        'Orders are paid in cash on delivery.'
      ),
      (
        'Where can I see my orders?',
        'Open Profile, then My Orders.'
      ),
      (
        'How do I save a product for later?',
        'Tap the bookmark icon on any product to add it to your Wishlist.'
      ),
    ],
    'Contact Us': [
      ('Email', 'support@bookia.app'),
      ('Working hours', 'Every day from 9 AM to 9 PM.'),
    ],
    'Privacy & Terms': [
      (
        'Your data',
        'We use your name, email and phone only to manage your account and deliver your orders.'
      ),
      (
        'Your account',
        'You can update your profile or change your password at any time from the Profile tab.'
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final items = _content[title] ?? const [];
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          children: [
            const SizedBox(height: 12),
            Row(
              children: [
                const AppBackButton(),
                Expanded(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      color: context.palette.text,
                    ),
                  ),
                ),
                const SizedBox(width: 41),
              ],
            ),
            const SizedBox(height: 24),
            for (final (heading, body) in items) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.palette.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: context.palette.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heading,
                      style: TextStyle(
                        fontSize: 18,
                        color: context.palette.text,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      body,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: context.palette.subText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
