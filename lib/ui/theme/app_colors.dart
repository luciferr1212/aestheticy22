import 'package:flutter/painting.dart';

/// Design color tokens for the Aestheticy dark theme.
///
/// Calm, muted color palette with strict contrast compliance and
/// no neon or saturated colors.
abstract final class AppColors {
  /// Base background color (#0B0E13 from aest.css).
  static const Color base = Color(0xFF0B0E13);

  /// Elevated surface color (#151922).
  static const Color surface = Color(0xFF151922);

  /// Primary high-contrast text color (#ECEEF2).
  static const Color text = Color(0xFFECEEF2);

  /// Secondary text color (#A8AFBC) meeting 4.5:1 contrast on [base].
  static const Color textSecondary = Color(0xFFA8AFBC);

  /// Muted caption and placeholder text color (#7F8796) meeting 3.0:1 contrast on [base].
  static const Color textMuted = Color(0xFF7F8796);

  /// Primary accent color (#8CBDB4), calm seafoam sage from aest.css.
  static const Color accent = Color(0xFF8CBDB4);

  /// Soft accent variant (#7AAEA5).
  static const Color accentSoft = Color(0xFF7AAEA5);

  /// Accent fill at 26% alpha (0x42) for translucent indicators and primary buttons.
  static const Color accentFill = Color(0x428CBDB4);

  /// Standard subtle border (white at 9% alpha from aest.css --stroke).
  static const Color border = Color(0x17FFFFFF);

  /// Highlighted border (white at 20% alpha from aest.css --stroke-hi).
  static const Color borderHi = Color(0x33FFFFFF);

  /// Very subtle border (white at 8% alpha).
  static const Color borderSubtle = Color(0x14FFFFFF);

  /// Translucent glass fill tier 1 (white at 5.5% alpha from aest.css --glass-1).
  static const Color fillGlass = Color(0x0EFFFFFF);

  /// Translucent control fill tier 2 (white at 9% alpha from aest.css --glass-2).
  static const Color fillControl = Color(0x17FFFFFF);

  /// Translucent active fill tier 3 (white at 14% alpha from aest.css --glass-3).
  static const Color fillActive = Color(0x24FFFFFF);

  /// Top 1px specular highlight (white at 14% alpha from aest.css --hi).
  static const Color specularHighlight = Color(0x24FFFFFF);

  /// Danger/error color (#D9908F), muted soft coral.
  static const Color danger = Color(0xFFD9908F);

  /// Window close button hover fill (#B4505A from aest.css).
  static const Color closeHover = Color(0xFFB4505A);

  /// Success color (#A9C4AE), muted sage green.
  static const Color success = Color(0xFFA9C4AE);
}
