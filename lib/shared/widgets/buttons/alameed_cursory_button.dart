import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_text_styles.dart';

/// Visual variant for cursory (filter/tag) buttons.
enum AlamedCursoryButtonVariant {
  /// Light grey background (#E8E8E8), secondary text.
  grey,

  /// Dark grey background (#2E2F2E), white text.
  dark,

  /// Disabled: 40% opacity grey, secondary text.
  disabled,
}

/// Small pill-shaped filter or tag button.
///
/// Specs from Figma:
/// - Padding: horizontal 16px / vertical 4px.
/// - Border radius: pill (80).
/// - Height: intrinsic (32px icon-only).
/// - Font: Rubik Medium 16px.
///
/// Three variants: grey, dark, disabled.
/// Optionally shows a leading SVG icon.
///
/// Usage:
/// ```dart
/// AlamedCursoryButton(label: 'Check', onPressed: _check)
/// AlamedCursoryButton(
///   label: 'Check',
///   iconPath: 'assets/icons/interactive/ic_check_on.svg',
///   variant: AlamedCursoryButtonVariant.dark,
///   onPressed: _check,
/// )
/// AlamedCursoryButton.iconOnly(
///   iconPath: 'assets/icons/interactive/ic_arrow_down.svg',
/// )
/// ```
class AlamedCursoryButton extends StatelessWidget {
  const AlamedCursoryButton({
    super.key,
    this.label,
    this.iconPath,
    this.onPressed,
    this.variant = AlamedCursoryButtonVariant.grey,
  });

  /// Icon-only factory — renders a 32×32 pill with just an icon.
  const AlamedCursoryButton.iconOnly({
    super.key,
    required this.iconPath,
    this.onPressed,
    this.variant = AlamedCursoryButtonVariant.grey,
  }) : label = null;

  final String? label;
  final String? iconPath;
  final VoidCallback? onPressed;
  final AlamedCursoryButtonVariant variant;

  Color get _bgColor => switch (variant) {
        AlamedCursoryButtonVariant.grey     => AppColors.grey100,
        AlamedCursoryButtonVariant.dark     => AppColors.darkGrey,
        AlamedCursoryButtonVariant.disabled => const Color(0x66E8E8E8),
      };

  Color get _textColor => switch (variant) {
        AlamedCursoryButtonVariant.grey     => AppColors.textSecondary,
        AlamedCursoryButtonVariant.dark     => AppColors.white,
        AlamedCursoryButtonVariant.disabled => AppColors.textSecondary,
      };

  @override
  Widget build(BuildContext context) {
    final bool hasLabel = label != null && label!.isNotEmpty;

    return GestureDetector(
      onTap: variant == AlamedCursoryButtonVariant.disabled ? null : onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: AppRadius.fullRadius,
        ),
        child: Padding(
          padding: hasLabel
              ? const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md, // 16px
                  vertical: AppSpacing.xs2,  // 4px
                )
              : const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs, // 8px
                  vertical: AppSpacing.xs,   // 8px → makes 32px icon container
                ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconPath != null) ...[
                SvgPicture.asset(
                  iconPath!,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(_textColor, BlendMode.srcIn),
                ),
                if (hasLabel) const SizedBox(width: AppSpacing.xs), // 8px
              ],
              if (hasLabel)
                Text(
                  label!,
                  style: AppTextStyles.m.copyWith(
                    color: _textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
