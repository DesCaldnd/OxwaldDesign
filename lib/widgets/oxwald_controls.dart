// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Flat pill toggle switch for the Oxwald design system.
class OxwaldSwitch extends StatelessWidget {
  const OxwaldSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.compact = false,
    this.semanticLabel,
  });

  /// Current on/off state.
  final bool value;

  /// Toggle callback; when `null`, renders in a disabled state.
  final ValueChanged<bool>? onChanged;

  /// Uses a smaller `40×24` pill when `true` (`48×28` by default).
  final bool compact;

  /// Optional accessibility label.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return _OxwaldSwitchBody(
      value: value,
      onChanged: onChanged,
      compact: compact,
      semanticLabel: semanticLabel,
    );
  }
}

class _OxwaldSwitchBody extends StatefulWidget {
  const _OxwaldSwitchBody({
    required this.value,
    required this.onChanged,
    required this.compact,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool compact;
  final String? semanticLabel;

  @override
  State<_OxwaldSwitchBody> createState() => _OxwaldSwitchBodyState();
}

class _OxwaldSwitchBodyState extends State<_OxwaldSwitchBody> {
  bool _hovered = false;
  bool _focused = false;

  bool get _isEnabled => widget.onChanged != null;

  void _toggle() {
    if (_isEnabled) {
      widget.onChanged?.call(!widget.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;

    final double width = widget.compact ? 40 : 48;
    final double height = widget.compact ? 24 : 28;
    final double thumbSize = widget.compact ? 18 : 22;

    final Color trackColor = widget.value
        ? (_hovered && _isEnabled
            ? Color.lerp(accent.accent, accent.accentStrong, 0.4)!
            : accent.accent)
        : (_hovered && _isEnabled ? colors.grabber : colors.surface2);

    final Color thumbColor =
        widget.value ? accent.onAccent : colors.textTertiary;

    Widget control = AnimatedContainer(
      duration: OxwaldMotion.fast,
      curve: OxwaldMotion.curve,
      width: width,
      height: height,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: OxwaldRadius.pillBorder,
        border: widget.value
            ? null
            : Border.all(
                color: _hovered && _isEnabled
                    ? colors.outline
                    : colors.borderStrong,
              ),
        boxShadow: _focused
            ? <BoxShadow>[
                BoxShadow(
                  color: accent.accent.withValues(alpha: 0.45),
                  spreadRadius: 2.5,
                ),
              ]
            : null,
      ),
      child: AnimatedAlign(
        duration: OxwaldMotion.fast,
        curve: OxwaldMotion.curve,
        alignment:
            widget.value ? Alignment.centerRight : Alignment.centerLeft,
        child: AnimatedContainer(
          duration: OxwaldMotion.fast,
          curve: OxwaldMotion.curve,
          width: thumbSize,
          height: thumbSize,
          decoration: BoxDecoration(
            color: thumbColor,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );

    if (!_isEnabled) {
      control = Opacity(opacity: 0.45, child: control);
    }

    return Semantics(
      toggled: widget.value,
      enabled: _isEnabled,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: _isEnabled,
        mouseCursor:
            _isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (bool value) {
          if (_hovered != value) {
            setState(() => _hovered = value);
          }
        },
        onShowFocusHighlight: (bool value) {
          if (_focused != value) {
            setState(() => _focused = value);
          }
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (ActivateIntent intent) {
              _toggle();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _isEnabled ? _toggle : null,
          child: control,
        ),
      ),
    );
  }
}

/// Flat rounded `22×22` checkbox with optional trailing label.
class OxwaldCheckbox extends StatelessWidget {
  const OxwaldCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.semanticLabel,
  });

  /// Checked state.
  final bool value;

  /// Change callback; when `null`, renders in a disabled state.
  final ValueChanged<bool>? onChanged;

  /// Optional text label placed to the right of the checkbox.
  final String? label;

  /// Optional accessibility label overriding [label].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return _OxwaldCheckboxBody(
      value: value,
      onChanged: onChanged,
      label: label,
      semanticLabel: semanticLabel,
    );
  }
}

class _OxwaldCheckboxBody extends StatefulWidget {
  const _OxwaldCheckboxBody({
    required this.value,
    required this.onChanged,
    this.label,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? semanticLabel;

  @override
  State<_OxwaldCheckboxBody> createState() => _OxwaldCheckboxBodyState();
}

class _OxwaldCheckboxBodyState extends State<_OxwaldCheckboxBody> {
  bool _hovered = false;
  bool _focused = false;

  bool get _isEnabled => widget.onChanged != null;

  void _toggle() {
    if (_isEnabled) {
      widget.onChanged?.call(!widget.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;

    final Widget box = AnimatedContainer(
      duration: OxwaldMotion.fast,
      curve: OxwaldMotion.curve,
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: widget.value ? accent.accent : colors.surface2,
        borderRadius: const BorderRadius.all(
          Radius.circular(OxwaldRadius.xs),
        ),
        border: widget.value
            ? null
            : Border.all(
                color: _hovered && _isEnabled
                    ? accent.accent.withValues(alpha: 0.75)
                    : colors.borderStrong,
                width: 1.5,
              ),
        boxShadow: _focused
            ? <BoxShadow>[
                BoxShadow(
                  color: accent.accent.withValues(alpha: 0.45),
                  spreadRadius: 2.5,
                ),
              ]
            : null,
      ),
      child: AnimatedOpacity(
        opacity: widget.value ? 1.0 : 0.0,
        duration: OxwaldMotion.fast,
        child: Icon(
          Icons.check_rounded,
          size: 16,
          color: accent.onAccent,
        ),
      ),
    );

    Widget content = widget.label == null
        ? box
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              box,
              const SizedBox(width: OxwaldSpacing.s12),
              Flexible(
                child: Text(
                  widget.label!,
                  style: text.body.copyWith(color: colors.textPrimary),
                ),
              ),
            ],
          );

    if (!_isEnabled) {
      content = Opacity(opacity: 0.45, child: content);
    }

    return Semantics(
      checked: widget.value,
      enabled: _isEnabled,
      label: widget.semanticLabel ?? widget.label,
      child: FocusableActionDetector(
        enabled: _isEnabled,
        mouseCursor:
            _isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (bool value) {
          if (_hovered != value) {
            setState(() => _hovered = value);
          }
        },
        onShowFocusHighlight: (bool value) {
          if (_focused != value) {
            setState(() => _focused = value);
          }
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (ActivateIntent intent) {
              _toggle();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _isEnabled ? _toggle : null,
          child: content,
        ),
      ),
    );
  }
}

/// Option descriptor for [OxwaldSegmentedControl].
@immutable
class OxwaldSegment<T> {
  const OxwaldSegment({
    required this.value,
    required this.label,
    this.icon,
  });

  /// Value emitted when this segment is selected.
  final T value;

  /// Human-readable segment label.
  final String label;

  /// Optional leading icon.
  final IconData? icon;
}

/// Single-select segmented control styled with a `surface2` track and
/// brightness-aware active pill.
class OxwaldSegmentedControl<T> extends StatelessWidget {
  const OxwaldSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.expand = false,
  });

  /// Ordered list of selectable segments.
  final List<OxwaldSegment<T>> segments;

  /// Currently selected segment value.
  final T selected;

  /// Callback invoked when the user chooses a segment.
  final ValueChanged<T> onChanged;

  /// Distributes segments evenly across the full available width when `true`.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.surface2,
        borderRadius: const BorderRadius.all(
          Radius.circular(OxwaldRadius.md),
        ),
        border: Border.all(color: colors.divider),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        children: <Widget>[
          for (final OxwaldSegment<T> segment in segments)
            if (expand)
              Expanded(
                child: _OxwaldSegmentButton<T>(
                  segment: segment,
                  selected: segment.value == selected,
                  onTap: () => onChanged(segment.value),
                ),
              )
            else
              _OxwaldSegmentButton<T>(
                segment: segment,
                selected: segment.value == selected,
                onTap: () => onChanged(segment.value),
              ),
        ],
      ),
    );
  }
}

