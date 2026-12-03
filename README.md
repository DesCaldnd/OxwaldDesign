# OxwaldDesign (`oxwald_design`)

Cross-platform Flutter design system for the Oxwald ecosystem targeting **Android**, **Linux**, **Windows**, **macOS**, and **Web**.

- **Dark-first with full light mode:** Deep obsidian dark palette by default, paired with a WCAG AA (`>= 4.5:1`) light palette and automatic brightness adaptation for accent presets.
- **Zero heavy external dependencies:** Depends solely on the Flutter SDK (`flutter`). No state-management, routing, or third-party UI framework lock-in.
- **Offline bundled typography:** Ships with `Onest` (variable sans-serif) and `JetBrainsMono` (monospace with tabular figures) directly inside `assets/fonts/` — no runtime network font downloads.
- **Responsive & input-aware:** Built-in breakpoint system (`compact`, `medium`, `expanded`) and automatic `touch` / `desktop` input density scaling.

## Architecture & Modules

| Path | Responsibility | Agent Guide |
|---|---|---|
| `lib/theme/` | Color palettes (`OxwaldColors`), app accent presets (`OxwaldAccents`), typography (`OxwaldTypography`), radii, spacing, motion, elevation, and `OxwaldTheme` builders | [lib/theme/AGENTS.md](lib/theme/AGENTS.md) |
| `lib/layout/` | Responsive breakpoints (`OxwaldBreakpoint`), input density (`OxwaldDensity`), adaptive shell (`OxwaldScaffold`), and adaptive bottom-sheet/dialog modals (`OxwaldAdaptiveModal`) | [lib/layout/AGENTS.md](lib/layout/AGENTS.md) |
| `lib/widgets/` | Core UI components: buttons, cards, grouped lists, text fields, controls, status pills, banners, toasts, tables, QR/fingerprint boxes, and `CustomPainter` charts | [lib/widgets/AGENTS.md](lib/widgets/AGENTS.md) |
| `lib/ecosystem/` | Oxwald-branded components: `OxwaldSsoButton`, `OxwaldContextSwitcher`, `OxwaldAppIcon`, `OxwaldUpdateBanner`, `OxwaldOfflineBanner`, and `OxwaldDropzoneOverlay` | [lib/ecosystem/AGENTS.md](lib/ecosystem/AGENTS.md) |
| `storybook/` | Lightweight interactive Flutter Storybook app showcasing 100% of tokens and components with live controls, theme/accent/density/breakpoint switchers | — |

## Installation & Quickstart

Add `oxwald_design` to your app's `pubspec.yaml` as a Git or local path dependency:

```yaml
dependencies:
  oxwald_design:
    git:
      url: https://github.com/oxwald/OxwaldDesign.git
      ref: main
  # Or for local monorepo development:
  # oxwald_design:
  #   path: ../OxwaldDesign
```

Configure `MaterialApp` with `OxwaldTheme.dark` / `OxwaldTheme.light` and wrap your screens in `OxwaldScaffold`:

```dart
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oxwald App',
      theme: OxwaldTheme.light(accent: OxwaldAccents.id),
      darkTheme: OxwaldTheme.dark(accent: OxwaldAccents.id),
      themeMode: ThemeMode.dark,
      home: OxwaldScaffold(
        title: 'Overview',
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int i) => setState(() => _selectedIndex = i),
        destinations: const <OxwaldNavDestination>[
          OxwaldNavDestination(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home_rounded),
          OxwaldNavDestination(label: 'Settings', icon: Icons.settings_outlined, selectedIcon: Icons.settings_rounded),
        ],
        body: Padding(
          padding: context.oxDensity.pagePadding,
          child: OxwaldCard(
            child: OxwaldButton(
              label: 'Get Started',
              icon: Icons.bolt_rounded,
              onPressed: () {},
            ),
          ),
        ),
      ),
    );
  }
}
```

## Running the Interactive Storybook

The `storybook/` directory contains a standalone Flutter app (zero external catalog frameworks) that runs on Linux, Windows, macOS, Android, and Web:

```bash
cd storybook
flutter pub get
flutter run
```

Use the top toolbar inside Storybook to switch dark/light themes, test all 10 `OxwaldAccents` presets (or custom seed colors), toggle `touch` / `desktop` density, preview `compact` / `medium` / `expanded` frames, and adjust text scale factors.

## Development & Verification

Common tasks are provided via the root `Makefile`:

| Command | Description |
|---|---|
| `make deps` | Run `flutter pub get` in root package and `storybook/` |
| `make analyze` | Run `flutter analyze` on `oxwald_design` |
| `make test` | Run `flutter test` on `oxwald_design` |
| `make update-goldens` | Regenerate golden test snapshots (`flutter test --update-goldens`) |
| `make storybook-analyze` | Run `flutter analyze` inside `storybook/` |
| `make storybook-test` | Run `flutter test` inside `storybook/` |
| `make storybook-build-web` | Build a release Web bundle of Storybook |
| `make check` | Run full verification (`analyze`, `test`, `storybook-analyze`, `storybook-test`) |
| `make clean` | Clean build artifacts in root and `storybook/` |

You can also run Flutter commands directly:

```bash
flutter analyze
flutter test
```

## For AI Coding Agents

Start at [AGENTS.md](AGENTS.md) before reading source files. Each public module maintains a concise, self-contained `AGENTS.md` with exact API tables, copy-paste examples, invariants, and test commands:

- [AGENTS.md](AGENTS.md) — Root guide, global invariants, and module routing
- [lib/theme/AGENTS.md](lib/theme/AGENTS.md) — Tokens, palettes, accents, typography, and `OxwaldTheme`
- [lib/layout/AGENTS.md](lib/layout/AGENTS.md) — Breakpoints, density, `OxwaldScaffold`, and `OxwaldAdaptiveModal`
- [lib/widgets/AGENTS.md](lib/widgets/AGENTS.md) — All core UI widgets, states, and accessibility rules
- [lib/ecosystem/AGENTS.md](lib/ecosystem/AGENTS.md) — Ecosystem-branded SSO, context switcher, icons, banners, and dropzone
