# `lib/theme/` — Theme, Tokens & Typography

## 1. Purpose

Provides the complete design-token layer and Material 3 `ThemeData` builders for `oxwald_design`. Import `package:oxwald_design/oxwald_design.dart` (or `package:oxwald_design/theme/theme.dart`) whenever configuring app themes, reading semantic colors/typography from `BuildContext`, or deriving custom WCAG AA accent palettes.

## 2. Public API

| Symbol | File | Key Members / Signatures |
|---|---|---|
| `OxwaldTheme` | `oxwald_theme.dart` | `static ThemeData dark({OxwaldAccentTheme accent = OxwaldAccents.id, OxwaldColors colors = OxwaldColors.dark, String? displayFontFamily})`, `static ThemeData light({OxwaldAccentTheme accent = OxwaldAccents.id, OxwaldColors colors = OxwaldColors.light, String? displayFontFamily})` |
| `OxwaldColors` | `oxwald_colors.dart` | `ThemeExtension<OxwaldColors>` with `static const dark`, `static const light`; surface tokens (`bg`, `bgGlow`, `surface1`, `surface2`, `surfaceInset`, `sheet`, `sheetTile`), border/overlay tokens (`divider`, `borderStrong`, `track`, `outline`, `grabber`, `scrim`), text tokens (`textPrimary`..`textDisabled`), semantic triplets (`ok`/`warn`/`danger`/`info`/`violet` + `*Tint` + `*Ink`), `toastBg`/`toastFg`, and `toneColors(OxwaldTone, OxwaldAccentTheme)` |
| `OxwaldTone` | `oxwald_colors.dart` | `enum { neutral, accent, ok, warn, danger, info, violet }` |
| `OxwaldAccentTheme` | `oxwald_accent_theme.dart` | `ThemeExtension<OxwaldAccentTheme>` with fields `accent`, `accentStrong`, `accentLight`, `accentTint`, `accentTint2`, `onAccent`; `factory fromSeed(Color base, {Brightness brightness = Brightness.dark})`, `forBrightness(Brightness)`, `static double contrastRatio(Color a, Color b)` |
| `OxwaldAccentPreset` | `oxwald_accent_theme.dart` | Immutable `{ String id, String label, OxwaldAccentTheme theme }` |
| `OxwaldAccents` | `oxwald_accent_theme.dart` | 10 presets: `id`, `player`, `food`, `buffer`, `torrent`, `abook`, `ibook`, `audio`, `chat`, `oxl`, plus `static const List<OxwaldAccentPreset> presets` |
| `OxwaldRadius` | `oxwald_tokens.dart` | Doubles `xs` (6), `sm` (8), `md` (12), `tile` (14), `button` (16), `card` (18), `dialog` (22), `sheet` (28), `pill` (999); `BorderRadius` constants `cardBorder`, `tileBorder`, `buttonBorder`, `dialogBorder`, `sheetTopBorder`, `pillBorder` |
| `OxwaldSpacing` | `oxwald_tokens.dart` | 4px grid: `s4`, `s8`, `s12`, `s16`, `s20`, `s24`, `s32`, `s40`, `gutter` (16), `desktopGutter` (24) |
| `OxwaldMotion` | `oxwald_tokens.dart` | `fast` (120ms), `hover` (150ms), `normal` (220ms), `sheet` (260ms), `toast` (2500ms), `curve` (`Curves.easeOutCubic`) |
| `OxwaldElevation` | `oxwald_tokens.dart` | `static List<BoxShadow> cardShadow(Brightness)`, `static List<BoxShadow> modalShadow(Brightness)` |
| `OxwaldTypography` | `oxwald_typography.dart` | `ThemeExtension<OxwaldTypography>` with `fontFamily = 'Onest'`, `monoFamily = 'JetBrainsMono'`, `fontPackage = 'oxwald_design'`; styles `display`, `headline`, `titleLarge`, `titleMedium`, `titleSmall`, `body`, `bodyMedium`, `bodySmall`, `label`, `caption`, `overline`, `mono`, `monoStrong`, `monoValue`, `kbd`; `factory fromColors(OxwaldColors, {String? displayFontFamily})`, `toTextTheme()` |
| `OxwaldThemeContextX` | `oxwald_theme.dart` | `BuildContext` getters: `oxColors`, `oxAccent`, `oxText`, `oxIsDark` (with safe dark fallbacks) |

