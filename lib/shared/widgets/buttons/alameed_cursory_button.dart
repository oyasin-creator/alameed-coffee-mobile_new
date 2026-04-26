import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_text_styles.dart';

/// Visual variant for cursory (filter/tag) buttons.
enum AlameedCursoryButtonVariant {
  /// Light grey background, secondary text.
  grey,

  /// Dark grey background, white text.
  dark,

  /// Disabled: 40% opacity grey, secondary text.
  disabled,
}

/// Small pill-shaped filter or tag button.
///
/// Three variants: grey, dark, disabled. Optionally shows a leading SVG icon.
class AlameedCursoryButton extends StatelessWidget {
  const AlameedCursoryButton({
    super.key,
    this.label,
    this.iconPath,
    this.onPressed,
    this.variant = AlameedCursoryButtonVariant.grey,
  });

  /// Icon-only factory — renders a 32×32 pill with just an icon.
  const AlameedCursoryButton.iconOnly({
    super.key,
    required this.iconPath,
    this.onPressed,
    this.variant = AlameedCursoryButtonVariant.grey,
  }) : label = null;

  final String? label;
  final String? iconPath;
  final VoidCallback? onPressed;
  final AlameedCursoryButtonVariant variant;

  Color get _bgColor => switch (variant) {
        AlameedCursoryButtonVariant.grey     => AppColors.grey100,
        AlameedCursoryButtonVariant.dark     => AppColors.darkGrey,
        AlameedCursoryButtonVariant.disabled => const Color(0x66E8E8E8),
      };

  Color get _textColor => switch (variant) {
        AlameedCursoryButtonVariant.grey     => AppColors.textSecondary,
        AlameedCursoryButtonVariant.dark     => AppColors.white,
        AlameedCursoryButtonVariant.disabled => AppColors.textSecondary,
      };

  @override
  Widget build(BuildContext context) {
    final bool hasLabel = label != null && label!.isNotEmpty;

    return GestureDetector(
      onTap: variant == AlameedCursoryButtonVariant.disabled ? null : onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: AppRadius.fullRadius,
        ),
        child: Padding(
          padding: hasLabel
              ? const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs2,
                )
              : const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.xs,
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
                if (hasLabel) const SizedBox(width: AppSpacing.xs),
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
