import 'package:flutter/material.dart';

/// Al Ameed Coffee — Complete colour design token system.
///
/// Every colour in the app must come from here.
/// Features never hardcode hex values.
abstract final class AppColors {
  // ── Brand Primary ─────────────────────────────────────────────────────────
  /// Alameed brand red — used for primary actions and brand identity.
  static const Color primary = Color(0xFFCE0E2D);

  /// Darker burgundy-red used for pressed / experience states on primary CTAs.
  static const Color experienceRed = Color(0xFF9E1B32);

  /// Dark grey — used for surfaces and dark UI elements.
  static const Color darkGrey = Color(0xFF2E2F2E);

  // ── Brand Gradient ────────────────────────────────────────────────────────
  /// Burgundy-to-orange gradient start (brand primary red).
  static const Color gradientStart = Color(0xFFCE0E2D);

  /// Burgundy-to-orange gradient mid point.
  static const Color gradientMid = Color(0xFFFA6428);

  /// Burgundy-to-orange gradient end (bright orange).
  static const Color gradientEnd = Color(0xFFFFA028);

  /// The brand signature gradient — used for intelligent layer highlights.
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gradientStart, gradientMid, gradientEnd],
    stops: [0.0, 0.55, 1.0],
  );

  /// Vertical brand gradient (for card backgrounds etc.)
  static const LinearGradient brandGradientVertical = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [gradientStart, gradientEnd],
  );

  // ── Secondary Palette ─────────────────────────────────────────────────────
  /// Teal accent — Secondary 01.
  static const Color secondary01 = Color(0xFF3AB9BB);

  /// Lime/yellow-green — Secondary 02.
  static const Color secondary02 = Color(0xFFBBD902);

  /// Bright orange — Secondary 03. Used for actionable items.
  static const Color secondary03 = Color(0xFFFFA028);

  /// Deep orange — Secondary 04.
  static const Color secondary04 = Color(0xFFFA6428);

  /// Dark blue-grey — Secondary 05.
  static const Color secondary05 = Color(0xFF3C5566);

  /// Amber — Secondary 06.
  static const Color secondary06 = Color(0xFFEC8600);

  // ── Text Colours ──────────────────────────────────────────────────────────
  /// Primary text — near-black dark grey.
  static const Color textPrimary = Color(0xFF2E2F2E);

  /// Secondary text — medium grey.
  static const Color textSecondary = Color(0xFF666766);

  /// Tertiary text — light grey.
  static const Color textTertiary = Color(0xFF8F8F8F);

  /// White text — for use on dark/coloured backgrounds.
  static const Color textWhite = Color(0xFFFFFFFF);

  /// Alameed brand red — for brand-coloured text/icons.
  static const Color textBrand = Color(0xFFCE0E2D);

  // ── Grey Scale ────────────────────────────────────────────────────────────
  static const Color grey900 = Color(0xFF3F403F);
  static const Color grey800 = Color(0xFF535353);
  static const Color grey700 = Color(0xFF666766);
  static const Color grey600 = Color(0xFF7A7B7A);
  static const Color grey500 = Color(0xFF8F8F8F);
  static const Color grey400 = Color(0xFFA4A4A4);
  static const Color grey300 = Color(0xFFBABABA);
  static const Color grey200 = Color(0xFFD0D1D0);
  static const Color grey100 = Color(0xFFE8E8E8);

  // ── Semantic / System ─────────────────────────────────────────────────────
  static const Color success = Color(0xFF3AB9BB); // teal
  static const Color warning = Color(0xFFEC8600); // amber
  static const Color error   = Color(0xFFCE0E2D); // brand red
  static const Color info    = Color(0xFF3C5566); // dark blue-grey

  // ── Surface ───────────────────────────────────────────────────────────────
  static const Color white        = Color(0xFFFFFFFF);
  static const Color background   = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF5F5F5);
  static const Color divider      = Color(0xFFE8E8E8); // grey100
}
