import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import 'package:alameed_coffee_mobile_new/core/extensions/context_extensions.dart';
import 'package:alameed_coffee_mobile_new/core/routing/app_router.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/controllers/auth_controller.dart';

/// Placeholder home screen — replace with your actual feature shell.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Al Ameed Coffee'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_outlined),
            tooltip: 'Sign out',
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).signOut();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 80,
              color: context.colorScheme.primary,
            ),
            const Gap(16),
            Text(
              '🎉 Architecture is ready!',
              style: context.textTheme.headlineSmall,
            ),
            const Gap(8),
            Text(
              'Start building your features here.',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            const Gap(24),
            FilledButton.icon(
              icon: const Icon(Icons.widgets_outlined),
              label: const Text('Component Gallery'),
              onPressed: () => context.go(AppRoutes.gallery),
            ),
          ],
        ),
      ),
    );
  }
}
