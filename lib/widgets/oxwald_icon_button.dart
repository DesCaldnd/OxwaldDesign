// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Compact icon-only action button with tone, hover, focus ring, and tooltip
/// support.
class OxwaldIconButton extends StatefulWidget {
  const OxwaldIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.tooltip,
    this.bordered = false,
    this.tone = OxwaldTone.neutral,
    this.size,
  });

  /// Icon glyph displayed at the center of the button.
  final IconData icon;

  /// Tap callback; when `null`, renders in a disabled state.
  final VoidCallback? onPressed;

  /// Required accessibility label announced to screen readers.
  final String semanticLabel;

  /// Optional hover/long-press tooltip message.
  final String? tooltip;

  /// Renders a tinted surface and 1px border when `true`.
  final bool bordered;

  /// Semantic color tone for the icon and hover/bordered surface.
  final OxwaldTone tone;

  /// Explicit square hit-target dimension; defaults to
  /// [OxwaldDensityData.iconButtonSize].
  final double? size;

  @override
  State<OxwaldIconButton> createState() => _OxwaldIconButtonState();
}

class _OxwaldIconButtonState extends State<OxwaldIconButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _isEnabled => widget.onPressed != null;

  void _handleActivate() {
    if (_isEnabled) {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final double resolvedSize = widget.size ?? context.oxDensity.iconButtonSize;
    final double iconSize = (resolvedSize * 0.48).clamp(16.0, 24.0);

    final ({Color base, Color tint, Color ink}) tonePalette =
        colors.toneColors(widget.tone, accent);

    final bool activeHover = (_hovered || _pressed) && _isEnabled;

    final Color background;
    final Color foreground;
    final Color? borderColor;

    if (widget.tone == OxwaldTone.neutral) {
      background = activeHover
          ? colors.surface2
          : widget.bordered
              ? colors.surface1
              : Colors.transparent;
      foreground = activeHover ? colors.textPrimary : colors.textSecondary;
      borderColor = widget.bordered
          ? (activeHover ? colors.borderStrong : colors.divider)
          : null;
    } else {
      background = (widget.bordered || activeHover)
          ? tonePalette.tint
          : Colors.transparent;
      foreground =
          (widget.bordered || activeHover) ? tonePalette.ink : tonePalette.base;
      borderColor = widget.bordered
          ? tonePalette.base.withValues(alpha: activeHover ? 0.55 : 0.35)
          : null;
    }

    Widget button = AnimatedScale(
      scale: _pressed && _isEnabled ? 0.94 : 1.0,
      duration: OxwaldMotion.fast,
      curve: OxwaldMotion.curve,
      child: AnimatedContainer(
        duration: OxwaldMotion.hover,
        curve: OxwaldMotion.curve,
        width: resolvedSize,
        height: resolvedSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: const BorderRadius.all(
            Radius.circular(OxwaldRadius.md),
          ),
          border: borderColor != null ? Border.all(color: borderColor) : null,
          boxShadow: _focused
              ? <BoxShadow>[
                  BoxShadow(
                    color: accent.accent.withValues(alpha: 0.45),
                    spreadRadius: 2.5,
                  ),
                ]
              : null,
        ),
        child: Icon(
          widget.icon,
          size: iconSize,
          color: foreground,
        ),
      ),
    );

    if (!_isEnabled) {
      button = Opacity(opacity: 0.45, child: button);
    }

    button = Semantics(
      button: true,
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
              _handleActivate();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _isEnabled ? _handleActivate : null,
          onTapDown: _isEnabled
              ? (_) {
                  if (!_pressed) {
                    setState(() => _pressed = true);
                  }
                }
              : null,
          onTapUp: _isEnabled
              ? (_) {
                  if (_pressed) {
                    setState(() => _pressed = false);
                  }
                }
              : null,
          onTapCancel: _isEnabled
              ? () {
                  if (_pressed) {
                    setState(() => _pressed = false);
                  }
                }
              : null,
          child: button,
        ),
      ),
    );

    if (widget.tooltip != null && widget.tooltip!.isNotEmpty) {
      return Tooltip(
        message: widget.tooltip!,
        child: button,
      );
    }
    return button;
  }
}
