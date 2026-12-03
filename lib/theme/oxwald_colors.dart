// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'oxwald_accent_theme.dart';

/// Semantic tone used across status pills, badges, icon tiles, and banners.
enum OxwaldTone {
  neutral,
  accent,
  ok,
  warn,
  danger,
  info,
  violet,
}

/// Core surface, border, typography, and semantic status palette for Oxwald.
@immutable
class OxwaldColors extends ThemeExtension<OxwaldColors> {
  const OxwaldColors({
    required this.brightness,
    required this.bg,
    required this.bgGlow,
    required this.surface1,
    required this.surface2,
    required this.surfaceInset,
    required this.sheet,
    required this.sheetTile,
    required this.divider,
    required this.borderStrong,
    required this.track,
    required this.outline,
    required this.grabber,
    required this.scrim,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textMuted,
    required this.textDisabled,
    required this.ok,
    required this.okTint,
    required this.okInk,
    required this.warn,
    required this.warnTint,
    required this.warnInk,
    required this.danger,
    required this.dangerTint,
    required this.dangerInk,
    required this.info,
    required this.infoTint,
    required this.infoInk,
    required this.violet,
    required this.violetTint,
    required this.violetInk,
    required this.toastBg,
    required this.toastFg,
  });

  final Brightness brightness;
  final Color bg;
  final Color bgGlow;
  final Color surface1;
  final Color surface2;
  final Color surfaceInset;
  final Color sheet;
  final Color sheetTile;
  final Color divider;
  final Color borderStrong;
  final Color track;
  final Color outline;
  final Color grabber;
  final Color scrim;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textMuted;
  final Color textDisabled;
  final Color ok;
  final Color okTint;
  final Color okInk;
  final Color warn;
  final Color warnTint;
  final Color warnInk;
  final Color danger;
  final Color dangerTint;
  final Color dangerInk;
  final Color info;
  final Color infoTint;
  final Color infoInk;
  final Color violet;
  final Color violetTint;
  final Color violetInk;
  final Color toastBg;
  final Color toastFg;

  /// Default dark ecosystem palette.
  static const OxwaldColors dark = OxwaldColors(
    brightness: Brightness.dark,
    bg: Color(0xFF0F0C1D),
    bgGlow: Color(0xFF1C1640),
    surface1: Color(0xFF17142A),
    surface2: Color(0xFF1F1B35),
    surfaceInset: Color(0xFF131024),
    sheet: Color(0xFF1A1730),
    sheetTile: Color(0xFF26213F),
    divider: Color(0xFF2A2542),
    borderStrong: Color(0xFF3A3459),
    track: Color(0xFF2C2745),
    outline: Color(0xFF4A4466),
    grabber: Color(0xFF3A3552),
    scrim: Color(0x9E06050C),
    textPrimary: Color(0xFFF2F1F5),
    textSecondary: Color(0xFFD6D4DE),
    textTertiary: Color(0xFFA9A5BC),
    textMuted: Color(0xFF8A85A3),
    textDisabled: Color(0xFF6E6A85),
    ok: Color(0xFF3DD68C),
    okTint: Color(0xFF133429),
    okInk: Color(0xFF8FEAD0),
    warn: Color(0xFFFFB86B),
    warnTint: Color(0xFF3A2E1C),
    warnInk: Color(0xFFFFD3A1),
    danger: Color(0xFFF87171),
    dangerTint: Color(0xFF3D1F23),
    dangerInk: Color(0xFFFCA5A5),
    info: Color(0xFF7DB0FF),
    infoTint: Color(0xFF1B2A3D),
    infoInk: Color(0xFFA9C9FF),
    violet: Color(0xFFA79BFF),
    violetTint: Color(0xFF2A2448),
    violetInk: Color(0xFFD6D0FF),
    toastBg: Color(0xFF26213F),
    toastFg: Color(0xFFF2F1F5),
  );

