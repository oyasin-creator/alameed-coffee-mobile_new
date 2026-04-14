import 'package:flutter/material.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';

/// Al Ameed Coffee — Typography design token system.
///
/// The design uses a single Regular weight (FontWeight.w400) throughout.
/// Hierarchy is established through size, line-height, and colour —
/// not font weight.
///
/// All sizes are in logical pixels (matches Figma px at 1× density).
/// Letter spacing is converted from percentage to logical pixels:
///   letterSpacing(px) = (percentage / 100) × fontSize
abstract final class AppTextStyles {
  // ── Font family ────────────────────────────────────────────────────────────
  static const String _family = 'Rubik';
  static const FontWeight _regular = FontWeight.w400;

  // ── Scale ──────────────────────────────────────────────────────────────────

  /// XXL — 30px / 34px lh / -2.5% ls
  /// Main screen title. Used only once per screen.
  static const TextStyle xxl = TextStyle(
    fontFamily: _family,
    fontWeight: _regular,
    fontSize: 30,
    height: 34 / 30,      // line-height as a ratio
    letterSpacing: -0.75, // -2.5% of 30px
    color: AppColors.textPrimary,
  );

  /// XL — 26px / 32px lh / -1.5% ls
  /// Section dividers. Pairs with large body.
  static const TextStyle xl = TextStyle(
    fontFamily: _family,
    fontWeight: _regular,
    fontSize: 26,
    height: 32 / 26,
    letterSpacing: -0.39, // -1.5% of 26px
    color: AppColors.textPrimary,
  );

  /// L — 22px / 28px lh / -2% ls
  /// Sub-sections within sections.
  static const TextStyle l = TextStyle(
    fontFamily: _family,
    fontWeight: _regular,
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: -0.44, // -2% of 22px
    color: AppColors.textPrimary,
  );

  /// M — 16px / 20px lh / -0.5% ls
  /// Body text / primary content.
  static const TextStyle m = TextStyle(
    fontFamily: _family,
    fontWeight: _regular,
    fontSize: 16,
    height: 20 / 16,
    letterSpacing: -0.08, // -0.5% of 16px
    color: AppColors.textPrimary,
  );

  /// S — 14px / 18px lh / -2% ls
  /// Supporting/secondary body text.
  static const TextStyle s = TextStyle(
    fontFamily: _family,
    fontWeight: _regular,
    fontSize: 14,
    height: 18 / 14,
    letterSpacing: -0.28, // -2% of 14px
    color: AppColors.textPrimary,
  );

  /// XS — 12px / 16px lh / -1% ls
  /// Captions, labels, inline highlights.
  static const TextStyle xs = TextStyle(
    fontFamily: _family,
    fontWeight: _regular,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: -0.12, // -1% of 12px
    color: AppColors.textPrimary,
  );

  // ── Colour variants ────────────────────────────────────────────────────────
  // Convenience getters for common colour overrides.
  // Usage:  AppTextStyles.m.secondary  or  AppTextStyles.s.white

  /// Maps the Material [TextTheme] to our scale for use in [ThemeData].
  static TextTheme get textTheme => const TextTheme(
        // displayLarge → XXL
        displayLarge: xxl,
        // displayMedium → XL
        displayMedium: xl,
        // displaySmall → L
        displaySmall: l,
        // headlineLarge → L (alias)
        headlineLarge: l,
        // headlineMedium → M (used widely in Material widgets)
        headlineMedium: m,
        // headlineSmall → M
        headlineSmall: m,
        // titleLarge → M
        titleLarge: m,
        // titleMedium → S
        titleMedium: s,
        // titleSmall → S
        titleSmall: s,
        // bodyLarge → M
        bodyLarge: m,
        // bodyMedium → S  (default body text in Material)
        bodyMedium: s,
        // bodySmall → XS
        bodySmall: xs,
        // labelLarge → S  (button text)
        labelLarge: s,
        // labelMedium → XS
        labelMedium: xs,
        // labelSmall → XS
        labelSmall: xs,
      );
}

/// Extension to easily tint any [AppTextStyles] constant.
extension TextStyleColor on TextStyle {
  TextStyle get primary     => copyWith(color: AppColors.textPrimary);
  TextStyle get secondary   => copyWith(color: AppColors.textSecondary);
  TextStyle get tertiary    => copyWith(color: AppColors.textTertiary);
  TextStyle get white       => copyWith(color: AppColors.textWhite);
  TextStyle get brand       => copyWith(color: AppColors.textBrand);
  TextStyle get orange      => copyWith(color: AppColors.secondary03);
}
