import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';

/// A segmented 2-tab toggle used for Delivery / Pick Up mode selection.
///
/// Specs from Figma:
/// - Container: height 48, padding 4, radius 24, grey border + tint bg.
/// - Active pill: brand red (#CC202D), radius 44, white text.
/// - Inactive pill: transparent, dark grey text.
/// - Font: Rubik Regular 14px / 1.29 lh / +0.14 ls.
///
/// Supports any number of tabs with even widths.
///
/// Usage:
/// ```dart
/// AlamedToggleTab(
///   tabs: const ['Delivery', 'Pick Up'],
///   selectedIndex: _selectedIndex,
///   onChanged: (i) => setState(() => _selectedIndex = i),
/// )
/// ```
class AlamedToggleTab extends StatelessWidget {
  const AlamedToggleTab({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
    this.tabWidth = 94,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  /// Width of each tab pill. Default 94px (matches Figma 2-tab design).
  final double tabWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(AppSpacing.xs2), // 4px
      decoration: BoxDecoration(
        color: const Color(0x66E8E8E8), // Grey-Tint-40
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.grey100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabs.length, (index) {
          final bool isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onChanged(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              width: tabWidth,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(44),
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, // 16px
                vertical: AppSpacing.xs2,  // 4px
              ),
              child: Text(
                tabs[index],
                style: TextStyle(
                  fontFamily: 'Rubik',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  height: 18 / 14,
                  letterSpacing: 0.14,
                  color: isSelected ? AppColors.white : AppColors.textPrimary,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
