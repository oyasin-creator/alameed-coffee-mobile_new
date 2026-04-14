import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_text_styles.dart';

/// Size variant for the quantity stepper.
enum AlamedStepperSize {
  /// Compact inline style — transparent background, height 32.
  /// Used inline inside other components (e.g. cart items).
  sm,

  /// Medium standalone — grey pill, height 40, width 100, shadow.
  md,

  /// Large standalone — grey pill, height 56, width 120, shadow.
  lg,
}

/// Quantity stepper — decrement / count / increment.
///
/// Specs from Figma:
/// - [sm]: height 32, padding h8/v18, transparent with grey-40 tint bg,
///   icons 16×16, count in SizedBox(32).
/// - [md]: height 40, width 100, grey bg, shadow, icons 20×20.
/// - [lg]: height 56, width 120, grey bg, shadow, icons 20×20.
/// - Font: Rubik Medium 16px / 20px lh / -0.08 ls (dark grey text).
/// - Icons: ic_minus.svg, ic_add.svg.
///
/// Usage:
/// ```dart
/// AlamedStepper(
///   value: _qty,
///   onDecrement: () => setState(() => _qty--),
///   onIncrement: () => setState(() => _qty++),
/// )
/// AlamedStepper(size: AlamedStepperSize.lg, value: _qty, ...)
/// ```
class AlamedStepper extends StatelessWidget {
  const AlamedStepper({
    super.key,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
    this.size = AlamedStepperSize.md,
    this.minValue = 1,
    this.maxValue = 99,
  });

  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final AlamedStepperSize size;
  final int minValue;
  final int maxValue;

  static const String _iconMinus = 'assets/icons/interactive/ic_minus.svg';
  static const String _iconAdd   = 'assets/icons/interactive/ic_add.svg';

  double get _height => switch (size) {
        AlamedStepperSize.sm => 32,
        AlamedStepperSize.md => 40,
        AlamedStepperSize.lg => 56,
      };

  double? get _width => switch (size) {
        AlamedStepperSize.sm => null,    // intrinsic
        AlamedStepperSize.md => 112,     // 16+16 pad + 20+32+20 content = 104; +8 breathing room
        AlamedStepperSize.lg => 128,     // same icons, larger container
      };

  double get _iconSize => switch (size) {
        AlamedStepperSize.sm => 16,
        AlamedStepperSize.md => 20,
        AlamedStepperSize.lg => 20,
      };

  Color get _bgColor => switch (size) {
        AlamedStepperSize.sm => const Color(0x66E8E8E8), // Grey-Tint-40
        AlamedStepperSize.md => AppColors.grey100,
        AlamedStepperSize.lg => AppColors.grey100,
      };

  List<BoxShadow> get _shadows => size == AlamedStepperSize.sm
      ? const []
      : const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 50,
            offset: Offset(0, 15),
          ),
        ];

  EdgeInsets get _padding => switch (size) {
        AlamedStepperSize.sm => const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,  // 8px
            vertical: 18,
          ),
        AlamedStepperSize.md => const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,  // 16px
            vertical: 18,
          ),
        AlamedStepperSize.lg => const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,  // 16px
            vertical: 18,
          ),
      };

  @override
  Widget build(BuildContext context) {
    final bool canDecrement = value > minValue;
    final bool canIncrement = value < maxValue;

    return Container(
      height: _height,
      width: _width,
      padding: _padding,
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: AppRadius.fullRadius,
        boxShadow: _shadows,
      ),
      child: Row(
        mainAxisAlignment: size == AlamedStepperSize.sm
            ? MainAxisAlignment.start
            : MainAxisAlignment.spaceBetween,
        children: [
          // Decrement
          GestureDetector(
            onTap: canDecrement ? onDecrement : null,
            child: SvgPicture.asset(
              _iconMinus,
              width: _iconSize,
              height: _iconSize,
              colorFilter: ColorFilter.mode(
                canDecrement
                    ? AppColors.textPrimary
                    : AppColors.textTertiary,
                BlendMode.srcIn,
              ),
            ),
          ),

          // Count
          SizedBox(
            width: 32,
            child: Text(
              value.toString(),
              textAlign: TextAlign.center,
              style: AppTextStyles.m.copyWith(
                color: AppColors.darkGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Increment
          GestureDetector(
            onTap: canIncrement ? onIncrement : null,
            child: SvgPicture.asset(
              _iconAdd,
              width: _iconSize,
              height: _iconSize,
              colorFilter: ColorFilter.mode(
                canIncrement
                    ? AppColors.textPrimary
                    : AppColors.textTertiary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
