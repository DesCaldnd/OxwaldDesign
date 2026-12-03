# `lib/widgets/` — Core UI Component Library

## 1. Purpose

Contains all reusable, domain-agnostic UI components of `oxwald_design`: buttons, cards, grouped lists, text fields, form controls, status indicators, feedback banners/toasts/skeletons, data tables, QR/fingerprint boxes, and zero-dependency `CustomPainter` charts.

## 2. Public API

| Category | Widget / Type | Key Parameters & Enums |
|---|---|---|
| Buttons | `OxwaldButton` | `required label`, `required onPressed`, `variant` (`OxwaldButtonVariant`: `primary`, `tonal`, `neutral`, `outline`, `ghost`, `danger`, `dangerOutline`), `size` (`OxwaldButtonSize`: `sm`, `md`, `lg`), `icon`, `trailing`, `isLoading`, `expand`, `semanticLabel` |
| Buttons | `OxwaldIconButton` | `required icon`, `required onPressed`, `required semanticLabel`, `tooltip`, `bordered`, `tone`, `size` |
| Buttons | `OxwaldKbd` | `required label`, `foregroundColor`, `backgroundColor`, `borderColor` |
| Cards | `OxwaldCard` | `required child`, `variant` (`OxwaldCardVariant`: `filled`, `inset`, `accent`), `selected`, `onTap`, `padding`, `borderRadius`, `backgroundColor` |
| Cards | `OxwaldSectionHeader` | `required title`, `trailing`, `padding` |
| Cards | `OxwaldStatRow` | `required label`, `required value`, `mono`, `valueColor`, `leading` |
| Lists | `OxwaldGroupedList` | `required children`, `header`, `footer`, `dividerIndent` (auto `64px` when `OxwaldListTile.leading != null`, else `16px`) |
| Lists | `OxwaldListTile` | `required title`, `subtitle`, `value`, `leading`, `trailing`, `showChevron`, `onTap`, `enabled`, `dense` |
| Lists | `OxwaldIconTile` | `required icon`, `tone = OxwaldTone.accent`, `size = 36`, `iconSize`, `backgroundColor`, `iconColor` |
| Inputs | `OxwaldTextField` | `controller`, `label`, `optionalLabel`, `hintText`, `helperText`, `errorText`, `prefixIcon`, `suffix`, `obscureText` (auto visibility toggle), `showClearButton`, `mono`, `enabled`, `readOnly`, `maxLines`, `keyboardType`, `textInputAction`, `onChanged`, `onSubmitted`, `focusNode`, `autofocus` |
| Controls | `OxwaldSwitch` | `required value`, `required onChanged`, `compact = false`, `semanticLabel` |
| Controls | `OxwaldCheckbox` | `required value`, `required onChanged`, `label`, `semanticLabel` |
| Controls | `OxwaldSegmentedControl<T>` | `required segments` (`List<OxwaldSegment<T>>({value, label, icon})`), `required selected`, `required onChanged`, `expand = false` |
| Controls | `OxwaldSliderRow` | `required label`, `required value`, `min = 0`, `max = 1`, `divisions`, `required onChanged`, `valueLabel`, `bipolar = false`, `leftLabel`, `rightLabel` |
| Status | `OxwaldChip` | `required label`, `selected = false`, `onTap`, `icon`, `count`, `tone = OxwaldTone.accent` |
| Status | `OxwaldPill` | `required label`, `tone = OxwaldTone.neutral`, `showDot = false`, `icon`, `mono = false`, `compact = false` |
| Status | `OxwaldBadge` | `required label`, `tone = OxwaldTone.accent` |
| Status | `OxwaldProgressBar` | `required value`, `secondaryValue = 0`, `height = 6`, `color`, `secondaryColor`, `autoThresholdColors = false`, `label`, `valueText` |
| Feedback | `OxwaldEmptyState` | `required icon`, `required title`, `description`, `action`, `compact = false` |
| Feedback | `OxwaldBanner` | `required message`, `title`, `tone = OxwaldTone.info`, `icon`, `actionLabel`, `onAction`, `onDismiss` |
| Feedback | `OxwaldErrorBanner` | `required message`, `title`, `onRetry`, `retryLabel = 'Retry'`, `onDismiss`, `icon` |
| Feedback | `OxwaldSkeleton` | `width`, `height = 16`, `borderRadius`, `animate = true` |
| Feedback | `OxwaldToast` | `static void show(BuildContext, {required String message, OxwaldTone tone = OxwaldTone.neutral, String? actionLabel, VoidCallback? onAction, Duration duration = OxwaldMotion.toast, double? bottomOffset})` |
| Data | `OxwaldTable` | `required columns` (`List<OxwaldTableColumn>({label, flex = 1, width, alignment})`), `required rows`, `selectedIndex`, `onRowTap`, `emptyWidget` |
| Data | `OxwaldQrCard` | `required qrWidget`, `title`, `caption`, `code` (renders selectable monospace code + copy button on a light high-contrast QR plate) |
| Data | `OxwaldFingerprintBox` | `required fingerprint`, `label`, `onCopy` (copies to system `Clipboard` automatically when omitted) |
| Charts | `OxwaldStackedBarChart` | `required series` (`List<OxwaldBarSeries>({label, color})`), `required groups` (`List<OxwaldBarGroup>({label, values})`), `height = 180`, `showLegend = true`, `showGridLines = true`, `maxValue` |
| Charts | `OxwaldMetricTile` | `required label`, `required value`, `subtitle`, `delta`, `deltaTone = OxwaldTone.ok`, `icon`, `onTap` |