  /// Light ecosystem palette with WCAG AA contrast.
  static const OxwaldColors light = OxwaldColors(
    brightness: Brightness.light,
    bg: Color(0xFFF5F4FA),
    bgGlow: Color(0xFFEBE7FA),
    surface1: Color(0xFFFFFFFF),
    surface2: Color(0xFFEEECF6),
    surfaceInset: Color(0xFFF7F6FC),
    sheet: Color(0xFFFFFFFF),
    sheetTile: Color(0xFFF2F0F9),
    divider: Color(0xFFE1DEEC),
    borderStrong: Color(0xFFCAC5DC),
    track: Color(0xFFDDD9EA),
    outline: Color(0xFFA69FC0),
    grabber: Color(0xFFC4BFD6),
    scrim: Color(0x7312101F),
    textPrimary: Color(0xFF151226),
    textSecondary: Color(0xFF36324A),
    textTertiary: Color(0xFF5D5875),
    textMuted: Color(0xFF7B7694),
    textDisabled: Color(0xFFA29DB8),
    ok: Color(0xFF15803D),
    okTint: Color(0xFFDCFCE7),
    okInk: Color(0xFF14532D),
    warn: Color(0xFFB45309),
    warnTint: Color(0xFFFEF3C7),
    warnInk: Color(0xFF78350F),
    danger: Color(0xFFDC2626),
    dangerTint: Color(0xFFFEE2E2),
    dangerInk: Color(0xFF991B1B),
    info: Color(0xFF2563EB),
    infoTint: Color(0xFFDBEAFE),
    infoInk: Color(0xFF1E40AF),
    violet: Color(0xFF6D28D9),
    violetTint: Color(0xFFEDE9FE),
    violetInk: Color(0xFF4C1D95),
    toastBg: Color(0xFF1A1730),
    toastFg: Color(0xFFF2F1F5),
  );

  /// Resolves the `(base, tint, ink)` color triplet for a given [OxwaldTone].
  ({Color base, Color tint, Color ink}) toneColors(
    OxwaldTone tone,
    OxwaldAccentTheme accent,
  ) {
    return switch (tone) {
      OxwaldTone.neutral => (
          base: textTertiary,
          tint: surface2,
          ink: textSecondary,
        ),
      OxwaldTone.accent => (
          base: accent.accent,
          tint: accent.accentTint,
          ink: accent.accentLight,
        ),
      OxwaldTone.ok => (base: ok, tint: okTint, ink: okInk),
      OxwaldTone.warn => (base: warn, tint: warnTint, ink: warnInk),
      OxwaldTone.danger => (base: danger, tint: dangerTint, ink: dangerInk),
      OxwaldTone.info => (base: info, tint: infoTint, ink: infoInk),
      OxwaldTone.violet => (base: violet, tint: violetTint, ink: violetInk),
    };
  }

  @override
  OxwaldColors copyWith({
    Brightness? brightness,
    Color? bg,
    Color? bgGlow,
    Color? surface1,
    Color? surface2,
    Color? surfaceInset,
    Color? sheet,
    Color? sheetTile,
    Color? divider,
    Color? borderStrong,
    Color? track,
    Color? outline,
    Color? grabber,
    Color? scrim,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textMuted,
    Color? textDisabled,
    Color? ok,
    Color? okTint,
    Color? okInk,
    Color? warn,
    Color? warnTint,
    Color? warnInk,
    Color? danger,
    Color? dangerTint,
    Color? dangerInk,
    Color? info,
    Color? infoTint,
    Color? infoInk,
    Color? violet,
    Color? violetTint,
    Color? violetInk,
    Color? toastBg,
    Color? toastFg,
  }) {
    return OxwaldColors(
      brightness: brightness ?? this.brightness,
      bg: bg ?? this.bg,
      bgGlow: bgGlow ?? this.bgGlow,
      surface1: surface1 ?? this.surface1,
      surface2: surface2 ?? this.surface2,
      surfaceInset: surfaceInset ?? this.surfaceInset,
      sheet: sheet ?? this.sheet,
      sheetTile: sheetTile ?? this.sheetTile,
      divider: divider ?? this.divider,
      borderStrong: borderStrong ?? this.borderStrong,
      track: track ?? this.track,
      outline: outline ?? this.outline,
      grabber: grabber ?? this.grabber,
      scrim: scrim ?? this.scrim,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textMuted: textMuted ?? this.textMuted,
      textDisabled: textDisabled ?? this.textDisabled,
      ok: ok ?? this.ok,
      okTint: okTint ?? this.okTint,
      okInk: okInk ?? this.okInk,
      warn: warn ?? this.warn,
      warnTint: warnTint ?? this.warnTint,
      warnInk: warnInk ?? this.warnInk,
      danger: danger ?? this.danger,
      dangerTint: dangerTint ?? this.dangerTint,
      dangerInk: dangerInk ?? this.dangerInk,
      info: info ?? this.info,
      infoTint: infoTint ?? this.infoTint,
      infoInk: infoInk ?? this.infoInk,
      violet: violet ?? this.violet,
      violetTint: violetTint ?? this.violetTint,
      violetInk: violetInk ?? this.violetInk,
      toastBg: toastBg ?? this.toastBg,
      toastFg: toastFg ?? this.toastFg,
    );
  }

