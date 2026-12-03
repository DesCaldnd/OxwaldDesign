// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';
import '../widgets/knobs.dart';

/// Interactive story for [OxwaldTextField].
class TextFieldStory extends StatefulWidget {
  const TextFieldStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<TextFieldStory> createState() => _TextFieldStoryState();
}

class _TextFieldStoryState extends State<TextFieldStory> {
  final TextEditingController _controller = TextEditingController(
    text: 'alice@oxwald.app',
  );
  String _label = 'Email address';
  String _hint = 'you@oxwald.app';
  String _helper = 'Used for OxwaldId security notifications';
  String _error = '';
  bool _enabled = true;
  bool _readOnly = false;
  bool _obscureText = false;
  bool _showClearButton = true;
  bool _mono = false;
  bool _showPrefix = true;
  bool _multiline = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldTextField',
      description:
          'Density-adaptive input field with animated focus/error border, clear button, monospace mode, and password visibility toggle.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: OxwaldTextField(
          controller: _controller,
          label: _label.isEmpty ? null : _label,
          optionalLabel: 'Optional',
          hintText: _hint.isEmpty ? null : _hint,
          helperText: _helper.isEmpty ? null : _helper,
          errorText: _error.isEmpty ? null : _error,
          prefixIcon: _showPrefix ? Icons.alternate_email_rounded : null,
          enabled: _enabled,
          readOnly: _readOnly,
          obscureText: _obscureText,
          showClearButton: _showClearButton,
          mono: _mono,
          maxLines: _multiline ? 3 : 1,
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Email address',
          longSample: 'Primary OxwaldId recovery email address for this device',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobText(
          label: 'hintText',
          value: _hint,
          shortSample: 'you@oxwald.app',
          longSample: 'Enter your verified workspace email address...',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _hint = v),
        ),
        KnobText(
          label: 'helperText',
          value: _helper,
          shortSample: 'Used for security alerts',
          longSample:
              'We send verification codes and new sign-in notices to this address.',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _helper = v),
        ),
        KnobText(
          label: 'errorText',
          value: _error,
          shortSample: 'Invalid email format',
          longSample:
              'The address entered does not match a valid OxwaldId domain.',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _error = v),
        ),
        KnobBool(
          label: 'enabled',
          value: _enabled,
          onChanged: (bool v) => setState(() => _enabled = v),
        ),
        KnobBool(
          label: 'readOnly',
          value: _readOnly,
          onChanged: (bool v) => setState(() => _readOnly = v),
        ),
        KnobBool(
          label: 'obscureText',
          value: _obscureText,
          onChanged: (bool v) => setState(() => _obscureText = v),
        ),
        KnobBool(
          label: 'showClearButton',
          value: _showClearButton,
          onChanged: (bool v) => setState(() => _showClearButton = v),
        ),
        KnobBool(
          label: 'mono',
          value: _mono,
          onChanged: (bool v) => setState(() => _mono = v),
        ),
        KnobBool(
          label: 'prefixIcon',
          value: _showPrefix,
          onChanged: (bool v) => setState(() => _showPrefix = v),
        ),
        KnobBool(
          label: 'multiline (maxLines: 3)',
          value: _multiline,
          onChanged: (bool v) => setState(() => _multiline = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldSwitch].
class SwitchStory extends StatefulWidget {
  const SwitchStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<SwitchStory> createState() => _SwitchStoryState();
}

class _SwitchStoryState extends State<SwitchStory> {
  bool _value = true;
  bool _compact = false;
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldSwitch',
      description: 'Flat pill toggle switch in standard (48×28) and compact (40×24) sizes.',
      preview: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          OxwaldSwitch(
            value: _value,
            compact: _compact,
            semanticLabel: 'Demo switch',
            onChanged: _enabled ? (bool v) => setState(() => _value = v) : null,
          ),
          const SizedBox(width: OxwaldSpacing.s12),
          OxwaldPill(
            label: _value ? 'ON' : 'OFF',
            tone: _value ? OxwaldTone.ok : OxwaldTone.neutral,
            mono: true,
            compact: true,
          ),
        ],
      ),
      knobs: <Widget>[
        KnobBool(
          label: 'value',
          value: _value,
          onChanged: (bool v) => setState(() => _value = v),
        ),
        KnobBool(
          label: 'compact',
          value: _compact,
          onChanged: (bool v) => setState(() => _compact = v),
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

/// Interactive story for [OxwaldCheckbox].
class CheckboxStory extends StatefulWidget {
  const CheckboxStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<CheckboxStory> createState() => _CheckboxStoryState();
}

class _CheckboxStoryState extends State<CheckboxStory> {
  bool _value = true;
  bool _enabled = true;
  String _label = 'Sync encrypted library over Wi-Fi only';

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldCheckbox',
      description: 'Flat rounded 22×22 checkbox with optional trailing label and focus ring.',
      preview: OxwaldCheckbox(
        value: _value,
        label: _label.isEmpty ? null : _label,
        onChanged: _enabled ? (bool v) => setState(() => _value = v) : null,
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Remember device',
          longSample:
              'Automatically synchronize encrypted Oxwald metadata and offline caches over metered connections',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobBool(
          label: 'value',
          value: _value,
          onChanged: (bool v) => setState(() => _value = v),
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

/// Interactive story for [OxwaldSegmentedControl].
class SegmentedControlStory extends StatefulWidget {
  const SegmentedControlStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<SegmentedControlStory> createState() => _SegmentedControlStoryState();
}

class _SegmentedControlStoryState extends State<SegmentedControlStory> {
  String _selected = 'week';
  bool _expand = false;
  bool _showIcons = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldSegmentedControl',
      description:
          'Single-select segmented control with surface2 track and brightness-aware active pill.',
      preview: OxwaldSegmentedControl<String>(
        selected: _selected,
        expand: _expand,
        onChanged: (String v) => setState(() => _selected = v),
        segments: <OxwaldSegment<String>>[
          OxwaldSegment<String>(
            value: 'day',
            label: 'Day',
            icon: _showIcons ? Icons.today_rounded : null,
          ),
          OxwaldSegment<String>(
            value: 'week',
            label: 'Week',
            icon: _showIcons ? Icons.view_week_rounded : null,
          ),
          OxwaldSegment<String>(
            value: 'month',
            label: 'Month',
            icon: _showIcons ? Icons.calendar_month_rounded : null,
          ),
        ],
      ),
      knobs: <Widget>[
        KnobEnum<String>(
          label: 'selected',
          values: const <String>['day', 'week', 'month'],
          selected: _selected,
          labelOf: (String v) => v,
          onChanged: (String v) => setState(() => _selected = v),
        ),
        KnobBool(
          label: 'expand',
          value: _expand,
          onChanged: (bool v) => setState(() => _expand = v),
        ),
        KnobBool(
          label: 'icons',
          value: _showIcons,
          onChanged: (bool v) => setState(() => _showIcons = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldSliderRow].
class SliderRowStory extends StatefulWidget {
  const SliderRowStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<SliderRowStory> createState() => _SliderRowStoryState();
}

class _SliderRowStoryState extends State<SliderRowStory> {
  String _label = 'Stereo balance';
  double _value = 0.0;
  bool _bipolar = true;
  bool _enabled = true;
  bool _showEndLabels = true;

  @override
  Widget build(BuildContext context) {
    final double min = _bipolar ? -1.0 : 0.0;
    const double max = 1.0;
    final double clamped = _value.clamp(min, max);
    final String formatted = _bipolar
        ? '${clamped >= 0 ? '+' : ''}${(clamped * 100).round()}%'
        : '${(clamped * 100).round()}%';

    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldSliderRow',
      description:
          'Labeled slider with tabular monospace readout, optional end labels, and bipolar center-origin track mode.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: OxwaldSliderRow(
          label: _label,
          value: clamped,
          min: min,
          max: max,
          bipolar: _bipolar,
          valueLabel: formatted,
          leftLabel: _showEndLabels ? (_bipolar ? 'Left' : '0%') : null,
          rightLabel: _showEndLabels ? (_bipolar ? 'Right' : '100%') : null,
          onChanged: _enabled ? (double v) => setState(() => _value = v) : null,
        ),
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Volume',
          longSample: 'Master output stereo balance and spatial gain offset',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobSlider(
          label: 'value',
          value: clamped,
          min: min,
          max: max,
          valueLabel: formatted,
          onChanged: (double v) => setState(() => _value = v),
        ),
        KnobBool(
          label: 'bipolar',
          value: _bipolar,
          onChanged: (bool v) => setState(() {
            _bipolar = v;
            if (!v && _value < 0) {
              _value = 0.5;
            }
          }),
        ),
        KnobBool(
          label: 'enabled',
          value: _enabled,
          onChanged: (bool v) => setState(() => _enabled = v),
        ),
        KnobBool(
          label: 'leftLabel / rightLabel',
          value: _showEndLabels,
          onChanged: (bool v) => setState(() => _showEndLabels = v),
        ),
      ],
    );
  }
}
