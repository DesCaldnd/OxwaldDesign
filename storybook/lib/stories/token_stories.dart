// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';

/// Showcase of all [OxwaldColors] tokens grouped by role.
class ColorsTokenStory extends StatelessWidget {
  const ColorsTokenStory({super.key});

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final List<({String title, List<({String name, Color color})> items})>
        groups = <({String title, List<({String name, Color color})> items})>[
      (
        title: 'Backgrounds & Surfaces',
        items: <({String name, Color color})>[
          (name: 'bg', color: c.bg),
          (name: 'bgGlow', color: c.bgGlow),
          (name: 'surface1', color: c.surface1),
          (name: 'surface2', color: c.surface2),
          (name: 'surfaceInset', color: c.surfaceInset),
          (name: 'sheet', color: c.sheet),
          (name: 'sheetTile', color: c.sheetTile),
        ],
      ),
      (
        title: 'Borders, Tracks & Overlays',
        items: <({String name, Color color})>[
          (name: 'divider', color: c.divider),
          (name: 'borderStrong', color: c.borderStrong),
          (name: 'track', color: c.track),
          (name: 'outline', color: c.outline),
          (name: 'grabber', color: c.grabber),
          (name: 'scrim', color: c.scrim),
        ],
      ),
      (
        title: 'Text Hierarchy',
        items: <({String name, Color color})>[
          (name: 'textPrimary', color: c.textPrimary),
          (name: 'textSecondary', color: c.textSecondary),
          (name: 'textTertiary', color: c.textTertiary),
          (name: 'textMuted', color: c.textMuted),
          (name: 'textDisabled', color: c.textDisabled),
        ],
      ),
      (
        title: 'Semantic Status & Toast',
        items: <({String name, Color color})>[
          (name: 'ok', color: c.ok),
          (name: 'okTint', color: c.okTint),
          (name: 'okInk', color: c.okInk),
          (name: 'warn', color: c.warn),
          (name: 'warnTint', color: c.warnTint),
          (name: 'warnInk', color: c.warnInk),
          (name: 'danger', color: c.danger),
          (name: 'dangerTint', color: c.dangerTint),
          (name: 'dangerInk', color: c.dangerInk),
          (name: 'info', color: c.info),
          (name: 'infoTint', color: c.infoTint),
          (name: 'infoInk', color: c.infoInk),
          (name: 'violet', color: c.violet),
          (name: 'violetTint', color: c.violetTint),
          (name: 'violetInk', color: c.violetInk),
          (name: 'toastBg', color: c.toastBg),
          (name: 'toastFg', color: c.toastFg),
        ],
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(OxwaldSpacing.s24),
      children: <Widget>[
        Text('Colors', style: text.headline),
        const SizedBox(height: OxwaldSpacing.s4),
        Text(
          'Active ${c.brightness.name} palette from OxwaldColors — surfaces, borders, typography ink, and semantic tones.',
          style: text.bodyMedium.copyWith(color: c.textTertiary),
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        for (final ({String title, List<({String name, Color color})> items})
            group in groups) ...<Widget>[
          OxwaldSectionHeader(title: group.title),
          Wrap(
            spacing: OxwaldSpacing.s12,
            runSpacing: OxwaldSpacing.s12,
            children: <Widget>[
              for (final ({String name, Color color}) item in group.items)
                _ColorSwatchCard(name: item.name, color: item.color),
            ],
          ),
          const SizedBox(height: OxwaldSpacing.s24),
        ],
      ],
    );
  }
}

class _ColorSwatchCard extends StatelessWidget {
  const _ColorSwatchCard({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return SizedBox(
      width: 176,
      child: OxwaldCard(
        padding: const EdgeInsets.all(OxwaldSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 52,
              decoration: BoxDecoration(
                color: color,
                borderRadius: OxwaldRadius.tileBorder,
                border: Border.all(color: c.divider),
              ),
            ),
            const SizedBox(height: OxwaldSpacing.s8),
            Text(
              name,
              style: text.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              formatHex(color),
              style: text.mono.copyWith(fontSize: 12, color: c.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}

/// Showcase of all 10 [OxwaldAccents.presets] plus interactive `fromSeed` and
/// WCAG AA contrast verification.
class AccentsTokenStory extends StatelessWidget {
  const AccentsTokenStory({super.key, required this.state});

  final StorybookState state;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final OxwaldAccentTheme customTheme = OxwaldAccentTheme.fromSeed(
      state.customSeedColor,
      brightness: state.brightness,
    );
    final double customPrimaryContrast = OxwaldAccentTheme.contrastRatio(
      customTheme.accent,
      customTheme.onAccent,
    );
    final double customTintContrast = OxwaldAccentTheme.contrastRatio(
      customTheme.accentLight,
      customTheme.accentTint,
    );

    return ListView(
      padding: const EdgeInsets.all(OxwaldSpacing.s24),
      children: <Widget>[
        Text('Accents', style: text.headline),
        const SizedBox(height: OxwaldSpacing.s4),
        Text(
          'All 10 ecosystem accent presets and OxwaldAccentTheme.fromSeed with live WCAG AA (>= 4.5:1) contrast checks.',
          style: text.bodyMedium.copyWith(color: c.textTertiary),
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        const OxwaldSectionHeader(
          title: 'OxwaldAccents.presets (Tap to apply)',
        ),
        Wrap(
          spacing: OxwaldSpacing.s12,
          runSpacing: OxwaldSpacing.s12,
          children: <Widget>[
            for (int i = 0; i < OxwaldAccents.presets.length; i++)
              _AccentPresetCard(
                preset: OxwaldAccents.presets[i],
                brightness: state.brightness,
                selected: !state.useCustomSeed && state.presetIndex == i,
                onTap: () => state.selectPreset(i),
              ),
          ],
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        const OxwaldSectionHeader(title: 'OxwaldAccentTheme.fromSeed Lab'),
        OxwaldCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: OxwaldSpacing.s12,
                runSpacing: OxwaldSpacing.s8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: state.customSeedColor,
                      borderRadius: OxwaldRadius.tileBorder,
                      border: Border.all(color: c.borderStrong),
                    ),
                  ),
                  Text(
                    'Seed ${formatHex(state.customSeedColor)}',
                    style: text.monoStrong,
                  ),
                  OxwaldPill(
                    label:
                        'accent/onAccent ${customPrimaryContrast.toStringAsFixed(2)}:1',
                    tone: customPrimaryContrast >= 4.5
                        ? OxwaldTone.ok
                        : OxwaldTone.danger,
                    mono: true,
                    compact: true,
                  ),
                  OxwaldPill(
                    label:
                        'accentLight/Tint ${customTintContrast.toStringAsFixed(2)}:1',
                    tone: customTintContrast >= 4.5
                        ? OxwaldTone.ok
                        : OxwaldTone.danger,
                    mono: true,
                    compact: true,
                  ),
                  OxwaldButton(
                    label: state.useCustomSeed
                        ? 'Active in Storybook'
                        : 'Apply Custom Seed',
                    size: OxwaldButtonSize.sm,
                    variant: state.useCustomSeed
                        ? OxwaldButtonVariant.tonal
                        : OxwaldButtonVariant.primary,
                    onPressed: state.enableCustomSeed,
                  ),
                ],
              ),
              const SizedBox(height: OxwaldSpacing.s16),
              OxwaldSliderRow(
                label: 'Hue',
                value: state.customHue,
                min: 0,
                max: 360,
                valueLabel: '${state.customHue.round()}°',
                onChanged: state.setCustomHue,
              ),
              const SizedBox(height: OxwaldSpacing.s8),
              OxwaldSliderRow(
                label: 'Saturation',
                value: state.customSaturation,
                min: 0.15,
                max: 1.0,
                valueLabel: '${(state.customSaturation * 100).round()}%',
                onChanged: state.setCustomSaturation,
              ),
              const SizedBox(height: OxwaldSpacing.s8),
              OxwaldSliderRow(
                label: 'Lightness',
                value: state.customLightness,
                min: 0.25,
                max: 0.80,
                valueLabel: '${(state.customLightness * 100).round()}%',
                onChanged: state.setCustomLightness,
              ),
              const SizedBox(height: OxwaldSpacing.s16),
              _AccentSwatchesRow(theme: customTheme),
            ],
          ),
        ),
      ],
    );
  }
}

class _AccentPresetCard extends StatelessWidget {
  const _AccentPresetCard({
    required this.preset,
    required this.brightness,
    required this.selected,
    required this.onTap,
  });

