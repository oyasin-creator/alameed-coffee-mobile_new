import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A branded checkbox matching the Al Ameed Figma design.
///
/// Specs from Figma:
/// - Size: 24×24, border radius 4px.
/// - Unselected: Grey-Tint-40 (#66E8E8E8) bg, 1px grey-100 (#E8E8E8) border.
/// - Selected: Red (#E51937) fill, radius 4px, white check icon 16×16.
///
/// Behaves like Flutter's [Checkbox] — [value] drives the visual state.
///
/// Usage:
/// ```dart
/// AlamedCheckbox(
///   value: _checked,
///   onChanged: (v) => setState(() => _checked = v ?? false),
/// )
/// ```
class AlamedCheckbox extends StatelessWidget {
  const AlamedCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;

  static const Color _redSelected  = Color(0xFFE51937);
  static const Color _greyBg       = Color(0x66E8E8E8); // Grey-Tint-40
  static const Color _greyBorder   = Color(0xFFE8E8E8); // Grey-100
  static const String _checkIcon   = 'assets/icons/interactive/ic_check_on.svg';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: value ? _redSelected : _greyBg,
          borderRadius: BorderRadius.circular(4),
          border: value
              ? null
              : Border.all(color: _greyBorder),
        ),
        child: value
            ? Center(
                child: SvgPicture.asset(
                  _checkIcon,
                  width: 16,
                  height: 16,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
