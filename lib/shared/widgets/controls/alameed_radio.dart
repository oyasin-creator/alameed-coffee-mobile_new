import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

/// Size variant for the radio button.
enum AlameedRadioSize {
  /// 24×24px — default.
  large,

  /// 20×20px — used in denser lists.
  small,
}

/// A branded radio button matching the Al Ameed Figma design.
///
/// Specs from Figma:
/// - Large (24×24): 2px red border + 16×16 red inner dot when selected.
/// - Small (20×20): 2px red border + 12×12 red inner dot when selected.
/// - Unselected: Grey-Tint-40 bg + 1px grey-100 border.
///
/// Works identically to Flutter's [Radio<T>] — compare [value] to [groupValue].
///
/// Usage:
/// ```dart
/// AlameedRadio<String>(
///   value: 'delivery',
///   groupValue: _selected,
///   onChanged: (v) => setState(() => _selected = v!),
/// )
/// ```
class AlameedRadio<T> extends StatelessWidget {
  const AlameedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.size = AlameedRadioSize.large,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  final AlameedRadioSize size;

  bool get _isSelected => value == groupValue;

  static const Color _greyBg = Color(0x66E8E8E8); // Grey-Tint-40

  @override
  Widget build(BuildContext context) {
    final double outer = size == AlameedRadioSize.large ? 24.0 : 20.0;
    final double inner = size == AlameedRadioSize.large ? 16.0 : 12.0;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: outer,
        height: outer,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isSelected ? AppColors.white : _greyBg,
          border: Border.all(
            color: _isSelected ? AppColors.primary : AppColors.grey100,
            width: _isSelected ? 2 : 1,
          ),
        ),
        child: _isSelected
            ? Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: inner,
                  height: inner,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
