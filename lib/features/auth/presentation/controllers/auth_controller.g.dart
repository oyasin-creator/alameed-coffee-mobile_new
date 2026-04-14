// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$authControllerHash() => r'6dd5092a0eae64982f7ab5f3dca21c2a0fd41381';

/// The AuthController is the mediator between the UI and the domain layer.
///
/// It uses the new [Notifier] API (@riverpod annotation → Notifier subclass).
/// Why NOT [StateNotifier]?
///   - StateNotifier is legacy and requires manual state.copyWith chains.
///   - [Notifier] from riverpod_generator 2.x is the official replacement.
///   - [build()] replaces the constructor — it runs inside the Riverpod
///     container, so [ref] is available for reading other providers.
///
/// The controller:
///   1. Reads use-cases from the Riverpod container (not constructed directly).
///   2. Transitions between [AuthState] variants.
///   3. Never imports widgets or BuildContext.
///
/// Copied from [AuthController].
@ProviderFor(AuthController)
final authControllerProvider =
    AutoDisposeNotifierProvider<AuthController, AuthState>.internal(
  AuthController.new,
  name: r'authControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthController = AutoDisposeNotifier<AuthState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
