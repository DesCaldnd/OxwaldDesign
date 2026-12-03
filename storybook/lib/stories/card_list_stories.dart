// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';
import '../widgets/knobs.dart';

/// Interactive story for [OxwaldCard].
class CardStory extends StatefulWidget {
  const CardStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<CardStory> createState() => _CardStoryState();
}

class _CardStoryState extends State<CardStory> {
  OxwaldCardVariant _variant = OxwaldCardVariant.filled;
  bool _selected = false;
  bool _interactive = true;
  String _title = 'Oxwald Storage Node';
  String _body = 'Encrypted local cache with automatic peer replication.';
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldCard',
      description:
          'Surface container supporting filled, inset, and accent gradient variants with optional selection border and tap feedback.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: OxwaldCard(
          variant: _variant,
          selected: _selected,
          onTap: _interactive
              ? () => setState(() {
                    _taps++;
                    _selected = !_selected;
                  })
              : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const OxwaldIconTile(icon: Icons.dns_rounded),
                  const SizedBox(width: OxwaldSpacing.s12),
                  Expanded(
                    child: Text(
                      _title,
                      style: text.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (_interactive)
                    OxwaldPill(
                      label: 'Taps $_taps',
                      tone: OxwaldTone.neutral,
                      mono: true,
                      compact: true,
                    ),
                ],
              ),
              const SizedBox(height: OxwaldSpacing.s12),
              Text(
                _body,
                style: text.bodySmall.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'title',
          value: _title,
          shortSample: 'Storage Node',
          longSample:
              'Primary Encrypted Storage Cluster Node in Frankfurt Region',
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobText(
          label: 'body',
          value: _body,
          shortSample: 'Synced and healthy.',
          longSample:
              'Encrypted local cache with automatic peer replication and continuous integrity checks.',
          onChanged: (String v) => setState(() => _body = v),
        ),
        KnobEnum<OxwaldCardVariant>(
          label: 'variant',
          values: OxwaldCardVariant.values,
          selected: _variant,
          labelOf: (OxwaldCardVariant v) => v.name,
          onChanged: (OxwaldCardVariant v) => setState(() => _variant = v),
        ),
        KnobBool(
          label: 'selected',
          value: _selected,
          onChanged: (bool v) => setState(() => _selected = v),
        ),
        KnobBool(
          label: 'interactive (onTap)',
          value: _interactive,
          onChanged: (bool v) => setState(() => _interactive = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldGroupedList], [OxwaldListTile], and [OxwaldIconTile].
class GroupedListStory extends StatefulWidget {
  const GroupedListStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<GroupedListStory> createState() => _GroupedListStoryState();
}

class _GroupedListStoryState extends State<GroupedListStory> {
  String _header = 'Preferences';
  String _footer = 'Changes are synced automatically across your OxwaldId devices.';
  bool _dense = false;
  bool _enabled = true;
  bool _showLeading = true;
  bool _showChevron = true;
  bool _switchVal = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldGroupedList',
      description:
          'Grouped settings container with OxwaldListTile, OxwaldIconTile, and automatic divider indentation.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: OxwaldGroupedList(
          header: _header.isEmpty ? null : _header,
          footer: _footer.isEmpty ? null : _footer,
          children: <Widget>[
            OxwaldListTile(
              title: 'OxwaldId Account',
              subtitle: 'alice@oxwald.app',
              value: 'Verified',
              leading: _showLeading
                  ? const OxwaldIconTile(
                      icon: Icons.verified_user_rounded,
                      tone: OxwaldTone.ok,
                    )
                  : null,
              showChevron: _showChevron,
              dense: _dense,
              enabled: _enabled,
              onTap: () {},
            ),
            OxwaldListTile(
              title: 'Hardware acceleration',
              subtitle: 'Use GPU decoding when available',
              leading: _showLeading
                  ? const OxwaldIconTile(
                      icon: Icons.memory_rounded,
                      tone: OxwaldTone.accent,
                    )
                  : null,
              trailing: OxwaldSwitch(
                value: _switchVal,
                compact: true,
                onChanged: _enabled
                    ? (bool v) => setState(() => _switchVal = v)
                    : null,
              ),
              dense: _dense,
              enabled: _enabled,
            ),
            OxwaldListTile(
              title: 'Clear local cache',
              value: '248 MB',
              leading: _showLeading
                  ? const OxwaldIconTile(
                      icon: Icons.cleaning_services_rounded,
                      tone: OxwaldTone.warn,
                    )
                  : null,
              showChevron: _showChevron,
              dense: _dense,
              enabled: _enabled,
              onTap: () {},
            ),
          ],
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'header',
          value: _header,
          shortSample: 'Preferences',
          longSample: 'Workspace Synchronization & Local Storage Preferences',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _header = v),
        ),
        KnobText(
          label: 'footer',
          value: _footer,
          shortSample: 'Synced automatically.',
          longSample:
              'Changes are encrypted end-to-end and synchronized across all signed-in Oxwald devices.',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _footer = v),
        ),
        KnobBool(
          label: 'dense',
          value: _dense,
          onChanged: (bool v) => setState(() => _dense = v),
        ),
        KnobBool(
          label: 'enabled',
          value: _enabled,
          onChanged: (bool v) => setState(() => _enabled = v),
        ),
        KnobBool(
          label: 'leading OxwaldIconTile',
          value: _showLeading,
          onChanged: (bool v) => setState(() => _showLeading = v),
        ),
        KnobBool(
          label: 'showChevron',
          value: _showChevron,
          onChanged: (bool v) => setState(() => _showChevron = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldSectionHeader] and [OxwaldStatRow].
class SectionStatStory extends StatefulWidget {
  const SectionStatStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<SectionStatStory> createState() => _SectionStatStoryState();
}

class _SectionStatStoryState extends State<SectionStatStory> {
  String _sectionTitle = 'Transfer telemetry';
  String _statLabel = 'Download speed';
  String _statValue = '42.8 MB/s';
  bool _mono = true;
  bool _showLeading = true;
  bool _showTrailing = true;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldSectionHeader & StatRow',
      description:
          'Uppercase overline section headers paired with key-value metric rows.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            OxwaldSectionHeader(
              title: _sectionTitle,
              trailing: _showTrailing
                  ? const OxwaldPill(
                      label: 'Live',
                      tone: OxwaldTone.ok,
                      showDot: true,
                      compact: true,
                    )
                  : null,
            ),
            OxwaldCard(
              child: Column(
                children: <Widget>[
                  OxwaldStatRow(
                    label: _statLabel,
                    value: _statValue,
                    mono: _mono,
                    valueColor: colors.ok,
                    leading: _showLeading
                        ? Icon(Icons.bolt_rounded, size: 16, color: colors.ok)
                        : null,
                  ),
                  const SizedBox(height: OxwaldSpacing.s12),
                  OxwaldStatRow(
                    label: 'Active peers',
                    value: '18 connected',
                    mono: _mono,
                  ),
                  const SizedBox(height: OxwaldSpacing.s12),
                  OxwaldStatRow(
                    label: 'Region',
                    value: 'eu-central-1',
                    mono: _mono,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'SectionHeader title',
          value: _sectionTitle,
          shortSample: 'Telemetry',
          longSample: 'Real-time Peer-to-Peer Cluster Transfer Telemetry',
          onChanged: (String v) => setState(() => _sectionTitle = v),
        ),
        KnobText(
          label: 'StatRow label',
          value: _statLabel,
          shortSample: 'Speed',
          longSample: 'Average encrypted downstream throughput',
          onChanged: (String v) => setState(() => _statLabel = v),
        ),
        KnobText(
          label: 'StatRow value',
          value: _statValue,
          shortSample: '42.8 MB/s',
          longSample: '1,284.50 MB/s (peak)',
          onChanged: (String v) => setState(() => _statValue = v),
        ),
        KnobBool(
          label: 'mono',
          value: _mono,
          onChanged: (bool v) => setState(() => _mono = v),
        ),
        KnobBool(
          label: 'StatRow leading icon',
          value: _showLeading,
          onChanged: (bool v) => setState(() => _showLeading = v),
        ),
        KnobBool(
          label: 'SectionHeader trailing pill',
          value: _showTrailing,
          onChanged: (bool v) => setState(() => _showTrailing = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldTable].
class TableStory extends StatefulWidget {
  const TableStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<TableStory> createState() => _TableStoryState();
}

class _TableStoryState extends State<TableStory> {
  int? _selectedIndex = 1;
  bool _empty = false;
  bool _selectable = true;

  @override
  Widget build(BuildContext context) {
    final OxwaldTypography text = context.oxText;

    final List<List<Widget>> sampleRows = <List<Widget>>[
      <Widget>[
        Text('Arch Linux Workstation', style: text.bodyMedium, overflow: TextOverflow.ellipsis),
        const OxwaldPill(label: 'Online', tone: OxwaldTone.ok, showDot: true, compact: true),
        Text('12 ms', style: text.mono),
      ],
      <Widget>[
        Text('Pixel 9 Pro', style: text.bodyMedium, overflow: TextOverflow.ellipsis),
        const OxwaldPill(label: 'Syncing', tone: OxwaldTone.accent, showDot: true, compact: true),
        Text('48 ms', style: text.mono),
      ],
      <Widget>[
        Text('MacBook Pro 14"', style: text.bodyMedium, overflow: TextOverflow.ellipsis),
        const OxwaldPill(label: 'Idle', tone: OxwaldTone.neutral, compact: true),
        Text('91 ms', style: text.mono),
      ],
    ];

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldTable',
      description:
          'Responsive data table with uppercase overline headers, hover/selection highlights, and automatic column compression.',
      centerPreview: false,
      preview: OxwaldTable(
        columns: const <OxwaldTableColumn>[
          OxwaldTableColumn(label: 'Device', flex: 2),
          OxwaldTableColumn(label: 'Status', width: 110),
          OxwaldTableColumn(
            label: 'Latency',
            width: 90,
            alignment: Alignment.centerRight,
          ),
        ],
        rows: _empty ? const <List<Widget>>[] : sampleRows,
        selectedIndex: _selectable ? _selectedIndex : null,
        onRowTap: _selectable
            ? (int index) => setState(() => _selectedIndex = index)
            : null,
      ),
      knobs: <Widget>[
        KnobBool(
          label: 'selectable (onRowTap)',
          value: _selectable,
          onChanged: (bool v) => setState(() => _selectable = v),
        ),
        KnobBool(
          label: 'empty rows',
          value: _empty,
          onChanged: (bool v) => setState(() => _empty = v),
        ),
      ],
    );
  }
}
