import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Foreground accent color tokens for an Oxwald application.
///
/// Every Oxwald app shares the ecosystem background/surface palette
/// ([OxwaldColors]) while customizing its foreground accent via this extension.
@immutable
class OxwaldAccentTheme extends ThemeExtension<OxwaldAccentTheme> {
  const OxwaldAccentTheme({
    required this.accent,
    required this.accentStrong,
    required this.accentLight,
    required this.accentTint,
    required this.accentTint2,
    required this.onAccent,
  });

  /// Primary CTA fill, active icon, progress indicator, and focus ring color.
  final Color accent;

  /// Pressed or gradient-end variant of [accent].
  final Color accentStrong;

  /// Foreground text and icon color rendered on top of [accentTint] and
  /// [accentTint2].
  final Color accentLight;

  /// Soft surface tint for tonal buttons, chips, and icon tiles.
  final Color accentTint;

  /// Slightly stronger tint for selected items inside sheets and menus.
  final Color accentTint2;

  /// Contrasting foreground text and icon color rendered on top of [accent].
  final Color onAccent;

  static const Color _darkInk = Color(0xFF0F0C1D);
  static const Color _lightInk = Color(0xFFFFFFFF);
  static const double _minContrastRatio = 4.5;

  /// Computes the WCAG 2.1 contrast ratio between [a] and [b] (range `1.0..21.0`).
  static double contrastRatio(Color a, Color b) {
    final double lumA = a.computeLuminance();
    final double lumB = b.computeLuminance();
    final double lighter = math.max(lumA, lumB);
    final double darker = math.min(lumA, lumB);
    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Generates a complete [OxwaldAccentTheme] from an arbitrary [base] color
  /// with automatic WCAG AA (`>= 4.5:1`) contrast guarantees for both
  /// `accent`/`onAccent` and `accentLight`/`accentTint`.
  factory OxwaldAccentTheme.fromSeed(
    Color base, {
    Brightness brightness = Brightness.dark,
  }) {
    final HSLColor seedHsl = HSLColor.fromColor(base.withValues(alpha: 1.0));
    final double hue = seedHsl.hue;
    final double sat = seedHsl.saturation;

    if (brightness == Brightness.light) {
      return _fromSeedLight(seedHsl, hue, sat);
    }
    return _fromSeedDark(seedHsl, hue, sat);
  }

  static OxwaldAccentTheme _fromSeedDark(
    HSLColor seedHsl,
    double hue,
    double sat,
  ) {
    final Color opaqueBase = seedHsl.toColor();
    final double darkRatio = contrastRatio(opaqueBase, _darkInk);
    final double lightRatio = contrastRatio(opaqueBase, _lightInk);
    final Color onAccent = darkRatio >= lightRatio ? _darkInk : _lightInk;

    HSLColor accentHsl = seedHsl;
    Color accent = opaqueBase;

    if (contrastRatio(accent, onAccent) < _minContrastRatio) {
      final bool lighten = onAccent == _darkInk;
      double l = accentHsl.lightness;
      for (int i = 0; i < 100; i++) {
        l = (lighten ? l + 0.01 : l - 0.01).clamp(0.0, 1.0);
        accentHsl = accentHsl.withLightness(l);
        accent = accentHsl.toColor();
        if (contrastRatio(accent, onAccent) >= _minContrastRatio) {
          break;
        }
        if ((lighten && l >= 1.0) || (!lighten && l <= 0.0)) {
          break;
        }
      }
    }

    final Color accentStrong = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat + 0.06).clamp(0.0, 1.0),
      (accentHsl.lightness - 0.09).clamp(0.14, 0.85),
    ).toColor();

