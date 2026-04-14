import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

// ── Local colour constants from Figma (not yet in AppColors) ─────────────────
/// Experience Red — dark burgundy used for solid-selected tab badges.
const Color _kExperienceRed = Color(0xFF9E1B32);

/// Brand red for text / tinted selected badges.
const Color _kRedText = Color(0xFFCC202D);

/// 10-opacity primary tint background.
const Color _kPrimaryTint = Color(0x19CC202D);

/// Grey tint background — unselected filledTint badge.
const Color _kGreyTint = Color(0x66E8E8E8);

/// Figma grey-100 border — outlined unselected badge.
const Color _kGreyBorder = AppColors.grey100;

/// ─────────────────────────────────────────────────────────────────────────────
/// Badge visual style — controls bg, text colour, and border behaviour.
/// ─────────────────────────────────────────────────────────────────────────────
enum AlamedBadgeVariant {
  /// **Selected** → Primary-Tint-10 bg + red text.
  /// **Unselected** → Grey-Tint-40 bg + dark text.
  filledTint,

  /// **Selected** → Experience-Red (#9E1B32) fill + white text.
  /// **Unselected** → Transparent bg + secondary grey text.
  solid,

  /// **Selected** → Primary-Tint-10 bg + red text.
  /// **Unselected** → 1px grey border, transparent bg + dark text.
  outlined,

  /// Always primary red (#CE0E2D) fill + white text.
  /// Used for action CTAs like "Add filters" / "Clear all".
  primary,

  /// Active filter chip: Primary-Tint-10 bg + red text, always selected.
  /// Smaller border-radius (16px). Expects a leading remove/close icon.
  chip,
}

/// Text size tier.
enum AlamedBadgeSize {
  /// 12px Rubik — tab & filter badges.
  sm,

  /// 14px Rubik — category/menu tab badges.
  md,
}

/// ─────────────────────────────────────────────────────────────────────────────
/// A branded badge / filter chip / tab pill — unified Figma badge component.
///
/// ## Variants
/// | `variant`    | Selected state               | Unselected state                |
/// |--------------|------------------------------|---------------------------------|
/// | `filledTint` | Tint bg + red text           | Grey-tint bg + dark text        |
/// | `solid`      | Experience-red fill + white  | Transparent + secondary text    |
/// | `outlined`   | Tint bg + red text           | Grey border + dark text         |
/// | `primary`    | Always primary red + white   | —                               |
/// | `chip`       | Tint bg + red text + icon    | —                               |
///
/// ## Figma specs
/// - Height: 32px, border-radius: 20px (16px for `chip`).
/// - `sm` text: 12px / 1.33 / +0.12; `md` text: 14px / 1.29 / +0.14.
/// - All use Rubik Regular weight.
///
/// Usage:
/// ```dart
/// // Tab badge (solid)
/// AlamedBadge(label: 'Drinks', variant: AlamedBadgeVariant.solid, size: AlamedBadgeSize.md, isSelected: true)
///
/// // Filter badge (outlined)
/// AlamedBadge(label: 'Selected', variant: AlamedBadgeVariant.outlined, isSelected: _selected)
///
/// // Action CTA badge
/// AlamedBadge(label: 'Add filters', variant: AlamedBadgeVariant.primary, leadingSvgPath: 'assets/icons/interactive/ic_add.svg')
///
/// // Active filter chip with remove
/// AlamedBadge(label: 'Coffee', variant: AlamedBadgeVariant.chip, onLeadingTap: () => _remove('Coffee'))
/// ```
class AlamedBadge extends StatelessWidget {
  const AlamedBadge({
    super.key,
    required this.label,
    this.variant = AlamedBadgeVariant.filledTint,
    this.size = AlamedBadgeSize.sm,
    this.isSelected = true,
    this.leadingSvgPath,
    this.leadingIconData,
    this.onTap,
    this.onLeadingTap,
  });

  /// Badge label text.
  final String label;

  /// Visual style variant.
  final AlamedBadgeVariant variant;

  /// Font size tier.
  final AlamedBadgeSize size;

  /// Drives the visual selected/unselected state.
  /// Ignored for `primary` and `chip` variants (always "selected" look).
  final bool isSelected;

  /// Optional SVG asset path for the leading icon slot.
  final String? leadingSvgPath;

  /// Optional Material icon data for the leading icon slot.
  final IconData? leadingIconData;

  /// Tap handler for the whole badge.
  final VoidCallback? onTap;

  /// Tap handler for the leading icon (e.g., remove/close on chips).
  final VoidCallback? onLeadingTap;

