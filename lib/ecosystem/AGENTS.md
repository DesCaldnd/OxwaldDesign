# `lib/ecosystem/` — Oxwald Ecosystem Components

## 1. Purpose

Provides standardized, brand-consistent UI components shared across Oxwald ecosystem applications: OxwaldId SSO buttons, workspace/group context switchers, branded squircle app icons, update/offline status banners, and desktop drag-and-drop overlays. All widgets are pure UI and remain decoupled from networking, authentication, or filesystem SDKs.

## 2. Public API

| Symbol | File | Key Parameters & Enums |
|---|---|---|
| `OxwaldSsoButton` | `oxwald_sso_button.dart` | `onPressed`, `label = 'Sign in with OxwaldId'`, `userName` (enables 1-click mode when non-empty), `userSubtitle`, `avatar`, `avatarInitials`, `isLoading = false`, `expand = true`, `continuePrefix = 'Continue as'` |
| `OxwaldContextKind` | `oxwald_context_switcher.dart` | `enum { personal, family, team }` |
| `OxwaldContextItem` | `oxwald_context_switcher.dart` | Immutable `({required String id, required String name, required OxwaldContextKind kind, String? subtitle, int? memberCount, Color? accentColor})` |
| `OxwaldContextSwitcher` | `oxwald_context_switcher.dart` | `required List<OxwaldContextItem> items`, `required String selectedId`, `required ValueChanged<OxwaldContextItem> onSelected`, `compact = false`, `modalTitle = 'Switch workspace'`, `onManageContexts`, `manageLabel = 'Manage groups'` |
| `OxwaldAppIconSize` | `oxwald_app_icon.dart` | `enum { sm (36px, r11, icon18), md (48px, r14, icon24), lg (64px, r18, icon32) }` |
| `OxwaldAppIcon` | `oxwald_app_icon.dart` | `icon`, `child` (takes precedence over `icon`), `accentColor`, `size = OxwaldAppIconSize.md`, `badgeText`, `showBadgeDot = false`, `semanticLabel` |
| `OxwaldUpdateBanner` | `oxwald_banners.dart` | `required String version`, `onUpdate`, `onDismiss`, `message` (defaults to `'Version $version available'`), `actionLabel = 'Update'`, `isUpdating = false` |
| `OxwaldOfflineBanner` | `oxwald_banners.dart` | `label = 'Offline mode (cached session)'`, `pendingCount`, `onRetry`, `compact = false` |
| `OxwaldDropzoneOverlay` | `oxwald_dropzone_overlay.dart` | `required bool isVisible`, `required Widget child`, `title = 'Drop files here'`, `subtitle`, `acceptedExtensions = const <String>[]`, `isAllowed = true`, `icon` |

## 3. Minimal Integration Example

```dart
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

Widget ecosystemDemo({
  required bool isDragging,
  required String activeWorkspaceId,
  required ValueChanged<OxwaldContextItem> onWorkspaceChanged,
}) {
  return OxwaldDropzoneOverlay(
    isVisible: isDragging,
    subtitle: 'Release to import into your workspace',
    acceptedExtensions: const <String>['.json', '.csv'],
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        OxwaldUpdateBanner(version: '2.4.0', onUpdate: () {}, onDismiss: () {}),
        const SizedBox(height: OxwaldSpacing.s12),
        OxwaldContextSwitcher(
          selectedId: activeWorkspaceId,
          onSelected: onWorkspaceChanged,
          items: const <OxwaldContextItem>[
            OxwaldContextItem(id: 'me', name: 'Personal', kind: OxwaldContextKind.personal),
            OxwaldContextItem(id: 'fam', name: 'Home', kind: OxwaldContextKind.family, memberCount: 4),
          ],
        ),
        const SizedBox(height: OxwaldSpacing.s12),
        OxwaldSsoButton(
          userName: 'Alex Rivera',
          userSubtitle: 'alex@example.com',
          onPressed: () {},
        ),
      ],
    ),
  );
}
```

## 4. Invariants and Constraints

- **Pure UI boundary:** Components in `lib/ecosystem/` must never import networking, OAuth, gRPC, or platform drag-and-drop plugins. State and callbacks are supplied by the host app (e.g., wired to `oxwald_auth` or `oxwald_intents`).
- **Fixed OxwaldId brand accent on SSO:** `OxwaldSsoButton` always renders its badge and focus/hover accents using `OxwaldAccents.id.forBrightness(colors.brightness)` regardless of the host app's own `OxwaldAccentTheme`.
- **Adaptive context picker:** `OxwaldContextSwitcher` delegates its picker sheet/dialog to `OxwaldAdaptiveModal.show` and groups items in canonical order: `personal`, `family`, `team`.
- **Non-blocking dropzone:** `OxwaldDropzoneOverlay` wraps its overlay in `IgnorePointer(ignoring: !isVisible)` and `AnimatedSwitcher` so pointer events pass through unimpeded when hidden.
- **Live accessibility announcements:** `OxwaldUpdateBanner`, `OxwaldOfflineBanner`, and `OxwaldDropzoneOverlay` declare `Semantics(container: true, liveRegion: true)` for screen-reader status updates.

## 5. Extension & Configuration Points

- **1-click vs standard SSO:** Omit `userName` on `OxwaldSsoButton` for the standard `"Sign in with OxwaldId"` flow; pass `userName` (and optional `userSubtitle`, `avatar`, or `avatarInitials`) to switch into 1-click `"Continue as ..."` mode.
- **Compact header placement:** Set `compact: true` on `OxwaldContextSwitcher` or `OxwaldOfflineBanner` for top bars and status strips; use `onManageContexts` to add a footer management action inside the switcher modal.
- **Custom app glyphs & badges:** Supply a custom SVG/widget to `OxwaldAppIcon.child` and attach `badgeText` or `showBadgeDot: true`; badge text foreground contrast is automatically computed via `OxwaldAccentTheme.contrastRatio`.
- **Invalid drop feedback:** Set `OxwaldDropzoneOverlay(isAllowed: false, ...)` to switch the dashed border, tint, and icon from `accent` to `danger`.

## 6. Verification and Tests

```bash
flutter test test/ecosystem_test.dart
flutter analyze
```
