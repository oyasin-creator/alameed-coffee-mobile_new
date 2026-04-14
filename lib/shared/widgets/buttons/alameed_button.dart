import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_text_styles.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Enums
// ─────────────────────────────────────────────────────────────────────────────

/// Which brand colour the button uses.
enum AlamedButtonVariant {
  /// Alameed brand red — #CC202D.
  primary,

  /// Experience red — #9E1B32 (darker, used for destructive/experience CTAs).
  experienceRed,
}

/// Visual style of the button.
enum AlamedButtonStyle {
  /// Solid filled background with elevation shadow.
  filled,

  /// White background with a coloured border.
  outlined,

  /// No background, no border — text-only.
  ghost,
}

// ─────────────────────────────────────────────────────────────────────────────
// AlamedButton — full-width pill CTA (height 56, border-radius 80/pill)
// ─────────────────────────────────────────────────────────────────────────────

/// The primary call-to-action button used across the Al Ameed app.
///
/// Specs from Figma:
/// - Height: 56px
/// - Border radius: full pill (radius 80)
/// - Font: Rubik Medium 16px / 20px lh / -0.08 ls
/// - Padding: horizontal 8px, vertical 18px
///
/// Usage:
/// ```dart
/// AlamedButton(
///   label: 'Place Order',
///   onPressed: _placeOrder,
/// )
/// AlamedButton(
///   label: 'Place Order',
///   style: AlamedButtonStyle.outlined,
///   variant: AlamedButtonVariant.experienceRed,
///   onPressed: _placeOrder,
/// )
/// ```
class AlamedButton extends StatelessWidget {
  const AlamedButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AlamedButtonVariant.primary,
    this.style = AlamedButtonStyle.filled,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.width = double.infinity,
  });

  final String label;
  final VoidCallback? onPressed;
  final AlamedButtonVariant variant;
  final AlamedButtonStyle style;

  /// Optional SVG asset path for an icon on the left (e.g. 'assets/icons/interactive/ic_add.svg').
  final String? leadingIcon;

  /// Optional SVG asset path for an icon on the right.
  final String? trailingIcon;

  final bool isLoading;
  final double width;

  bool get _isDisabled => onPressed == null || isLoading;

  // ── Colours resolved by variant & state ──────────────────────────────────

  Color get _brandColor => switch (variant) {
        AlamedButtonVariant.primary        => const Color(0xFFCC202D),
        AlamedButtonVariant.experienceRed  => const Color(0xFF9E1B32),
      };

  Color get _bgColor {
    if (_isDisabled) {
      return switch (style) {
        AlamedButtonStyle.filled    => _brandColor.withValues(alpha: 0.10),
        AlamedButtonStyle.outlined  => Colors.transparent,
        AlamedButtonStyle.ghost     => Colors.transparent,
      };
    }
    return switch (style) {
      AlamedButtonStyle.filled    => _brandColor,
      AlamedButtonStyle.outlined  => AppColors.white,
      AlamedButtonStyle.ghost     => Colors.transparent,
    };
  }

  Color get _textColor {
    if (_isDisabled) return _brandColor.withValues(alpha: 0.50);
    return switch (style) {
      AlamedButtonStyle.filled    => AppColors.white,
      AlamedButtonStyle.outlined  => _brandColor,
      AlamedButtonStyle.ghost     => _brandColor,
    };
  }

  BorderSide get _border {
    if (style == AlamedButtonStyle.outlined) {
      return BorderSide(
        color: _isDisabled
            ? _brandColor.withValues(alpha: 0.50)
            : _brandColor,
      );
    }
    return BorderSide.none;
  }

  List<BoxShadow> get _shadows {
    if (_isDisabled || style != AlamedButtonStyle.filled) return const [];
    return const [
      BoxShadow(
        color: Color(0x14000000),
        blurRadius: 50,
        offset: Offset(0, 15),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isDisabled ? null : onPressed,
      child: SizedBox(
        width: width,
        height: 56,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _bgColor,
            borderRadius: AppRadius.fullRadius,
            border: style != AlamedButtonStyle.filled
                ? Border.fromBorderSide(_border)
                : null,
            boxShadow: _shadows,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: 18,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leadingIcon != null) ...[
                  SvgPicture.asset(
                    leadingIcon!,
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(_textColor, BlendMode.srcIn),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
                if (isLoading)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _textColor,
                    ),
                  )
                else
                  Text(
                    label,
                    style: AppTextStyles.m.copyWith(
                      color: _textColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  SvgPicture.asset(
                    trailingIcon!,
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(_textColor, BlendMode.srcIn),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
