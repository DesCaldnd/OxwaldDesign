// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';
import '../widgets/knobs.dart';

/// Interactive story for [OxwaldChip].
class ChipStory extends StatefulWidget {
  const ChipStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<ChipStory> createState() => _ChipStoryState();
}

class _ChipStoryState extends State<ChipStory> {
  String _label = 'Downloading';
  bool _selected = true;
  OxwaldTone _tone = OxwaldTone.accent;
  bool _showIcon = true;
  double _count = 12;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldChip',
      description:
          'Toggleable filter chip with semantic tone, optional leading icon, and tabular counter.',
      preview: OxwaldChip(
        label: _label,
        selected: _selected,
        tone: _tone,
        icon: _showIcon ? Icons.download_rounded : null,
        count: _count.round() > 0 ? _count.round() : null,
        onTap: () => setState(() => _selected = !_selected),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Active',
          longSample: 'Encrypted peer-to-peer downloads',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobBool(
          label: 'selected',
          value: _selected,
          onChanged: (bool v) => setState(() => _selected = v),
        ),
        KnobEnum<OxwaldTone>(
          label: 'tone',
          values: OxwaldTone.values,
          selected: _tone,
          labelOf: (OxwaldTone t) => t.name,
          onChanged: (OxwaldTone t) => setState(() => _tone = t),
        ),
        KnobBool(
          label: 'icon',
          value: _showIcon,
          onChanged: (bool v) => setState(() => _showIcon = v),
        ),
        KnobSlider(
          label: 'count (0 = hidden)',
          value: _count,
          min: 0,
          max: 99,
          divisions: 99,
          valueLabel: '${_count.round()}',
          onChanged: (double v) => setState(() => _count = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldPill].
class PillStory extends StatefulWidget {
  const PillStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<PillStory> createState() => _PillStoryState();
}

class _PillStoryState extends State<PillStory> {
  String _label = 'Synced';
  OxwaldTone _tone = OxwaldTone.ok;
  bool _showDot = true;
  bool _showIcon = false;
  bool _mono = false;
  bool _compact = false;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldPill',
      description:
          'Non-interactive semantic status pill with optional status dot, icon, monospace, and compact mode.',
      preview: OxwaldPill(
        label: _label,
        tone: _tone,
        showDot: _showDot,
        icon: _showIcon ? Icons.verified_rounded : null,
        mono: _mono,
        compact: _compact,
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Synced',
          longSample: 'Connected to eu-central-1',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobEnum<OxwaldTone>(
          label: 'tone',
          values: OxwaldTone.values,
          selected: _tone,
          labelOf: (OxwaldTone t) => t.name,
          onChanged: (OxwaldTone t) => setState(() => _tone = t),
        ),
        KnobBool(
          label: 'showDot',
          value: _showDot,
          onChanged: (bool v) => setState(() => _showDot = v),
        ),
        KnobBool(
          label: 'icon',
          value: _showIcon,
          onChanged: (bool v) => setState(() => _showIcon = v),
        ),
        KnobBool(
          label: 'mono',
          value: _mono,
          onChanged: (bool v) => setState(() => _mono = v),
        ),
        KnobBool(
          label: 'compact',
          value: _compact,
          onChanged: (bool v) => setState(() => _compact = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldBadge].
class BadgeStory extends StatefulWidget {
  const BadgeStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<BadgeStory> createState() => _BadgeStoryState();
}

class _BadgeStoryState extends State<BadgeStory> {
  String _label = '12';
  OxwaldTone _tone = OxwaldTone.accent;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldBadge',
      description: 'Compact tabular counter badge rendered in any OxwaldTone.',
      preview: Wrap(
        spacing: OxwaldSpacing.s12,
        children: <Widget>[
          OxwaldBadge(label: _label, tone: _tone),
          const OxwaldBadge(label: 'NEW', tone: OxwaldTone.violet),
          const OxwaldBadge(label: '99+', tone: OxwaldTone.danger),
        ],
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: '12',
          longSample: '999+',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobEnum<OxwaldTone>(
          label: 'tone',
          values: OxwaldTone.values,
          selected: _tone,
          labelOf: (OxwaldTone t) => t.name,
          onChanged: (OxwaldTone t) => setState(() => _tone = t),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldProgressBar].
class ProgressBarStory extends StatefulWidget {
  const ProgressBarStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<ProgressBarStory> createState() => _ProgressBarStoryState();
}

class _ProgressBarStoryState extends State<ProgressBarStory> {
  double _value = 0.68;
  double _secondaryValue = 0.18;
  double _height = 8;
  bool _autoThresholdColors = true;
  String _label = 'Storage quota';

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldProgressBar',
      description:
          'Horizontal progress bar with primary + secondary buffered segment and automatic threshold coloring (>=80% warn, >95% danger).',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: OxwaldProgressBar(
          value: _value,
          secondaryValue: _secondaryValue,
          height: _height,
          autoThresholdColors: _autoThresholdColors,
          label: _label.isEmpty ? null : _label,
          valueText: '${(_value * 100).round()}%',
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Storage quota',
          longSample: 'Encrypted local offline cache utilization across devices',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobSlider(
          label: 'value (progress)',
          value: _value,
          min: 0,
          max: 1,
          valueLabel: '${(_value * 100).round()}%',
          onChanged: (double v) => setState(() => _value = v),
        ),
        KnobSlider(
          label: 'secondaryValue',
          value: _secondaryValue,
          min: 0,
          max: 0.5,
          valueLabel: '${(_secondaryValue * 100).round()}%',
          onChanged: (double v) => setState(() => _secondaryValue = v),
        ),
        KnobSlider(
          label: 'height',
          value: _height,
          min: 4,
          max: 14,
          divisions: 10,
          valueLabel: '${_height.round()}px',
          onChanged: (double v) => setState(() => _height = v),
        ),
        KnobBool(
          label: 'autoThresholdColors',
          value: _autoThresholdColors,
          onChanged: (bool v) => setState(() => _autoThresholdColors = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldEmptyState].
class EmptyStateStory extends StatefulWidget {
  const EmptyStateStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<EmptyStateStory> createState() => _EmptyStateStoryState();
}

class _EmptyStateStoryState extends State<EmptyStateStory> {
  String _title = 'No downloads yet';
  String _description =
      'Add a magnet link or drop a .torrent file to start syncing.';
  bool _compact = false;
  bool _showAction = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldEmptyState',
      description:
          'Centered placeholder view for empty lists and unpopulated sections.',
      preview: OxwaldEmptyState(
        icon: Icons.inbox_rounded,
        title: _title,
        description: _description.isEmpty ? null : _description,
        compact: _compact,
        action: _showAction
            ? OxwaldButton(
                label: 'Add Item',
                size: OxwaldButtonSize.sm,
                icon: Icons.add_rounded,
                onPressed: () {},
              )
            : null,
      ),
      knobs: <Widget>[
        KnobText(
          label: 'title',
          value: _title,
          shortSample: 'No items',
          longSample: 'No synchronized media items found in this workspace',
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobText(
          label: 'description',
          value: _description,
          shortSample: 'Add a file to begin.',
          longSample:
              'Drag and drop files here or connect an existing OxwaldId device to restore your library.',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _description = v),
        ),
        KnobBool(
          label: 'compact',
          value: _compact,
          onChanged: (bool v) => setState(() => _compact = v),
        ),
        KnobBool(
          label: 'action button',
          value: _showAction,
          onChanged: (bool v) => setState(() => _showAction = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldBanner] and [OxwaldErrorBanner].
class BannerStory extends StatefulWidget {
  const BannerStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<BannerStory> createState() => _BannerStoryState();
}

class _BannerStoryState extends State<BannerStory> {
  String _title = 'Sync paused';
  String _message = 'Reconnect to resume background indexing.';
  OxwaldTone _tone = OxwaldTone.info;
  bool _errorBannerMode = false;
  bool _showAction = true;
  bool _dismissible = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldBanner & ErrorBanner',
      description:
          'Inline semantic notification banner and its danger-toned retry variant OxwaldErrorBanner.',
      centerPreview: false,
      preview: _errorBannerMode
          ? OxwaldErrorBanner(
              title: _title.isEmpty ? null : _title,
              message: _message,
              onRetry: _showAction ? () {} : null,
              onDismiss: _dismissible ? () {} : null,
            )
          : OxwaldBanner(
              title: _title.isEmpty ? null : _title,
              message: _message,
              tone: _tone,
              actionLabel: _showAction ? 'Resume' : null,
              onAction: _showAction ? () {} : null,
              onDismiss: _dismissible ? () {} : null,
            ),
      knobs: <Widget>[
        KnobBool(
          label: 'Use OxwaldErrorBanner',
          value: _errorBannerMode,
          onChanged: (bool v) => setState(() => _errorBannerMode = v),
        ),
        KnobText(
          label: 'title',
          value: _title,
          shortSample: 'Sync paused',
          longSample: 'Background synchronization temporarily interrupted',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobText(
          label: 'message',
          value: _message,
          shortSample: 'Reconnect to resume.',
          longSample:
              'Unable to reach the Oxwald relay cluster. Cached reads remain available until connectivity returns.',
          onChanged: (String v) => setState(() => _message = v),
        ),
        if (!_errorBannerMode)
          KnobEnum<OxwaldTone>(
            label: 'tone',
            values: OxwaldTone.values,
            selected: _tone,
            labelOf: (OxwaldTone t) => t.name,
            onChanged: (OxwaldTone t) => setState(() => _tone = t),
          ),
        KnobBool(
          label: 'action / retry button',
          value: _showAction,
          onChanged: (bool v) => setState(() => _showAction = v),
        ),
        KnobBool(
          label: 'onDismiss',
          value: _dismissible,
          onChanged: (bool v) => setState(() => _dismissible = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldSkeleton].
class SkeletonStory extends StatefulWidget {
  const SkeletonStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<SkeletonStory> createState() => _SkeletonStoryState();
}

class _SkeletonStoryState extends State<SkeletonStory> {
  bool _animate = true;
  double _height = 16;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldSkeleton',
      description:
          'Animated shimmer loading placeholder with deterministic static mode for reduced motion and tests.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: OxwaldCard(
          child: Row(
            children: <Widget>[
              OxwaldSkeleton(
                width: 44,
                height: 44,
                borderRadius: OxwaldRadius.tileBorder,
                animate: _animate,
              ),
              const SizedBox(width: OxwaldSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    OxwaldSkeleton(
                      width: 180,
                      height: _height,
                      animate: _animate,
                    ),
                    const SizedBox(height: OxwaldSpacing.s8),
                    OxwaldSkeleton(
                      height: (_height * 0.75).clamp(8.0, 24.0),
                      animate: _animate,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      knobs: <Widget>[
        KnobBool(
          label: 'animate',
          value: _animate,
          onChanged: (bool v) => setState(() => _animate = v),
        ),
        KnobSlider(
          label: 'height',
          value: _height,
          min: 10,
          max: 32,
          divisions: 22,
          valueLabel: '${_height.round()}px',
          onChanged: (double v) => setState(() => _height = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldToast].
class ToastStory extends StatefulWidget {
  const ToastStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<ToastStory> createState() => _ToastStoryState();
}

class _ToastStoryState extends State<ToastStory> {
  String _message = 'Workspace settings saved';
  OxwaldTone _tone = OxwaldTone.ok;
  bool _showAction = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldToast',
      description:
          'Floating overlay toast notification positioned bottom-center on compact and bottom-right on desktop.',
      preview: Builder(
        builder: (BuildContext stageCtx) {
          return OxwaldButton(
            label: 'Show Toast',
            icon: Icons.notifications_active_rounded,
            onPressed: () {
              OxwaldToast.show(
                stageCtx,
                message: _message,
                tone: _tone,
                actionLabel: _showAction ? 'Undo' : null,
                onAction: _showAction ? () {} : null,
              );
            },
          );
        },
      ),
      knobs: <Widget>[
        KnobText(
          label: 'message',
          value: _message,
          shortSample: 'Settings saved',
          longSample:
              'All 14 workspace synchronization rules have been updated and pushed.',
          onChanged: (String v) => setState(() => _message = v),
        ),
        KnobEnum<OxwaldTone>(
          label: 'tone',
          values: OxwaldTone.values,
          selected: _tone,
          labelOf: (OxwaldTone t) => t.name,
          onChanged: (OxwaldTone t) => setState(() => _tone = t),
        ),
        KnobBool(
          label: 'actionLabel (Undo)',
          value: _showAction,
          onChanged: (bool v) => setState(() => _showAction = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldStackedBarChart].
class StackedBarChartStory extends StatefulWidget {
  const StackedBarChartStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<StackedBarChartStory> createState() => _StackedBarChartStoryState();
}

class _StackedBarChartStoryState extends State<StackedBarChartStory> {
  double _height = 180;
  bool _showLegend = true;
  bool _showGridLines = true;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors c = context.oxColors;
    final OxwaldAccentTheme a = context.oxAccent;

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldStackedBarChart',
      description:
          'Zero-dependency stacked vertical bar chart rendered with CustomPainter.',
      centerPreview: false,
      preview: OxwaldCard(
        child: OxwaldStackedBarChart(
          height: _height,
          showLegend: _showLegend,
          showGridLines: _showGridLines,
          series: <OxwaldBarSeries>[
            OxwaldBarSeries(label: 'Audio', color: a.accent),
            OxwaldBarSeries(label: 'Books', color: c.violet),
            OxwaldBarSeries(label: 'Cache', color: c.info),
          ],
          groups: const <OxwaldBarGroup>[
            OxwaldBarGroup(label: 'Mon', values: <double>[28, 14, 10]),
            OxwaldBarGroup(label: 'Tue', values: <double>[36, 18, 12]),
            OxwaldBarGroup(label: 'Wed', values: <double>[22, 26, 8]),
            OxwaldBarGroup(label: 'Thu', values: <double>[44, 16, 14]),
            OxwaldBarGroup(label: 'Fri', values: <double>[31, 20, 11]),
            OxwaldBarGroup(label: 'Sat', values: <double>[52, 24, 15]),
            OxwaldBarGroup(label: 'Sun', values: <double>[40, 19, 9]),
          ],
        ),
      ),
      knobs: <Widget>[
        KnobSlider(
          label: 'height',
          value: _height,
          min: 120,
          max: 280,
          divisions: 16,
          valueLabel: '${_height.round()}px',
          onChanged: (double v) => setState(() => _height = v),
        ),
        KnobBool(
          label: 'showLegend',
          value: _showLegend,
          onChanged: (bool v) => setState(() => _showLegend = v),
        ),
        KnobBool(
          label: 'showGridLines',
          value: _showGridLines,
          onChanged: (bool v) => setState(() => _showGridLines = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldMetricTile].
class MetricTileStory extends StatefulWidget {
  const MetricTileStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<MetricTileStory> createState() => _MetricTileStoryState();
}

class _MetricTileStoryState extends State<MetricTileStory> {
  String _label = 'Active peers';
  String _value = '1,284';
  String _subtitle = 'Across 6 regions';
  String _delta = '+14.2%';
  OxwaldTone _deltaTone = OxwaldTone.ok;
  bool _showIcon = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldMetricTile',
      description:
          'KPI summary tile with tabular monospace value, semantic delta pill, and optional icon.',
      preview: SizedBox(
        width: 260,
        child: OxwaldMetricTile(
          label: _label,
          value: _value,
          subtitle: _subtitle.isEmpty ? null : _subtitle,
          delta: _delta.isEmpty ? null : _delta,
          deltaTone: _deltaTone,
          icon: _showIcon ? Icons.hub_rounded : null,
          onTap: () {},
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Active peers',
          longSample: 'Authenticated peer-to-peer cluster nodes',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobText(
          label: 'value',
          value: _value,
          shortSample: '1,284',
          longSample: '94,284.50 GB',
          onChanged: (String v) => setState(() => _value = v),
        ),
        KnobText(
          label: 'subtitle',
          value: _subtitle,
          shortSample: 'Across 6 regions',
          longSample: 'Measured over the trailing 24-hour sync window',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _subtitle = v),
        ),
        KnobText(
          label: 'delta',
          value: _delta,
          shortSample: '+14.2%',
          longSample: '+128.4% MoM',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _delta = v),
        ),
        KnobEnum<OxwaldTone>(
          label: 'deltaTone',
          values: OxwaldTone.values,
          selected: _deltaTone,
          labelOf: (OxwaldTone t) => t.name,
          onChanged: (OxwaldTone t) => setState(() => _deltaTone = t),
        ),
        KnobBool(
          label: 'icon',
          value: _showIcon,
          onChanged: (bool v) => setState(() => _showIcon = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldQrCard] and [OxwaldFingerprintBox].
class QrFingerprintStory extends StatefulWidget {
  const QrFingerprintStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<QrFingerprintStory> createState() => _QrFingerprintStoryState();
}

class _QrFingerprintStoryState extends State<QrFingerprintStory> {
  String _title = 'Pair new Oxwald device';
  String _caption = 'Scan with OxwaldId on your mobile device';
  String _code = 'OXID-4920-8813-AF2C';
  String _fingerprint = '9A4F 1C08 E27B 55D1 3C90 77EA 41B2 08F6';
  bool _showCode = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldQrCard & FingerprintBox',
      description:
          'High-contrast QR presentation card and copyable cryptographic fingerprint verification box.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            OxwaldQrCard(
              title: _title.isEmpty ? null : _title,
              caption: _caption.isEmpty ? null : _caption,
              code: _showCode && _code.isNotEmpty ? _code : null,
              qrWidget: const SizedBox(
                width: 140,
                height: 140,
                child: Icon(
                  Icons.qr_code_2_rounded,
                  size: 132,
                  color: Color(0xFF0F0C1D),
                ),
              ),
            ),
            const SizedBox(height: OxwaldSpacing.s16),
            OxwaldFingerprintBox(
              label: 'Device key fingerprint',
              fingerprint: _fingerprint,
            ),
          ],
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'QR title',
          value: _title,
          shortSample: 'Pair device',
          longSample: 'Link a new workstation to your encrypted OxwaldId vault',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobText(
          label: 'QR caption',
          value: _caption,
          shortSample: 'Scan with OxwaldId',
          longSample:
              'Open OxwaldId on a trusted device and scan this code within 5 minutes.',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _caption = v),
        ),
        KnobBool(
          label: 'Show QR code string',
          value: _showCode,
          onChanged: (bool v) => setState(() => _showCode = v),
        ),
        KnobText(
          label: 'code',
          value: _code,
          shortSample: 'OXID-4920-8813',
          longSample: 'OXID-4920-8813-AF2C-9910-B4E2',
          onChanged: (String v) => setState(() => _code = v),
        ),
        KnobText(
          label: 'fingerprint',
          value: _fingerprint,
          shortSample: '9A4F 1C08 E27B 55D1',
          longSample: '9A4F 1C08 E27B 55D1 3C90 77EA 41B2 08F6 22D1 6A9C',
          onChanged: (String v) => setState(() => _fingerprint = v),
        ),
      ],
    );
  }
}
