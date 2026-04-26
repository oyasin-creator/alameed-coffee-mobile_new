import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/shared/widgets/buttons/alameed_stepper.dart';

/// Full-width split "Add to Cart" button combining a stepper + CTA + price.
///
/// Specs from Figma:
/// - Height: 56px, full pill shape.
/// - Background: brand red ([AppColors.primary]), white text.
/// - Left: stepper (compact sm) showing quantity.
/// - Centre: label — expands.
/// - Right: price — right-aligned.
class AlameedAddToCartButton extends StatelessWidget {
  const AlameedAddToCartButton({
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
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: Row(
          children: [
            AlameedStepper(
              value: quantity,
              onDecrement: onDecrement,
              onIncrement: onIncrement,
              size: AlameedStepperSize.sm,
              minValue: 1,
            ),
            const SizedBox(width: AppSpacing.xs),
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
            const SizedBox(width: AppSpacing.xs),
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
