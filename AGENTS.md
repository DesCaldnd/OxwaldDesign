# OxwaldDesign — AI Coding Agent Guide

This repository provides the `oxwald_design` Flutter package (`lib/oxwald_design.dart`) and an interactive `storybook/` showcase.

> **Efficiency rule:** Do **not** scan the entire `lib/` tree to learn how to integrate or extend this package. Read only the local `AGENTS.md` for the module(s) relevant to your task.

## Module Map

| Module | Local Guide | Use When |
|---|---|---|
| Theme & Tokens | [lib/theme/AGENTS.md](lib/theme/AGENTS.md) | Configuring `ThemeData`, `OxwaldColors`, `OxwaldAccents`, custom accents (`fromSeed`), typography, spacing, radii, motion, or elevation |
| Adaptive Layout | [lib/layout/AGENTS.md](lib/layout/AGENTS.md) | Building responsive shells (`OxwaldScaffold`), checking `OxwaldBreakpoint`, reading/overriding `OxwaldDensity`, or presenting `OxwaldAdaptiveModal` |
| Core Widgets | [lib/widgets/AGENTS.md](lib/widgets/AGENTS.md) | Using or extending buttons, cards, grouped lists, text fields, switches/checkboxes/sliders, status pills, banners, toasts, tables, QR/fingerprint boxes, or charts |
| Ecosystem Widgets | [lib/ecosystem/AGENTS.md](lib/ecosystem/AGENTS.md) | Integrating `OxwaldSsoButton`, `OxwaldContextSwitcher`, `OxwaldAppIcon`, `OxwaldUpdateBanner`, `OxwaldOfflineBanner`, or `OxwaldDropzoneOverlay` |

Single barrel import for consuming apps:

```dart
import 'package:oxwald_design/oxwald_design.dart';
```

## Repository Layout

- `lib/oxwald_design.dart` — Public barrel exporting `theme`, `layout`, `widgets`, and `ecosystem`.
- `assets/fonts/` — Offline bundled `Onest` (variable) and `JetBrainsMono` font files with OFL licenses.
- `storybook/` — Lightweight standalone Flutter showcase covering all tokens and components (no third-party catalog framework).
- `test/` — Unit, widget, and golden snapshot tests covering dark/light themes, accents, density, and breakpoints.

## Global Rules & Invariants

1. **Zero external runtime dependencies:** `pubspec.yaml` must depend only on `flutter` (SDK). Do not add state-management (`riverpod`, `bloc`), routing (`go_router`), charting, or third-party UI packages to `dependencies`.
2. **Full dark + light theme support:** Every widget and token must read semantic colors via `context.oxColors`, `context.oxAccent`, and `context.oxText` rather than hardcoding hex colors. Never assume `Brightness.dark` only.
3. **WCAG AA contrast (`>= 4.5:1`):** All foreground/background pairs (`textPrimary`/`bg`, `accent`/`onAccent`, `accentLight`/`accentTint`, and semantic status `ink`/`tint` pairs) must satisfy WCAG AA (`>= 4.5:1`) in both dark and light themes.
4. **Offline bundled fonts only:** Use the bundled `Onest` and `JetBrainsMono` font families (`package: 'oxwald_design'`). Never fetch fonts over the network at runtime.
5. **No Material ink ripple:** `OxwaldTheme` sets `splashFactory: NoSplash.splashFactory` and `highlightColor: Colors.transparent`. Interactive widgets must communicate state through explicit hover tint, press feedback, and keyboard focus rings.
6. **4px spacing grid & density-aware sizing:** Use `OxwaldSpacing` constants (`s4`..`s40`), `OxwaldRadius` radii, and `context.oxDensity` heights (`BoxConstraints(minHeight: ...)` instead of rigid heights) so touch and desktop targets scale cleanly.
7. **Storybook & test parity:** Any new public token or widget must be exported from its module barrel, showcased in `storybook/`, and covered by tests in both dark and light themes.
8. **Public-repository hygiene:** This is a **public** repository. Never commit internal hostnames, private IP addresses, server names, hardware details, network topology, credentials, or private infrastructure references in code, comments, tests, or docs.

## Verification Commands

Run these before concluding any change:

```bash
flutter analyze
flutter test
make check
```

Individual `Makefile` targets:
- `make analyze` — static analysis for `oxwald_design`
- `make test` — unit, widget, and golden tests for `oxwald_design`
- `make update-goldens` — regenerate golden snapshots when visual changes are intentional
- `make storybook-analyze` / `make storybook-test` — verify the `storybook/` app
- `make check` — runs `analyze`, `test`, `storybook-analyze`, and `storybook-test`
