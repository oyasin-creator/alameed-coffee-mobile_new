import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Data model
// ─────────────────────────────────────────────────────────────────────────────

/// A single tappable tab entry — leading SVG icon + label.
class AlamedNavItem {
  const AlamedNavItem({
    required this.label,
    required this.svgAsset,
  });

  final String label;

  /// Path to a 24×24 SVG in `assets/icons/bottom_nav_bar/`.
  final String svgAsset;
}

/// Default 4 tappable tabs.
/// The centre **Scan** slot is handled by the floating FAB, not a tab item.
const List<AlamedNavItem> kDefaultNavItems = [
  AlamedNavItem(
    label: 'Home',
    svgAsset: 'assets/icons/bottom_nav_bar/ic_home.svg',
  ),
  AlamedNavItem(
    label: 'Order',
    svgAsset: 'assets/icons/bottom_nav_bar/ic_order.svg',
  ),
  AlamedNavItem(
    label: 'Rewards',
    svgAsset: 'assets/icons/bottom_nav_bar/ic_rewards.svg',
  ),
  AlamedNavItem(
    label: 'Tiers',
    svgAsset: 'assets/icons/bottom_nav_bar/ic_tiers.svg',
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// AlamedBottomNavBar
// ─────────────────────────────────────────────────────────────────────────────

/// Al Ameed branded bottom navigation bar — pixel-perfect Figma replica.
///
/// ## Layout (matches screenshot)
///
/// ```
/// ┌──────── 141px outer (gradient: transparent→50%white→solid) ──────────┐
/// │                        [● FAB 56×56 red]                              │
/// │  ┌── white pill (full-width minus 20px padding, h:80, r:24) ───────┐  │
/// │  │ [Home] [Order] [  Scan  ] [Rewards] [Tiers]                     │  │
/// │  └──────────────────────────────────────────────────────────────────┘  │
/// └──────────────────────────────────────────────────────────────────────┘
/// ```
///
/// **Positioning maths:**
/// - Outer height = 141 px
/// - Pill: `bottom:16, left:20, right:20, height:80`
/// - Pill top from outer top = 141 − 16 − 80 = **45 px**
/// - FAB rises 27 px above pill top → `top = 45 − 27 = 18 px`
/// - FAB centre-x = screen centre = Scan slot centre (3rd of 5 equal slots) ✓
///
/// [currentIndex] maps 0→Home, 1→Order, 2→Rewards, 3→Tiers.
/// [onFabTap] handles the Scan action independently.
class AlamedBottomNavBar extends StatelessWidget {
  const AlamedBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
    this.onFabTap,
    this.items = kDefaultNavItems,
    this.fabSvgAsset = 'assets/icons/bottom_nav_bar/ic_qr.svg',
    this.scanLabel = 'Scan',
  });

  /// 0-based index among the 4 real tabs.
  final int currentIndex;

  /// Called when a real tab is tapped.
  final ValueChanged<int> onTabChanged;

  /// Called when the floating Scan FAB is tapped.
  final VoidCallback? onFabTap;

  /// Exactly 4 nav items  (2 left of Scan + 2 right of Scan).
  final List<AlamedNavItem> items;

  /// SVG asset for the FAB icon.
  final String fabSvgAsset;

  /// Label shown in the centre Scan slot of the pill.
  final String scanLabel;

  // ── Layout constants (from Figma) ─────────────────────────────────────────
  static const double _outerH = 141;
  static const double _pillH = 80;
  static const double _pillBot = 16; // pill bottom from outer bottom
  static const double _pillL = 20;
  static const double _pillR = 20;
  static const double _fabSize = 56;
  static const double _fabRise = 27; // FAB rises this far above pill top

  // pillTop (from outer top) = 141 − 16 − 80 = 45
  // fabTop  (from outer top) = 45 − 27 = 18
  static const double _fabTopFromOuterTop =
      _outerH - _pillBot - _pillH - _fabRise; // = 18 px

  // ── Colour tokens ─────────────────────────────────────────────────────────
  static const Color _selected = Color(0xFFCC202D); // Primary red
  static const Color _unselected = Color(0xFF666766); // Secondary grey

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _outerH,
      child: Stack(
        // clipBehavior: Clip.none is intentional — the FAB may protrude above
        // the outer SizedBox if the content above this widget is also white.
        clipBehavior: Clip.none,
        children: [
          // ① Gradient overlay (transparent→50%white→solid, top→bottom)
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(0.50, 0.00),
                  end: Alignment(0.50, 0.95),
                  colors: [
                    Color(0x00FFFFFF), // transparent white
                    Color(0x80FFFFFF), // 50 % white
                    Colors.white, // opaque
                  ],
                ),
              ),
            ),
          ),

          // ② Full-width pill at the bottom
          Positioned(
            bottom: _pillBot,
            left: _pillL,
            right: _pillR,
            height: _pillH,
            child: _NavPill(
              items: items,
              currentIndex: currentIndex,
              onTabChanged: onTabChanged,
              scanLabel: scanLabel,
              selected: _selected,
              unselected: _unselected,
            ),
          ),

          // ③ Floating Scan FAB — centred on screen, 18 px from outer top.
          //    Centre-x = screen centre = 3rd-of-5 slot centre ✓
          Positioned(
            top: _fabTopFromOuterTop,
            left: 0,
            right: 0,
            child: Center(
              child: _ScanFab(
                svgAsset: fabSvgAsset,
                size: _fabSize,
                onTap: onFabTap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _NavPill — white rounded card with five equal slots
// ─────────────────────────────────────────────────────────────────────────────

class _NavPill extends StatelessWidget {
  const _NavPill({
    required this.items,
    required this.currentIndex,
    required this.onTabChanged,
    required this.scanLabel,
    required this.selected,
    required this.unselected,
  });

  final List<AlamedNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTabChanged;
  final String scanLabel;
  final Color selected;
  final Color unselected;

  @override
  Widget build(BuildContext context) {
    // Split items into left-of-scan (indices 0,1) and right-of-scan (2,3).
    final int mid = items.length ~/ 2; // 2
    final leftItems = items.sublist(0, mid);
    final rightItems = items.sublist(mid);

    return Container(
      height: 80,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x07000000),
            blurRadius: 52,
            offset: Offset(0, -5),
          ),
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 50,
            offset: Offset(0, 15),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left tabs: Home (0) · Order (1)
          ...leftItems.asMap().entries.map((e) => Expanded(
                child: _TabSlot(
                  item: e.value,
                  globalIndex: e.key,
                  isSelected: e.key == currentIndex,
                  selected: selected,
                  unselected: unselected,
                  onTap: () => onTabChanged(e.key),
                ),
              )),

          // Centre: Scan label only — the FAB floats above as its visual icon.
          Expanded(
            child: _ScanSlot(label: scanLabel, colour: unselected),
          ),

          // Right tabs: Rewards (2) · Tiers (3)
          ...rightItems.asMap().entries.map((e) {
            final int idx = mid + e.key; // 2, 3
            return Expanded(
              child: _TabSlot(
                item: e.value,
                globalIndex: idx,
                isSelected: idx == currentIndex,
                selected: selected,
                unselected: unselected,
                onTap: () => onTabChanged(idx),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _TabSlot — single tappable tab cell (icon + label, pinned to bottom)
// ─────────────────────────────────────────────────────────────────────────────

class _TabSlot extends StatelessWidget {
  const _TabSlot({
    required this.item,
    required this.globalIndex,
    required this.isSelected,
    required this.selected,
    required this.unselected,
    required this.onTap,
  });

  final AlamedNavItem item;
  final int globalIndex;
  final bool isSelected;
  final Color selected;
  final Color unselected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color colour = isSelected ? selected : unselected;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 80,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon with animated colour switch
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: SvgPicture.asset(
                  item.svgAsset,
                  key: ValueKey('${item.svgAsset}_$isSelected'),
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(colour, BlendMode.srcIn),
                ),
              ),
              const SizedBox(height: 8),
              // Label with animated colour
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontFamily: 'Rubik',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  height: 1.33,
                  letterSpacing: 0.12,
                  color: colour,
                ),
                child: Text(item.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _ScanSlot — centre pill cell; shows ONLY the "Scan" text at the bottom.
// The red FAB floating above the pill visually acts as the icon for this slot.
// ─────────────────────────────────────────────────────────────────────────────

class _ScanSlot extends StatelessWidget {
  const _ScanSlot({required this.label, required this.colour});

  final String label;
  final Color colour;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Rubik',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                height: 1.33,
                letterSpacing: 0.12,
                color: colour,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _ScanFab — red circular FAB; floats above the centre of the pill
// ─────────────────────────────────────────────────────────────────────────────

class _ScanFab extends StatelessWidget {
  const _ScanFab({
    required this.svgAsset,
    required this.size,
    this.onTap,
  });

  final String svgAsset;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: AppColors.primary, // #CC202D
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x33CC202D),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: SvgPicture.asset(
          svgAsset,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ),
    );
  }
}