  @override
  OxwaldColors lerp(OxwaldColors? other, double t) {
    if (other is! OxwaldColors) {
      return this;
    }
    return OxwaldColors(
      brightness: t < 0.5 ? brightness : other.brightness,
      bg: Color.lerp(bg, other.bg, t) ?? bg,
      bgGlow: Color.lerp(bgGlow, other.bgGlow, t) ?? bgGlow,
      surface1: Color.lerp(surface1, other.surface1, t) ?? surface1,
      surface2: Color.lerp(surface2, other.surface2, t) ?? surface2,
      surfaceInset:
          Color.lerp(surfaceInset, other.surfaceInset, t) ?? surfaceInset,
      sheet: Color.lerp(sheet, other.sheet, t) ?? sheet,
      sheetTile: Color.lerp(sheetTile, other.sheetTile, t) ?? sheetTile,
      divider: Color.lerp(divider, other.divider, t) ?? divider,
      borderStrong:
          Color.lerp(borderStrong, other.borderStrong, t) ?? borderStrong,
      track: Color.lerp(track, other.track, t) ?? track,
      outline: Color.lerp(outline, other.outline, t) ?? outline,
      grabber: Color.lerp(grabber, other.grabber, t) ?? grabber,
      scrim: Color.lerp(scrim, other.scrim, t) ?? scrim,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textTertiary:
          Color.lerp(textTertiary, other.textTertiary, t) ?? textTertiary,
      textMuted: Color.lerp(textMuted, other.textMuted, t) ?? textMuted,
      textDisabled:
          Color.lerp(textDisabled, other.textDisabled, t) ?? textDisabled,
      ok: Color.lerp(ok, other.ok, t) ?? ok,
      okTint: Color.lerp(okTint, other.okTint, t) ?? okTint,
      okInk: Color.lerp(okInk, other.okInk, t) ?? okInk,
      warn: Color.lerp(warn, other.warn, t) ?? warn,
      warnTint: Color.lerp(warnTint, other.warnTint, t) ?? warnTint,
      warnInk: Color.lerp(warnInk, other.warnInk, t) ?? warnInk,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
      dangerTint: Color.lerp(dangerTint, other.dangerTint, t) ?? dangerTint,
      dangerInk: Color.lerp(dangerInk, other.dangerInk, t) ?? dangerInk,
      info: Color.lerp(info, other.info, t) ?? info,
      infoTint: Color.lerp(infoTint, other.infoTint, t) ?? infoTint,
      infoInk: Color.lerp(infoInk, other.infoInk, t) ?? infoInk,
      violet: Color.lerp(violet, other.violet, t) ?? violet,
      violetTint: Color.lerp(violetTint, other.violetTint, t) ?? violetTint,
      violetInk: Color.lerp(violetInk, other.violetInk, t) ?? violetInk,
      toastBg: Color.lerp(toastBg, other.toastBg, t) ?? toastBg,
      toastFg: Color.lerp(toastFg, other.toastFg, t) ?? toastFg,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is OxwaldColors &&
        other.brightness == brightness &&
        other.bg == bg &&
        other.bgGlow == bgGlow &&
        other.surface1 == surface1 &&
        other.surface2 == surface2 &&
        other.surfaceInset == surfaceInset &&
        other.sheet == sheet &&
        other.sheetTile == sheetTile &&
        other.divider == divider &&
        other.borderStrong == borderStrong &&
        other.track == track &&
        other.outline == outline &&
        other.grabber == grabber &&
        other.scrim == scrim &&
        other.textPrimary == textPrimary &&
        other.textSecondary == textSecondary &&
        other.textTertiary == textTertiary &&
        other.textMuted == textMuted &&
        other.textDisabled == textDisabled &&
        other.ok == ok &&
        other.okTint == okTint &&
        other.okInk == okInk &&
        other.warn == warn &&
        other.warnTint == warnTint &&
        other.warnInk == warnInk &&
        other.danger == danger &&
        other.dangerTint == dangerTint &&
        other.dangerInk == dangerInk &&
        other.info == info &&
        other.infoTint == infoTint &&
        other.infoInk == infoInk &&
        other.violet == violet &&
        other.violetTint == violetTint &&
        other.violetInk == violetInk &&
        other.toastBg == toastBg &&
        other.toastFg == toastFg;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        brightness,
        bg,
        bgGlow,
        surface1,
        surface2,
        surfaceInset,
        sheet,
        sheetTile,
        divider,
        borderStrong,
        track,
        outline,
        grabber,
        scrim,
        textPrimary,
        textSecondary,
        textTertiary,
        textMuted,
        textDisabled,
        ok,
        okTint,
        okInk,
        warn,
        warnTint,
        warnInk,
        danger,
        dangerTint,
        dangerInk,
        info,
        infoTint,
        infoInk,
        violet,
        violetTint,
        violetInk,
        toastBg,
        toastFg,
      ]);
}
