// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Standard size presets for [OxwaldAppIcon].
enum OxwaldAppIconSize {
  /// 36 × 36 px with 11 px corner radius.
  sm(dimension: 36, radius: 11, iconSize: 18),

  /// 48 × 48 px with 14 px corner radius.
  md(dimension: 48, radius: 14, iconSize: 24),

  /// 64 × 64 px with 18 px corner radius.
  lg(dimension: 64, radius: 18, iconSize: 32);

  const OxwaldAppIconSize({
    required this.dimension,
    required this.radius,
    required this.iconSize,
  });

  /// Outer width and height in logical pixels.
  final double dimension;

  /// Squircle corner radius in logical pixels.
  final double radius;

  /// Default glyph size for [OxwaldAppIcon.icon].
  final double iconSize;
}

/// Branded squircle app icon container with dark/light gradient substrate,
/// subtle inner rim, soft accent glow, and optional corner badge.
class OxwaldAppIcon extends StatelessWidget {
  const OxwaldAppIcon({
    super.key,
    this.icon,
    this.child,
    this.accentColor,
    this.size = OxwaldAppIconSize.md,
    this.badgeText,
    this.showBadgeDot = false,
    this.semanticLabel,
  });

  /// Glyph rendered inside the icon tile when [child] is omitted.
  final IconData? icon;

  /// Custom foreground widget rendered inside the icon tile. Takes precedence
  /// over [icon].
  final Widget? child;

  /// Accent color used for the glyph, glow, and light-mode tint. Defaults to
  /// `context.oxAccent.accent`.
  final Color? accentColor;

  /// Size preset controlling dimensions and corner radius.
  final OxwaldAppIconSize size;

  /// Optional short badge label (e.g. count or tag) anchored to the top-right
  /// corner.
  final String? badgeText;

  /// Shows a compact notification dot in the top-right corner when `true` and
  /// [badgeText] is empty.
  final bool showBadgeDot;

  /// Optional accessibility label describing this app icon.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final bool isDark = context.oxIsDark;
    final Color resolvedAccent = accentColor ?? context.oxAccent.accent;
    final BorderRadius borderRadius = BorderRadius.circular(size.radius);

    final LinearGradient substrateGradient = isDark
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color(0xFF231C4C),
              Color(0xFF130F27),
            ],
          )
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color.alphaBlend(
                resolvedAccent.withValues(alpha: 0.14),
                colors.surface1,
              ),
              Color.alphaBlend(
                resolvedAccent.withValues(alpha: 0.05),
                colors.surface2,
              ),
            ],
          );

    final Color innerBorderColor = isDark
        ? Colors.white.withValues(alpha: 0.11)
        : resolvedAccent.withValues(alpha: 0.24);

    final List<BoxShadow> shadows = <BoxShadow>[
      BoxShadow(
        color: resolvedAccent.withValues(alpha: isDark ? 0.22 : 0.16),
        blurRadius: size == OxwaldAppIconSize.lg ? 20 : 14,
        offset: const Offset(0, 4),
      ),
      if (!isDark)
        const BoxShadow(
          color: Color(0x0F151226),
          blurRadius: 6,
          offset: Offset(0, 2),
        ),
    ];

    final Widget? foreground;
    if (child != null) {
      foreground = IconTheme.merge(
        data: IconThemeData(
          color: resolvedAccent,
          size: size.iconSize,
        ),
        child: child!,
      );
    } else if (icon != null) {
      foreground = Icon(
        icon,
        size: size.iconSize,
        color: resolvedAccent,
      );
    } else {
      foreground = null;
    }

    final bool hasBadgeText =
        badgeText != null && badgeText!.trim().isNotEmpty;

    final Widget iconTile = Container(
      width: size.dimension,
      height: size.dimension,
      decoration: BoxDecoration(
        gradient: substrateGradient,
        borderRadius: borderRadius,
        boxShadow: shadows,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              gradient: RadialGradient(
                center: const Alignment(-0.55, -0.55),
                radius: 1.15,
                colors: <Color>[
                  resolvedAccent.withValues(alpha: isDark ? 0.20 : 0.14),
                  Colors.transparent,
                ],
              ),
              border: Border.all(color: innerBorderColor),
            ),
          ),
          if (foreground != null) Center(child: foreground),
        ],
      ),
    );

    Widget result = iconTile;

    if (hasBadgeText || showBadgeDot) {
      final Color badgeBg = resolvedAccent;
      final double darkContrast = OxwaldAccentTheme.contrastRatio(
        badgeBg,
        const Color(0xFF0F0C1D),
      );
      final double lightContrast = OxwaldAccentTheme.contrastRatio(
        badgeBg,
        const Color(0xFFFFFFFF),
      );
      final Color badgeFg = darkContrast >= lightContrast
          ? const Color(0xFF0F0C1D)
          : const Color(0xFFFFFFFF);

      result = SizedBox(
        width: size.dimension,
        height: size.dimension,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            iconTile,
            if (hasBadgeText)
              Positioned(
                top: -4,
                right: -5,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: OxwaldRadius.pillBorder,
                    border: Border.all(color: colors.bg, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    badgeText!.trim(),
                    style: text.overline.copyWith(
                      color: badgeFg,
                      fontSize: 10,
                      height: 1.1,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              )
            else if (showBadgeDot)
              Positioned(
                top: -2,
                right: -2,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.bg, width: 1.5),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    if (semanticLabel != null) {
      return Semantics(
        label: semanticLabel,
        image: true,
        child: result,
      );
    }
    return result;
  }
}
