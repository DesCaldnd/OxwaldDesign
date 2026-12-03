# `lib/layout/` — Breakpoints, Density, Scaffold & Adaptive Modals

## 1. Purpose

Provides responsive layout primitives that adapt a single Flutter codebase across phones, tablets, desktop windows, and Web. Use this module for viewport breakpoints, touch/desktop input density, the multi-platform navigation shell (`OxwaldScaffold`), and adaptive bottom-sheet/dialog modals (`OxwaldAdaptiveModal`).

## 2. Public API

| Symbol | File | Key Members / Signatures |
|---|---|---|
| `OxwaldBreakpoints` | `oxwald_breakpoint.dart` | `compactMax = 600.0`, `mediumMax = 1024.0`, `railWidth = 72.0`, `sidebarWidth = 240.0`, `detailPaneWidth = 340.0` |
| `OxwaldBreakpoint` | `oxwald_breakpoint.dart` | `enum { compact, medium, expanded }`; `static fromWidth(double)`, `static of(BuildContext)`; getters `isCompact`, `isMedium`, `isExpanded` |
| `OxwaldDensityMode` | `oxwald_density.dart` | `enum { touch, desktop }` |
| `OxwaldDensityData` | `oxwald_density.dart` | `static const touch`, `static const desktop`, `static forMode(OxwaldDensityMode)`; metrics: `buttonHeightMd` (52/40), `buttonHeightSm` (38/34), `buttonHeightLg` (60/52), `inputHeight` (52/42), `listTileMinHeight` (56/46), `iconButtonSize` (44/36), `navItemHeight` (48/40), `pagePadding`; getters `isTouch`, `isDesktop` |
| `OxwaldDensity` | `oxwald_density.dart` | `InheritedWidget({required OxwaldDensityMode mode, required Widget child})`; `static modeOf(BuildContext)`, `static of(BuildContext)` |
| `OxwaldNavDestination` | `oxwald_scaffold.dart` | `({required String label, required IconData icon, IconData? selectedIcon, int? badgeCount, bool showDot = false, String? semanticLabel})` |
| `OxwaldScaffold` | `oxwald_scaffold.dart` | `({required List<OxwaldNavDestination> destinations, required int selectedIndex, required ValueChanged<int> onDestinationSelected, required Widget body, String? title, Widget? titleWidget, Widget? contextSwitcher, List<Widget>? headerActions, Widget? sidebarHeader, Widget? sidebarFooter, Widget? detailPane, double detailPaneWidth = 340.0, Widget? floatingActionButton, Widget? bottomOverlay, bool showBgGlow = true, OxwaldBreakpoint? breakpointOverride})` |
| `OxwaldAdaptiveModal` | `oxwald_adaptive_modal.dart` | `static Future<T?> show<T>({required BuildContext context, required WidgetBuilder builder, String? title, Widget? headerTrailing, double maxWidth = 460, bool isDismissible = true, bool useRootNavigator = false, EdgeInsetsGeometry? padding, OxwaldBreakpoint? breakpointOverride})`, `static Future<bool?> confirm({required BuildContext context, required String title, String? message, String confirmLabel = 'Confirm', String cancelLabel = 'Cancel', bool isDanger = false, IconData? icon, OxwaldBreakpoint? breakpointOverride})` |
| `OxwaldLayoutContextX` | `oxwald_density.dart` | `BuildContext` getters: `oxDensity`, `oxDensityMode`, `oxBreakpoint` |

## 3. Minimal Integration Example

```dart
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return OxwaldScaffold(
      title: 'Library',
      selectedIndex: _index,
      onDestinationSelected: (int i) => setState(() => _index = i),
      destinations: const <OxwaldNavDestination>[
        OxwaldNavDestination(label: 'Browse', icon: Icons.explore_outlined, selectedIcon: Icons.explore_rounded),
        OxwaldNavDestination(label: 'Inbox', icon: Icons.inbox_outlined, badgeCount: 3),
      ],
      headerActions: <Widget>[
        OxwaldIconButton(
          icon: Icons.delete_outline_rounded,
          semanticLabel: 'Delete item',
          onPressed: () async {
            final bool? ok = await OxwaldAdaptiveModal.confirm(
              context: context,
              title: 'Delete item?',
              message: 'This action cannot be undone.',
              confirmLabel: 'Delete',
              isDanger: true,
            );
            if (ok == true) { /* handle delete */ }
          },
        ),
      ],
      body: Padding(padding: context.oxDensity.pagePadding, child: const SizedBox.expand()),
    );
  }
}
```

## 4. Invariants and Constraints

- **Breakpoint thresholds:** `compact` is `width < 600` (BottomNav), `medium` is `600 <= width < 1024` (72px NavRail), and `expanded` is `width >= 1024` (240px Sidebar + optional `detailPane`).
- **Context switcher placement:** On `compact` and `medium`, `OxwaldScaffold.contextSwitcher` renders in the top header; on `expanded`, it moves into the left sidebar automatically.
- **Density auto-detection:** Without an ancestor `OxwaldDensity`, `OxwaldDensity.modeOf(context)` maps `android`/`iOS`/`fuchsia` to `touch` and `linux`/`macOS`/`windows` to `desktop`.
- **Adaptive modal behavior:** `OxwaldAdaptiveModal.show` opens a draggable bottom sheet with a grabber handle and keyboard `viewInsets` padding on `compact`, and a centered `Dialog` (`maxWidth: 460` default) with `Esc` dismissal via `CallbackShortcuts` on `medium`/`expanded`.
- **Bottom nav text scaling:** `_OxwaldBottomNav` clamps text scaling (`maxScaleFactor: 1.3`) to prevent label overflow while preserving accessibility.
- **Empty destinations:** Passing an empty `destinations` list to `OxwaldScaffold` renders a bare layout without navigation chrome.

## 5. Extension & Configuration Points

- **Force a density mode:** Wrap any subtree (e.g., Storybook previews or tablet touch-mode settings) in `OxwaldDensity(mode: OxwaldDensityMode.desktop, child: ...)`.
- **Master-detail on desktop:** Supply `detailPane` and optional `detailPaneWidth` to `OxwaldScaffold`; it renders automatically on `OxwaldBreakpoint.expanded`.
- **Docked overlays:** Pass `bottomOverlay` (such as a mini-player or sync bar) to dock above the bottom nav on `compact` or below `body` on `medium`/`expanded`.
- **Deterministic previews/tests:** Pass `breakpointOverride` to `OxwaldScaffold` or `OxwaldAdaptiveModal.show`/`confirm` to force a specific breakpoint regardless of viewport size.

## 6. Verification and Tests

```bash
flutter test test/layout_test.dart
flutter analyze
```
