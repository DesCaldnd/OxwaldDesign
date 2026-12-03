// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';
import '../widgets/knobs.dart';

/// Interactive story for [OxwaldButton].
class ButtonStory extends StatefulWidget {
  const ButtonStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<ButtonStory> createState() => _ButtonStoryState();
}

class _ButtonStoryState extends State<ButtonStory> {
  String _label = 'Save changes';
  OxwaldButtonVariant _variant = OxwaldButtonVariant.primary;
  OxwaldButtonSize _size = OxwaldButtonSize.md;
  bool _enabled = true;
  bool _isLoading = false;
  bool _expand = false;
  bool _showIcon = true;
  bool _showKbd = false;
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldButton',
      description:
          'Primary interactive button with 7 variants, 3 density-aware sizes, keyboard focus ring, and loading spinner.',
      preview: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          OxwaldButton(
            label: _label,
            variant: _variant,
            size: _size,
            icon: _showIcon ? Icons.check_rounded : null,
            trailing: _showKbd ? const OxwaldKbd(label: '⌘S') : null,
            isLoading: _isLoading,
            expand: _expand,
            onPressed: _enabled ? () => setState(() => _tapCount++) : null,
          ),
          const SizedBox(height: OxwaldSpacing.s12),
          OxwaldPill(
            label: 'Taps: $_tapCount',
            tone: OxwaldTone.neutral,
            mono: true,
            compact: true,
          ),
        ],
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Save changes',
          longSample:
              'Confirm and synchronize all encrypted Oxwald account preferences',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobEnum<OxwaldButtonVariant>(
          label: 'variant',
          values: OxwaldButtonVariant.values,
          selected: _variant,
          labelOf: (OxwaldButtonVariant v) => v.name,
          onChanged: (OxwaldButtonVariant v) => setState(() => _variant = v),
        ),
        KnobEnum<OxwaldButtonSize>(
          label: 'size',
          values: OxwaldButtonSize.values,
          selected: _size,
          labelOf: (OxwaldButtonSize s) => s.name,
          onChanged: (OxwaldButtonSize s) => setState(() => _size = s),
        ),
        KnobBool(
          label: 'enabled',
          value: _enabled,
          onChanged: (bool v) => setState(() => _enabled = v),
        ),
        KnobBool(
          label: 'isLoading',
          value: _isLoading,
          onChanged: (bool v) => setState(() => _isLoading = v),
        ),
        KnobBool(
          label: 'expand',
          value: _expand,
          onChanged: (bool v) => setState(() => _expand = v),
        ),
        KnobBool(
          label: 'icon',
          value: _showIcon,
          onChanged: (bool v) => setState(() => _showIcon = v),
        ),
        KnobBool(
          label: 'trailing OxwaldKbd',
          value: _showKbd,
          onChanged: (bool v) => setState(() => _showKbd = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldIconButton].
class IconButtonStory extends StatefulWidget {
  const IconButtonStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<IconButtonStory> createState() => _IconButtonStoryState();
}

class _IconButtonStoryState extends State<IconButtonStory> {
  OxwaldTone _tone = OxwaldTone.neutral;
  bool _bordered = true;
  bool _enabled = true;
  String _tooltip = 'Refresh feed';
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldIconButton',
      description:
          'Square icon-only button supporting semantic tones, bordered style, tooltip, and density-aware hit targets.',
      preview: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          OxwaldIconButton(
            icon: Icons.refresh_rounded,
            semanticLabel: _tooltip.isEmpty ? 'Refresh' : _tooltip,
            tooltip: _tooltip.isEmpty ? null : _tooltip,
            tone: _tone,
            bordered: _bordered,
            onPressed: _enabled ? () => setState(() => _tapCount++) : null,
          ),
          const SizedBox(height: OxwaldSpacing.s12),
          OxwaldPill(
            label: 'Taps: $_tapCount',
            tone: OxwaldTone.neutral,
            mono: true,
            compact: true,
          ),
        ],
      ),
      knobs: <Widget>[
        KnobText(
          label: 'tooltip',
          value: _tooltip,
          shortSample: 'Refresh feed',
          longSample: 'Synchronize latest metadata from Oxwald cluster',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _tooltip = v),
        ),
        KnobEnum<OxwaldTone>(
          label: 'tone',
          values: OxwaldTone.values,
          selected: _tone,
          labelOf: (OxwaldTone t) => t.name,
          onChanged: (OxwaldTone t) => setState(() => _tone = t),
        ),
        KnobBool(
          label: 'bordered',
          value: _bordered,
          onChanged: (bool v) => setState(() => _bordered = v),
        ),
        KnobBool(
          label: 'enabled',
          value: _enabled,
          onChanged: (bool v) => setState(() => _enabled = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldKbd].
class KbdStory extends StatefulWidget {
  const KbdStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<KbdStory> createState() => _KbdStoryState();
}

class _KbdStoryState extends State<KbdStory> {
  String _label = '⌘K';
  bool _useAccentColors = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldAccentTheme accent = context.oxAccent;

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldKbd',
      description:
          'Monospace keyboard shortcut badge for desktop buttons, command palettes, and tooltips.',
      preview: Wrap(
        spacing: OxwaldSpacing.s8,
        runSpacing: OxwaldSpacing.s8,
        alignment: WrapAlignment.center,
        children: <Widget>[
          OxwaldKbd(
            label: _label,
            backgroundColor: _useAccentColors ? accent.accentTint : null,
            foregroundColor: _useAccentColors ? accent.accentLight : null,
            borderColor:
                _useAccentColors ? accent.accent.withValues(alpha: 0.4) : null,
          ),
          const OxwaldKbd(label: 'Esc'),
          const OxwaldKbd(label: 'Ctrl+Shift+P'),
        ],
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: '⌘K',
          longSample: 'Ctrl+Alt+Shift+Space',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobBool(
          label: 'Accent tint override',
          value: _useAccentColors,
          onChanged: (bool v) => setState(() => _useAccentColors = v),
        ),
      ],
    );
  }
}
