import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_text_styles.dart';

/// Size variant for the quantity stepper.
enum AlameedStepperSize {
  /// Compact inline style — transparent background, height 32.
  sm,

  /// Medium standalone — grey pill, height 40, shadow.
  md,

  /// Large standalone — grey pill, height 56, shadow.
  lg,
}

/// Quantity stepper — decrement / count / increment.
class AlameedStepper extends StatelessWidget {
  const AlameedStepper({
    super.key,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
    this.size = AlameedStepperSize.md,
    this.minValue = 1,
    this.maxValue = 99,
  });

  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final AlameedStepperSize size;
  final int minValue;
  final int maxValue;

  static const String _iconMinus = 'assets/icons/interactive/ic_minus.svg';
  static const String _iconAdd   = 'assets/icons/interactive/ic_add.svg';

  double get _height => switch (size) {
        AlameedStepperSize.sm => 32,
        AlameedStepperSize.md => 40,
        AlameedStepperSize.lg => 56,
      };

  double? get _width => switch (size) {
        AlameedStepperSize.sm => null,
        AlameedStepperSize.md => 112,
        AlameedStepperSize.lg => 128,
      };

  double get _iconSize => switch (size) {
        AlameedStepperSize.sm => 16,
        AlameedStepperSize.md => 20,
        AlameedStepperSize.lg => 20,
      };

  Color get _bgColor => switch (size) {
        AlameedStepperSize.sm => const Color(0x66E8E8E8),
        AlameedStepperSize.md => AppColors.grey100,
        AlameedStepperSize.lg => AppColors.grey100,
      };

  List<BoxShadow> get _shadows => size == AlameedStepperSize.sm
      ? const []
      : const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 50,
            offset: Offset(0, 15),
          ),
        ];

  EdgeInsets get _padding => switch (size) {
        AlameedStepperSize.sm => const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: 18,
          ),
        AlameedStepperSize.md => const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 18,
          ),
        AlameedStepperSize.lg => const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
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
        mainAxisAlignment: size == AlameedStepperSize.sm
            ? MainAxisAlignment.start
            : MainAxisAlignment.spaceBetween,
        children: [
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
