import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../glass/glass_quality.dart';
import '../glass/glass_scope.dart';
import '../now_playing/cover_palette.dart';
import '../settings/settings_store.dart';
import '../theme/app_palette.dart';
import '../theme/dither_noise.dart';

/// 4-blob drifting ambient background matching `.amb` in `design_ref/aest.css`.
///
/// Adapts live to:
/// * Active [AppPalette] (`follow`, `vivid`, `dark`, `light`)
/// * Optional [coverPalette] when in [HomeLookMode.follow]
/// * [GlassQuality] (`off` -> flat base color, no gradients/dither/animation)
/// * [GlassController.pauseAmbientAnimations] (`reduceMotion` or battery saving ->
///   freezes blobs cleanly with zero active ticker).
class AmbientBackground extends StatefulWidget {
  /// Optional settings store for direct quality inspection in tests or shell.
  final SettingsStore? settingsStore;

  /// Optional cover-derived palette used when [HomeLookMode.follow] is active.
  final CoverPalette? coverPalette;

  /// Whether to include the dither noise overlay (defaults to true).
  final bool enableDither;

  /// Creates an [AmbientBackground].
  const AmbientBackground({
    super.key,
    this.settingsStore,
    this.coverPalette,
    this.enableDither = true,
  });

  @override
  State<AmbientBackground> createState() => _AmbientBackgroundState();
}

class _AmbientBackgroundState extends State<AmbientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 44),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _syncAnimation({required bool shouldAnimate}) {
    if (shouldAnimate) {
      if (!_controller.isAnimating) {
        _controller.repeat(reverse: true);
      }
    } else {
      if (_controller.isAnimating) {
        _controller.stop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final glassController = GlassScope.maybeOf(context);
    final effectiveQuality = glassController?.quality ??
        widget.settingsStore?.settings.glassQuality ??
        GlassQuality.full;
    final pauseAnimations = glassController?.pauseAmbientAnimations ??
        widget.settingsStore?.settings.reduceMotion ??
        false;

    final palette = AppPalette.of(context);
    final isTestEnv = Platform.environment.containsKey('FLUTTER_TEST');
    final shouldAnimate = effectiveQuality == GlassQuality.full &&
        !pauseAnimations &&
        !isTestEnv;
    _syncAnimation(shouldAnimate: shouldAnimate);

    if (effectiveQuality == GlassQuality.off) {
      return ColoredBox(color: palette.bg);
    }

    final useCoverColors =
        palette.mode == HomeLookMode.follow && widget.coverPalette != null;
    final b1 = useCoverColors
        ? Color.lerp(palette.b1, widget.coverPalette!.primary, 0.72)!
        : palette.b1;
    final b2 = useCoverColors
        ? Color.lerp(palette.b2, widget.coverPalette!.secondary, 0.72)!
        : palette.b2;
    final b3 = useCoverColors
        ? Color.lerp(palette.b3, widget.coverPalette!.tertiary, 0.72)!
        : palette.b3;
    final b4 = palette.b4;

    return Stack(
      alignment: Alignment.center,
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _AmbientBackgroundPainter(
                  bg: palette.bg,
                  b1: b1,
                  b2: b2,
                  b3: b3,
                  b4: b4,
                  blobOpacity: palette.blobOpacity,
                  phase: shouldAnimate ? _controller.value : 0.0,
                ),
                size: Size.infinite,
              );
            },
          ),
        ),
        if (widget.enableDither && !palette.isLight) const DitherOverlay(),
      ],
    );
  }
}

class _AmbientBackgroundPainter extends CustomPainter {
  final Color bg;
  final Color b1;
  final Color b2;
  final Color b3;
  final Color b4;
  final double blobOpacity;
  final double phase;

  const _AmbientBackgroundPainter({
    required this.bg,
    required this.b1,
    required this.b2,
    required this.b3,
    required this.b4,
    required this.blobOpacity,
    required this.phase,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = bg);

    final angle = phase * math.pi * 2;
    final dx1 = math.sin(angle) * 48.0;
    final dy1 = math.cos(angle * 0.85) * 34.0;
    final dx2 = math.cos(angle * 0.9) * -42.0;
    final dy2 = math.sin(angle * 0.75) * 36.0;
    final dx3 = math.sin(angle * 0.7 + 1.2) * 52.0;
    final dy3 = math.cos(angle * 0.65 + 0.6) * -32.0;
    final dx4 = math.cos(angle * 0.6 + 2.1) * 38.0;
    final dy4 = math.sin(angle * 0.8 + 1.4) * 28.0;

    final alpha = (blobOpacity * 255).round().clamp(0, 255);

    // Blob 1: top-left (640px)
    _drawBlob(
      canvas,
      center: Offset(size.width * 0.10 + dx1, size.height * 0.08 + dy1),
      radius: math.max(size.width, size.height) * 0.44,
      color: b1.withAlpha(alpha),
    );

    // Blob 2: top-right (560px)
    _drawBlob(
      canvas,
      center: Offset(size.width * 0.88 + dx2, size.height * 0.34 + dy2),
      radius: math.max(size.width, size.height) * 0.40,
      color: b3.withAlpha(alpha),
    );

    // Blob 3: bottom-center (600px)
    _drawBlob(
      canvas,
      center: Offset(size.width * 0.48 + dx3, size.height * 0.96 + dy3),
      radius: math.max(size.width, size.height) * 0.42,
      color: b2.withAlpha(alpha),
    );

    // Blob 4: upper-right-center (380px)
    _drawBlob(
      canvas,
      center: Offset(size.width * 0.68 + dx4, size.height * 0.06 + dy4),
      radius: math.max(size.width, size.height) * 0.28,
      color: b4.withAlpha((alpha * 0.85).round()),
    );
  }

  void _drawBlob(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color,
          color.withAlpha((color.a * 255 * 0.35).round()),
          color.withAlpha(0),
        ],
        stops: const [0.0, 0.48, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _AmbientBackgroundPainter oldDelegate) {
    return oldDelegate.bg != bg ||
        oldDelegate.b1 != b1 ||
        oldDelegate.b2 != b2 ||
        oldDelegate.b3 != b3 ||
        oldDelegate.b4 != b4 ||
        oldDelegate.blobOpacity != blobOpacity ||
        (oldDelegate.phase - phase).abs() > 0.0005;
  }
}
