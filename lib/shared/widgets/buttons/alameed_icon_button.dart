import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';

/// Visual variant for the circular icon button.
enum AlameedIconButtonVariant {
  /// Solid brand red — deeper red used for icon buttons in Figma.
  primary,

  /// Semi-transparent grey — Grey-Tint-40.
  grey,

  /// Semi-transparent white — White-Tint-40. Used over image/gradient backgrounds.
  glass,
}

/// Circular 44×44 icon-only button.
///
/// Specs from Figma:
/// - Size: 44×44, padding 10px all.
/// - Border radius: full circle.
/// - Icon size: 24×24.
class AlameedIconButton extends StatelessWidget {
  const AlameedIconButton({
    super.key,
    required this.iconPath,
    this.onPressed,
    this.variant = AlameedIconButtonVariant.primary,
    this.size = 44,
    this.iconSize = 24,
  });

  final String iconPath;
  final VoidCallback? onPressed;
  final AlameedIconButtonVariant variant;

  /// Container size. Default 44px.
  final double size;

  /// Icon size. Default 24px.
  final double iconSize;

  Color get _bgColor => switch (variant) {
        AlameedIconButtonVariant.primary => const Color(0xFFB21532),
        AlameedIconButtonVariant.grey    => const Color(0x66E8E8E8),
        AlameedIconButtonVariant.glass   =>
          Colors.white.withValues(alpha: 0.40),
      };

  Color get _iconColor => switch (variant) {
        AlameedIconButtonVariant.primary => AppColors.white,
        AlameedIconButtonVariant.grey    => AppColors.textPrimary,
        AlameedIconButtonVariant.glass   => AppColors.white,
      };

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all((size - iconSize) / 2),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: AppRadius.fullRadius,
        ),
        child: SvgPicture.asset(
          iconPath,
          width: iconSize,
          height: iconSize,
          colorFilter: ColorFilter.mode(_iconColor, BlendMode.srcIn),
        ),
      ),
    );
  }
}
