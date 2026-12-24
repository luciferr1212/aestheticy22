import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'app_navigator.dart';

/// Custom 44px desktop title bar matching `design_ref/TitleBar.dc.html`.
///
/// Displays the Aestheticy gradient orb + brand mark, Back/Forward navigation
/// buttons, a centered pill search bar with shortcut badge, and native-style
/// Minimize / Maximize / Close caption buttons wired via callbacks.
class AppTitleBar extends StatelessWidget {
  /// Navigation coordinator for Back/Forward controls.
  final AppNavigator navigator;

  /// Callback triggered when the centered search bar is clicked.
  final VoidCallback? onOpenSearch;

  /// Callback to start an OS window drag gesture on the empty titlebar area.
  final VoidCallback? onStartDrag;

  /// Callback to minimize the window.
  final VoidCallback? onMinimize;

  /// Callback to toggle maximize/restore state.
  final VoidCallback? onToggleMaximize;

  /// Callback to close the window.
  final VoidCallback? onClose;

  /// Whether the window is currently maximized (switches maximize/restore icon).
  final bool isMaximized;

  /// Whether to render the Windows caption buttons (min/max/close).
  final bool showWindowControls;

  /// Creates an [AppTitleBar].
  const AppTitleBar({
    super.key,
    required this.navigator,
    this.onOpenSearch,
    this.onStartDrag,
    this.onMinimize,
    this.onToggleMaximize,
    this.onClose,
    this.isMaximized = false,
    this.showWindowControls = true,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return SizedBox(
      height: 44,
      child: Row(
        children: [
          // Brand mark + draggable region
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onPanStart: (_) => onStartDrag?.call(),
            onDoubleTap: onToggleMaximize,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 16, end: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _BrandOrb(palette: palette),
                  const SizedBox(width: 10),
                  Text(
                    context.t('app.name'),
                    style: AppTypography.bodyStrong.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: palette.text,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Back / Forward navigation buttons
          ListenableBuilder(
            listenable: navigator,
            builder: (context, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _TitleNavButton(
                    key: const Key('title_bar_back_button'),
                    icon: Icons.chevron_left_rounded,
                    tooltip: context.t('titleBar.back'),
                    enabled: navigator.canGoBack,
                    onPressed: navigator.canGoBack ? navigator.goBack : null,
                  ),
                  const SizedBox(width: 4),
                  _TitleNavButton(
                    key: const Key('title_bar_forward_button'),
                    icon: Icons.chevron_right_rounded,
                    tooltip: context.t('titleBar.forward'),
                    enabled: navigator.canGoForward,
                    onPressed:
                        navigator.canGoForward ? navigator.goForward : null,
                  ),
                ],
              );
            },
          ),

          // Flexible draggable spacer + centered pill search bar
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: (_) => onStartDrag?.call(),
              onDoubleTap: onToggleMaximize,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: _TitleSearchPill(
                      onTap: onOpenSearch,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Windows caption buttons (Minimize, Maximize/Restore, Close)
          if (showWindowControls)
            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _WindowCaptionButton(
                    key: const Key('title_bar_minimize_button'),
                    icon: Icons.remove_rounded,
                    tooltip: context.t('titleBar.minimize'),
                    onPressed: onMinimize,
                  ),
                  _WindowCaptionButton(
                    key: const Key('title_bar_maximize_button'),
                    icon: isMaximized
                        ? Icons.filter_none_rounded
                        : Icons.crop_square_rounded,
                    iconSize: isMaximized ? 13 : 15,
                    tooltip: isMaximized
                        ? context.t('titleBar.restore')
                        : context.t('titleBar.maximize'),
                    onPressed: onToggleMaximize,
                  ),
                  _WindowCaptionButton(
                    key: const Key('title_bar_close_button'),
                    icon: Icons.close_rounded,
                    tooltip: context.t('titleBar.close'),
                    isClose: true,
                    onPressed: onClose,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _BrandOrb extends StatelessWidget {
  final AppPalette palette;

  const _BrandOrb({required this.palette});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          startAngle: 3.66,
          colors: [palette.b1, palette.b2, palette.b3, palette.b1],
        ),
        border: Border.all(
          color: const Color(0x59FFFFFF),
          width: 1,
        ),
      ),
      child: const DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: Alignment(-0.36, -0.44),
            radius: 0.45,
            colors: [
              Color(0xE6FFFFFF),
              Color(0x40FFFFFF),
              Colors.transparent,
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
      ),
    );
  }
}

class _TitleNavButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final bool enabled;
  final VoidCallback? onPressed;

  const _TitleNavButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.enabled,
    required this.onPressed,
  });

  @override
  State<_TitleNavButton> createState() => _TitleNavButtonState();
}

class _TitleNavButtonState extends State<_TitleNavButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor:
            widget.enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.enabled ? widget.onPressed : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _hovered && widget.enabled
                  ? palette.glass2
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppSpacing.r10),
            ),
            child: Icon(
              widget.icon,
              size: 19,
              color: widget.enabled
                  ? (_hovered ? palette.text : palette.text2)
                  : palette.text3.withAlpha(90),
            ),
          ),
        ),
      ),
    );
  }
}

class _TitleSearchPill extends StatefulWidget {
  final VoidCallback? onTap;

  const _TitleSearchPill({this.onTap});

  @override
  State<_TitleSearchPill> createState() => _TitleSearchPillState();
}

class _TitleSearchPillState extends State<_TitleSearchPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Semantics(
      button: true,
      label: context.t('titleBar.searchPlaceholder'),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          key: const Key('title_bar_search_button'),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            height: 32,
            padding: const EdgeInsetsDirectional.only(start: 14, end: 6),
            decoration: BoxDecoration(
              color: _hovered ? palette.glass2 : palette.glass1,
              borderRadius: AppSpacing.brPill,
              border: Border.all(
                color: _hovered ? palette.strokeHi : palette.stroke,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  size: 16,
                  color: palette.text3,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    context.t('titleBar.searchPlaceholder'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(
                      color: palette.text3,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: palette.glass2,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    context.t('titleBar.searchShortcut'),
                    style: AppTypography.tabularCaption.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: palette.text2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WindowCaptionButton extends StatefulWidget {
  final IconData icon;
  final double iconSize;
  final String tooltip;
  final bool isClose;
  final VoidCallback? onPressed;

  const _WindowCaptionButton({
    super.key,
    required this.icon,
    this.iconSize = 16,
    required this.tooltip,
    this.isClose = false,
    required this.onPressed,
  });

  @override
  State<_WindowCaptionButton> createState() => _WindowCaptionButtonState();
}

class _WindowCaptionButtonState extends State<_WindowCaptionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final bgColor = _hovered
        ? (widget.isClose ? palette.closeHover : palette.glass2)
        : Colors.transparent;
    final fgColor = _hovered
        ? (widget.isClose ? Colors.white : palette.text)
        : palette.text2;

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: widget.onPressed != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            width: 46,
            height: 44,
            color: bgColor,
            alignment: Alignment.center,
            child: Icon(
              widget.icon,
              size: widget.iconSize,
              color: fgColor,
            ),
          ),
        ),
      ),
    );
  }
}