## 3. Minimal Integration Example

```dart
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

Widget settingsSection(BuildContext context, bool syncEnabled, ValueChanged<bool> onToggle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      OxwaldCard(
        variant: OxwaldCardVariant.filled,
        child: Column(
          children: const <Widget>[
            OxwaldSectionHeader(title: 'Storage'),
            OxwaldProgressBar(value: 0.84, autoThresholdColors: true, label: 'Quota', valueText: '84%'),
          ],
        ),
      ),
      const SizedBox(height: OxwaldSpacing.s16),
      OxwaldGroupedList(
        header: 'Preferences',
        children: <Widget>[
          OxwaldListTile(
            title: 'Background Sync',
            subtitle: 'Keep local cache up to date',
            leading: const OxwaldIconTile(icon: Icons.sync_rounded, tone: OxwaldTone.ok),
            trailing: OxwaldSwitch(value: syncEnabled, onChanged: onToggle, semanticLabel: 'Background Sync'),
          ),
        ],
      ),
      const SizedBox(height: OxwaldSpacing.s16),
      OxwaldButton(
        label: 'Save Changes',
        icon: Icons.check_rounded,
        trailing: const OxwaldKbd(label: '⌘S'),
        onPressed: () => OxwaldToast.show(context, message: 'Saved', tone: OxwaldTone.ok),
      ),
    ],
  );
}
```

## 4. Invariants and Constraints

- **Accessibility (`Semantics`):** All interactive widgets expose `Semantics` (`button`, `toggled`, `checked`, `header`, `liveRegion`). `OxwaldIconButton` requires a non-null `semanticLabel`.
- **No ripple; explicit desktop states:** Rely on `NoSplash` from `OxwaldTheme` and provide hover tint, press feedback, and a keyboard focus ring (`FocusableActionDetector` / `onFocusChange`).
- **Minimum-height constraints over rigid heights:** Use `BoxConstraints(minHeight: ...)` / `ConstrainedBox` (scaled via `context.oxDensity`) instead of rigid `SizedBox(height: ...)` on text-bearing controls so elevated `textScaleFactor` does not clip or overflow.
- **Deterministic golden tests:** Always pass `animate: false` to `OxwaldSkeleton` in golden tests to disable the infinite shimmer `AnimationController`.
- **Responsive data & overlays:** `OxwaldTable` compresses fixed columns via `LayoutBuilder` to preserve at least 35% width for flex columns; `OxwaldToast.show` anchors bottom-center on `compact` and bottom-right on `medium`/`expanded`.
- **Zero external UI/chart dependencies:** Charts (`OxwaldStackedBarChart`) and QR plates (`OxwaldQrCard`) use Flutter primitives and `CustomPainter` only.

## 5. Extension & Configuration Points

- **Semantic tones:** Pass any `OxwaldTone` to `OxwaldIconButton`, `OxwaldIconTile`, `OxwaldChip`, `OxwaldPill`, `OxwaldBadge`, `OxwaldBanner`, `OxwaldToast.show`, and `OxwaldMetricTile.deltaTone`.
- **Progress thresholds:** Enable `OxwaldProgressBar(autoThresholdColors: true, ...)` to automatically transition from `accent` (`< 80%`) to `warn` (`80%–95%`) to `danger` (`> 95%`).
- **Bipolar sliders:** Enable `OxwaldSliderRow(bipolar: true, ...)` for center-origin audio/balance controls.
- **QR widget injection:** Pass any QR painter widget into `OxwaldQrCard.qrWidget`; the card supplies the high-contrast `#F2F1F5` plate and copyable `code` footer.

## 6. Verification and Tests

```bash
flutter test test/widgets_test.dart
flutter test --update-goldens
flutter analyze
```