class _OxwaldSegmentButton<T> extends StatefulWidget {
  const _OxwaldSegmentButton({
    required this.segment,
    required this.selected,
    required this.onTap,
  });

  final OxwaldSegment<T> segment;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_OxwaldSegmentButton<T>> createState() =>
      _OxwaldSegmentButtonState<T>();
}

class _OxwaldSegmentButtonState<T> extends State<_OxwaldSegmentButton<T>> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final bool isDark = colors.brightness == Brightness.dark;

    final double minHeight = density.isTouch ? 36 : 30;

    final Color background;
    final Color foreground;
    final Color? borderColor;
    final List<BoxShadow> shadows;

    if (widget.selected) {
      if (isDark) {
        background = accent.accentTint2;
        foreground = accent.accentLight;
        borderColor = accent.accent.withValues(alpha: 0.40);
        shadows = const <BoxShadow>[];
      } else {
        background = colors.surface1;
        foreground = colors.textPrimary;
        borderColor = colors.divider.withValues(alpha: 0.70);
        shadows = OxwaldElevation.cardShadow(colors.brightness);
      }
    } else {
      background = _hovered
          ? colors.surface1.withValues(alpha: 0.45)
          : Colors.transparent;
      foreground = _hovered ? colors.textSecondary : colors.textTertiary;
      borderColor = null;
      shadows = const <BoxShadow>[];
    }

    final List<BoxShadow> combinedShadows = <BoxShadow>[
      ...shadows,
      if (_focused)
        BoxShadow(
          color: accent.accent.withValues(alpha: 0.45),
          spreadRadius: 2,
        ),
    ];

    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.segment.label,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (bool value) {
          if (_hovered != value) {
            setState(() => _hovered = value);
          }
        },
        onShowFocusHighlight: (bool value) {
          if (_focused != value) {
            setState(() => _focused = value);
          }
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (ActivateIntent intent) {
              widget.onTap();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: OxwaldMotion.fast,
            curve: OxwaldMotion.curve,
            constraints: BoxConstraints(minHeight: minHeight),
            padding: const EdgeInsets.symmetric(
              horizontal: OxwaldSpacing.s12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: background,
              borderRadius: const BorderRadius.all(
                Radius.circular(OxwaldRadius.sm + 1),
              ),
              border: borderColor != null ? Border.all(color: borderColor) : null,
              boxShadow: combinedShadows.isEmpty ? null : combinedShadows,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (widget.segment.icon != null) ...<Widget>[
                  Icon(
                    widget.segment.icon,
                    size: 16,
                    color: foreground,
                  ),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    widget.segment.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.label.copyWith(
                      fontSize: 13,
                      color: foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Labeled slider row with an optional monospace value readout, end-cap labels,
/// and bipolar center-origin track mode.
class OxwaldSliderRow extends StatelessWidget {
  const OxwaldSliderRow({
    super.key,
    required this.label,
    required this.value,
    this.min = 0,
    this.max = 1,
    this.divisions,
    required this.onChanged,
    this.valueLabel,
    this.bipolar = false,
    this.leftLabel,
    this.rightLabel,
  });

  /// Primary descriptor label on the top left.
  final String label;

  /// Current slider value within `[min, max]`.
  final double value;

  /// Lower bound of the slider.
  final double min;

  /// Upper bound of the slider.
  final double max;

  /// Optional discrete step count.
  final int? divisions;

  /// Value change callback; when `null`, renders disabled.
  final ValueChanged<double>? onChanged;

  /// Optional monospace value readout on the top right.
  final String? valueLabel;

  /// Highlights the active track segment from the midpoint instead of the
  /// left edge when `true`.
  final bool bipolar;

  /// Optional caption label below the leading end of the track.
  final String? leftLabel;

  /// Optional caption label below the trailing end of the track.
  final String? rightLabel;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final bool isEnabled = onChanged != null;

    final SliderThemeData sliderTheme = SliderThemeData(
      trackHeight: 4,
      activeTrackColor: accent.accent,
      inactiveTrackColor: colors.track,
      disabledActiveTrackColor: accent.accent.withValues(alpha: 0.45),
      disabledInactiveTrackColor: colors.track.withValues(alpha: 0.5),
      thumbColor: accent.accent,
      disabledThumbColor: colors.textDisabled,
      overlayColor: accent.accent.withValues(alpha: 0.16),
      thumbShape: RoundSliderThumbShape(
        enabledThumbRadius: density.isTouch ? 9 : 7,
      ),
      overlayShape: RoundSliderOverlayShape(
        overlayRadius: density.isTouch ? 18 : 14,
      ),
      trackShape: bipolar
          ? const _BipolarSliderTrackShape()
          : const RoundedRectSliderTrackShape(),
      tickMarkShape: SliderTickMarkShape.noTickMark,
    );

    Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodyMedium.copyWith(color: colors.textPrimary),
              ),
            ),
            if (valueLabel != null) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s12),
              Text(
                valueLabel!,
                style: text.monoStrong.copyWith(
                  color: colors.textSecondary,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: OxwaldSpacing.s4),
        SliderTheme(
          data: sliderTheme,
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
        if (leftLabel != null || rightLabel != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                leftLabel ?? '',
                style: text.caption.copyWith(color: colors.textMuted),
              ),
              Text(
                rightLabel ?? '',
                style: text.caption.copyWith(color: colors.textMuted),
              ),
            ],
          ),
      ],
    );

    if (!isEnabled) {
      content = Opacity(opacity: 0.45, child: content);
    }

    return Semantics(
      label: label,
      value: valueLabel,
      child: content,
    );
  }
}

