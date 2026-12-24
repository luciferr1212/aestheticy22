import 'package:flutter/material.dart';

import '../../features/collections/user_collections.dart';
import '../glass/glass_surface.dart';
import '../l10n/app_strings.dart';
import '../l10n/number_format.dart';
import '../settings/settings_store.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'app_navigator.dart';

/// Floating frosted-glass navigation rail matching `design_ref/Sidebar.dc.html`.
///
/// Renders at 240dp expanded (64dp compact) with rounded-28 corners,
/// active pill highlight + 3px start-edge accent indicator bar, and live
/// playlist count badges while preserving all existing destinations and keys.
class Sidebar extends StatelessWidget {
  /// The application navigation coordinator.
  final AppNavigator navigator;

  /// The settings store for persisting compact state.
  final SettingsStore settingsStore;

  /// Optional callback to trigger folder management sheet.
  final VoidCallback onOpenFolders;

  /// Creates a [Sidebar].
  const Sidebar({
    super.key,
    required this.navigator,
    required this.settingsStore,
    required this.onOpenFolders,
  });

  @override
  Widget build(BuildContext context) {
    final collections = UserCollectionsScope.maybeOf(context);
    final listenable = collections != null
        ? Listenable.merge([settingsStore, collections])
        : settingsStore;

    return ListenableBuilder(
      listenable: listenable,
      builder: (context, _) {
        final settings = settingsStore.settings;
        final isCompact = settings.sidebarCompact;
        final reduceMotion = settings.reduceMotion;

        final width = isCompact ? 64.0 : 240.0;
        final animDuration =
            reduceMotion ? Duration.zero : const Duration(milliseconds: 160);
        final playlistCount = collections?.playlists.length ?? 0;
        final playlistBadge = playlistCount > 0
            ? context.formatCountLocalized(playlistCount)
            : null;

        return AnimatedContainer(
          duration: animDuration,
          curve: Curves.easeOutCubic,
          width: width,
          child: GlassSurface(
            density: GlassDensity.sidebar,
            borderRadius: AppSpacing.r28,
            margin: const EdgeInsetsDirectional.only(
              start: 12,
              top: 4,
              bottom: 12,
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Compact toggle header
                _SidebarCompactRow(
                  isCompact: isCompact,
                  onToggleCompact: () {
                    settingsStore.update(
                      (s) => s.copyWith(sidebarCompact: !s.sidebarCompact),
                    );
                  },
                ),

                // Navigation sections
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (!isCompact)
                          _SectionHeader(title: context.t('nav.browse')),
                        _SidebarTile(
                          key: const Key('sidebar_home'),
                          icon: Icons.home_outlined,
                          selectedIcon: Icons.home_rounded,
                          title: context.t('nav.home'),
                          isCompact: isCompact,
                          isSelected: navigator.current == AppDestination.home,
                          onTap: () => navigator.navigateTo(AppDestination.home),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_albums'),
                          icon: Icons.album_outlined,
                          selectedIcon: Icons.album_rounded,
                          title: context.t('nav.albums'),
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.albums ||
                              navigator.current == AppDestination.albumDetail,
                          onTap: () =>
                              navigator.navigateTo(AppDestination.albums),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_artists'),
                          icon: Icons.person_outline_rounded,
                          selectedIcon: Icons.person_rounded,
                          title: context.t('nav.artists'),
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.artists ||
                              navigator.current == AppDestination.artistDetail,
                          onTap: () =>
                              navigator.navigateTo(AppDestination.artists),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_tracks'),
                          icon: Icons.music_note_outlined,
                          selectedIcon: Icons.music_note_rounded,
                          title: context.t('nav.tracks'),
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.tracks,
                          onTap: () =>
                              navigator.navigateTo(AppDestination.tracks),
                        ),

                        const SizedBox(height: 8),
                        if (!isCompact)
                          _SectionHeader(title: context.t('nav.yours')),
                        _SidebarTile(
                          key: const Key('sidebar_playlists'),
                          icon: Icons.queue_music_outlined,
                          selectedIcon: Icons.queue_music_rounded,
                          title: context.t('nav.playlists'),
                          trailingText: playlistBadge,
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.playlists ||
                              navigator.current ==
                                  AppDestination.playlistDetail ||
                              navigator.current ==
                                  AppDestination.smartPlaylistDetail,
                          onTap: () => navigator.openPlaylists(),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_favorites'),
                          icon: Icons.favorite_border_rounded,
                          selectedIcon: Icons.favorite_rounded,
                          title: context.t('nav.favorites'),
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.favorites,
                          onTap: () => navigator.openFavorites(),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_recent'),
                          icon: Icons.history_rounded,
                          selectedIcon: Icons.history_rounded,
                          title: context.t('nav.recent'),
                          isCompact: isCompact,
                          isSelected: navigator.current ==
                              AppDestination.recentlyPlayed,
                          onTap: () => navigator.openRecentlyPlayed(),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_stats'),
                          icon: Icons.bar_chart_rounded,
                          selectedIcon: Icons.bar_chart_rounded,
                          title: context.t('nav.stats'),
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.stats ||
                              navigator.current == AppDestination.wrapped,
                          onTap: () =>
                              navigator.navigateTo(AppDestination.stats),
                        ),

                        const SizedBox(height: 8),
                        if (!isCompact)
                          _SectionHeader(title: context.t('nav.tools')),
                        _SidebarTile(
                          key: const Key('sidebar_audio_lab'),
                          icon: Icons.science_outlined,
                          selectedIcon: Icons.science_rounded,
                          title: context.t('nav.audioLab'),
                          isCompact: isCompact,
                          isSelected:
                              navigator.current == AppDestination.audioLab,
                          onTap: () =>
                              navigator.navigateTo(AppDestination.audioLab),
                        ),
                        _SidebarTile(
                          key: const Key('sidebar_last_fm'),
                          icon: Icons.graphic_eq_rounded,
                          title: 'Last.fm',
                          isCompact: isCompact,
                          isSoon: true,
                          onTap: null,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 6),
                _SidebarTile(
                  key: const Key('sidebar_folders'),
                  icon: Icons.folder_outlined,
                  selectedIcon: Icons.folder_rounded,
                  title: context.t('nav.folders'),
                  isCompact: isCompact,
                  isSelected: navigator.current == AppDestination.folders,
                  onTap: onOpenFolders,
                ),
                _SidebarTile(
                  key: const Key('sidebar_settings'),
                  icon: Icons.tune_rounded,
                  selectedIcon: Icons.tune_rounded,
                  title: context.t('nav.settings'),
                  isCompact: isCompact,
                  isSelected: navigator.current == AppDestination.settings,
                  onTap: () => navigator.navigateTo(AppDestination.settings),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SidebarCompactRow extends StatelessWidget {
  final bool isCompact;
  final VoidCallback onToggleCompact;

  const _SidebarCompactRow({
    required this.isCompact,
    required this.onToggleCompact,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    if (isCompact) {
      return Center(
        child: IconButton(
          key: const Key('sidebar_toggle_compact'),
          tooltip: context.t('sidebar.toggleTooltip'),
          icon: Icon(
            Icons.menu_rounded,
            color: palette.text2,
            size: 19,
          ),
          onPressed: onToggleCompact,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 12, end: 2, top: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.t('app.credit'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.micro.copyWith(
                color: palette.text3,
                letterSpacing: 1.2,
              ),
            ),
          ),
          IconButton(
            key: const Key('sidebar_toggle_compact'),
            tooltip: context.t('sidebar.toggleTooltip'),
            visualDensity: VisualDensity.compact,
            icon: Icon(
              Icons.menu_open_rounded,
              color: palette.text2,
              size: 18,
            ),
            onPressed: onToggleCompact,
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: 12,
        top: 10,
        bottom: 6,
        end: 12,
      ),
      child: Text(
        title.toUpperCase(),
        style: AppTypography.eyebrow.copyWith(
          fontSize: 11,
          letterSpacing: 1.5,
          color: palette.text3,
        ),
      ),
    );
  }
}

class _SidebarTile extends StatefulWidget {
  final IconData icon;
  final IconData? selectedIcon;
  final String title;
  final String? trailingText;
  final bool isCompact;
  final bool isSelected;
  final bool isSoon;
  final VoidCallback? onTap;

  const _SidebarTile({
    super.key,
    required this.icon,
    this.selectedIcon,
    required this.title,
    this.trailingText,
    required this.isCompact,
    this.isSelected = false,
    this.isSoon = false,
    required this.onTap,
  });

  @override
  State<_SidebarTile> createState() => _SidebarTileState();
}

class _SidebarTileState extends State<_SidebarTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final isEnabled = widget.onTap != null && !widget.isSoon;
    final effectiveIcon = (widget.isSelected && widget.selectedIcon != null)
        ? widget.selectedIcon!
        : widget.icon;

    final Color fgColor;
    if (!isEnabled) {
      fgColor = palette.text3.withAlpha(115);
    } else if (widget.isSelected || _hovered) {
      fgColor = palette.text;
    } else {
      fgColor = palette.text2;
    }

    final Color bgColor;
    if (widget.isSelected) {
      bgColor = palette.glass3;
    } else if (_hovered && isEnabled) {
      bgColor = palette.glass2;
    } else {
      bgColor = Colors.transparent;
    }

    final tileBody = AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      height: 42,
      margin: const EdgeInsets.symmetric(vertical: 1),
      padding: EdgeInsetsDirectional.only(
        start: widget.isCompact ? 0 : 12,
        end: widget.isCompact ? 0 : 10,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(13),
        border: widget.isSelected
            ? Border.all(color: palette.strokeHi, width: 1)
            : null,
      ),
      child: widget.isCompact
          ? Center(
              child: Icon(
                effectiveIcon,
                color: widget.isSelected ? palette.accent : fgColor,
                size: 19,
              ),
            )
          : Row(
              children: [
                Icon(
                  effectiveIcon,
                  color: widget.isSelected ? palette.accent : fgColor,
                  size: 19,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body.copyWith(
                      color: fgColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (widget.trailingText != null)
                  Text(
                    widget.trailingText!,
                    style: AppTypography.tabularCaption.copyWith(
                      fontSize: 12,
                      color: palette.text3,
                    ),
                  )
                else if (widget.isSoon)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: palette.glass2,
                      borderRadius: BorderRadius.circular(AppSpacing.r10),
                    ),
                    child: Text(
                      context.t('common.soon'),
                      style: AppTypography.micro.copyWith(
                        color: palette.text3,
                        fontSize: 9.5,
                      ),
                    ),
                  ),
              ],
            ),
    );

    return Semantics(
      button: true,
      enabled: isEnabled,
      selected: widget.isSelected,
      label: widget.title,
      child: Tooltip(
        message: widget.title,
        waitDuration: widget.isCompact
            ? const Duration(milliseconds: 300)
            : const Duration(seconds: 1),
        child: MouseRegion(
          cursor:
              isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            onTap: isEnabled ? widget.onTap : null,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                tileBody,
                if (widget.isSelected)
                  PositionedDirectional(
                    start: -10,
                    top: 13,
                    child: Container(
                      width: 3,
                      height: 16,
                      decoration: BoxDecoration(
                        color: palette.accent,
                        borderRadius: BorderRadius.circular(2),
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