### Built-in `OxwaldAccents` Presets

| Preset | App | Primary Hex (Dark) |
|---|---|---|
| `OxwaldAccents.id` | OxwaldId | `#5EEAD4` (Mint) |
| `OxwaldAccents.player` | OxwaldPlayer | `#A79BFF` (Lavender) |
| `OxwaldAccents.food` | OxwaldFood | `#9F67FF` (Purple) |
| `OxwaldAccents.buffer` | OxwaldBuffer | `#7C86FF` (Indigo) |
| `OxwaldAccents.torrent` | OxwaldTorrent | `#5B8CFF` (Blue) |
| `OxwaldAccents.abook` | OxwaldABook | `#F0A44B` (Amber) |
| `OxwaldAccents.ibook` | OxwaldIBook | `#FB7185` (Coral) |
| `OxwaldAccents.audio` | OxwaldAudio | `#38BDF8` (Cyan) |
| `OxwaldAccents.chat` | OxwaldChat | `#F472B6` (Pink) |
| `OxwaldAccents.oxl` | OxL | `#3D7BF0` (Cobalt) |

## 3. Minimal Integration Example

```dart
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

Widget buildThemedApp(Widget home) {
  return MaterialApp(
    theme: OxwaldTheme.light(accent: OxwaldAccents.player),
    darkTheme: OxwaldTheme.dark(accent: OxwaldAccents.player),
    themeMode: ThemeMode.system,
    home: home,
  );
}

Widget themedSnippet(BuildContext context) {
  final OxwaldColors colors = context.oxColors;
  final OxwaldAccentTheme accent = context.oxAccent;
  return Container(
    padding: const EdgeInsets.all(OxwaldSpacing.s16),
    decoration: BoxDecoration(
      color: colors.surface1,
      borderRadius: OxwaldRadius.cardBorder,
      border: Border.all(color: accent.accent),
      boxShadow: OxwaldElevation.cardShadow(colors.brightness),
    ),
    child: Text('42.0', style: context.oxText.monoValue),
  );
}
```

## 4. Invariants and Constraints

- **WCAG AA contrast (`>= 4.5:1`):** Every `OxwaldAccents` preset and every `OxwaldAccentTheme.fromSeed` output must maintain `>= 4.5:1` contrast for `accent`/`onAccent`, `accentLight`/`accentTint`, and `accentLight`/`accentTint2`.
- **Automatic light adaptation:** Passing a dark-mode `OxwaldAccentTheme` preset (where `accentTint.computeLuminance() < 0.5`) into `OxwaldTheme.light(...)` automatically converts it via `accent.forBrightness(Brightness.light)`.
- **Offline fonts:** `OxwaldTypography.fromColors` loads bundled `Onest` (with `FontVariation.weight`) and `JetBrainsMono` using `package: 'oxwald_design'`. Never rely on network font loaders.
- **No ripple:** `OxwaldTheme` configures `useMaterial3: true`, `splashFactory: NoSplash.splashFactory`, and `highlightColor: Colors.transparent`.
- **Dark vs light elevation:** `OxwaldElevation.cardShadow(Brightness.dark)` returns an empty list — dark cards separate via tonal surfaces and 1px `divider` borders, not drop shadows.

## 5. Extension & Configuration Points

- **Custom brand accent:** Derive a compliant accent from any seed color via `OxwaldAccentTheme.fromSeed(const Color(0xFF00BFA5), brightness: Brightness.dark)` and pass it to `OxwaldTheme.dark` / `OxwaldTheme.light`.
- **Custom display font:** Pass `displayFontFamily` to `OxwaldTheme.dark` / `OxwaldTheme.light` (or `OxwaldTypography.fromColors`) to replace `Onest` for sans styles while keeping `JetBrainsMono` for monospace styles.
- **Custom surface palette:** Clone `OxwaldColors.dark` or `OxwaldColors.light` via `copyWith(...)` and pass it to `OxwaldTheme.dark(colors: ...)` or `OxwaldTheme.light(colors: ...)`.

## 6. Verification and Tests

```bash
flutter test test/theme_test.dart
flutter analyze
```
