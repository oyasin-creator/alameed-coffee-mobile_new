import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import 'package:alameed_coffee_mobile_new/core/extensions/context_extensions.dart';
import 'package:alameed_coffee_mobile_new/core/routing/app_router.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/controllers/auth_controller.dart';
import 'package:alameed_coffee_mobile_new/features/auth/presentation/state/auth_state.dart';

/// OTP verification screen.
///
/// Accepts [phoneNumber] injected via GoRouter's strongly-typed [extra].
class OtpPage extends ConsumerStatefulWidget {
  const OtpPage({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  ConsumerState<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends ConsumerState<OtpPage> {
  final _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(authControllerProvider.notifier).verifyOtp(
          phoneNumber: widget.phoneNumber,
          otp: _otpController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    ref.listen(authControllerProvider, (_, next) {
      switch (next) {
        case AuthAuthenticated():
          context.go(AppRoutes.home);
        case AuthError(:final message):
          context.showErrorSnackBar(message);
        default:
          break;
      }
    });

    final isLoading = authState is AuthLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Enter the code sent to\n${widget.phoneNumber}',
                  style: context.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const Gap(32),
                TextFormField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineSmall,
                  decoration: const InputDecoration(
                    hintText: '------',
                    counterText: '',
                  ),
                  validator: (v) =>
                      (v == null || v.length < 4) ? 'Enter a valid OTP' : null,
                ),
                const Gap(24),
                FilledButton(
                  onPressed: isLoading ? null : _verify,
                  child: isLoading
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Verify'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