  final OxwaldAccentPreset preset;
  final Brightness brightness;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final OxwaldAccentTheme resolved = preset.theme.forBrightness(brightness);
    final double c1 = OxwaldAccentTheme.contrastRatio(
      resolved.accent,
      resolved.onAccent,
    );
    final double c2 = OxwaldAccentTheme.contrastRatio(
      resolved.accentLight,
      resolved.accentTint,
    );
    final bool pass = c1 >= 4.5 && c2 >= 4.5;

    return SizedBox(
      width: 280,
      child: OxwaldCard(
        selected: selected,
        onTap: onTap,
        padding: const EdgeInsets.all(OxwaldSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: resolved.accent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: OxwaldSpacing.s8),
                Expanded(
                  child: Text(preset.label, style: context.oxText.titleSmall),
                ),
                OxwaldPill(
                  label: pass ? 'AA ${c1.toStringAsFixed(1)}:1' : 'FAIL',
                  tone: pass ? OxwaldTone.ok : OxwaldTone.danger,
                  mono: true,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: OxwaldSpacing.s8),
            _AccentSwatchesRow(theme: resolved, compact: true),
            const SizedBox(height: OxwaldSpacing.s8),
            Text(
              'id: ${preset.id} · tint contrast ${c2.toStringAsFixed(1)}:1',
              style: context.oxText.caption.copyWith(
                color: context.oxColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccentSwatchesRow extends StatelessWidget {
  const _AccentSwatchesRow({required this.theme, this.compact = false});

  final OxwaldAccentTheme theme;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final List<({String name, Color color})> tokens =
        <({String name, Color color})>[
      (name: 'accent', color: theme.accent),
      (name: 'strong', color: theme.accentStrong),
      (name: 'light', color: theme.accentLight),
      (name: 'tint', color: theme.accentTint),
      (name: 'tint2', color: theme.accentTint2),
      (name: 'onAcc', color: theme.onAccent),
    ];

    return Row(
      children: <Widget>[
        for (int i = 0; i < tokens.length; i++) ...<Widget>[
          Expanded(
            child: Tooltip(
              message: '${tokens[i].name}: ${formatHex(tokens[i].color)}',
              child: Column(
                children: <Widget>[
                  Container(
                    height: compact ? 24 : 34,
                    decoration: BoxDecoration(
                      color: tokens[i].color,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(OxwaldRadius.xs),
                      ),
                      border: Border.all(color: context.oxColors.divider),
                    ),
                  ),
                  if (!compact) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      tokens[i].name,
                      style: context.oxText.caption.copyWith(fontSize: 10),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (i < tokens.length - 1) const SizedBox(width: 4),
        ],
      ],
    );
  }
}

/// Showcase of all 15 [OxwaldTypography] roles.
class TypographyTokenStory extends StatelessWidget {
  const TypographyTokenStory({super.key});

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldTypography t = context.oxText;

    final List<({String name, String family, TextStyle style, String sample})>
        roles =
        <({String name, String family, TextStyle style, String sample})>[
      (
        name: 'display',
        family: 'Onest',
        style: t.display,
        sample: 'Oxwald Ecosystem',
      ),
      (
        name: 'headline',
        family: 'Onest',
        style: t.headline,
        sample: 'Workspace Security & Sync',
      ),
      (
        name: 'titleLarge',
        family: 'Onest',
        style: t.titleLarge,
        sample: 'Connected Devices',
      ),
      (
        name: 'titleMedium',
        family: 'Onest',
        style: t.titleMedium,
        sample: 'Primary Storage Volume',
      ),
      (
        name: 'titleSmall',
        family: 'Onest',
        style: t.titleSmall,
        sample: 'Automatic Background Updates',
      ),
      (
        name: 'body',
        family: 'Onest',
        style: t.body,
        sample: 'Cross-platform design system shared across all Oxwald apps.',
      ),
      (
        name: 'bodyMedium',
        family: 'Onest',
        style: t.bodyMedium,
        sample: 'Medium emphasis body text for descriptions and metadata.',
      ),
      (
        name: 'bodySmall',
        family: 'Onest',
        style: t.bodySmall,
        sample: 'Secondary helper copy, subtitles, and compact table notes.',
      ),
      (
        name: 'label',
        family: 'Onest',
        style: t.label,
        sample: 'Continue with OxwaldId',
      ),
      (
        name: 'caption',
        family: 'Onest',
        style: t.caption,
        sample: 'Last synced 2 minutes ago · 14.2 MB cached',
      ),
      (
        name: 'overline',
        family: 'Onest',
        style: t.overline,
        sample: 'SECTION OVERLINE HEADER',
      ),
      (
        name: 'mono',
        family: 'JetBrainsMono',
        style: t.mono,
        sample: 'ox_live_8f92a1c4d3e7b605',
      ),
      (
        name: 'monoStrong',
        family: 'JetBrainsMono',
        style: t.monoStrong,
        sample: 'SHA-256 9A4F:1C08:E27B:55D1',
      ),
      (
        name: 'monoValue',
        family: 'JetBrainsMono',
        style: t.monoValue,
        sample: '1,284.50 GB',
      ),
      (
        name: 'kbd',
        family: 'JetBrainsMono',
        style: t.kbd,
        sample: '⌘K  ·  Ctrl+Shift+P',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(OxwaldSpacing.s24),
      children: <Widget>[
        Text('Typography', style: t.headline),
        const SizedBox(height: OxwaldSpacing.s4),
        Text(
          '15 semantic text roles powered by bundled Onest (variable) and JetBrainsMono fonts.',
          style: t.bodyMedium.copyWith(color: c.textTertiary),
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        OxwaldGroupedList(
          header: 'Text Roles (${roles.length})',
          children: <Widget>[
            for (final ({
              String name,
              String family,
              TextStyle style,
              String sample,
            }) role in roles)
              Padding(
                padding: const EdgeInsets.all(OxwaldSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      spacing: OxwaldSpacing.s8,
                      runSpacing: OxwaldSpacing.s4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        OxwaldPill(
                          label: role.name,
                          tone: role.family == 'JetBrainsMono'
                              ? OxwaldTone.violet
                              : OxwaldTone.accent,
                          mono: true,
                          compact: true,
                        ),
                        Text(
                          '${role.family} · ${role.style.fontSize?.toStringAsFixed(0)}px · w${role.style.fontWeight?.value} · h ${role.style.height?.toStringAsFixed(2)}',
                          style: t.mono.copyWith(
                            fontSize: 11,
                            color: c.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: OxwaldSpacing.s8),
                    Text(role.sample, style: role.style),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Showcase of [OxwaldSpacing] and [OxwaldDensityData] (`touch` vs `desktop`).
class SpacingSizesTokenStory extends StatelessWidget {
  const SpacingSizesTokenStory({super.key});

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldAccentTheme a = context.oxAccent;
    final OxwaldTypography t = context.oxText;

    final List<({String name, double value})> spacings =
        <({String name, double value})>[
      (name: 's4', value: OxwaldSpacing.s4),
      (name: 's8', value: OxwaldSpacing.s8),
      (name: 's12', value: OxwaldSpacing.s12),
      (name: 's16', value: OxwaldSpacing.s16),
      (name: 's20', value: OxwaldSpacing.s20),
      (name: 's24', value: OxwaldSpacing.s24),
      (name: 's32', value: OxwaldSpacing.s32),
      (name: 's40', value: OxwaldSpacing.s40),
      (name: 'gutter', value: OxwaldSpacing.gutter),
      (name: 'desktopGutter', value: OxwaldSpacing.desktopGutter),
    ];

    const OxwaldDensityData touch = OxwaldDensityData.touch;
    const OxwaldDensityData desktop = OxwaldDensityData.desktop;

    final List<({String metric, double touchVal, double desktopVal})> metrics =
        <({String metric, double touchVal, double desktopVal})>[
      (
        metric: 'buttonHeightSm',
        touchVal: touch.buttonHeightSm,
        desktopVal: desktop.buttonHeightSm,
      ),
      (
        metric: 'buttonHeightMd',
        touchVal: touch.buttonHeightMd,
        desktopVal: desktop.buttonHeightMd,
      ),
      (
        metric: 'buttonHeightLg',
        touchVal: touch.buttonHeightLg,
        desktopVal: desktop.buttonHeightLg,
      ),
      (
        metric: 'inputHeight',
        touchVal: touch.inputHeight,
        desktopVal: desktop.inputHeight,
      ),
      (
        metric: 'listTileMinHeight',
        touchVal: touch.listTileMinHeight,
        desktopVal: desktop.listTileMinHeight,
      ),
      (
        metric: 'iconButtonSize',
        touchVal: touch.iconButtonSize,
        desktopVal: desktop.iconButtonSize,
      ),
      (
        metric: 'navItemHeight',
        touchVal: touch.navItemHeight,
        desktopVal: desktop.navItemHeight,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(OxwaldSpacing.s24),
      children: <Widget>[
        Text('Spacing & Sizes', style: t.headline),
        const SizedBox(height: OxwaldSpacing.s4),
        Text(
          '4px-grid spacing scale (OxwaldSpacing) and adaptive control heights (OxwaldDensity.touch vs desktop).',
          style: t.bodyMedium.copyWith(color: c.textTertiary),
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        const OxwaldSectionHeader(title: 'OxwaldSpacing'),
        OxwaldCard(
          child: Column(
            children: <Widget>[
              for (int i = 0; i < spacings.length; i++) ...<Widget>[
                Row(
                  children: <Widget>[
                    SizedBox(
                      width: 112,
                      child: Text(spacings[i].name, style: t.monoStrong),
                    ),
                    SizedBox(
                      width: 52,
                      child: Text(
                        '${spacings[i].value.toInt()}px',
                        style: t.mono.copyWith(color: c.textMuted),
                      ),
                    ),
                    Container(
                      width: spacings[i].value * 4,
                      height: 16,
                      decoration: BoxDecoration(
                        color: a.accent,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(OxwaldRadius.xs),
                        ),
                      ),
                    ),
                  ],
                ),
                if (i < spacings.length - 1)
                  const SizedBox(height: OxwaldSpacing.s12),
              ],
            ],
          ),
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        const OxwaldSectionHeader(title: 'OxwaldDensity: Touch vs Desktop'),
        OxwaldTable(
          columns: const <OxwaldTableColumn>[
            OxwaldTableColumn(label: 'Metric', flex: 2),
            OxwaldTableColumn(
              label: 'Touch',
              width: 100,
              alignment: Alignment.centerRight,
            ),
            OxwaldTableColumn(
              label: 'Desktop',
              width: 100,
              alignment: Alignment.centerRight,
            ),
          ],
          rows: <List<Widget>>[
            for (final ({String metric, double touchVal, double desktopVal}) m
                in metrics)
              <Widget>[
                Text(m.metric, style: t.monoStrong),
                Text('${m.touchVal.toInt()} px', style: t.mono),
                Text('${m.desktopVal.toInt()} px', style: t.mono),
              ],
          ],
        ),
      ],
    );
  }
}

/// Showcase of [OxwaldRadius], [OxwaldMotion], and [OxwaldElevation].
class RadiiMotionTokenStory extends StatefulWidget {
  const RadiiMotionTokenStory({super.key});

  @override
  State<RadiiMotionTokenStory> createState() => _RadiiMotionTokenStoryState();
}

class _RadiiMotionTokenStoryState extends State<RadiiMotionTokenStory> {
  bool _toggled = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldAccentTheme a = context.oxAccent;
    final OxwaldTypography t = context.oxText;

    final List<({String name, double radius})> radii =
        <({String name, double radius})>[
      (name: 'xs', radius: OxwaldRadius.xs),
      (name: 'sm', radius: OxwaldRadius.sm),
      (name: 'md', radius: OxwaldRadius.md),
      (name: 'tile', radius: OxwaldRadius.tile),
      (name: 'button', radius: OxwaldRadius.button),
      (name: 'card', radius: OxwaldRadius.card),
      (name: 'dialog', radius: OxwaldRadius.dialog),
      (name: 'sheet', radius: OxwaldRadius.sheet),
      (name: 'pill', radius: OxwaldRadius.pill),
    ];

    final List<({String name, Duration duration})> motions =
        <({String name, Duration duration})>[
      (name: 'fast', duration: OxwaldMotion.fast),
      (name: 'hover', duration: OxwaldMotion.hover),
      (name: 'normal', duration: OxwaldMotion.normal),
      (name: 'sheet', duration: OxwaldMotion.sheet),
      (name: 'toast', duration: OxwaldMotion.toast),
    ];

    return ListView(
      padding: const EdgeInsets.all(OxwaldSpacing.s24),
      children: <Widget>[
        Text('Radii & Motion', style: t.headline),
        const SizedBox(height: OxwaldSpacing.s4),
        Text(
          'Corner radius tokens (OxwaldRadius), motion timings (OxwaldMotion), and brightness-aware shadows (OxwaldElevation).',
          style: t.bodyMedium.copyWith(color: c.textTertiary),
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        const OxwaldSectionHeader(title: 'OxwaldRadius'),
        Wrap(
          spacing: OxwaldSpacing.s12,
          runSpacing: OxwaldSpacing.s12,
          children: <Widget>[
            for (final ({String name, double radius}) item in radii)
              Container(
                width: 124,
                height: 88,
                padding: const EdgeInsets.all(OxwaldSpacing.s12),
                decoration: BoxDecoration(
                  color: c.surface1,
                  borderRadius: BorderRadius.circular(
                    item.radius > 44 ? 44 : item.radius,
                  ),
                  border: Border.all(color: a.accent.withValues(alpha: 0.55)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(item.name, style: t.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      '${item.radius.toInt()}px',
                      style: t.mono.copyWith(fontSize: 12, color: c.textMuted),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        OxwaldSectionHeader(
          title: 'OxwaldMotion (Curves.easeOutCubic)',
          trailing: OxwaldButton(
            label: _toggled ? 'Reset Motion' : 'Play Motion',
            size: OxwaldButtonSize.sm,
            variant: OxwaldButtonVariant.tonal,
            icon: Icons.play_arrow_rounded,
            onPressed: () => setState(() => _toggled = !_toggled),
          ),
        ),
        OxwaldCard(
          child: Column(
            children: <Widget>[
              for (int i = 0; i < motions.length; i++) ...<Widget>[
                Row(
                  children: <Widget>[
                    SizedBox(
                      width: 80,
                      child: Text(motions[i].name, style: t.monoStrong),
                    ),
                    SizedBox(
                      width: 72,
                      child: Text(
                        '${motions[i].duration.inMilliseconds} ms',
                        style: t.mono.copyWith(color: c.textMuted),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 24,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: c.surface2,
                          borderRadius: OxwaldRadius.pillBorder,
                        ),
                        child: AnimatedAlign(
                          duration: motions[i].duration,
                          curve: OxwaldMotion.curve,
                          alignment: _toggled
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            width: 36,
                            height: 18,
                            decoration: BoxDecoration(
                              color: a.accent,
                              borderRadius: OxwaldRadius.pillBorder,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (i < motions.length - 1)
                  const SizedBox(height: OxwaldSpacing.s12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