  // ── Computed colours ────────────────────────────────────────────────────────

  Color get _backgroundColor {
    return switch (variant) {
      AlamedBadgeVariant.filledTint => isSelected ? _kPrimaryTint : _kGreyTint,
      AlamedBadgeVariant.solid      => isSelected ? _kExperienceRed : Colors.transparent,
      AlamedBadgeVariant.outlined   => isSelected ? _kPrimaryTint : Colors.transparent,
      AlamedBadgeVariant.primary    => AppColors.primary,
      AlamedBadgeVariant.chip       => _kPrimaryTint,
    };
  }

  Color get _textColour {
    return switch (variant) {
      AlamedBadgeVariant.filledTint => isSelected ? _kRedText : AppColors.darkGrey,
      AlamedBadgeVariant.solid      => isSelected ? AppColors.white : AppColors.textSecondary,
      AlamedBadgeVariant.outlined   => isSelected ? _kRedText : AppColors.darkGrey,
      AlamedBadgeVariant.primary    => AppColors.white,
      AlamedBadgeVariant.chip       => _kRedText,
    };
  }

  Border? get _border {
    if (variant == AlamedBadgeVariant.outlined && !isSelected) {
      return Border.all(color: _kGreyBorder);
    }
    return null;
  }

  // ── Sizing ──────────────────────────────────────────────────────────────────

  double get _borderRadius =>
      variant == AlamedBadgeVariant.chip ? 16 : 20;

  double get _fontSize => size == AlamedBadgeSize.sm ? 12 : 14;
  double get _lineHeight => size == AlamedBadgeSize.sm ? 1.33 : 1.29;
  double get _letterSpacing => size == AlamedBadgeSize.sm ? 0.12 : 0.14;

  EdgeInsets get _padding {
    return switch (variant) {
      AlamedBadgeVariant.solid  => const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      AlamedBadgeVariant.chip   => const EdgeInsets.only(top: 4, left: 8, right: 12, bottom: 4),
      AlamedBadgeVariant.primary when (leadingSvgPath != null || leadingIconData != null)
                                => const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      _                         => const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    };
  }

  bool get _hasLeading => leadingSvgPath != null || leadingIconData != null;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 32,
        padding: _padding,
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(_borderRadius),
          border: _border,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Leading icon ────────────────────────────────────────────────
            if (_hasLeading) ...[
              GestureDetector(
                onTap: onLeadingTap,
                child: _buildLeadingIcon(),
              ),
              const SizedBox(width: 4),
            ],

            // ── Label ────────────────────────────────────────────────────────
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w400,
                fontSize: _fontSize,
                height: _lineHeight,
                letterSpacing: _letterSpacing,
                color: _textColour,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeadingIcon() {
    if (leadingSvgPath != null) {
      return SvgPicture.asset(
        leadingSvgPath!,
        width: 16,
        height: 16,
        colorFilter: ColorFilter.mode(_textColour, BlendMode.srcIn),
      );
    }
    if (leadingIconData != null) {
      return Icon(leadingIconData, size: 16, color: _textColour);
    }
    return const SizedBox.shrink();
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// A horizontally scrollable row of [AlamedBadge] tab pills.
///
/// Renders a non-scrollable `Wrap` by default; set [scrollable] = true for
/// the overflowing category tabs (Drinks / Food / Ground / Gallery / Review).
///
/// Usage:
/// ```dart
/// AlamedBadgeRow(
///   labels: ['Drinks', 'Food', 'Ground', 'Gallery', 'Review'],
///   selectedIndex: _tab,
///   onChanged: (i) => setState(() => _tab = i),
///   variant: AlamedBadgeVariant.solid,
///   size: AlamedBadgeSize.md,
///   scrollable: true,
/// )
/// ```
class AlamedBadgeRow extends StatelessWidget {
  const AlamedBadgeRow({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.variant = AlamedBadgeVariant.solid,
    this.size = AlamedBadgeSize.md,
    this.spacing = 4,
    this.scrollable = false,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final AlamedBadgeVariant variant;
  final AlamedBadgeSize size;
  final double spacing;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final badges = labels.asMap().entries.map((e) {
      return AlamedBadge(
        label: e.value,
        variant: variant,
        size: size,
        isSelected: e.key == selectedIndex,
        onTap: () => onChanged(e.key),
      );
    }).toList();

    if (scrollable) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < badges.length; i++) ...[
              badges[i],
              if (i < badges.length - 1) SizedBox(width: spacing),
            ],
          ],
        ),
      );
    }

    return Wrap(spacing: spacing, runSpacing: spacing, children: badges);
  }
}
