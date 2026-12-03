// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';
import '../widgets/knobs.dart';

/// Interactive story for [OxwaldScaffold].
class ScaffoldStory extends StatefulWidget {
  const ScaffoldStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<ScaffoldStory> createState() => _ScaffoldStoryState();
}

class _ScaffoldStoryState extends State<ScaffoldStory> {
  int _selectedIndex = 0;
  String _title = 'Library';
  bool _showDetailPane = true;
  bool _showBottomOverlay = false;
  bool _showBgGlow = true;
  bool _showBadges = true;
  OxwaldBreakpoint? _breakpointOverride;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final List<OxwaldNavDestination> destinations = <OxwaldNavDestination>[
      const OxwaldNavDestination(
        label: 'Home',
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
      ),
      OxwaldNavDestination(
        label: 'Downloads',
        icon: Icons.download_outlined,
        selectedIcon: Icons.download_rounded,
        badgeCount: _showBadges ? 3 : null,
      ),
      OxwaldNavDestination(
        label: 'Activity',
        icon: Icons.notifications_outlined,
        selectedIcon: Icons.notifications_rounded,
        showDot: _showBadges,
      ),
      const OxwaldNavDestination(
        label: 'Settings',
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings_rounded,
      ),
    ];

    final OxwaldBreakpoint? effectiveBp =
        _breakpointOverride ?? widget.state.viewportPreset.breakpointOverride;

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldScaffold',
      description:
          'Adaptive shell switching between bottom nav (compact), 72px rail (medium), and 240px sidebar + detail pane (expanded).',
      fillPreview: true,
      previewHeight: 440,
      preview: OxwaldScaffold(
        title: _title.isEmpty ? null : _title,
        destinations: destinations,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int idx) =>
            setState(() => _selectedIndex = idx),
        showBgGlow: _showBgGlow,
        breakpointOverride: effectiveBp,
        sidebarHeader: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const OxwaldAppIcon(
              icon: Icons.bolt_rounded,
              size: OxwaldAppIconSize.sm,
            ),
            if (effectiveBp == OxwaldBreakpoint.expanded ||
                (effectiveBp == null &&
                    MediaQuery.sizeOf(context).width >=
                        OxwaldBreakpoints.mediumMax)) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s8),
              Flexible(
                child: Text(
                  'OxwaldApp',
                  style: text.titleSmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
        headerActions: <Widget>[
          OxwaldIconButton(
            icon: Icons.search_rounded,
            semanticLabel: 'Search',
            onPressed: () {},
          ),
        ],
        detailPane: _showDetailPane
            ? Padding(
                padding: const EdgeInsets.all(OxwaldSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const OxwaldSectionHeader(title: 'Inspector'),
                    Text(
                      'Active tab: ${destinations[_selectedIndex].label}',
                      style: text.bodyMedium,
                    ),
                  ],
                ),
              )
            : null,
        bottomOverlay: _showBottomOverlay
            ? Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: OxwaldSpacing.s16,
                  vertical: OxwaldSpacing.s8,
                ),
                decoration: BoxDecoration(
                  color: colors.surface2,
                  border: Border(top: BorderSide(color: colors.divider)),
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.music_note_rounded, size: 18),
                    const SizedBox(width: OxwaldSpacing.s8),
                    Expanded(
                      child: Text(
                        'Now playing — Ambient Mix',
                        style: text.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              )
            : null,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(OxwaldSpacing.s16),
            child: OxwaldCard(
              child: Text(
                'Body for "${destinations[_selectedIndex].label}"',
                style: text.titleMedium,
              ),
            ),
          ),
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'title',
          value: _title,
          shortSample: 'Library',
          longSample: 'Oxwald Shared Media Library and Synchronized Vault',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobEnum<OxwaldBreakpoint?>(
          label: 'breakpointOverride',
          values: const <OxwaldBreakpoint?>[
            null,
            OxwaldBreakpoint.compact,
            OxwaldBreakpoint.medium,
            OxwaldBreakpoint.expanded,
          ],
          selected: _breakpointOverride,
          labelOf: (OxwaldBreakpoint? bp) => bp?.name ?? 'auto',
          onChanged: (OxwaldBreakpoint? v) =>
              setState(() => _breakpointOverride = v),
        ),
        KnobBool(
          label: 'detailPane',
          subtitle: 'Shown on expanded breakpoint',
          value: _showDetailPane,
          onChanged: (bool v) => setState(() => _showDetailPane = v),
        ),
        KnobBool(
          label: 'bottomOverlay',
          value: _showBottomOverlay,
          onChanged: (bool v) => setState(() => _showBottomOverlay = v),
        ),
        KnobBool(
          label: 'showBgGlow',
          value: _showBgGlow,
          onChanged: (bool v) => setState(() => _showBgGlow = v),
        ),
        KnobBool(
          label: 'Destination badges & dots',
          value: _showBadges,
          onChanged: (bool v) => setState(() => _showBadges = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldAdaptiveModal].
class AdaptiveModalStory extends StatefulWidget {
  const AdaptiveModalStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<AdaptiveModalStory> createState() => _AdaptiveModalStoryState();
}

class _AdaptiveModalStoryState extends State<AdaptiveModalStory> {
  String _title = 'Delete workspace?';
  String _message =
      'This removes local cached files and revokes active sync tokens.';
  bool _isDanger = true;
  bool _isDismissible = true;
  OxwaldBreakpoint? _breakpointOverride;
  String _lastResult = 'None';

  @override
  Widget build(BuildContext context) {
    final OxwaldBreakpoint? effectiveBp =
        _breakpointOverride ?? widget.state.viewportPreset.breakpointOverride;

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldAdaptiveModal',
      description:
          'Bottom sheet on compact viewports, centered dialog on medium/expanded viewports, plus built-in confirm() flow.',
      preview: Builder(
        builder: (BuildContext stageContext) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Wrap(
                spacing: OxwaldSpacing.s12,
                runSpacing: OxwaldSpacing.s12,
                alignment: WrapAlignment.center,
                children: <Widget>[
                  OxwaldButton(
                    label: 'Open Custom Modal',
                    icon: Icons.open_in_new_rounded,
                    onPressed: () async {
                      await OxwaldAdaptiveModal.show<void>(
                        context: stageContext,
                        title: _title,
                        isDismissible: _isDismissible,
                        breakpointOverride: effectiveBp,
                        builder: (BuildContext modalCtx) => Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Text(_message, style: modalCtx.oxText.body),
                            const SizedBox(height: OxwaldSpacing.s20),
                            OxwaldButton(
                              label: 'Close',
                              expand: true,
                              onPressed: () => Navigator.of(modalCtx).pop(),
                            ),
                          ],
                        ),
                      );
                      if (mounted) {
                        setState(() => _lastResult = 'Custom modal closed');
                      }
                    },
                  ),
                  OxwaldButton(
                    label: 'Open Confirm Modal',
                    variant: _isDanger
                        ? OxwaldButtonVariant.danger
                        : OxwaldButtonVariant.tonal,
                    icon: Icons.help_outline_rounded,
                    onPressed: () async {
                      final bool? confirmed = await OxwaldAdaptiveModal.confirm(
                        context: stageContext,
                        title: _title,
                        message: _message,
                        isDanger: _isDanger,
                        icon: _isDanger
                            ? Icons.delete_outline_rounded
                            : Icons.check_circle_outline_rounded,
                        breakpointOverride: effectiveBp,
                      );
                      if (mounted) {
                        setState(() => _lastResult = 'Confirmed: $confirmed');
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: OxwaldSpacing.s16),
              OxwaldPill(
                label: 'Last result: $_lastResult',
                tone: OxwaldTone.neutral,
                mono: true,
              ),
            ],
          );
        },
      ),
      knobs: <Widget>[
        KnobText(
          label: 'title',
          value: _title,
          shortSample: 'Delete workspace?',
          longSample:
              'Permanently delete this encrypted workspace and all synced device sessions?',
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobText(
          label: 'message',
          value: _message,
          shortSample: 'This action cannot be undone.',
          longSample:
              'Removing this workspace revokes all active synchronization keys across desktop and mobile clients.',
          onChanged: (String v) => setState(() => _message = v),
        ),
        KnobEnum<OxwaldBreakpoint?>(
          label: 'breakpointOverride',
          values: const <OxwaldBreakpoint?>[
            null,
            OxwaldBreakpoint.compact,
            OxwaldBreakpoint.expanded,
          ],
          selected: _breakpointOverride,
          labelOf: (OxwaldBreakpoint? bp) =>
              bp == null ? 'auto' : (bp.isCompact ? 'compact (sheet)' : 'expanded (dialog)'),
          onChanged: (OxwaldBreakpoint? v) =>
              setState(() => _breakpointOverride = v),
        ),
        KnobBool(
          label: 'isDanger',
          value: _isDanger,
          onChanged: (bool v) => setState(() => _isDanger = v),
        ),
        KnobBool(
          label: 'isDismissible',
          value: _isDismissible,
          onChanged: (bool v) => setState(() => _isDismissible = v),
        ),
      ],
    );
  }
}