    final Color accentTint = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat * 0.55).clamp(0.18, 0.62),
      0.16,
    ).toColor();

    final Color accentTint2 = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat * 0.58).clamp(0.20, 0.66),
      0.22,
    ).toColor();

    double lightL = math.max(accentHsl.lightness + 0.14, 0.76).clamp(0.0, 0.94);
    HSLColor lightHsl = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat * 0.85).clamp(0.20, 0.95),
      lightL,
    );
    Color accentLight = lightHsl.toColor();

    while (contrastRatio(accentLight, accentTint) < _minContrastRatio ||
        contrastRatio(accentLight, accentTint2) < _minContrastRatio) {
      if (lightL >= 0.98) {
        accentLight = _lightInk;
        break;
      }
      lightL = (lightL + 0.02).clamp(0.0, 0.98);
      lightHsl = lightHsl.withLightness(lightL);
      accentLight = lightHsl.toColor();
    }

    return OxwaldAccentTheme(
      accent: accent,
      accentStrong: accentStrong,
      accentLight: accentLight,
      accentTint: accentTint,
      accentTint2: accentTint2,
      onAccent: onAccent,
    );
  }

  static OxwaldAccentTheme _fromSeedLight(
    HSLColor seedHsl,
    double hue,
    double sat,
  ) {
    final double clampedSat = sat.clamp(0.0, 0.88);
    double l = math.min(seedHsl.lightness, 0.44);
    HSLColor accentHsl = HSLColor.fromAHSL(1.0, hue, clampedSat, l);
    Color accent = accentHsl.toColor();
    const Color onAccent = _lightInk;

    while (contrastRatio(accent, onAccent) < _minContrastRatio && l > 0.05) {
      l = (l - 0.01).clamp(0.05, 1.0);
      accentHsl = accentHsl.withLightness(l);
      accent = accentHsl.toColor();
    }

    final Color accentStrong = HSLColor.fromAHSL(
      1.0,
      hue,
      (clampedSat + 0.05).clamp(0.0, 1.0),
      (l - 0.07).clamp(0.08, 0.80),
    ).toColor();

    final Color accentTint = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat * 0.72).clamp(0.18, 0.72),
      0.93,
    ).toColor();

    final Color accentTint2 = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat * 0.75).clamp(0.20, 0.76),
      0.87,
    ).toColor();

    double inkL = math.min(l, 0.34);
    HSLColor inkHsl = HSLColor.fromAHSL(
      1.0,
      hue,
      (sat * 0.82).clamp(0.20, 0.85),
      inkL,
    );
    Color accentLight = inkHsl.toColor();

    while (contrastRatio(accentLight, accentTint) < _minContrastRatio ||
        contrastRatio(accentLight, accentTint2) < _minContrastRatio) {
      if (inkL <= 0.06) {
        accentLight = _darkInk;
        break;
      }
      inkL = (inkL - 0.02).clamp(0.06, 1.0);
      inkHsl = inkHsl.withLightness(inkL);
      accentLight = inkHsl.toColor();
    }

    return OxwaldAccentTheme(
      accent: accent,
      accentStrong: accentStrong,
      accentLight: accentLight,
      accentTint: accentTint,
      accentTint2: accentTint2,
      onAccent: onAccent,
    );
  }

  /// Adapts this accent theme for the requested [brightness].
  ///
  /// Returns `this` for [Brightness.dark] and derives a WCAG AA compliant
  /// light-mode adaptation via [OxwaldAccentTheme.fromSeed] for
  /// [Brightness.light].
  OxwaldAccentTheme forBrightness(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return this;
    }
    return OxwaldAccentTheme.fromSeed(accent, brightness: Brightness.light);
  }

  @override
  OxwaldAccentTheme copyWith({
    Color? accent,
    Color? accentStrong,
    Color? accentLight,
    Color? accentTint,
    Color? accentTint2,
    Color? onAccent,
  }) {
    return OxwaldAccentTheme(
      accent: accent ?? this.accent,
      accentStrong: accentStrong ?? this.accentStrong,
      accentLight: accentLight ?? this.accentLight,
      accentTint: accentTint ?? this.accentTint,
      accentTint2: accentTint2 ?? this.accentTint2,
      onAccent: onAccent ?? this.onAccent,
    );
  }

  @override
  OxwaldAccentTheme lerp(OxwaldAccentTheme? other, double t) {
    if (other is! OxwaldAccentTheme) {
      return this;
    }
    return OxwaldAccentTheme(
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      accentStrong:
          Color.lerp(accentStrong, other.accentStrong, t) ?? accentStrong,
      accentLight: Color.lerp(accentLight, other.accentLight, t) ?? accentLight,
      accentTint: Color.lerp(accentTint, other.accentTint, t) ?? accentTint,
      accentTint2: Color.lerp(accentTint2, other.accentTint2, t) ?? accentTint2,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is OxwaldAccentTheme &&
        other.accent == accent &&
        other.accentStrong == accentStrong &&
        other.accentLight == accentLight &&
        other.accentTint == accentTint &&
        other.accentTint2 == accentTint2 &&
        other.onAccent == onAccent;
  }

  @override
  int get hashCode => Object.hash(
        accent,
        accentStrong,
        accentLight,
        accentTint,
        accentTint2,
        onAccent,
      );
}

/// Named ecosystem accent preset entry.
@immutable
class OxwaldAccentPreset {
  const OxwaldAccentPreset({
    required this.id,
    required this.label,
    required this.theme,
  });

  /// Stable identifier (e.g. `'id'`, `'player'`, `'food'`).
  final String id;

  /// Human-readable label shown in pickers and Storybook.
  final String label;

  /// Dark-theme accent palette for this preset.
  final OxwaldAccentTheme theme;
}

/// Built-in accent presets for all Oxwald ecosystem applications.
///
/// Every preset satisfies WCAG AA (`>= 4.5:1`) for both `accent`/`onAccent`
/// and `accentLight`/`accentTint`.
abstract final class OxwaldAccents {
  /// OxwaldId — Mint (`#5EEAD4`).
  static const OxwaldAccentTheme id = OxwaldAccentTheme(
    accent: Color(0xFF5EEAD4),
    accentStrong: Color(0xFF2DD4BF),
    accentLight: Color(0xFF99F6E4),
    accentTint: Color(0xFF143533),
    accentTint2: Color(0xFF1C4744),
    onAccent: Color(0xFF06201C),
  );

