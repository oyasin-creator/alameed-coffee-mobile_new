import 'package:flutter/material.dart';

/// Al Ameed Coffee — Border radius design token system.
///
/// Six named radii map exactly to the values defined in Figma.
/// Every [BorderRadius], [RoundedRectangleBorder], and [ClipRRect]
/// in the app must use one of these — never a raw number.
///
/// Usage:
/// ```dart
/// ClipRRect(
///   borderRadius: AppRadius.cardRadius,   // 16px all corners
///   child: image,
/// )
/// Container(
///   decoration: BoxDecoration(
///     borderRadius: AppRadius.buttonRadius,  // 12px
///   ),
/// )
/// ```
abstract final class AppRadius {
  // ── Raw values ────────────────────────────────────────────────────────────

  /// 4px — Subtle rounding; tags, badges, small chips.
  static const double xs = 4;

  /// 8px — Compact elements; small cards, inner containers, checkboxes.
  static const double sm = 8;

  /// 12px — Standard interactive elements; buttons, inputs, chips.
  static const double md = 12;

  /// 16px — Cards, bottom sheets, modals.
  static const double lg = 16;

  /// 20px — Large cards, prominent surfaces.
  static const double xl = 20;

  /// 28px — Pill buttons, hero banners, full rounded elements.
  static const double xxl = 28;

  /// Fully circular — used for avatars, icon buttons, FABs.
  static const double full = 999;

  // ── BorderRadius objects ──────────────────────────────────────────────────

  static const BorderRadius xsRadius  = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius smRadius  = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdRadius  = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgRadius  = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlRadius  = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius xxlRadius = BorderRadius.all(Radius.circular(xxl));
  static const BorderRadius fullRadius = BorderRadius.all(Radius.circular(full));

  // ── Semantic aliases ───────────────────────────────────────────────────────

  /// Radius for standard buttons and input fields (12px).
  static const BorderRadius buttonRadius = mdRadius;

  /// Radius for standard content cards (16px).
  static const BorderRadius cardRadius = lgRadius;

  /// Radius for bottom sheets and dialogs (20px).
  static const BorderRadius sheetRadius = BorderRadius.only(
    topLeft:  Radius.circular(xl),
    topRight: Radius.circular(xl),
  );

  /// Radius for pill-shaped elements e.g. loyalty badges (28px).
  static const BorderRadius pillRadius = xxlRadius;

  /// Radius for tags and small chips (4px).
  static const BorderRadius tagRadius = xsRadius;
}
