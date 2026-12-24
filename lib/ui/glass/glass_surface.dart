import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/dither_noise.dart';
import 'glass_blur_budget.dart';
import 'glass_quality.dart';
import 'glass_scope.dart';

/// Density mode for a [GlassSurface].
enum GlassDensity {
  /// Standard glass density with 30px blur and regular tint.
  regular,

  /// Lighter density with 22px blur and clearer tint for Now Playing / Full screen cards.
  clear,

  /// Floating sidebar rail density matching `aest.css` (`blur(24px)` + `--glass-1`).
  sidebar,

  /// Floating player bar density matching `aest.css` (`blur(36px)` + `--glass-bar`).
  playerBar,
}

/// A layered glass surface widget adapting to the active [GlassQuality] tier.
///
/// * [GlassQuality.full]: Real BackdropFilter blur with saturation boost and subtle highlight, strictly
///   budgeted to at most 6 concurrent surfaces. Falls back to light if unacquired.
/// * [GlassQuality.light]: High-performance simulated glass gradient with soft shadow.
/// * [GlassQuality.off]: Solid opaque surface with subtle border and zero shadow.
class GlassSurface extends StatefulWidget {
  /// The widget content inside the surface.
  final Widget child;

  /// Corner radius in dp (defaults to 22.0).
  final double borderRadius;

  /// Inner padding applied to [child].
  final EdgeInsetsGeometry? padding;

  /// Outer margin surrounding the surface.
  final EdgeInsetsGeometry? margin;

  /// Optional fixed width.
  final double? width;

  /// Optional fixed height.
  final double? height;

  /// Density mode affecting blur sigma and tint opacity.
  final GlassDensity density;

  /// Whether to include the dither noise overlay on the glass inner fill (defaults to true).
  final bool enableDither;

  /// Creates a [GlassSurface].
  const GlassSurface({
    super.key,
    required this.child,
    this.borderRadius = AppSpacing.r22,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.density = GlassDensity.regular,
    this.enableDither = true,
  });

  @override
  State<GlassSurface> createState() => _GlassSurfaceState();
}

class _GlassSurfaceState extends State<GlassSurface> {
  bool _hasBlurSlot = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateBlurSlot();
  }

  void _updateBlurSlot() {
    final quality = GlassScope.qualityOf(context);
    if (quality == GlassQuality.full) {
      if (!_hasBlurSlot) {
        _hasBlurSlot = GlassBlurBudget.instance.tryAcquire(this);
      }
    } else {
      if (_hasBlurSlot) {
        GlassBlurBudget.instance.release(this);
        _hasBlurSlot = false;
      }
    }
  }

  @override
  void dispose() {
    if (_hasBlurSlot) {
      GlassBlurBudget.instance.release(this);
      _hasBlurSlot = false;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quality = GlassScope.qualityOf(context);
    final isFullAndBudgeted = quality == GlassQuality.full && _hasBlurSlot;
    final effectiveTier = isFullAndBudgeted
        ? GlassQuality.full
        : (quality == GlassQuality.off ? GlassQuality.off : GlassQuality.light);

    final rrect = BorderRadius.circular(widget.borderRadius);

    final Widget content = widget.padding != null
        ? Padding(padding: widget.padding!, child: widget.child)
        : widget.child;

    final palette = AppPalette.of(context);
    final Widget surface;
    switch (effectiveTier) {
      case GlassQuality.full:
        final sigma = switch (widget.density) {
          GlassDensity.clear => 22.0,
          GlassDensity.sidebar => 24.0,
          GlassDensity.playerBar => 36.0,
          GlassDensity.regular => 30.0,
        };
        final innerTint = switch (widget.density) {
          GlassDensity.clear => palette.isLight
              ? palette.glass1
              : const Color.fromRGBO(255, 255, 255, 0.08),
          GlassDensity.sidebar => palette.glass1,
          GlassDensity.playerBar => palette.glassBar,
          GlassDensity.regular => palette.isLight
              ? palette.glass2
              : const Color.fromRGBO(255, 255, 255, 0.16),
        };
        final topHighlight = switch (widget.density) {
          GlassDensity.clear => palette.isLight
              ? palette.hi
              : const Color(0x14FFFFFF),
          GlassDensity.sidebar || GlassDensity.playerBar => palette.hi,
          GlassDensity.regular => palette.isLight
              ? palette.hi
              : const Color(0x22FFFFFF),
        };
        final borderColor = palette.isLight ? palette.stroke : AppColors.border;

        surface = RepaintBoundary(
          child: Container(
            width: widget.width,
            height: widget.height,
            margin: widget.margin,
            decoration: BoxDecoration(
              borderRadius: rrect,
              boxShadow: [
                BoxShadow(
                  color: palette.isLight
                      ? const Color(0x14000000)
                      : const Color(0x33000000),
                  blurRadius: 20.0,
                  offset: const Offset(0, 8.0),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: rrect,
              child: BackdropFilter(
                filter: ImageFilter.compose(
                  outer: const ColorFilter.matrix(<double>[
                    1.3935, -0.3575, -0.0360, 0.0, 0.0,
                    -0.1065, 1.1425, -0.0360, 0.0, 0.0,
                    -0.1065, -0.3575, 1.4640, 0.0, 0.0,
                    0.0, 0.0, 0.0, 1.0, 0.0,
                  ]),
                  inner: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: rrect,
                    border: Border.all(color: borderColor, width: 1.0),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        topHighlight,
                        innerTint,
                        innerTint,
                      ],
                      stops: const [0.0, 0.12, 1.0],
                    ),
                  ),
                  child: Stack(
                    fit: StackFit.passthrough,
                    children: [
                      if (widget.enableDither && !palette.isLight)
                        const Positioned.fill(
                          child: DitherOverlay(),
                        ),
                      content,
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      case GlassQuality.light:
        final List<Color> lightColors;
        if (palette.isLight) {
          lightColors = [palette.glass3, palette.glass2];
        } else if (widget.density == GlassDensity.clear) {
          lightColors = const [
            Color.fromRGBO(52, 50, 62, 0.45),
            Color.fromRGBO(32, 31, 40, 0.45),
          ];
        } else {
          lightColors = const [
            Color.fromRGBO(52, 50, 62, 0.84),
            Color.fromRGBO(32, 31, 40, 0.88),
          ];
        }

        surface = RepaintBoundary(
          child: Container(
            width: widget.width,
            height: widget.height,
            margin: widget.margin,
            decoration: BoxDecoration(
              borderRadius: rrect,
              border: Border.all(
                color: palette.isLight
                    ? palette.stroke
                    : const Color(0x1AFFFFFF),
                width: 1.0,
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: lightColors,
              ),
              boxShadow: [
                BoxShadow(
                  color: palette.isLight
                      ? const Color(0x14000000)
                      : const Color(0x47000000),
                  blurRadius: 28.0,
                  offset: const Offset(0, 10.0),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: rrect,
              child: Stack(
                fit: StackFit.passthrough,
                children: [
                  if (widget.enableDither && !palette.isLight)
                    const Positioned.fill(
                      child: DitherOverlay(),
                    ),
                  content,
                ],
              ),
            ),
          ),
        );
      case GlassQuality.off:
        surface = RepaintBoundary(
          child: Container(
            width: widget.width,
            height: widget.height,
            margin: widget.margin,
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: rrect,
              border: Border.all(
                color: palette.isLight ? palette.stroke : AppColors.borderSubtle,
                width: 1.0,
              ),
            ),
            child: content,
          ),
        );
    }

    return surface;
  }
}