  /// OxwaldPlayer — Lavender (`#A79BFF`).
  static const OxwaldAccentTheme player = OxwaldAccentTheme(
    accent: Color(0xFFA79BFF),
    accentStrong: Color(0xFF8C7DFF),
    accentLight: Color(0xFFD6D0FF),
    accentTint: Color(0xFF2A2448),
    accentTint2: Color(0xFF352E5B),
    onAccent: Color(0xFF0F0C1D),
  );

  /// OxwaldFood — Purple (`#9F67FF`).
  static const OxwaldAccentTheme food = OxwaldAccentTheme(
    accent: Color(0xFF9F67FF),
    accentStrong: Color(0xFF8447FF),
    accentLight: Color(0xFFD0B4FF),
    accentTint: Color(0xFF281B47),
    accentTint2: Color(0xFF34245C),
    onAccent: Color(0xFF0F0C1D),
  );

  /// OxwaldBuffer — Indigo (`#7C86FF`).
  static const OxwaldAccentTheme buffer = OxwaldAccentTheme(
    accent: Color(0xFF7C86FF),
    accentStrong: Color(0xFF5D69FF),
    accentLight: Color(0xFFB8BEFF),
    accentTint: Color(0xFF23284F),
    accentTint2: Color(0xFF2D3466),
    onAccent: Color(0xFF0F0C1D),
  );

  /// OxwaldTorrent — Blue (`#5B8CFF`).
  static const OxwaldAccentTheme torrent = OxwaldAccentTheme(
    accent: Color(0xFF5B8CFF),
    accentStrong: Color(0xFF3B72FA),
    accentLight: Color(0xFFA6C1FF),
    accentTint: Color(0xFF19284C),
    accentTint2: Color(0xFF223666),
    onAccent: Color(0xFF09132B),
  );

  /// OxwaldABook — Amber (`#F0A44B`).
  static const OxwaldAccentTheme abook = OxwaldAccentTheme(
    accent: Color(0xFFF0A44B),
    accentStrong: Color(0xFFDC8B2E),
    accentLight: Color(0xFFF8CCA0),
    accentTint: Color(0xFF3A2E1C),
    accentTint2: Color(0xFF4D3D25),
    onAccent: Color(0xFF1A1206),
  );

  /// OxwaldIBook — Coral (`#FB7185`).
  static const OxwaldAccentTheme ibook = OxwaldAccentTheme(
    accent: Color(0xFFFB7185),
    accentStrong: Color(0xFFF43F5E),
    accentLight: Color(0xFFFDA4AF),
    accentTint: Color(0xFF3E1A24),
    accentTint2: Color(0xFF522230),
    onAccent: Color(0xFF24090F),
  );

  /// OxwaldAudio — Cyan (`#38BDF8`).
  static const OxwaldAccentTheme audio = OxwaldAccentTheme(
    accent: Color(0xFF38BDF8),
    accentStrong: Color(0xFF0EA5E9),
    accentLight: Color(0xFF93DDFC),
    accentTint: Color(0xFF123147),
    accentTint2: Color(0xFF19425E),
    onAccent: Color(0xFF071E2E),
  );

  /// OxwaldChat — Pink (`#F472B6`).
  static const OxwaldAccentTheme chat = OxwaldAccentTheme(
    accent: Color(0xFFF472B6),
    accentStrong: Color(0xFFEC4899),
    accentLight: Color(0xFFF9A8D4),
    accentTint: Color(0xFF3D1B30),
    accentTint2: Color(0xFF512440),
    onAccent: Color(0xFF240A19),
  );

  /// OxL — Cobalt (`#3D7BF0`).
  static const OxwaldAccentTheme oxl = OxwaldAccentTheme(
    accent: Color(0xFF3D7BF0),
    accentStrong: Color(0xFF2563EB),
    accentLight: Color(0xFF9BC0FF),
    accentTint: Color(0xFF15264A),
    accentTint2: Color(0xFF1D3463),
    onAccent: Color(0xFF081124),
  );

  /// All 10 ecosystem accent presets in canonical order.
  static const List<OxwaldAccentPreset> presets = <OxwaldAccentPreset>[
    OxwaldAccentPreset(id: 'id', label: 'OxwaldId', theme: id),
    OxwaldAccentPreset(id: 'player', label: 'OxwaldPlayer', theme: player),
    OxwaldAccentPreset(id: 'food', label: 'OxwaldFood', theme: food),
    OxwaldAccentPreset(id: 'buffer', label: 'OxwaldBuffer', theme: buffer),
    OxwaldAccentPreset(id: 'torrent', label: 'OxwaldTorrent', theme: torrent),
    OxwaldAccentPreset(id: 'abook', label: 'OxwaldABook', theme: abook),
    OxwaldAccentPreset(id: 'ibook', label: 'OxwaldIBook', theme: ibook),
    OxwaldAccentPreset(id: 'audio', label: 'OxwaldAudio', theme: audio),
    OxwaldAccentPreset(id: 'chat', label: 'OxwaldChat', theme: chat),
    OxwaldAccentPreset(id: 'oxl', label: 'OxL', theme: oxl),
  ];
}
