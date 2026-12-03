// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Surface variant for [OxwaldCard].
enum OxwaldCardVariant {
  filled,
  inset,
  accent,
}

/// Core surface container card supporting filled, inset, and accent-tinted
/// variants, optional selection state, and interactive tap handling.
class OxwaldCard extends StatefulWidget {
  const OxwaldCard({
    super.key,
    required this.child,
    this.variant = OxwaldCardVariant.filled,
    this.selected = false,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
  });

  /// Card body content.
  final Widget child;

  /// Surface styling variant.
  final OxwaldCardVariant variant;

  /// Highlights the card with a 2px accent border when `true`.
  final bool selected;

  /// Optional tap callback making the card interactive with hover/focus states.
  final VoidCallback? onTap;

  /// Inner padding; defaults to `EdgeInsets.all(16)`.
  final EdgeInsetsGeometry? padding;

  /// Corner radius; defaults to [OxwaldRadius.cardBorder].
  final BorderRadius? borderRadius;

  /// Optional override for the card background color.
  final Color? backgroundColor;

  @override
  State<OxwaldCard> createState() => _OxwaldCardState();
}

class _OxwaldCardState extends State<OxwaldCard> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _isInteractive => widget.onTap != null;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;

    final BorderRadius radius = widget.borderRadius ?? OxwaldRadius.cardBorder;
    final EdgeInsetsGeometry resolvedPadding =
        widget.padding ?? const EdgeInsets.all(OxwaldSpacing.s16);

    final Color? fillColor;
    final Gradient? gradient;
    final Color baseBorderColor;
    final List<BoxShadow> baseShadow;

    switch (widget.variant) {
      case OxwaldCardVariant.filled:
        fillColor = widget.backgroundColor ??
            (_hovered && _isInteractive
                ? Color.lerp(colors.surface1, colors.surface2, 0.45)!
                : colors.surface1);
        gradient = null;
        baseBorderColor =
            _hovered && _isInteractive ? colors.borderStrong : colors.divider;
        baseShadow = OxwaldElevation.cardShadow(colors.brightness);
      case OxwaldCardVariant.inset:
        fillColor = widget.backgroundColor ??
            (_hovered && _isInteractive ? colors.surface2 : colors.surfaceInset);
        gradient = null;
        baseBorderColor =
            _hovered && _isInteractive ? colors.borderStrong : colors.divider;
        baseShadow = const <BoxShadow>[];
      case OxwaldCardVariant.accent:
        if (widget.backgroundColor != null) {
          fillColor = widget.backgroundColor;
          gradient = null;
        } else {
          fillColor = null;
          gradient = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              _hovered && _isInteractive
                  ? accent.accentTint2
                  : accent.accentTint,
              Color.lerp(colors.surface1, accent.accentTint, 0.45)!,
            ],
          );
        }
        baseBorderColor = accent.accent.withValues(
          alpha: _hovered && _isInteractive ? 0.55 : 0.35,
        );
        baseShadow = OxwaldElevation.cardShadow(colors.brightness);
    }

    final Border border = widget.selected
        ? Border.all(color: accent.accent, width: 2)
        : Border.all(color: baseBorderColor);

    final List<BoxShadow> shadows = <BoxShadow>[
      ...baseShadow,
      if (_focused)
        BoxShadow(
          color: accent.accent.withValues(alpha: 0.45),
          spreadRadius: 2.5,
        ),
    ];

    final Widget card = AnimatedScale(
      scale: _pressed && _isInteractive ? 0.99 : 1.0,
      duration: OxwaldMotion.fast,
      curve: OxwaldMotion.curve,
      child: AnimatedContainer(
        duration: OxwaldMotion.hover,
        curve: OxwaldMotion.curve,
        padding: resolvedPadding,
        decoration: BoxDecoration(
          color: fillColor,
          gradient: gradient,
          borderRadius: radius,
          border: border,
          boxShadow: shadows.isEmpty ? null : shadows,
        ),
        child: widget.child,
      ),
    );

    if (!_isInteractive) {
      return card;
    }

    return Semantics(
      button: true,
      selected: widget.selected,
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
              widget.onTap?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          onTapDown: (_) {
            if (!_pressed) {
              setState(() => _pressed = true);
            }
          },
          onTapUp: (_) {
            if (_pressed) {
              setState(() => _pressed = false);
            }
          },
          onTapCancel: () {
            if (_pressed) {
              setState(() => _pressed = false);
            }
          },
          child: card,
        ),
      ),
    );
  }
}

/// Uppercase overline section header with an optional trailing action or badge.
class OxwaldSectionHeader extends StatelessWidget {
  const OxwaldSectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.padding = const EdgeInsets.only(bottom: OxwaldSpacing.s8),
  });

  /// Section title rendered in uppercase [OxwaldTypography.overline].
  final String title;

  /// Optional widget aligned to the trailing edge.
  final Widget? trailing;

  /// Outer padding around the header row.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final OxwaldTypography text = context.oxText;

    return Semantics(
      header: true,
      child: Padding(
        padding: padding,
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                title.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.overline,
              ),
            ),
            if (trailing != null) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s8),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Horizontal key-value metric row for cards, inspectors, and summary panels.
class OxwaldStatRow extends StatelessWidget {
  const OxwaldStatRow({
    super.key,
    required this.label,
    required this.value,
    this.mono = false,
    this.valueColor,
    this.leading,
  });

  /// Descriptor label aligned to the leading edge.
  final String label;

  /// Metric or property value aligned to the trailing edge.
  final String value;

  /// Renders [value] in monospace tabular typography when `true`.
  final bool mono;

  /// Optional override color for [value].
  final Color? valueColor;

  /// Optional leading widget (for example an icon or dot).
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final TextStyle valueStyle = (mono ? text.monoStrong : text.bodyMedium)
        .copyWith(color: valueColor ?? colors.textPrimary);

    return Row(
      children: <Widget>[
        if (leading != null) ...<Widget>[
          leading!,
          const SizedBox(width: OxwaldSpacing.s8),
        ],
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodyMedium.copyWith(color: colors.textTertiary),
          ),
        ),
        const SizedBox(width: OxwaldSpacing.s12),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: valueStyle,
          ),
        ),
      ],
    );
  }
}
