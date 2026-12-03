// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';

/// Standard layout for every widget story:
/// - Top: Live Preview stage respecting theme, accent, density, viewport, and
///   text scale.
/// - Bottom: Editable Knobs / Controls panel.
class WidgetStoryFrame extends StatelessWidget {
  const WidgetStoryFrame({
    super.key,
    required this.state,
    required this.title,
    required this.description,
    required this.preview,
    required this.knobs,
    this.previewHeight,
    this.centerPreview = true,
    this.fillPreview = false,
  });

  final StorybookState state;
  final String title;
  final String description;
  final Widget preview;
  final List<Widget> knobs;
  final double? previewHeight;
  final bool centerPreview;
  final bool fillPreview;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return ListView(
      padding: const EdgeInsets.all(OxwaldSpacing.s24),
      children: <Widget>[
        Text(title, style: text.headline),
        const SizedBox(height: OxwaldSpacing.s4),
        Text(
          description,
          style: text.bodyMedium.copyWith(color: colors.textTertiary),
        ),
        const SizedBox(height: OxwaldSpacing.s20),
        const OxwaldSectionHeader(title: 'Live Preview'),
        _PreviewStage(
          state: state,
          previewHeight: previewHeight,
          centerPreview: centerPreview,
          fillPreview: fillPreview,
          child: preview,
        ),
        const SizedBox(height: OxwaldSpacing.s24),
        const OxwaldSectionHeader(title: 'Knobs / Controls'),
        OxwaldCard(
          variant: OxwaldCardVariant.filled,
          padding: const EdgeInsets.all(OxwaldSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (int i = 0; i < knobs.length; i++) ...<Widget>[
                knobs[i],
                if (i < knobs.length - 1) ...<Widget>[
                  const SizedBox(height: OxwaldSpacing.s12),
                  Divider(height: 1, color: colors.divider),
                  const SizedBox(height: OxwaldSpacing.s12),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _PreviewStage extends StatelessWidget {
  const _PreviewStage({
    required this.state,
    required this.child,
    this.previewHeight,
    required this.centerPreview,
    required this.fillPreview,
  });

  final StorybookState state;
  final Widget child;
  final double? previewHeight;
  final bool centerPreview;
  final bool fillPreview;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final Size? simulatedSize = state.viewportPreset.size;
    final MediaQueryData baseMq = MediaQuery.of(context);

    Widget wrapEnvironment(Widget inner, {Size? overrideSize}) {
      return OxwaldDensity(
        mode: state.densityMode,
        child: MediaQuery(
          data: baseMq.copyWith(
            size: overrideSize ?? baseMq.size,
            textScaler: TextScaler.linear(state.textScale),
          ),
          child: inner,
        ),
      );
    }

    if (simulatedSize != null) {
      final double frameHeight =
          (previewHeight ?? simulatedSize.height).clamp(320.0, 680.0);
      return Container(
        decoration: BoxDecoration(
          color: colors.surfaceInset,
          borderRadius: OxwaldRadius.cardBorder,
          border: Border.all(color: colors.divider),
        ),
        padding: const EdgeInsets.all(OxwaldSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                OxwaldPill(
                  label: state.viewportPreset.label,
                  tone: OxwaldTone.accent,
                  mono: true,
                  compact: true,
                ),
                const SizedBox(width: OxwaldSpacing.s8),
                Text(
                  '${state.densityMode.name} · ${state.textScale.toStringAsFixed(1)}x',
                  style: text.caption.copyWith(color: colors.textMuted),
                ),
              ],
            ),
            const SizedBox(height: OxwaldSpacing.s12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                width: simulatedSize.width,
                height: frameHeight,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: colors.bg,
                  borderRadius: OxwaldRadius.cardBorder,
                  border: Border.all(color: colors.borderStrong, width: 1.5),
                ),
                child: wrapEnvironment(
                  fillPreview
                      ? child
                      : SingleChildScrollView(
                          padding: const EdgeInsets.all(OxwaldSpacing.s20),
                          child: centerPreview ? Center(child: child) : child,
                        ),
                  overrideSize: Size(simulatedSize.width, frameHeight),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final Widget stageBody = fillPreview
        ? SizedBox(
            height: previewHeight ?? 420,
            child: child,
          )
        : Container(
            constraints: BoxConstraints(minHeight: previewHeight ?? 160),
            padding: const EdgeInsets.all(OxwaldSpacing.s24),
            alignment: centerPreview ? Alignment.center : Alignment.centerLeft,
            child: child,
          );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.bg,
        borderRadius: OxwaldRadius.cardBorder,
        border: Border.all(color: colors.borderStrong),
      ),
      child: wrapEnvironment(stageBody),
    );
  }
}

/// Editable text knob with a one-click Short / Long text toggle to test overflow.
class KnobText extends StatefulWidget {
  const KnobText({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.shortSample,
    this.longSample,
    this.allowEmpty = false,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final String? shortSample;
  final String? longSample;
  final bool allowEmpty;

  @override
  State<KnobText> createState() => _KnobTextState();
}

class _KnobTextState extends State<KnobText> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(KnobText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String shortText = widget.shortSample ?? 'Save';
    final String longText = widget.longSample ??
        'Synchronize encrypted Oxwald workspace preferences across all linked devices';
    final bool isLong = widget.value.length > shortText.length + 12;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(widget.label, style: context.oxText.label),
            ),
            OxwaldChip(
              label: isLong ? 'Short text' : 'Long text',
              icon: isLong ? Icons.short_text_rounded : Icons.notes_rounded,
              selected: isLong,
              onTap: () {
                final String next = isLong ? shortText : longText;
                _controller.text = next;
                widget.onChanged(next);
              },
            ),
            if (widget.allowEmpty) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s8),
              OxwaldChip(
                label: 'Clear',
                selected: widget.value.isEmpty,
                onTap: () {
                  _controller.clear();
                  widget.onChanged('');
                },
              ),
            ],
          ],
        ),
        const SizedBox(height: OxwaldSpacing.s8),
        OxwaldTextField(
          controller: _controller,
          hintText: widget.allowEmpty ? 'Empty (optional)' : 'Enter text',
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}

/// Boolean toggle knob.
class KnobBool extends StatelessWidget {
  const KnobBool({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(label, style: text.label),
              if (subtitle != null) ...<Widget>[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: text.caption.copyWith(color: colors.textMuted),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: OxwaldSpacing.s12),
        OxwaldSwitch(
          value: value,
          compact: true,
          semanticLabel: label,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

/// Enum / discrete option selector knob rendered as selectable chips.
class KnobEnum<T> extends StatelessWidget {
  const KnobEnum({
    super.key,
    required this.label,
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onChanged,
  });

  final String label;
  final List<T> values;
  final T selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: context.oxText.label),
        const SizedBox(height: OxwaldSpacing.s8),
        Wrap(
          spacing: OxwaldSpacing.s8,
          runSpacing: OxwaldSpacing.s8,
          children: <Widget>[
            for (final T item in values)
              OxwaldChip(
                label: labelOf(item),
                selected: item == selected,
                onTap: () => onChanged(item),
              ),
          ],
        ),
      ],
    );
  }
}

/// Slider knob backed by [OxwaldSliderRow].
class KnobSlider extends StatelessWidget {
  const KnobSlider({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.divisions,
    this.valueLabel,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final ValueChanged<double> onChanged;
  final String? valueLabel;

  @override
  Widget build(BuildContext context) {
    return OxwaldSliderRow(
      label: label,
      value: value,
      min: min,
      max: max,
      divisions: divisions,
      valueLabel: valueLabel ?? value.toStringAsFixed(2),
      onChanged: onChanged,
    );
  }
}
