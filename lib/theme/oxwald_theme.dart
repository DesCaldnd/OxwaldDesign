// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'oxwald_accent_theme.dart';
import 'oxwald_colors.dart';
import 'oxwald_tokens.dart';
import 'oxwald_typography.dart';

/// Material 3 [ThemeData] builders for the Oxwald design system.
abstract final class OxwaldTheme {
  /// Builds the default dark [ThemeData] with the given [accent] and [colors].
  static ThemeData dark({
    OxwaldAccentTheme accent = OxwaldAccents.id,
    OxwaldColors colors = OxwaldColors.dark,
    String? displayFontFamily,
  }) {
    return _build(
      accent: accent,
      colors: colors,
      displayFontFamily: displayFontFamily,
    );
  }

  /// Builds the light [ThemeData] with the given [accent] and [colors].
  ///
  /// If a dark-mode [accent] preset (with a dark [OxwaldAccentTheme.accentTint])
  /// is passed, it is automatically adapted via
  /// [OxwaldAccentTheme.forBrightness] to guarantee WCAG AA contrast in light
  /// mode.
  static ThemeData light({
    OxwaldAccentTheme accent = OxwaldAccents.id,
    OxwaldColors colors = OxwaldColors.light,
    String? displayFontFamily,
  }) {
    final OxwaldAccentTheme resolvedAccent =
        accent.accentTint.computeLuminance() < 0.5
            ? accent.forBrightness(Brightness.light)
            : accent;
    return _build(
      accent: resolvedAccent,
      colors: colors,
      displayFontFamily: displayFontFamily,
    );
  }

  static ThemeData _build({
    required OxwaldAccentTheme accent,
    required OxwaldColors colors,
    String? displayFontFamily,
  }) {
    final OxwaldTypography typography = OxwaldTypography.fromColors(
      colors,
      displayFontFamily: displayFontFamily,
    );
    final bool isDark = colors.brightness == Brightness.dark;

    final ColorScheme colorScheme = ColorScheme(
      brightness: colors.brightness,
      primary: accent.accent,
      onPrimary: accent.onAccent,
      primaryContainer: accent.accentTint,
      onPrimaryContainer: accent.accentLight,
      secondary: colors.violet,
      onSecondary: isDark ? const Color(0xFF0F0C1D) : const Color(0xFFFFFFFF),
      secondaryContainer: colors.violetTint,
      onSecondaryContainer: colors.violetInk,
      tertiary: colors.info,
      onTertiary: isDark ? const Color(0xFF09132B) : const Color(0xFFFFFFFF),
      tertiaryContainer: colors.infoTint,
      onTertiaryContainer: colors.infoInk,
      error: colors.danger,
      onError: isDark ? const Color(0xFF24090F) : const Color(0xFFFFFFFF),
      errorContainer: colors.dangerTint,
      onErrorContainer: colors.dangerInk,
      surface: colors.surface1,
      onSurface: colors.textPrimary,
      surfaceContainerLowest: colors.surfaceInset,
      surfaceContainerLow: colors.bg,
      surfaceContainer: colors.surface1,
      surfaceContainerHigh: colors.surface2,
      surfaceContainerHighest: colors.sheetTile,
      onSurfaceVariant: colors.textTertiary,
      outline: colors.outline,
      outlineVariant: colors.divider,
      scrim: colors.scrim,
      inverseSurface: colors.toastBg,
      onInverseSurface: colors.toastFg,
      inversePrimary: accent.accentStrong,
    );

    final OutlineInputBorder baseInputBorder = OutlineInputBorder(
      borderRadius: OxwaldRadius.tileBorder,
      borderSide: BorderSide(color: colors.track),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colors.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.bg,
      canvasColor: colors.bg,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: colors.surface2.withValues(alpha: 0.6),
      focusColor: accent.accent.withValues(alpha: 0.18),
      fontFamily: displayFontFamily ?? OxwaldTypography.fontFamily,
      textTheme: typography.toTextTheme(),
      iconTheme: IconThemeData(
        color: colors.textSecondary,
        size: 20,
      ),
      cardTheme: CardThemeData(
        color: colors.surface1,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: OxwaldRadius.cardBorder,
          side: BorderSide(color: colors.divider),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.sheet,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: OxwaldRadius.dialogBorder,
          side: BorderSide(color: colors.divider),
        ),
        titleTextStyle: typography.titleLarge,
        contentTextStyle: typography.body,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.sheet,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: colors.sheet,
        modalBarrierColor: colors.scrim,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: OxwaldRadius.sheetTopBorder,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface2,
        hintStyle: typography.body.copyWith(color: colors.textMuted),
        labelStyle: typography.bodyMedium.copyWith(color: colors.textTertiary),
        errorStyle: typography.caption.copyWith(color: colors.danger),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: OxwaldSpacing.s16,
          vertical: OxwaldSpacing.s12,
        ),
        border: baseInputBorder,
        enabledBorder: baseInputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: OxwaldRadius.tileBorder,
          borderSide: BorderSide(color: accent.accent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: OxwaldRadius.tileBorder,
          borderSide: BorderSide(color: colors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: OxwaldRadius.tileBorder,
          borderSide: BorderSide(color: colors.danger, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.toastBg,
        contentTextStyle: typography.bodyMedium.copyWith(color: colors.toastFg),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: OxwaldRadius.tileBorder,
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        colors,
        accent,
        typography,
      ],
    );
  }
}

final OxwaldTypography _fallbackDarkTypography = OxwaldTypography.fromColors(
  OxwaldColors.dark,
);

/// Convenience getters for accessing Oxwald theme extensions from [BuildContext].
extension OxwaldThemeContextX on BuildContext {
  /// Returns the current [OxwaldColors] extension, falling back to
  /// [OxwaldColors.dark] if not registered in the enclosing [Theme].
  OxwaldColors get oxColors =>
      Theme.of(this).extension<OxwaldColors>() ?? OxwaldColors.dark;

  /// Returns the current [OxwaldAccentTheme] extension, falling back to
  /// [OxwaldAccents.id] if not registered in the enclosing [Theme].
  OxwaldAccentTheme get oxAccent =>
      Theme.of(this).extension<OxwaldAccentTheme>() ?? OxwaldAccents.id;

  /// Returns the current [OxwaldTypography] extension, falling back to the
  /// default dark typography scale if not registered in the enclosing [Theme].
  OxwaldTypography get oxText =>
      Theme.of(this).extension<OxwaldTypography>() ?? _fallbackDarkTypography;

  /// Whether the active [OxwaldColors] palette is dark.
  bool get oxIsDark => oxColors.brightness == Brightness.dark;
}
