import 'package:flutter/material.dart';

/// Al Ameed Coffee — Spacing design token system.
///
/// A 4 px base grid keeps layouts pixel-perfect and consistent.
/// Every padding, gap, margin and layout measurement in the app
/// must reference one of these named constants — never a raw number.
///
/// Usage:
/// ```dart
/// Padding(
///   padding: const EdgeInsets.all(AppSpacing.md),   // 16px
///   child: Gap(AppSpacing.sm),                       // 8px gap
/// )
/// ```
abstract final class AppSpacing {
  // ── Base unit ──────────────────────────────────────────────────────────────
  static const double _base = 4.0;

  // ── Named scale ───────────────────────────────────────────────────────────

  /// 4px — Micro gaps, icon inner padding, hairline separators.
  static const double xs2 = _base * 1;  // 4

  /// 8px — Tight spacing, icon-to-label gaps, dense list items.
  static const double xs = _base * 2;   // 8

  /// 12px — Compact padding, chip/badge padding, small card insets.
  static const double sm = _base * 3;   // 12

  /// 16px — Standard component padding (buttons, inputs, list tiles).
  static const double md = _base * 4;   // 16

  /// 20px — Slightly generous padding, card content insets.
  static const double md2 = _base * 5;  // 20

  /// 24px — Section spacing, generous card padding.
  static const double lg = _base * 6;   // 24

  /// 28px — Large section gutter, modal bottom padding.
  static const double lg2 = _base * 7;  // 28

  /// 32px — Section headers, between major UI groups.
  static const double xl = _base * 8;   // 32

  /// 40px — Between distinct screen sections.
  static const double xl2 = _base * 10; // 40

  /// 48px — Top/bottom of full-bleed sections.
  static const double xxl = _base * 12; // 48

  /// 64px — Hero sections, splash padding, very large whitespace.
  static const double xxxl = _base * 16; // 64

  // ── Semantic aliases ───────────────────────────────────────────────────────
  // Use these in favour of the raw scale where intent is clear.

  /// Standard horizontal screen edge inset (16px).
  static const double screenH = md;

  /// Standard vertical screen edge inset (24px).
  static const double screenV = lg;

  /// Standard gap between stacked cards/sections (16px).
  static const double cardGap = md;

  /// Standard internal card padding (16px).
  static const double cardPadding = md;

  /// Standard button vertical padding (16px).
  static const double buttonV = md;

  /// Standard icon-to-text gap (8px).
  static const double iconGap = xs;

  // ── Convenience EdgeInsets ────────────────────────────────────────────────

  /// Standard screen-edge horizontal padding (left + right = 16px each).
  static const EdgeInsets screenPaddingH = EdgeInsets.symmetric(
    horizontal: screenH,
  );

  /// Standard screen padding (horizontal 16px, vertical 24px).
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: screenH,
    vertical: screenV,
  );

  /// Standard card content padding (all 16px).
  static const EdgeInsets cardInsets = EdgeInsets.all(cardPadding);

  /// Tight list-tile content padding (horizontal 16px, vertical 12px).
  static const EdgeInsets listTileInsets = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
}
