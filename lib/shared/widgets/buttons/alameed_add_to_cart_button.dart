import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/buttons/alameed_stepper.dart';

/// Full-width split "Add to Cart" button combining a stepper + CTA + price.
///
/// Specs from Figma:
/// - Height: 56px, full pill shape.
/// - Background: brand red (#CC202D), white text.
/// - Left section: stepper (compact sm size) showing quantity.
/// - Centre: "Add to cart" label — expands.
/// - Right: price (e.g. "JOD 4.50") — right-aligned.
///
/// Usage:
/// ```dart
/// AlamedAddToCartButton(
///   quantity: _qty,
///   price: 'JOD 4.50',
///   onDecrement: () => setState(() => _qty--),
///   onIncrement: () => setState(() => _qty++),
///   onPressed: _addToCart,
///   label: 'Add to cart',
/// )
/// ```
class AlamedAddToCartButton extends StatelessWidget {
  const AlamedAddToCartButton({
    super.key,
    required this.quantity,
    required this.price,
    required this.onDecrement,
    required this.onIncrement,
    required this.onPressed,
    this.label = 'Add to cart',
    this.isLoading = false,
  });

  final int quantity;
  final String price;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onPressed;
  final String label;
  final bool isLoading;

  static const TextStyle _buttonText = TextStyle(
    fontFamily: 'Rubik',
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 20 / 16,
    letterSpacing: -0.08,
    color: AppColors.white,
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        height: 56,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          borderRadius: AppRadius.fullRadius,
          boxShadow: [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 50,
              offset: Offset(0, 15),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm), // 12px
        child: Row(
          children: [
            // ── Quantity stepper (compact sm) ─────────────────────────────
            AlamedStepper(
              value: quantity,
              onDecrement: onDecrement,
              onIncrement: onIncrement,
              size: AlamedStepperSize.sm,
              minValue: 1,
            ),

            // ── Label ─────────────────────────────────────────────────────
            const SizedBox(width: AppSpacing.xs), // 8px
            Expanded(
              child: isLoading
                  ? const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      ),
                    )
                  : Text(
                      label,
                      textAlign: TextAlign.center,
                      style: _buttonText,
                    ),
            ),

            // ── Price ─────────────────────────────────────────────────────
            const SizedBox(width: AppSpacing.xs), // 8px
            Text(
              price,
              textAlign: TextAlign.right,
              style: _buttonText,
            ),
          ],
        ),
      ),
    );
  }
}
