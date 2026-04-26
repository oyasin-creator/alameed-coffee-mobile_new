import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

/// A branded toggle switch matching the Al Ameed Figma design.
///
/// Specs from Figma:
/// - Total container: 40×24.
/// - Track: 40×16 (centred vertically — occupies top:4 to bottom:4),
///   grey-100 bg (#E8E8E8), 1px grey-200 (#D0D1D0) border, radius 8.
/// - Thumb: 24×24 circle, shadow (rgba(56,56,98,0.25), blur 4, offset 0 1).
///   • Off: white fill + 1px grey-100 border, positioned x=0.
///   • On:  brand red fill, no border, positioned x=16 (40-24).
///
/// Usage:
/// ```dart
/// AlameedToggle(
///   value: _enabled,
///   onChanged: (v) => setState(() => _enabled = v),
/// )
/// ```
class AlameedToggle extends StatelessWidget {
  const AlameedToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  static const List<BoxShadow> _thumbShadow = [
    BoxShadow(
      color: Color(0x3F565662),
      blurRadius: 4,
      offset: Offset(0, 1),
      spreadRadius: -1,
    ),
  ];

  // Track dimensions
  static const double _trackW = 40;
  static const double _trackH = 16;

  // Thumb dimensions
  static const double _thumbD = 24;

  // Total container height = thumb diameter
  static const double _containerH = _thumbD;
  static const double _containerW = _trackW;

  // Thumb travel: trackWidth - thumbDiameter = 40 - 24 = 16
  static const double _thumbMaxOffset = _trackW - _thumbD; // 16px

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: SizedBox(
        width: _containerW,
        height: _containerH,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // ── Track ────────────────────────────────────────────────────
            Positioned(
              top: (_containerH - _trackH) / 2, // centres track at y=4
              left: 0,
              right: 0,
              child: Container(
                height: _trackH,
                decoration: BoxDecoration(
                  color: AppColors.grey100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.grey200),
                ),
              ),
            ),

            // ── Thumb ────────────────────────────────────────────────────
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: value ? _thumbMaxOffset : 0,
              top: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _thumbD,
                height: _thumbD,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: value ? AppColors.primary : AppColors.white,
                  border: value
                      ? null
                      : Border.all(color: AppColors.grey100),
                  boxShadow: _thumbShadow,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
