import 'package:flutter/painting.dart';

import 'app_colors.dart';

/// Typography scale and font configurations for Aestheticy (`aest.css`).
abstract final class AppTypography {
  /// Preferred font family sequence (`Manrope` + `IBM Plex Sans Arabic` with Windows fallback).
  static const List<String> fontFamilies = [
    'Manrope',
    'IBM Plex Sans Arabic',
    'Segoe UI Variable',
    'Segoe UI',
  ];

  /// Fallback font list enabling seamless Arabic and symbol rendering.
  static const List<String> fontFamilyFallback = [
    'IBM Plex Sans Arabic',
    'Segoe UI Variable',
    'Segoe UI',
    'Tahoma',
    'Arial',
  ];

  /// Tabular figures feature list for timers, durations, counts, and stats.
  static const List<FontFeature> tabularFeatures = [
    FontFeature.tabularFigures(),
  ];

  /// Page display headline (`.h1`: 40 dp / w800 / -0.025em).
  static const TextStyle display = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 38.0,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.95,
    height: 1.12,
    color: AppColors.text,
  );

  /// Hero track title (`.h-hero`: 34 dp / w800).
  static const TextStyle hero = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 32.0,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    height: 1.12,
    color: AppColors.text,
  );

  /// Large KPI metric (`.big`: 48 dp / w800 / tabular).
  static const TextStyle bigMetric = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 48.0,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
    height: 1.0,
    fontFeatures: tabularFeatures,
    color: AppColors.text,
  );

  /// Section title style (`.h2`: 20.0 dp / w700 / height 1.25).
  static const TextStyle title = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 20.0,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    height: 1.25,
    color: AppColors.text,
  );

  /// Regular body style (14.0 dp / w500 / height 1.40).
  static const TextStyle body = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.0,
    fontWeight: FontWeight.w500,
    height: 1.40,
    color: AppColors.text,
  );

  /// Emphasized body style (14.0 dp / w700 / height 1.40).
  static const TextStyle bodyStrong = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.0,
    fontWeight: FontWeight.w700,
    height: 1.40,
    color: AppColors.text,
  );

  /// Secondary caption style (13.0 dp / w500 / height 1.36).
  static const TextStyle caption = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13.0,
    fontWeight: FontWeight.w500,
    height: 1.36,
    color: AppColors.textSecondary,
  );

  /// Eyebrow uppercase label (`.eyebrow` / `.sec`: 11.5 dp / w700 / tracked).
  static const TextStyle eyebrow = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11.5,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.5,
    height: 1.30,
    color: AppColors.textMuted,
  );

  /// Compact uppercase label style (11.0 dp / w600 / letterSpacing 0.9 / height 1.36).
  static const TextStyle micro = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11.0,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.9,
    height: 1.36,
    color: AppColors.textMuted,
  );

  /// Tabular numeric caption for timers, counts, and durations.
  static const TextStyle tabularCaption = TextStyle(
    fontFamily: 'Manrope',
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12.0,
    fontWeight: FontWeight.w600,
    height: 1.3,
    fontFeatures: tabularFeatures,
    color: AppColors.textMuted,
  );
}
