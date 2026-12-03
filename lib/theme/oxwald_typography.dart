// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'oxwald_colors.dart';

/// Typography scale for Oxwald applications using bundled `Onest` (variable)
/// and `JetBrainsMono` font families.
@immutable
class OxwaldTypography extends ThemeExtension<OxwaldTypography> {
  const OxwaldTypography({
    required this.display,
    required this.headline,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.body,
    required this.bodyMedium,
    required this.bodySmall,
    required this.label,
    required this.caption,
    required this.overline,
    required this.mono,
    required this.monoStrong,
    required this.monoValue,
    required this.kbd,
  });

  static const String fontFamily = 'Onest';
  static const String monoFamily = 'JetBrainsMono';
  static const String fontPackage = 'oxwald_design';

  final TextStyle display;
  final TextStyle headline;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle body;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle label;
  final TextStyle caption;
  final TextStyle overline;
  final TextStyle mono;
  final TextStyle monoStrong;
  final TextStyle monoValue;
  final TextStyle kbd;

  /// Builds the full typography scale bound to [colors].
  ///
  /// When [displayFontFamily] is omitted, the bundled `Onest` variable font
  /// from `package:oxwald_design` is used with explicit [FontVariation.weight]
  /// settings.
  factory OxwaldTypography.fromColors(
    OxwaldColors colors, {
    String? displayFontFamily,
  }) {
    final String primaryFamily = displayFontFamily ?? fontFamily;
    final String? primaryPackage =
        displayFontFamily == null ? fontPackage : null;

    TextStyle sans({
      required double size,
      required double height,
      required FontWeight weight,
      required Color color,
      double? letterSpacing,
    }) {
      return TextStyle(
        fontFamily: primaryFamily,
        package: primaryPackage,
        fontSize: size,
        height: height,
        fontWeight: weight,
        fontVariations: displayFontFamily == null
            ? <FontVariation>[FontVariation.weight(weight.value.toDouble())]
            : null,
        letterSpacing: letterSpacing,
        color: color,
      );
    }

    TextStyle monoStyle({
      required double size,
      required double height,
      required FontWeight weight,
      required Color color,
      double? letterSpacing,
      List<FontFeature>? fontFeatures,
    }) {
      return TextStyle(
        fontFamily: monoFamily,
        package: fontPackage,
        fontSize: size,
        height: height,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        fontFeatures: fontFeatures,
        color: color,
      );
    }

    return OxwaldTypography(
      display: sans(
        size: 30,
        height: 1.18,
        weight: FontWeight.w700,
        letterSpacing: -0.6,
        color: colors.textPrimary,
      ),
      headline: sans(
        size: 24,
        height: 1.24,
        weight: FontWeight.w700,
        letterSpacing: -0.4,
        color: colors.textPrimary,
      ),
      titleLarge: sans(
        size: 20,
        height: 1.28,
        weight: FontWeight.w600,
        letterSpacing: -0.25,
        color: colors.textPrimary,
      ),
      titleMedium: sans(
        size: 16,
        height: 1.32,
        weight: FontWeight.w600,
        letterSpacing: -0.1,
        color: colors.textPrimary,
      ),
      titleSmall: sans(
        size: 14,
        height: 1.35,
        weight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      body: sans(
        size: 15,
        height: 1.45,
        weight: FontWeight.w400,
        color: colors.textPrimary,
      ),
      bodyMedium: sans(
        size: 14,
        height: 1.42,
        weight: FontWeight.w500,
        color: colors.textSecondary,
      ),
      bodySmall: sans(
        size: 13,
        height: 1.40,
        weight: FontWeight.w400,
        color: colors.textTertiary,
      ),
      label: sans(
        size: 14,
        height: 1.25,
        weight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      caption: sans(
        size: 12,
        height: 1.35,
        weight: FontWeight.w500,
        color: colors.textMuted,
      ),
      overline: sans(
        size: 11,
        height: 1.25,
        weight: FontWeight.w600,
        letterSpacing: 0.7,
        color: colors.textMuted,
      ),
      mono: monoStyle(
        size: 13,
        height: 1.40,
        weight: FontWeight.w400,
        color: colors.textSecondary,
      ),
      monoStrong: monoStyle(
        size: 13,
        height: 1.40,
        weight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      monoValue: monoStyle(
        size: 18,
        height: 1.25,
        weight: FontWeight.w600,
        letterSpacing: -0.3,
        fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
        color: colors.textPrimary,
      ),
      kbd: monoStyle(
        size: 11,
        height: 1.20,
        weight: FontWeight.w500,
        letterSpacing: 0.2,
        color: colors.textSecondary,
      ),
    );
  }

  /// Converts this scale to a Material [TextTheme] for [ThemeData.textTheme].
  TextTheme toTextTheme() {
    return TextTheme(
      displaySmall: display,
      headlineMedium: headline,
      titleLarge: titleLarge,
      titleMedium: titleMedium,
      titleSmall: titleSmall,
      bodyLarge: body,
      bodyMedium: bodyMedium,
      bodySmall: bodySmall,
      labelLarge: label,
      labelMedium: caption,
      labelSmall: overline,
    );
  }

  @override
  OxwaldTypography copyWith({
    TextStyle? display,
    TextStyle? headline,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? titleSmall,
    TextStyle? body,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? label,
    TextStyle? caption,
    TextStyle? overline,
    TextStyle? mono,
    TextStyle? monoStrong,
    TextStyle? monoValue,
    TextStyle? kbd,
  }) {
    return OxwaldTypography(
      display: display ?? this.display,
      headline: headline ?? this.headline,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      body: body ?? this.body,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      label: label ?? this.label,
      caption: caption ?? this.caption,
      overline: overline ?? this.overline,
      mono: mono ?? this.mono,
      monoStrong: monoStrong ?? this.monoStrong,
      monoValue: monoValue ?? this.monoValue,
      kbd: kbd ?? this.kbd,
    );
  }

  @override
  OxwaldTypography lerp(OxwaldTypography? other, double t) {
    if (other is! OxwaldTypography) {
      return this;
    }
    return OxwaldTypography(
      display: TextStyle.lerp(display, other.display, t) ?? display,
      headline: TextStyle.lerp(headline, other.headline, t) ?? headline,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t) ?? titleLarge,
      titleMedium:
          TextStyle.lerp(titleMedium, other.titleMedium, t) ?? titleMedium,
      titleSmall: TextStyle.lerp(titleSmall, other.titleSmall, t) ?? titleSmall,
      body: TextStyle.lerp(body, other.body, t) ?? body,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t) ?? bodyMedium,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t) ?? bodySmall,
      label: TextStyle.lerp(label, other.label, t) ?? label,
      caption: TextStyle.lerp(caption, other.caption, t) ?? caption,
      overline: TextStyle.lerp(overline, other.overline, t) ?? overline,
      mono: TextStyle.lerp(mono, other.mono, t) ?? mono,
      monoStrong: TextStyle.lerp(monoStrong, other.monoStrong, t) ?? monoStrong,
      monoValue: TextStyle.lerp(monoValue, other.monoValue, t) ?? monoValue,
      kbd: TextStyle.lerp(kbd, other.kbd, t) ?? kbd,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is OxwaldTypography &&
        other.display == display &&
        other.headline == headline &&
        other.titleLarge == titleLarge &&
        other.titleMedium == titleMedium &&
        other.titleSmall == titleSmall &&
        other.body == body &&
        other.bodyMedium == bodyMedium &&
        other.bodySmall == bodySmall &&
        other.label == label &&
        other.caption == caption &&
        other.overline == overline &&
        other.mono == mono &&
        other.monoStrong == monoStrong &&
        other.monoValue == monoValue &&
        other.kbd == kbd;
  }

  @override
  int get hashCode => Object.hash(
        display,
        headline,
        titleLarge,
        titleMedium,
        titleSmall,
        body,
        bodyMedium,
        bodySmall,
        label,
        caption,
        overline,
        mono,
        monoStrong,
        monoValue,
        kbd,
      );
}
