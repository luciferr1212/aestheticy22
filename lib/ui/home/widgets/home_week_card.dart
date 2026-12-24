import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../l10n/number_format.dart';
import '../../theme/app_palette.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_typography.dart';

/// Compact "This week" 7-day listening bar card matching `.card.week` in
/// `design_ref/Main.dc.html`.
class HomeWeekCard extends StatelessWidget {
  /// Total milliseconds listened over the last 7 days.
  final int totalMs;

  /// Daily listening totals in milliseconds (7 entries, oldest to newest).
  final List<int> dailyMs;

  /// Short weekday labels matching [dailyMs] (7 entries).
  final List<String> dayLabels;

  /// Optional tap callback (e.g., opens the full Stats screen).
  final VoidCallback? onTap;

  /// Creates a [HomeWeekCard].
  const HomeWeekCard({
    super.key,
    required this.totalMs,
    required this.dailyMs,
    required this.dayLabels,
    this.onTap,
  });

  String _formatTotal(BuildContext context, int ms) {
    final totalMinutes = (ms / 60000).floor();
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    final raw = hours > 0 ? '${hours}h ${mins}m' : '${mins}m';
    return context.localizeDigitsText(raw);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final maxMs = dailyMs.fold<int>(0, math.max);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.br20,
        hoverColor: palette.glass2,
        child: Container(
          key: const Key('home_week_card'),
          height: 224,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
          decoration: BoxDecoration(
            color: palette.glass1,
            borderRadius: AppSpacing.br20,
            border: Border.all(color: palette.stroke),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.t('home.thisWeek').toUpperCase(),
                style: AppTypography.eyebrow.copyWith(color: palette.text3),
              ),
              const SizedBox(height: 8),
              Text(
                _formatTotal(context, totalMs),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bigMetric.copyWith(
                  fontSize: 40,
                  color: palette.text,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < 7; i++) ...[
                      if (i > 0) const SizedBox(width: 8),
                      Expanded(
                        child: _DayBar(
                          fraction: maxMs > 0 && i < dailyMs.length
                              ? (dailyMs[i] / maxMs).clamp(0.10, 1.0)
                              : 0.12,
                          label: i < dayLabels.length ? dayLabels[i] : '',
                          hasData: maxMs > 0 && i < dailyMs.length && dailyMs[i] > 0,
                          palette: palette,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DayBar extends StatelessWidget {
  final double fraction;
  final String label;
  final bool hasData;
  final AppPalette palette;

  const _DayBar({
    required this.fraction,
    required this.label,
    required this.hasData,
    required this.palette,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: fraction,
              widthFactor: 1.0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(7),
                    bottom: Radius.circular(3),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: hasData
                        ? [
                            palette.accent,
                            palette.accent.withAlpha(64),
                          ]
                        : [
                            palette.glass3,
                            palette.glass1,
                          ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: AppTypography.tabularCaption.copyWith(
            fontSize: 11,
            color: palette.text3,
          ),
        ),
      ],
    );
  }
}
