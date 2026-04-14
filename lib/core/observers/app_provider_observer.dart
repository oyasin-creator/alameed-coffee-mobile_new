import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

/// A global [ProviderObserver] that logs every provider lifecycle event.
///
/// Why a ProviderObserver?
/// - It gives us a single, centralised place to intercept ALL state changes
///   without polluting individual providers with logging concerns.
/// - In production you can swap [Logger] for Crashlytics / Sentry breadcrumbs
///   by simply injecting a different [Logger] instance.
/// - The observer is registered only once in [ProviderScope], so there is zero
///   risk of duplicate listeners.
final class AppProviderObserver extends ProviderObserver {
  AppProviderObserver({Logger? logger})
      : _log = logger ??
            Logger(
              printer: PrettyPrinter(
                methodCount: 0,
                errorMethodCount: 8,
                lineLength: 80,
                colors: true,
                printEmojis: true,
              ),
              level: kDebugMode ? Level.debug : Level.warning,
            );

  final Logger _log;

  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    _log.d('📦 Provider ADDED | ${_name(provider)} → $value');
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    _log.d('🗑️  Provider DISPOSED | ${_name(provider)}');
  }

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    _log.d(
      '🔄 Provider UPDATED | ${_name(provider)}\n'
      '   prev → $previousValue\n'
      '   next → $newValue',
    );
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    _log.e(
      '❌ Provider FAILED | ${_name(provider)}',
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Extracts a human-readable name from the provider, falling back to its
  /// runtime type when no explicit name was set.
  String _name(ProviderBase<Object?> provider) =>
      provider.name ?? provider.runtimeType.toString();
}
