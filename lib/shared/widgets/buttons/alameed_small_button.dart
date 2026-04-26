import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';

/// Variant colour for small action buttons.
enum AlameedSmallButtonVariant {
  /// Al Ameed brand red — sourced from [AppColors.primary].
  primary,

  /// Experience red — deeper red for destructive/experience CTAs.
  experienceRed,
}

/// Compact pill-shaped action button — used for quick actions like "Reorder".
///
/// Specs from Figma:
/// - Label + icon: height auto, horizontal 8px / vertical 4px, radius 16.
/// - Icon-only: 24×24 or 28×28, radius 16.
/// - Font: Rubik Regular 12px / 16px lh / +0.12 ls (XS scale).
/// - Elevated (shadow) variant available.
class AlameedSmallButton extends StatelessWidget {
  const AlameedSmallButton({
    super.key,
    this.label,
    required this.iconPath,
    this.onPressed,
    this.variant = AlameedSmallButtonVariant.primary,
    this.elevated = false,
    this.size = 24,
  });

  /// Creates an icon-only variant (no label).
  const AlameedSmallButton.iconOnly({
    super.key,
    required this.iconPath,
    this.onPressed,
    this.variant = AlameedSmallButtonVariant.primary,
    this.elevated = false,
    this.size = 24,
  }) : label = null;

  final String? label;
  final String iconPath;
  final VoidCallback? onPressed;
  final AlameedSmallButtonVariant variant;

  /// When true, adds the Figma elevation shadow (blurRadius 8, offset 0,4).
  final bool elevated;

  /// Icon container size — 24 (default) or 28 (large).
  final double size;

  Color get _color => switch (variant) {
        AlameedSmallButtonVariant.primary       => AppColors.primary,
        AlameedSmallButtonVariant.experienceRed => AppColors.experienceRed,
      };

  List<BoxShadow> get _shadows => elevated
      ? const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ]
      : const [];

  @override
  Widget build(BuildContext context) {
    final bool hasLabel = label != null && label!.isNotEmpty;
    final double iconSize = hasLabel ? 12.0 : size;

    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _color,
          borderRadius: AppRadius.lgRadius,
          boxShadow: _shadows,
        ),
        child: Padding(
          padding: hasLabel
              ? const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.xs2,
                )
              : EdgeInsets.all((size - iconSize) / 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                iconPath,
                width: iconSize,
                height: iconSize,
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
              if (hasLabel) ...[
                const SizedBox(width: AppSpacing.xs2),
                Text(
                  label!,
                  style: const TextStyle(
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    height: 16 / 12,
                    letterSpacing: 0.12,
                    color: AppColors.white,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