class _BipolarSliderTrackShape extends RoundedRectSliderTrackShape {
  const _BipolarSliderTrackShape();

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 0,
  }) {
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final Radius radius = Radius.circular(trackRect.height / 2);
    final Color inactiveColor = isEnabled
        ? (sliderTheme.inactiveTrackColor ?? const Color(0xFF2C2745))
        : (sliderTheme.disabledInactiveTrackColor ?? const Color(0xFF2C2745));
    final Color activeColor = isEnabled
        ? (sliderTheme.activeTrackColor ?? const Color(0xFF5EEAD4))
        : (sliderTheme.disabledActiveTrackColor ?? const Color(0xFF5EEAD4));

    final Paint inactivePaint = Paint()..color = inactiveColor;
    final Paint activePaint = Paint()..color = activeColor;

    context.canvas.drawRRect(
      RRect.fromRectAndRadius(trackRect, radius),
      inactivePaint,
    );

    final double centerX = trackRect.center.dx;
    final double thumbX =
        thumbCenter.dx.clamp(trackRect.left, trackRect.right);
    final double left = thumbX < centerX ? thumbX : centerX;
    final double right = thumbX > centerX ? thumbX : centerX;

    if (right > left) {
      final Rect activeRect = Rect.fromLTRB(
        left,
        trackRect.top,
        right,
        trackRect.bottom,
      );
      context.canvas.drawRRect(
        RRect.fromRectAndRadius(activeRect, radius),
        activePaint,
      );
    }
  }
}
