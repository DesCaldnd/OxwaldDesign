// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import 'stories/story_registry.dart';
import 'storybook_state.dart';

/// Root widget for the interactive Oxwald Design System Storybook.
class StorybookApp extends StatefulWidget {
  const StorybookApp({super.key, this.state});

  final StorybookState? state;

  @override
  State<StorybookApp> createState() => _StorybookAppState();
}

class _StorybookAppState extends State<StorybookApp> {
  late final StorybookState _state;
  late final bool _ownsState;

  @override
  void initState() {
    super.initState();
    if (widget.state != null) {
      _state = widget.state!;
      _ownsState = false;
    } else {
      _state = StorybookState();
      _ownsState = true;
    }
  }

  @override
  void dispose() {
    if (_ownsState) {
      _state.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (BuildContext context, _) {
        return MaterialApp(
          title: 'Oxwald Design Storybook',
          debugShowCheckedModeBanner: false,
          theme: _state.themeData,
          home: _StorybookShell(state: _state),
        );
      },
    );
  }
}

class _StorybookShell extends StatelessWidget {
  const _StorybookShell({required this.state});

  final StorybookState state;

  static const double _wideThreshold = 900;
  static const double _sidebarWidth = 264;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final bool isWide = MediaQuery.sizeOf(context).width >= _wideThreshold;
    final StoryEntry activeStory = findStoryById(state.selectedStoryId);

    Widget buildStoryContent() {
      final Widget storyWidget = KeyedSubtree(
        key: ValueKey<String>(activeStory.id),
        child: activeStory.builder(context, state),
      );
      if (activeStory.isToken) {
        final MediaQueryData mq = MediaQuery.of(context);
        return OxwaldDensity(
          mode: state.densityMode,
          child: MediaQuery(
            data: mq.copyWith(textScaler: TextScaler.linear(state.textScale)),
            child: storyWidget,
          ),
        );
      }
      return storyWidget;
    }

