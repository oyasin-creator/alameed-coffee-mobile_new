import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:alameed_coffee_mobile_new/core/config/env.dart';
import 'package:alameed_coffee_mobile_new/dev/gallery/component_gallery_page.dart';
import 'package:alameed_coffee_mobile_new/features/home/presentation/pages/home_page.dart';

part 'app_router.g.dart';

// ---------------------------------------------------------------------------
// Route name constants
// ---------------------------------------------------------------------------
abstract final class AppRoutes {
  // Protected
  static const String home = '/';

  // Dev-only
  static const String gallery = '/dev/gallery';
}

// ---------------------------------------------------------------------------
// The router is itself a Riverpod provider.
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: kDebugMode,
    routes: [
      // ── Main ──────────────────────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),

      // ── Dev / Design (debug flavours only) ────────────────────────────
      if (Env.current.isDebug)
        GoRoute(
          path: AppRoutes.gallery,
          name: 'gallery',
          builder: (context, state) => const ComponentGalleryPage(),
        ),
    ],

    // ── Global error page ─────────────────────────────────────────────
    errorBuilder: (context, state) => _RouterErrorPage(state.error),
  );
}

// ---------------------------------------------------------------------------
// Minimal error page shown when an unknown route is requested.
// ---------------------------------------------------------------------------
class _RouterErrorPage extends StatelessWidget {
  const _RouterErrorPage(this.error);

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              error?.toString() ?? 'Unknown route',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}
