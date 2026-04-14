import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import 'package:alameed_coffee_mobile_new/core/extensions/context_extensions.dart';
import 'package:alameed_coffee_mobile_new/core/routing/app_router.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/controllers/auth_controller.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/state/auth_state.dart';

/// Login screen — collects the user's phone number and requests an OTP.
///
/// Extends [ConsumerStatefulWidget] because we need:
///   1. [ref] to read/watch the [authControllerProvider].
///   2. Local [TextEditingController] lifecycle (dispose).
///
/// Pattern-matching on [AuthState] drives the entire UI — no nullable booleans.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref
        .read(authControllerProvider.notifier)
        .requestOtp(_phoneController.text);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    // React to state changes (navigation, errors).
    ref.listen(authControllerProvider, (_, next) {
      switch (next) {
        case AuthOtpSent(:final phoneNumber):
          context.push(AppRoutes.otp, extra: phoneNumber);
        case AuthError(:final message):
          context.showErrorSnackBar(message);
        case AuthAuthenticated():
          context.go(AppRoutes.home);
        default:
          break;
      }
    });

    final isLoading = authState is AuthLoading;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Logo / branding ──────────────────────────────────────
                Icon(
                  Icons.coffee,
                  size: 72,
                  color: context.colorScheme.primary,
                ),
                const Gap(16),
                Text(
                  'Al Ameed Coffee',
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(8),
                Text(
                  'Enter your phone number to continue',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(40),

                // ── Phone field ───────────────────────────────────────────
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.phone_outlined),
                    hintText: '+966 5X XXX XXXX',
                    labelText: 'Phone Number',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }
                    return null;
                  },
                ),
                const Gap(24),

                // ── Submit button ─────────────────────────────────────────
                FilledButton(
                  onPressed: isLoading ? null : _submit,
                  child: isLoading
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Send OTP'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
