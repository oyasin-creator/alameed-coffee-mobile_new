import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:alameed_coffee_mobile_new/core/observers/app_provider_observer.dart';
import 'package:alameed_coffee_mobile_new/core/routing/app_router.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_theme.dart';

/// Application entry point.
///
/// Design decisions:
/// - [ProviderScope] wraps everything so that Riverpod can intercept the
///   widget tree top-level — this is mandatory for hooks and ref.watch to work.
/// - [AppProviderObserver] is injected once here; it requires no manual setup
///   in individual providers.
/// - We keep [main] async-ready: add `WidgetsFlutterBinding.ensureInitialized()`
///   and any async init (e.g. Firebase, SharedPreferences) before [runApp].
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ProviderScope(
      observers: [AppProviderObserver()],
      child: const AppRoot(),
    ),
  );
}

/// Root widget that wires the router and theme.
///
/// Extends [ConsumerWidget] so it can read the [appRouterProvider] directly
/// from the Riverpod container — keeping the router itself a provider means
/// it is lazy, testable, and can be overridden in tests.
class AppRoot extends ConsumerWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GoRouter router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Al Ameed Coffee',
      debugShowCheckedModeBanner: false,

      // --- Theme ---
      theme: AppTheme.light,
      themeMode: ThemeMode.light, // Alameed is light-only by design

      // --- Router ---
      routerConfig: router,

      // --- Localizations ---
      // Uncomment once flutter gen-l10n has been run:
      // localizationsDelegates: AppLocalizations.localizationsDelegates,
      // supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
