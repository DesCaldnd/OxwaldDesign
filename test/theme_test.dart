// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_design/oxwald_design.dart';

void main() {
  group('OxwaldColors', () {
    test('dark and light presets have expected brightness and distinct palettes', () {
      expect(OxwaldColors.dark.brightness, Brightness.dark);
      expect(OxwaldColors.light.brightness, Brightness.light);
      expect(OxwaldColors.dark == OxwaldColors.light, isFalse);
      expect(OxwaldColors.dark == OxwaldColors.dark, isTrue);
      expect(OxwaldColors.dark.hashCode, OxwaldColors.dark.copyWith().hashCode);
    });

    test('copyWith overrides fields and preserves others', () {
      const Color customBg = Color(0xFF112233);
      const Color customOk = Color(0xFF00FF88);
      final OxwaldColors copy = OxwaldColors.dark.copyWith(
        bg: customBg,
        ok: customOk,
      );

      expect(copy.bg, customBg);
      expect(copy.ok, customOk);
      expect(copy.surface1, OxwaldColors.dark.surface1);
      expect(copy.brightness, Brightness.dark);
      expect(copy == OxwaldColors.dark, isFalse);
      expect(OxwaldColors.dark.copyWith(), OxwaldColors.dark);
    });

    test('lerp interpolates between dark and light and handles null', () {
      expect(OxwaldColors.dark.lerp(null, 0.5), OxwaldColors.dark);
      expect(OxwaldColors.dark.lerp(OxwaldColors.light, 0.0), OxwaldColors.dark);
      expect(
        OxwaldColors.dark.lerp(OxwaldColors.light, 1.0),
        OxwaldColors.light,
      );

      final OxwaldColors midLow = OxwaldColors.dark.lerp(OxwaldColors.light, 0.4);
      final OxwaldColors midHigh = OxwaldColors.dark.lerp(OxwaldColors.light, 0.6);
      expect(midLow.brightness, Brightness.dark);
      expect(midHigh.brightness, Brightness.light);
      expect(
        midLow.bg,
        Color.lerp(OxwaldColors.dark.bg, OxwaldColors.light.bg, 0.4),
      );
    });

    test('toneColors resolves base, tint, and ink for all OxwaldTone values', () {
      const OxwaldColors colors = OxwaldColors.dark;
      const OxwaldAccentTheme accent = OxwaldAccents.id;

      for (final OxwaldTone tone in OxwaldTone.values) {
        final ({Color base, Color tint, Color ink}) resolved =
            colors.toneColors(tone, accent);
        switch (tone) {
          case OxwaldTone.neutral:
            expect(resolved.base, colors.textTertiary);
            expect(resolved.tint, colors.surface2);
            expect(resolved.ink, colors.textSecondary);
          case OxwaldTone.accent:
            expect(resolved.base, accent.accent);
            expect(resolved.tint, accent.accentTint);
            expect(resolved.ink, accent.accentLight);
          case OxwaldTone.ok:
            expect(resolved.base, colors.ok);
            expect(resolved.tint, colors.okTint);
            expect(resolved.ink, colors.okInk);
          case OxwaldTone.warn:
            expect(resolved.base, colors.warn);
            expect(resolved.tint, colors.warnTint);
            expect(resolved.ink, colors.warnInk);
          case OxwaldTone.danger:
            expect(resolved.base, colors.danger);
            expect(resolved.tint, colors.dangerTint);
            expect(resolved.ink, colors.dangerInk);
          case OxwaldTone.info:
            expect(resolved.base, colors.info);
            expect(resolved.tint, colors.infoTint);
            expect(resolved.ink, colors.infoInk);
          case OxwaldTone.violet:
            expect(resolved.base, colors.violet);
            expect(resolved.tint, colors.violetTint);
            expect(resolved.ink, colors.violetInk);
        }
      }
    });
  });

  group('OxwaldAccentTheme', () {
    test('contrastRatio computes WCAG 2.1 ratios accurately', () {
      expect(
        OxwaldAccentTheme.contrastRatio(Colors.black, Colors.white),
        closeTo(21.0, 0.001),
      );
      expect(
        OxwaldAccentTheme.contrastRatio(Colors.white, Colors.black),
        closeTo(21.0, 0.001),
      );
      expect(
        OxwaldAccentTheme.contrastRatio(
          const Color(0xFF5EEAD4),
          const Color(0xFF5EEAD4),
        ),
        closeTo(1.0, 0.001),
      );
      expect(
        OxwaldAccentTheme.contrastRatio(Colors.black, Colors.black),
        closeTo(1.0, 0.001),
      );
    });

    test('all 10 OxwaldAccents.presets satisfy WCAG AA >= 4.5:1 in dark and light', () {
      expect(OxwaldAccents.presets.length, 10);

      for (final OxwaldAccentPreset preset in OxwaldAccents.presets) {
        final OxwaldAccentTheme darkTheme = preset.theme;
        expect(
          OxwaldAccentTheme.contrastRatio(darkTheme.accent, darkTheme.onAccent),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.id} dark accent/onAccent failed WCAG AA',
        );
        expect(
          OxwaldAccentTheme.contrastRatio(
            darkTheme.accentLight,
            darkTheme.accentTint,
          ),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.id} dark accentLight/accentTint failed WCAG AA',
        );
        expect(
          OxwaldAccentTheme.contrastRatio(
            darkTheme.accentLight,
            darkTheme.accentTint2,
          ),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.id} dark accentLight/accentTint2 failed WCAG AA',
        );

        expect(darkTheme.forBrightness(Brightness.dark), same(darkTheme));

        final OxwaldAccentTheme lightTheme =
            darkTheme.forBrightness(Brightness.light);
        expect(
          OxwaldAccentTheme.contrastRatio(
            lightTheme.accent,
            lightTheme.onAccent,
          ),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.id} light accent/onAccent failed WCAG AA',
        );
        expect(
          OxwaldAccentTheme.contrastRatio(
            lightTheme.accentLight,
            lightTheme.accentTint,
          ),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.id} light accentLight/accentTint failed WCAG AA',
        );
        expect(
          OxwaldAccentTheme.contrastRatio(
            lightTheme.accentLight,
            lightTheme.accentTint2,
          ),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.id} light accentLight/accentTint2 failed WCAG AA',
        );
      }
    });

    test('fromSeed satisfies WCAG AA >= 4.5:1 across 14 diverse seeds in dark and light', () {
      const Map<String, Color> seeds = <String, Color>{
        'brightYellow': Color(0xFFFFEE00),
        'lightCyan': Color(0xFF99EEFF),
        'darkBlue': Color(0xFF0A1A5C),
        'pureRed': Color(0xFFFF0000),
        'brightGreen': Color(0xFF00FF00),
        'midGray': Color(0xFF808080),
        'white': Color(0xFFFFFFFF),
        'black': Color(0xFF000000),
        'vividOrange': Color(0xFFFF7A00),
        'deepPurple': Color(0xFF3B0764),
        'hotPink': Color(0xFFFF2E93),
        'pastelMint': Color(0xFFA7F3D0),
        'mutedOlive': Color(0xFF6B705C),
        'electricIndigo': Color(0xFF4F46E5),
      };

      for (final MapEntry<String, Color> entry in seeds.entries) {
        for (final Brightness brightness in Brightness.values) {
          final OxwaldAccentTheme generated = OxwaldAccentTheme.fromSeed(
            entry.value,
            brightness: brightness,
          );
          expect(
            OxwaldAccentTheme.contrastRatio(
              generated.accent,
              generated.onAccent,
            ),
            greaterThanOrEqualTo(4.5),
            reason:
                'fromSeed(${entry.key}, $brightness) accent/onAccent failed WCAG AA',
          );
          expect(
            OxwaldAccentTheme.contrastRatio(
              generated.accentLight,
              generated.accentTint,
            ),
            greaterThanOrEqualTo(4.5),
            reason:
                'fromSeed(${entry.key}, $brightness) accentLight/accentTint failed WCAG AA',
          );
          expect(
            OxwaldAccentTheme.contrastRatio(
              generated.accentLight,
              generated.accentTint2,
            ),
            greaterThanOrEqualTo(4.5),
            reason:
                'fromSeed(${entry.key}, $brightness) accentLight/accentTint2 failed WCAG AA',
          );
        }
      }
    });

    test('copyWith, lerp, equality, and hashCode work as expected', () {
      final OxwaldAccentTheme modified = OxwaldAccents.id.copyWith(
        accent: const Color(0xFF123456),
      );
      expect(modified.accent, const Color(0xFF123456));
      expect(modified.accentStrong, OxwaldAccents.id.accentStrong);
      expect(modified == OxwaldAccents.id, isFalse);
      expect(OxwaldAccents.id.copyWith(), OxwaldAccents.id);
      expect(OxwaldAccents.id.copyWith().hashCode, OxwaldAccents.id.hashCode);

      expect(OxwaldAccents.id.lerp(null, 0.5), OxwaldAccents.id);
      expect(OxwaldAccents.id.lerp(OxwaldAccents.player, 0.0), OxwaldAccents.id);
      expect(
        OxwaldAccents.id.lerp(OxwaldAccents.player, 1.0),
        OxwaldAccents.player,
      );
      final OxwaldAccentTheme half =
          OxwaldAccents.id.lerp(OxwaldAccents.player, 0.5);
      expect(
        half.accent,
        Color.lerp(OxwaldAccents.id.accent, OxwaldAccents.player.accent, 0.5),
      );
    });
  });

  group('OxwaldTypography', () {
    test('fromColors builds default bundled font and custom displayFontFamily scales', () {
      final OxwaldTypography darkType =
          OxwaldTypography.fromColors(OxwaldColors.dark);
      final OxwaldTypography customType = OxwaldTypography.fromColors(
        OxwaldColors.light,
        displayFontFamily: 'Inter',
      );

      expect(darkType.display.fontFamily, 'packages/oxwald_design/Onest');
      expect(darkType.display.color, OxwaldColors.dark.textPrimary);
      expect(darkType.display.fontVariations, isNotNull);
      expect(darkType.mono.fontFamily, 'packages/oxwald_design/JetBrainsMono');
      expect(darkType.monoValue.fontFeatures, isNotEmpty);

      expect(customType.display.fontFamily, 'Inter');
      expect(customType.display.fontVariations, isNull);
      expect(customType.display.color, OxwaldColors.light.textPrimary);
      expect(
        customType.mono.fontFamily,
        'packages/oxwald_design/JetBrainsMono',
      );
    });

    test('toTextTheme maps all typography roles accurately', () {
      final OxwaldTypography typo =
          OxwaldTypography.fromColors(OxwaldColors.dark);
      final TextTheme textTheme = typo.toTextTheme();

      expect(textTheme.displaySmall, typo.display);
      expect(textTheme.headlineMedium, typo.headline);
      expect(textTheme.titleLarge, typo.titleLarge);
      expect(textTheme.titleMedium, typo.titleMedium);
      expect(textTheme.titleSmall, typo.titleSmall);
      expect(textTheme.bodyLarge, typo.body);
      expect(textTheme.bodyMedium, typo.bodyMedium);
      expect(textTheme.bodySmall, typo.bodySmall);
      expect(textTheme.labelLarge, typo.label);
      expect(textTheme.labelMedium, typo.caption);
      expect(textTheme.labelSmall, typo.overline);
    });

    test('copyWith, lerp, equality, and hashCode work as expected', () {
      final OxwaldTypography darkType =
          OxwaldTypography.fromColors(OxwaldColors.dark);
      final OxwaldTypography lightType =
          OxwaldTypography.fromColors(OxwaldColors.light);

      expect(darkType.copyWith(), darkType);
      expect(darkType.copyWith().hashCode, darkType.hashCode);
      expect(darkType == lightType, isFalse);

      final OxwaldTypography modified = darkType.copyWith(
        display: darkType.display.copyWith(fontSize: 36),
      );
      expect(modified.display.fontSize, 36);
      expect(modified.body, darkType.body);

      expect(darkType.lerp(null, 0.5), darkType);
      expect(darkType.lerp(lightType, 0.0), darkType);
      expect(darkType.lerp(lightType, 1.0), lightType);

      final OxwaldTypography mid = darkType.lerp(lightType, 0.5);
      expect(
        mid.body.color,
        Color.lerp(darkType.body.color, lightType.body.color, 0.5),
      );
    });
  });

  group('OxwaldTheme & BuildContext extensions', () {
    test('OxwaldTheme.dark and light register extensions and adapt accents', () {
      final ThemeData darkTheme = OxwaldTheme.dark(accent: OxwaldAccents.player);
      expect(darkTheme.brightness, Brightness.dark);
      expect(darkTheme.scaffoldBackgroundColor, OxwaldColors.dark.bg);
      expect(darkTheme.extension<OxwaldColors>(), OxwaldColors.dark);
      expect(darkTheme.extension<OxwaldAccentTheme>(), OxwaldAccents.player);
      expect(darkTheme.extension<OxwaldTypography>(), isNotNull);

      final ThemeData lightTheme =
          OxwaldTheme.light(accent: OxwaldAccents.player);
      expect(lightTheme.brightness, Brightness.light);
      expect(lightTheme.scaffoldBackgroundColor, OxwaldColors.light.bg);
      expect(lightTheme.extension<OxwaldColors>(), OxwaldColors.light);
      final OxwaldAccentTheme? adaptedAccent =
          lightTheme.extension<OxwaldAccentTheme>();
      expect(adaptedAccent, isNotNull);
      expect(adaptedAccent, isNot(OxwaldAccents.player));
      expect(
        OxwaldAccentTheme.contrastRatio(
          adaptedAccent!.accent,
          adaptedAccent.onAccent,
        ),
        greaterThanOrEqualTo(4.5),
      );
    });

    testWidgets('BuildContext extensions return dark, light, and fallback values', (
      WidgetTester tester,
    ) async {
      late OxwaldColors capturedColors;
      late OxwaldAccentTheme capturedAccent;
      late OxwaldTypography capturedText;
      late bool capturedIsDark;

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(accent: OxwaldAccents.abook),
          home: Builder(
            builder: (BuildContext context) {
              capturedColors = context.oxColors;
              capturedAccent = context.oxAccent;
              capturedText = context.oxText;
              capturedIsDark = context.oxIsDark;
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(capturedColors, OxwaldColors.dark);
      expect(capturedAccent, OxwaldAccents.abook);
      expect(capturedText.body.color, OxwaldColors.dark.textPrimary);
      expect(capturedIsDark, isTrue);

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.light(accent: OxwaldAccents.id),
          home: Builder(
            builder: (BuildContext context) {
              capturedColors = context.oxColors;
              capturedAccent = context.oxAccent;
              capturedText = context.oxText;
              capturedIsDark = context.oxIsDark;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(capturedColors, OxwaldColors.light);
      expect(
        capturedAccent,
        OxwaldAccents.id.forBrightness(Brightness.light),
      );
      expect(capturedText.body.color, OxwaldColors.light.textPrimary);
      expect(capturedIsDark, isFalse);

      // Fallback when plain Material ThemeData has no Oxwald extensions.
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (BuildContext context) {
              capturedColors = context.oxColors;
              capturedAccent = context.oxAccent;
              capturedText = context.oxText;
              capturedIsDark = context.oxIsDark;
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(capturedColors, OxwaldColors.dark);
      expect(capturedAccent, OxwaldAccents.id);
      expect(capturedText.body.color, OxwaldColors.dark.textPrimary);
      expect(capturedIsDark, isTrue);
    });
  });
}
