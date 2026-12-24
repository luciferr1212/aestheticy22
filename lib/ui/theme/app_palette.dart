import 'dart:ui';

import 'package:flutter/material.dart';

/// Home Look visual mode matching `design_ref/aest.css`.
enum HomeLookMode {
  /// Default dark ambient mode whose blobs adapt to the active song's cover art.
  follow,

  /// Warm deep violet ambient mode with golden accent (`#171229`, `#F0C27B`).
  vivid,

  /// Neutral charcoal dark mode (`#0C0D10`, `#C9CED8`).
  dark,

  /// Frosted daylight light mode (`#EDEFF3`, `#3F7F7A`).
  light;

  /// Parses a persisted settings string into a [HomeLookMode], defaulting to [follow].
  static HomeLookMode fromString(String? value) {
    return switch (value) {
      'vivid' => HomeLookMode.vivid,
      'dark' => HomeLookMode.dark,
      'light' => HomeLookMode.light,
      _ => HomeLookMode.follow,
    };
  }
}

/// Complete design-system color & glass palette matching `design_ref/aest.css`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final HomeLookMode mode;
  final bool isLight;
  final Color bg;
  final Color surface;
  final Color b1;
  final Color b2;
  final Color b3;
  final Color b4;
  final double blobOpacity;
  final Color glass1;
  final Color glass2;
  final Color glass3;
  final Color glassBar;
  final Color stroke;
  final Color strokeHi;
  final Color hi;
  final Color text;
  final Color text2;
  final Color text3;
  final Color accent;
  final Color accentInk;
  final Color halo;
  final Color closeHover;

  const AppPalette({
    required this.mode,
    required this.isLight,
    required this.bg,
    required this.surface,
    required this.b1,
    required this.b2,
    required this.b3,
    required this.b4,
    required this.blobOpacity,
    required this.glass1,
    required this.glass2,
    required this.glass3,
    required this.glassBar,
    required this.stroke,
    required this.strokeHi,
    required this.hi,
    required this.text,
    required this.text2,
    required this.text3,
    required this.accent,
    required this.accentInk,
    required this.halo,
    this.closeHover = const Color(0xFFB4505A),
  });

  /// Default Follow-song dark palette (`:root` in `aest.css`).
  static const AppPalette follow = AppPalette(
    mode: HomeLookMode.follow,
    isLight: false,
    bg: Color(0xFF0B0E13),
    surface: Color(0xFF151922),
    b1: Color(0xFF3A6F73),
    b2: Color(0xFFC2A07C),
    b3: Color(0xFF44557E),
    b4: Color(0xFF6B4F6E),
    blobOpacity: 0.50,
    glass1: Color(0x0EFFFFFF),
    glass2: Color(0x17FFFFFF),
    glass3: Color(0x24FFFFFF),
    glassBar: Color(0x57121820),
    stroke: Color(0x17FFFFFF),
    strokeHi: Color(0x33FFFFFF),
    hi: Color(0x24FFFFFF),
    text: Color(0xFFECEEF2),
    text2: Color(0xFFA8AFBC),
    text3: Color(0xFF7F8796),
    accent: Color(0xFF8CBDB4),
    accentInk: Color(0xFF0B0E13),
    halo: Color(0x3DFFFFFF),
  );

  /// Vivid twilight palette (`.m-vivid` in `aest.css`).
  static const AppPalette vivid = AppPalette(
    mode: HomeLookMode.vivid,
    isLight: false,
    bg: Color(0xFF171229),
    surface: Color(0xFF211B38),
    b1: Color(0xFFE58F7B),
    b2: Color(0xFF7FCBC0),
    b3: Color(0xFF9C8BE0),
    b4: Color(0xFFF0C27B),
    blobOpacity: 0.50,
    glass1: Color(0x0EFFFFFF),
    glass2: Color(0x17FFFFFF),
    glass3: Color(0x24FFFFFF),
    glassBar: Color(0x57171229),
    stroke: Color(0x17FFFFFF),
    strokeHi: Color(0x33FFFFFF),
    hi: Color(0x24FFFFFF),
    text: Color(0xFFECEEF2),
    text2: Color(0xFFA8AFBC),
    text3: Color(0xFF7F8796),
    accent: Color(0xFFF0C27B),
    accentInk: Color(0xFF171229),
    halo: Color(0x3DFFFFFF),
  );

  /// Neutral dark palette (`.m-dark` in `aest.css`).
  static const AppPalette dark = AppPalette(
    mode: HomeLookMode.dark,
    isLight: false,
    bg: Color(0xFF0C0D10),
    surface: Color(0xFF16181D),
    b1: Color(0xFF2A3340),
    b2: Color(0xFF3A3642),
    b3: Color(0xFF25303A),
    b4: Color(0xFF2F2F36),
    blobOpacity: 0.50,
    glass1: Color(0x0EFFFFFF),
    glass2: Color(0x17FFFFFF),
    glass3: Color(0x24FFFFFF),
    glassBar: Color(0x570C0D10),
    stroke: Color(0x17FFFFFF),
    strokeHi: Color(0x33FFFFFF),
    hi: Color(0x24FFFFFF),
    text: Color(0xFFECEEF2),
    text2: Color(0xFFA8AFBC),
    text3: Color(0xFF7F8796),
    accent: Color(0xFFC9CED8),
    accentInk: Color(0xFF0C0D10),
    halo: Color(0x3DFFFFFF),
  );

  /// Frosted light palette (`.m-light` in `aest.css`).
  static const AppPalette light = AppPalette(
    mode: HomeLookMode.light,
    isLight: true,
    bg: Color(0xFFEDEFF3),
    surface: Color(0xFFF6F7FA),
    b1: Color(0xFFB9D3D4),
    b2: Color(0xFFEBD6BC),
    b3: Color(0xFFC3CCE3),
    b4: Color(0xFFE5CBD3),
    blobOpacity: 0.85,
    glass1: Color(0x80FFFFFF),
    glass2: Color(0xADFFFFFF),
    glass3: Color(0xEBFFFFFF),
    glassBar: Color(0x80FFFFFF),
    stroke: Color(0x14141C28),
    strokeHi: Color(0x29141C28),
    hi: Color(0xD9FFFFFF),
    text: Color(0xFF161B22),
    text2: Color(0xFF4D5766),
    text3: Color(0xFF5D6778),
    accent: Color(0xFF3F7F7A),
    accentInk: Color(0xFFFFFFFF),
    halo: Color(0x24141C28),
  );

  /// Resolves the [AppPalette] for a given [HomeLookMode].
  static AppPalette forMode(HomeLookMode mode) {
    return switch (mode) {
      HomeLookMode.follow => follow,
      HomeLookMode.vivid => vivid,
      HomeLookMode.dark => dark,
      HomeLookMode.light => light,
    };
  }

  /// Retrieves the active [AppPalette] from [BuildContext], defaulting to [follow].
  static AppPalette of(BuildContext context) {
    return Theme.of(context).extension<AppPalette>() ?? follow;
  }

  @override
  AppPalette copyWith({
    HomeLookMode? mode,
    bool? isLight,
    Color? bg,
    Color? surface,
    Color? b1,
    Color? b2,
    Color? b3,
    Color? b4,
    double? blobOpacity,
    Color? glass1,
    Color? glass2,
    Color? glass3,
    Color? glassBar,
    Color? stroke,
    Color? strokeHi,
    Color? hi,
    Color? text,
    Color? text2,
    Color? text3,
    Color? accent,
    Color? accentInk,
    Color? halo,
    Color? closeHover,
  }) {
    return AppPalette(
      mode: mode ?? this.mode,
      isLight: isLight ?? this.isLight,
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      b1: b1 ?? this.b1,
      b2: b2 ?? this.b2,
      b3: b3 ?? this.b3,
      b4: b4 ?? this.b4,
      blobOpacity: blobOpacity ?? this.blobOpacity,
      glass1: glass1 ?? this.glass1,
      glass2: glass2 ?? this.glass2,
      glass3: glass3 ?? this.glass3,
      glassBar: glassBar ?? this.glassBar,
      stroke: stroke ?? this.stroke,
      strokeHi: strokeHi ?? this.strokeHi,
      hi: hi ?? this.hi,
      text: text ?? this.text,
      text2: text2 ?? this.text2,
      text3: text3 ?? this.text3,
      accent: accent ?? this.accent,
      accentInk: accentInk ?? this.accentInk,
      halo: halo ?? this.halo,
      closeHover: closeHover ?? this.closeHover,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      mode: t < 0.5 ? mode : other.mode,
      isLight: t < 0.5 ? isLight : other.isLight,
      bg: Color.lerp(bg, other.bg, t) ?? bg,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      b1: Color.lerp(b1, other.b1, t) ?? b1,
      b2: Color.lerp(b2, other.b2, t) ?? b2,
      b3: Color.lerp(b3, other.b3, t) ?? b3,
      b4: Color.lerp(b4, other.b4, t) ?? b4,
      blobOpacity: lerpDouble(blobOpacity, other.blobOpacity, t) ?? blobOpacity,
      glass1: Color.lerp(glass1, other.glass1, t) ?? glass1,
      glass2: Color.lerp(glass2, other.glass2, t) ?? glass2,
      glass3: Color.lerp(glass3, other.glass3, t) ?? glass3,
      glassBar: Color.lerp(glassBar, other.glassBar, t) ?? glassBar,
      stroke: Color.lerp(stroke, other.stroke, t) ?? stroke,
      strokeHi: Color.lerp(strokeHi, other.strokeHi, t) ?? strokeHi,
      hi: Color.lerp(hi, other.hi, t) ?? hi,
      text: Color.lerp(text, other.text, t) ?? text,
      text2: Color.lerp(text2, other.text2, t) ?? text2,
      text3: Color.lerp(text3, other.text3, t) ?? text3,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      accentInk: Color.lerp(accentInk, other.accentInk, t) ?? accentInk,
      halo: Color.lerp(halo, other.halo, t) ?? halo,
      closeHover: Color.lerp(closeHover, other.closeHover, t) ?? closeHover,
    );
  }
}
