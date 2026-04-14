import 'package:flutter/material.dart';


/// Size variant for the radio button.
enum AlamedRadioSize {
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
/// - Selected colour: #E51937 (Figma brand red for input controls).
///
/// Works identically to Flutter's [Radio<T>] — compare [value] to [groupValue].
///
/// Usage:
/// ```dart
/// AlamedRadio<String>(
///   value: 'delivery',
///   groupValue: _selected,
///   onChanged: (v) => setState(() => _selected = v!),
/// )
/// ```
class AlamedRadio<T> extends StatelessWidget {
  const AlamedRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.size = AlamedRadioSize.large,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;
  final AlamedRadioSize size;

  bool get _isSelected => value == groupValue;

  // ── Figma control red — #E51937 ─────────────────────────────────────────
  static const Color _redSelected = Color(0xFFE51937);
  static const Color _greyBg     = Color(0x66E8E8E8); // Grey-Tint-40
  static const Color _greyBorder = Color(0xFFE8E8E8); // Grey-100

  @override
  Widget build(BuildContext context) {
    final double outer = size == AlamedRadioSize.large ? 24.0 : 20.0;
    final double inner = size == AlamedRadioSize.large ? 16.0 : 12.0;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: outer,
        height: outer,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isSelected ? Colors.white : _greyBg,
          border: Border.all(
            color: _isSelected ? _redSelected : _greyBorder,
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
                    color: _redSelected,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
