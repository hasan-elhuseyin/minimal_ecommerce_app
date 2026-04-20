import 'package:flutter/material.dart';

/// A simple welcome screen shown before the shopping interface.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onStartShopping});

  final VoidCallback onStartShopping;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  color: theme.colorScheme.onPrimaryContainer,
                  size: 36,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Minimal E-Commerce App',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Hasan Elhüseyin, Mobile Project\n'
                'A clean Flutter project that loads real products, supports search, favorites, and a simple cart.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF6B7280),
                  height: 1.45,
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: onStartShopping,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Start Shopping'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
