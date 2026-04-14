import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:alameed_coffee_mobile_new/core/theme/app_colors.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_radius.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_spacing.dart';
import 'package:alameed_coffee_mobile_new/core/theme/app_text_styles.dart';

/// Al Ameed Coffee — centralised [ThemeData] factory.
///
/// Design principles from Figma:
///   - Light, weightless feel — white/light backgrounds, subtle accents.
///   - Single Regular weight (Rubik 400) for all text.
///   - Brand primary: Alameed red #CE0E2D.
///   - Actionable items: bright orange #FFA028 (Secondary 03).
///   - Key highlights: burgundy → orange gradient.
abstract final class AppTheme {
  // ── Light theme (main) ───────────────────────────────────────────────────
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // ── Colour scheme ─────────────────────────────────────────────────────
      colorScheme: const ColorScheme(
        brightness: Brightness.light,

        // Primary = brand red (CE0E2D)
        primary:          AppColors.primary,
        onPrimary:        AppColors.white,
        primaryContainer: Color(0xFFFFDADA),
        onPrimaryContainer: AppColors.primary,

        // Secondary = action orange (FFA028)
        secondary:          AppColors.secondary03,
        onSecondary:        AppColors.white,
        secondaryContainer: Color(0xFFFFEDD0),
        onSecondaryContainer: AppColors.secondary04,

        // Tertiary = teal accent
        tertiary:          AppColors.secondary01,
        onTertiary:        AppColors.white,
        tertiaryContainer: Color(0xFFD0F5F5),
        onTertiaryContainer: AppColors.secondary05,

        // Error
        error:          AppColors.primary,   // brand red doubles as error
        onError:        AppColors.white,
        errorContainer: Color(0xFFFFDADA),
        onErrorContainer: AppColors.primary,

        // Surfaces
        surface:             AppColors.white,
        onSurface:           AppColors.textPrimary,
        surfaceContainerHighest: AppColors.surfaceLight,
        onSurfaceVariant:    AppColors.textSecondary,

        // Outlines & misc
        outline:         AppColors.grey300,
        outlineVariant:  AppColors.grey200,
        shadow:          AppColors.darkGrey,
        scrim:           AppColors.darkGrey,
        inverseSurface:  AppColors.darkGrey,
        onInverseSurface: AppColors.white,
        inversePrimary:  AppColors.secondary03,
        surfaceTint:     AppColors.primary,
      ),

      // ── Typography ────────────────────────────────────────────────────────
      fontFamily: 'Rubik',
      textTheme: AppTextStyles.textTheme,

      // ── Scaffold ──────────────────────────────────────────────────────────
      scaffoldBackgroundColor: AppColors.white,

      // ── AppBar ────────────────────────────────────────────────────────────
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
          statusBarColor: AppColors.white,
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'Rubik',
          fontWeight: FontWeight.w400,
          fontSize: 16,
          height: 20 / 16,
          letterSpacing: -0.08,
          color: AppColors.textPrimary,
        ),
        iconTheme: IconThemeData(color: AppColors.textPrimary, size: 24),
      ),

      // ── Filled button (primary actions) ───────────────────────────────────
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.grey200,
          disabledForegroundColor: AppColors.grey500,
          minimumSize: const Size.fromHeight(52),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadius.buttonRadius, // 12px
          ),
          textStyle: AppTextStyles.m,
          elevation: 0,
        ),
      ),

      // ── Outlined button ───────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          minimumSize: const Size.fromHeight(52),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadius.buttonRadius, // 12px
          ),
          textStyle: AppTextStyles.m,
        ),
      ),

      // ── Text button ───────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTextStyles.m,
        ),
      ),

      // ── Input decoration ──────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        hintStyle: AppTextStyles.m.copyWith(color: AppColors.textTertiary),
        labelStyle: AppTextStyles.s.copyWith(color: AppColors.textSecondary),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.buttonRadius, // 12px
          borderSide: BorderSide(color: AppColors.grey200),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppRadius.buttonRadius,
          borderSide: BorderSide(color: AppColors.grey200),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppRadius.buttonRadius,
          borderSide: BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: AppRadius.buttonRadius,
          borderSide: BorderSide(color: AppColors.primary),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: AppRadius.buttonRadius,
          borderSide: BorderSide(color: AppColors.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,  // 16px
          vertical:   AppSpacing.sm,  // 12px
        ),
        errorStyle: AppTextStyles.xs.copyWith(color: AppColors.primary),
      ),

      // ── Divider ───────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),

      // ── Card ──────────────────────────────────────────────────────────────
      cardTheme: const CardThemeData(
        color: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardRadius, // 16px
          side: BorderSide(color: AppColors.grey100),
        ),
        margin: EdgeInsets.zero,
      ),

      // ── BottomNavigationBar ──────────────────────────────────────────────
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey400,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(
          fontFamily: 'Rubik',
          fontWeight: FontWeight.w400,
          fontSize: 12,
          color: AppColors.primary,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Rubik',
          fontWeight: FontWeight.w400,
          fontSize: 12,
          color: AppColors.grey400,
        ),
      ),

      // ── Chip ──────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.grey100,
        labelStyle: AppTextStyles.xs.copyWith(color: AppColors.textPrimary),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.smRadius, // 8px
        ),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,  // 12px
          vertical:   AppSpacing.xs,  // 8px
        ),
      ),

      // ── SnackBar ──────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkGrey,
        contentTextStyle: AppTextStyles.s.copyWith(color: AppColors.white),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.mdRadius,
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
      ),

      // ── Dialog ────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.xlRadius, // 20px
        ),
        titleTextStyle: AppTextStyles.l.copyWith(color: AppColors.textPrimary),
        contentTextStyle: AppTextStyles.s.copyWith(color: AppColors.textSecondary),
      ),

      // ── ListTile ──────────────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        titleTextStyle: AppTextStyles.m.copyWith(color: AppColors.textPrimary),
        subtitleTextStyle: AppTextStyles.s.copyWith(color: AppColors.textSecondary),
        iconColor: AppColors.textSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,  // 16px
          vertical:   AppSpacing.xs,  // 8px
        ),
      ),
    );

    return base;
  }
}
