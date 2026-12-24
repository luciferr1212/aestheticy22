import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Builds the Material 3 theme for Aestheticy using `aest.css` design tokens
/// and the active [homeLook] mode (`follow`, `vivid`, `dark`, `light`).
ThemeData buildAppTheme({
  String uiFont = 'system',
  String homeLook = 'follow',
}) {
  final isSystem = uiFont == 'system' || uiFont.isEmpty;
  final effectiveFamily = isSystem ? 'Manrope' : uiFont;
  final effectiveFallback = isSystem
      ? AppTypography.fontFamilyFallback
      : ['Manrope', ...AppTypography.fontFamilyFallback];

  final mode = HomeLookMode.fromString(homeLook);
  final palette = AppPalette.forMode(mode);
  final brightness = palette.isLight ? Brightness.light : Brightness.dark;

  final colorScheme = palette.isLight
      ? ColorScheme.light(
          brightness: Brightness.light,
          surface: palette.surface,
          onSurface: palette.text,
          primary: palette.accent,
          onPrimary: palette.accentInk,
          primaryContainer: palette.accent.withAlpha(42),
          onPrimaryContainer: palette.text,
          secondary: palette.accent,
          onSecondary: palette.accentInk,
          error: AppColors.danger,
          onError: palette.bg,
          outline: palette.stroke,
          outlineVariant: palette.stroke,
        )
      : ColorScheme.dark(
          brightness: Brightness.dark,
          surface: palette.surface,
          onSurface: palette.text,
          primary: palette.accent,
          onPrimary: palette.accentInk,
          primaryContainer: palette.accent.withAlpha(66),
          onPrimaryContainer: palette.text,
          secondary: palette.accent,
          onSecondary: palette.accentInk,
          error: AppColors.danger,
          onError: palette.bg,
          outline: palette.stroke,
          outlineVariant: palette.stroke,
        );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: palette.bg,
    splashFactory: NoSplash.splashFactory,
    highlightColor: palette.glass1,
    focusColor: palette.accent.withAlpha(52),
    fontFamily: effectiveFamily,
    fontFamilyFallback: effectiveFallback,
    extensions: <ThemeExtension<dynamic>>[palette],
    textTheme: TextTheme(
      displayLarge: AppTypography.display.copyWith(
        color: palette.text,
        fontFamily: effectiveFamily,
        fontFamilyFallback: effectiveFallback,
      ),
      titleLarge: AppTypography.title.copyWith(
        color: palette.text,
        fontFamily: effectiveFamily,
        fontFamilyFallback: effectiveFallback,
      ),
      bodyLarge: AppTypography.bodyStrong.copyWith(
        color: palette.text,
        fontFamily: effectiveFamily,
        fontFamilyFallback: effectiveFallback,
      ),
      bodyMedium: AppTypography.body.copyWith(
        color: palette.text,
        fontFamily: effectiveFamily,
        fontFamilyFallback: effectiveFallback,
      ),
      bodySmall: AppTypography.caption.copyWith(
        color: palette.text2,
        fontFamily: effectiveFamily,
        fontFamilyFallback: effectiveFallback,
      ),
      labelSmall: AppTypography.micro.copyWith(
        color: palette.text3,
        fontFamily: effectiveFamily,
        fontFamilyFallback: effectiveFallback,
      ),
    ),
    scrollbarTheme: ScrollbarThemeData(
      thickness: const WidgetStatePropertyAll<double>(6.0),
      radius: const Radius.circular(AppSpacing.r10),
      thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.dragged)) {
          return palette.text2;
        }
        if (states.contains(WidgetState.hovered)) {
          return palette.text3;
        }
        return palette.strokeHi;
      }),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: palette.isLight
            ? const Color(0xF0FFFFFF)
            : const Color(0xEB151922),
        borderRadius: AppSpacing.br10,
        border: Border.all(color: palette.strokeHi),
      ),
      textStyle: AppTypography.caption.copyWith(color: palette.text),
      waitDuration: const Duration(milliseconds: 500),
    ),
    switchTheme: SwitchThemeData(
      mouseCursor: WidgetStateProperty.resolveWith<MouseCursor>((states) {
        if (states.contains(WidgetState.disabled)) {
          return SystemMouseCursors.basic;
        }
        return SystemMouseCursors.click;
      }),
    ),
    sliderTheme: SliderThemeData(
      mouseCursor: WidgetStateProperty.resolveWith<MouseCursor>((states) {
        if (states.contains(WidgetState.disabled)) {
          return SystemMouseCursors.basic;
        }
        return SystemMouseCursors.click;
      }),
    ),
    menuButtonTheme: MenuButtonThemeData(
      style: ButtonStyle(
        mouseCursor: WidgetStateProperty.resolveWith<MouseCursor>((states) {
          if (states.contains(WidgetState.disabled)) {
            return SystemMouseCursors.basic;
          }
          return SystemMouseCursors.click;
        }),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: palette.surface,
      mouseCursor: const WidgetStatePropertyAll<MouseCursor>(
        SystemMouseCursors.click,
      ),
    ),
  );
}