    return Scaffold(
      backgroundColor: colors.bg,
      drawer: isWide
          ? null
          : Drawer(
              backgroundColor: colors.surface1,
              width: _sidebarWidth,
              child: _CatalogSidebar(
                state: state,
                onSelect: (String id) {
                  state.selectStory(id);
                  Navigator.of(context).pop();
                },
              ),
            ),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (isWide)
              SizedBox(
                width: _sidebarWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surface1,
                    border: Border(right: BorderSide(color: colors.divider)),
                  ),
                  child: _CatalogSidebar(
                    state: state,
                    onSelect: state.selectStory,
                  ),
                ),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _GlobalAddonsBar(
                    state: state,
                    showMenuButton: !isWide,
                  ),
                  Expanded(child: buildStoryContent()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogSidebar extends StatelessWidget {
  const _CatalogSidebar({
    required this.state,
    required this.onSelect,
  });

  final StorybookState state;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(
            OxwaldSpacing.s16,
            OxwaldSpacing.s16,
            OxwaldSpacing.s16,
            OxwaldSpacing.s12,
          ),
          child: Row(
            children: <Widget>[
              const OxwaldAppIcon(
                icon: Icons.auto_awesome_rounded,
                size: OxwaldAppIconSize.sm,
              ),
              const SizedBox(width: OxwaldSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('Oxwald Design', style: text.titleSmall),
                    Text(
                      'Interactive Storybook',
                      style: text.caption.copyWith(color: colors.textMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, color: colors.divider),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: OxwaldSpacing.s12,
              vertical: OxwaldSpacing.s12,
            ),
            children: <Widget>[
              for (int s = 0; s < storybookSections.length; s++) ...<Widget>[
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    OxwaldSpacing.s8,
                    s == 0 ? OxwaldSpacing.s4 : OxwaldSpacing.s16,
                    OxwaldSpacing.s8,
                    OxwaldSpacing.s8,
                  ),
                  child: Text(
                    storybookSections[s].title.toUpperCase(),
                    style: text.overline,
                  ),
                ),
                for (final StoryEntry entry in storybookSections[s].entries)
                  _SidebarItem(
                    entry: entry,
                    selected: entry.id == state.selectedStoryId,
                    onTap: () => onSelect(entry.id),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.entry,
    required this.selected,
    required this.onTap,
  });

  final StoryEntry entry;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: ValueKey<String>('sidebar_${entry.id}'),
          onTap: onTap,
          borderRadius: OxwaldRadius.tileBorder,
          child: AnimatedContainer(
            duration: OxwaldMotion.fast,
            curve: OxwaldMotion.curve,
            padding: const EdgeInsets.symmetric(
              horizontal: OxwaldSpacing.s12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: selected ? accent.accentTint : Colors.transparent,
              borderRadius: OxwaldRadius.tileBorder,
              border: selected
                  ? Border.all(color: accent.accent.withValues(alpha: 0.35))
                  : null,
            ),
            child: Row(
              children: <Widget>[
                Icon(
                  entry.icon,
                  size: 16,
                  color: selected ? accent.accent : colors.textMuted,
                ),
                const SizedBox(width: OxwaldSpacing.s8),
                Expanded(
                  child: Text(
                    entry.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodySmall.copyWith(
                      color:
                          selected ? accent.accentLight : colors.textSecondary,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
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

class _GlobalAddonsBar extends StatelessWidget {
  const _GlobalAddonsBar({
    required this.state,
    required this.showMenuButton,
  });

  final StorybookState state;
  final bool showMenuButton;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: OxwaldSpacing.s16,
        vertical: OxwaldSpacing.s12,
      ),
      decoration: BoxDecoration(
        color: colors.surface1,
        border: Border(bottom: BorderSide(color: colors.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Wrap(
            spacing: OxwaldSpacing.s8,
            runSpacing: OxwaldSpacing.s8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              if (showMenuButton)
                Builder(
                  builder: (BuildContext scaffoldCtx) => OxwaldIconButton(
                    icon: Icons.menu_rounded,
                    semanticLabel: 'Open catalog',
                    bordered: true,
                    onPressed: () => Scaffold.of(scaffoldCtx).openDrawer(),
                  ),
                ),
              // Theme toggle (Dark / Light)
              OxwaldChip(
                key: const ValueKey<String>('addon_theme_toggle'),
                label: state.isDark ? 'Dark' : 'Light',
                icon: state.isDark
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
                selected: true,
                tone: OxwaldTone.neutral,
                onTap: state.toggleBrightness,
              ),
              // Accent preset + Custom seed menu
              PopupMenuButton<int>(
                key: const ValueKey<String>('addon_accent_menu'),
                tooltip: 'Select accent preset or custom seed',
                color: colors.sheet,
                onSelected: (int index) {
                  if (index == -1) {
                    state.enableCustomSeed();
                  } else {
                    state.selectPreset(index);
                  }
                },
                itemBuilder: (BuildContext menuCtx) => <PopupMenuEntry<int>>[
                  for (int i = 0; i < OxwaldAccents.presets.length; i++)
                    PopupMenuItem<int>(
                      value: i,
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: OxwaldAccents.presets[i].theme
                                  .forBrightness(state.brightness)
                                  .accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: OxwaldSpacing.s8),
                          Expanded(
                            child: Text(
                              OxwaldAccents.presets[i].label,
                              style: text.bodySmall.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                          if (!state.useCustomSeed && state.presetIndex == i)
                            Icon(
                              Icons.check_rounded,
                              size: 16,
                              color: accent.accent,
                            ),
                        ],
                      ),
                    ),
                  const PopupMenuDivider(),
                  PopupMenuItem<int>(
                    value: -1,
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.tune_rounded,
                          size: 16,
                          color: state.customSeedColor,
                        ),
                        const SizedBox(width: OxwaldSpacing.s8),
                        Expanded(
                          child: Text(
                            'Custom seed',
                            style: text.bodySmall.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                        if (state.useCustomSeed)
                          Icon(
                            Icons.check_rounded,
                            size: 16,
                            color: accent.accent,
                          ),
                      ],
                    ),
                  ),
                ],
                child: IgnorePointer(
                  child: OxwaldChip(
                    label: state.useCustomSeed
                        ? 'Seed ${formatHex(state.customSeedColor)}'
                        : state.activePreset.label,
                    icon: Icons.circle,
                    selected: true,
                    tone: OxwaldTone.accent,
                  ),
                ),
              ),
              // Density toggle (Touch / Desktop)
              OxwaldChip(
                key: const ValueKey<String>('addon_density_toggle'),
                label: state.densityMode == OxwaldDensityMode.touch
                    ? 'Touch'
                    : 'Desktop',
                icon: state.densityMode == OxwaldDensityMode.touch
                    ? Icons.touch_app_rounded
                    : Icons.mouse_rounded,
                selected: true,
                tone: OxwaldTone.neutral,
                onTap: () => state.setDensityMode(
                  state.densityMode == OxwaldDensityMode.touch
                      ? OxwaldDensityMode.desktop
                      : OxwaldDensityMode.touch,
                ),
              ),
              // Viewport breakpoint menu
              PopupMenuButton<ViewportPreset>(
                key: const ValueKey<String>('addon_viewport_menu'),
                tooltip: 'Preview viewport breakpoint',
                color: colors.sheet,
                onSelected: state.setViewportPreset,
                itemBuilder: (_) => <PopupMenuEntry<ViewportPreset>>[
                  for (final ViewportPreset preset in ViewportPreset.values)
                    PopupMenuItem<ViewportPreset>(
                      value: preset,
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              preset.label,
                              style: text.bodySmall.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                          if (preset == state.viewportPreset)
                            Icon(
                              Icons.check_rounded,
                              size: 16,
                              color: accent.accent,
                            ),
                        ],
                      ),
                    ),
                ],
                child: IgnorePointer(
                  child: OxwaldChip(
                    label: state.viewportPreset.label,
                    icon: Icons.devices_rounded,
                    selected: state.viewportPreset != ViewportPreset.auto,
                    tone: OxwaldTone.info,
                  ),
                ),
              ),
              // Text scale toggle (1.0x / 1.3x)
              OxwaldChip(
                key: const ValueKey<String>('addon_scale_toggle'),
                label: '${state.textScale.toStringAsFixed(1)}x',
                icon: Icons.format_size_rounded,
                selected: state.textScale > 1.0,
                tone: OxwaldTone.violet,
                onTap: () => state.setTextScale(
                  state.textScale > 1.0 ? 1.0 : 1.3,
                ),
              ),
            ],
          ),
          if (state.useCustomSeed) ...<Widget>[
            const SizedBox(height: OxwaldSpacing.s8),
            OxwaldSliderRow(
              label: 'Custom Seed Hue',
              value: state.customHue,
              min: 0,
              max: 360,
              valueLabel:
                  '${state.customHue.round()}° · ${formatHex(state.customSeedColor)}',
              onChanged: state.setCustomHue,
            ),
          ],
        ],
      ),
    );
  }
}
