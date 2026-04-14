import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:alameed_coffee_mobile_new/features/auth/presentation/pages/login_page.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/pages/otp_page.dart';
import 'package:alameed_coffee_mobile_new/features/home/presentation/pages/home_page.dart';
import 'package:alameed_coffee_mobile_new/shared/gallery/component_gallery_page.dart';

part 'app_router.g.dart';

// ---------------------------------------------------------------------------
// Route name constants
// Centralising names avoids magic strings scattered across the codebase and
// enables IDE-assisted refactoring.
// ---------------------------------------------------------------------------
abstract final class AppRoutes {
  static const String login   = '/login';
  static const String otp     = '/otp';
  static const String home    = '/';
  static const String gallery = '/gallery';
}

// ---------------------------------------------------------------------------
// The router is itself a Riverpod provider.
//
// WHY a provider?
//   1. It can read other providers (e.g. authStateProvider for redirect logic)
//      via [ref] without needing a GlobalKey or BuildContext.
//   2. It is testable — you can override it in widget tests trivially:
//         overrides: [appRouterProvider.overrideWithValue(mockRouter)]
//   3. It is lazy: the router is created only when the app first reads it.
//
// The annotation @Riverpod(keepAlive: true) ensures the router is never
// disposed while the app is running (it must persist across navigations).
// ---------------------------------------------------------------------------
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // In a real app you would watch an auth-state provider here and use a
  // [redirect] callback to protect routes declaratively.
  //
  // Example:
  //   final authState = ref.watch(authStateProvider);
  //   final isAuthenticated = authState.valueOrNull?.isAuthenticated ?? false;

  return GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    routes: [
      // ── Public ────────────────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        name: 'otp',
        // Strongly typed extras via GoRouterState.extra
        builder: (context, state) {
          final phone = state.extra as String? ?? '';
          return OtpPage(phoneNumber: phone);
        },
      ),

      // ── Protected ─────────────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),

      // ── Dev / Design ──────────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.gallery,
        name: 'gallery',
        builder: (context, state) => const ComponentGalleryPage(),
      ),
    ],

    // ── Global error page ─────────────────────────────────────────────
    errorBuilder: (context, state) => _RouterErrorPage(state.error),

    // ── Auth redirect ─────────────────────────────────────────────────
    // redirect: (context, state) {
    //   if (!isAuthenticated && state.matchedLocation != AppRoutes.login) {
    //     return AppRoutes.login;
    //   }
    //   return null; // no redirect
    // },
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
