import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../settings/settings_store.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_typography.dart';

/// 4-mode Home Look segmented switcher matching `design_ref/Main.dc.html`
/// (`Follow song` | `Vivid` | `Dark` | `Light`).
class HomeLookSwitcher extends StatelessWidget {
  /// Persistent settings store updated when a mode is tapped.
  final SettingsStore settingsStore;

  /// Creates a [HomeLookSwitcher].
  const HomeLookSwitcher({
    super.key,
    required this.settingsStore,
  });

  static const List<(String, String)> _modes = [
    ('follow', 'home.look.follow'),
    ('vivid', 'home.look.vivid'),
    ('dark', 'home.look.dark'),
    ('light', 'home.look.light'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final activeMode = settingsStore.settings.homeLook;

    return Semantics(
      container: true,
      label: context.t('home.look.label'),
      child: Container(
        key: const Key('home_look_switcher'),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: palette.glass1,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: palette.stroke),
        ),
        child: Wrap(
          spacing: 2,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final (value, labelKey) in _modes)
              _LookSegmentButton(
                key: Key('home_look_$value'),
                label: context.t(labelKey),
                selected: activeMode == value,
                onTap: () {
                  if (activeMode != value) {
                    settingsStore.update((s) => s.copyWith(homeLook: value));
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _LookSegmentButton extends StatefulWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LookSegmentButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_LookSegmentButton> createState() => _LookSegmentButtonState();
}

class _LookSegmentButtonState extends State<_LookSegmentButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.selected
                ? palette.glass3
                : (_hovered ? palette.glass2 : Colors.transparent),
            borderRadius: BorderRadius.circular(10),
            border: widget.selected
                ? Border.all(color: palette.strokeHi)
                : null,
          ),
          child: Text(
            widget.label,
            style: AppTypography.caption.copyWith(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: widget.selected ? palette.text : palette.text2,
            ),
          ),
        ),
      ),
    );
  }
}
