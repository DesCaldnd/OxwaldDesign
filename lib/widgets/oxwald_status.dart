// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Toggleable filter chip with optional leading icon and item counter.
class OxwaldChip extends StatelessWidget {
  const OxwaldChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.icon,
    this.count,
    this.tone = OxwaldTone.accent,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final int? count;
  final OxwaldTone tone;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final ({Color base, Color tint, Color ink}) tonePalette =
        colors.toneColors(tone, accent);

    final Color bg = selected ? tonePalette.tint : colors.surface2;
    final Color borderColor = selected
        ? tonePalette.base.withValues(alpha: 0.45)
        : colors.divider;
    final Color fg = selected ? tonePalette.ink : colors.textSecondary;
    final Color iconColor = selected ? tonePalette.base : colors.textTertiary;

    final EdgeInsets padding = density.isTouch
        ? const EdgeInsets.symmetric(horizontal: 14, vertical: 8)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 6);

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: OxwaldRadius.pillBorder,
        child: AnimatedContainer(
          duration: OxwaldMotion.fast,
          curve: OxwaldMotion.curve,
          padding: padding,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: OxwaldRadius.pillBorder,
            border: Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 15, color: iconColor),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: text.caption.copyWith(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: fg,
                ),
              ),
              if (count != null) ...<Widget>[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? tonePalette.base.withValues(alpha: 0.20)
                        : colors.surface1,
                    borderRadius: OxwaldRadius.pillBorder,
                  ),
                  child: Text(
                    '$count',
                    style: text.caption.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                      color: selected ? tonePalette.ink : colors.textMuted,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Non-interactive semantic status pill with optional status dot or icon.
class OxwaldPill extends StatelessWidget {
  const OxwaldPill({
    super.key,
    required this.label,
    this.tone = OxwaldTone.neutral,
    this.showDot = false,
    this.icon,
    this.mono = false,
    this.compact = false,
  });

  final String label;
  final OxwaldTone tone;
  final bool showDot;
  final IconData? icon;
  final bool mono;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final ({Color base, Color tint, Color ink}) tonePalette =
        colors.toneColors(tone, accent);

    final Color borderColor = tone == OxwaldTone.neutral
        ? colors.divider
        : tonePalette.base.withValues(alpha: 0.25);

    final TextStyle baseStyle = mono ? text.mono : text.caption;
    final TextStyle labelStyle = baseStyle.copyWith(
      fontSize: compact ? 11 : 12,
      fontWeight: FontWeight.w600,
      height: 1.2,
      color: tonePalette.ink,
    );

    final double dotSize = compact ? 5 : 6;
    final double iconSize = compact ? 12 : 14;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: tonePalette.tint,
        borderRadius: OxwaldRadius.pillBorder,
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (showDot) ...<Widget>[
            Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                color: tonePalette.base,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: compact ? 5 : 6),
          ],
          if (icon != null) ...<Widget>[
            Icon(icon, size: iconSize, color: tonePalette.ink),
            SizedBox(width: compact ? 4 : 5),
          ],
          Text(label, style: labelStyle),
        ],
      ),
    );
  }
}

/// Compact counter badge rendered in a semantic tone.
class OxwaldBadge extends StatelessWidget {
  const OxwaldBadge({
    super.key,
    required this.label,
    this.tone = OxwaldTone.accent,
  });

  final String label;
  final OxwaldTone tone;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final ({Color base, Color tint, Color ink}) tonePalette =
        colors.toneColors(tone, accent);

    final bool isAccent = tone == OxwaldTone.accent;
    final Color bg = isAccent ? accent.accent : tonePalette.tint;
    final Color fg = isAccent ? accent.onAccent : tonePalette.ink;
    final Color? borderColor = isAccent
        ? null
        : (tone == OxwaldTone.neutral
            ? colors.divider
            : tonePalette.base.withValues(alpha: 0.35));

    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: OxwaldRadius.pillBorder,
        border: borderColor != null ? Border.all(color: borderColor) : null,
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: text.caption.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          height: 1.15,
          fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
          color: fg,
        ),
      ),
    );
  }
}

/// Horizontal progress bar supporting a primary segment, an optional adjacent
/// secondary segment, threshold-based coloring, and header labels.
class OxwaldProgressBar extends StatelessWidget {
  const OxwaldProgressBar({
    super.key,
    required this.value,
    this.secondaryValue = 0,
    this.height = 6,
    this.color,
    this.secondaryColor,
    this.autoThresholdColors = false,
    this.label,
    this.valueText,
  });

  final double value;
  final double secondaryValue;
  final double height;
  final Color? color;
  final Color? secondaryColor;
  final bool autoThresholdColors;
  final String? label;
  final String? valueText;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;

    final double primary = value.clamp(0.0, 1.0);
    final double secondary = secondaryValue.clamp(0.0, 1.0 - primary);

    final Color resolvedPrimaryColor;
    if (color != null) {
      resolvedPrimaryColor = color!;
    } else if (autoThresholdColors) {
      if (primary > 0.95) {
        resolvedPrimaryColor = colors.danger;
      } else if (primary >= 0.8) {
        resolvedPrimaryColor = colors.warn;
      } else {
        resolvedPrimaryColor = accent.accent;
      }
    } else {
      resolvedPrimaryColor = accent.accent;
    }

    final Color resolvedSecondaryColor =
        secondaryColor ?? resolvedPrimaryColor.withValues(alpha: 0.35);

    final bool hasHeader = label != null || valueText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (hasHeader)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: <Widget>[
                if (label != null)
                  Expanded(
                    child: Text(
                      label!,
                      style: text.caption.copyWith(color: colors.textSecondary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                else
                  const Spacer(),
                if (valueText != null) ...<Widget>[
                  const SizedBox(width: OxwaldSpacing.s8),
                  Text(
                    valueText!,
                    style: text.mono.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ClipRRect(
          borderRadius: OxwaldRadius.pillBorder,
          child: Container(
            height: height,
            color: colors.track,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final double maxWidth = constraints.maxWidth.isFinite
                    ? constraints.maxWidth
                    : 0.0;
                final double primaryWidth = maxWidth * primary;
                final double secondaryWidth = maxWidth * secondary;

                return Row(
                  children: <Widget>[
                    if (primaryWidth > 0)
                      AnimatedContainer(
                        duration: OxwaldMotion.normal,
                        curve: OxwaldMotion.curve,
                        width: primaryWidth,
                        height: height,
                        color: resolvedPrimaryColor,
                      ),
                    if (secondaryWidth > 0)
                      AnimatedContainer(
                        duration: OxwaldMotion.normal,
                        curve: OxwaldMotion.curve,
                        width: secondaryWidth,
                        height: height,
                        color: resolvedSecondaryColor,
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
