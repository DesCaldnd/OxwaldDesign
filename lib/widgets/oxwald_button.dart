// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Visual variant for [OxwaldButton].
enum OxwaldButtonVariant {
  primary,
  tonal,
  neutral,
  outline,
  ghost,
  danger,
  dangerOutline,
}

/// Size scale for [OxwaldButton].
enum OxwaldButtonSize {
  sm,
  md,
  lg,
}

/// Compact keyboard-shortcut badge (`kbd`) for desktop actions and hints.
class OxwaldKbd extends StatelessWidget {
  const OxwaldKbd({
    super.key,
    required this.label,
    this.foregroundColor,
    this.backgroundColor,
    this.borderColor,
  });

  /// Keycap text (for example `'⌘K'` or `'Esc'`).
  final String label;

  /// Optional override for the keycap text color.
  final Color? foregroundColor;

  /// Optional override for the keycap background color.
  final Color? backgroundColor;

  /// Optional override for the keycap border color.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return Semantics(
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: backgroundColor ?? colors.surface2,
          borderRadius: const BorderRadius.all(
            Radius.circular(OxwaldRadius.xs),
          ),
          border: Border.all(
            color: borderColor ?? colors.divider,
          ),
        ),
        child: Text(
          label,
          style: text.kbd.copyWith(
            color: foregroundColor ?? colors.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// Primary interactive button for the Oxwald design system.
///
/// Adapts heights to [OxwaldDensity], supports 7 visual variants, keyboard
/// focus rings, hover states, press micro-scale, and an inline loading state.
class OxwaldButton extends StatefulWidget {
  const OxwaldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = OxwaldButtonVariant.primary,
    this.size = OxwaldButtonSize.md,
    this.icon,
    this.trailing,
    this.isLoading = false,
    this.expand = false,
    this.semanticLabel,
  });

  /// Button text label.
  final String label;

  /// Tap callback; when `null`, the button renders in a disabled state.
  final VoidCallback? onPressed;

  /// Visual style variant.
  final OxwaldButtonVariant variant;

  /// Height and padding scale.
  final OxwaldButtonSize size;

  /// Optional leading icon.
  final IconData? icon;

  /// Optional trailing widget (for example [OxwaldKbd]).
  final Widget? trailing;

  /// Displays a compact spinner and blocks interaction while `true`.
  final bool isLoading;

  /// Expands horizontally to fill available width when `true`.
  final bool expand;

  /// Optional accessibility label overriding [label].
  final String? semanticLabel;

  @override
  State<OxwaldButton> createState() => _OxwaldButtonState();
}

class _OxwaldButtonState extends State<OxwaldButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _isEnabled => widget.onPressed != null;
  bool get _isInteractive => _isEnabled && !widget.isLoading;

  void _handleActivate() {
    if (_isInteractive) {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final double minHeight = switch (widget.size) {
      OxwaldButtonSize.sm => density.buttonHeightSm,
      OxwaldButtonSize.md => density.buttonHeightMd,
      OxwaldButtonSize.lg => density.buttonHeightLg,
    };

    final double radius = switch (widget.size) {
      OxwaldButtonSize.sm => OxwaldRadius.md,
      OxwaldButtonSize.md => OxwaldRadius.tile,
      OxwaldButtonSize.lg => OxwaldRadius.button,
    };

    final EdgeInsets padding = switch (widget.size) {
      OxwaldButtonSize.sm => const EdgeInsets.symmetric(
          horizontal: OxwaldSpacing.s12,
          vertical: 6,
        ),
      OxwaldButtonSize.md => const EdgeInsets.symmetric(
          horizontal: OxwaldSpacing.s16,
          vertical: 8,
        ),
      OxwaldButtonSize.lg => const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 10,
        ),
    };

    final double iconSize = switch (widget.size) {
      OxwaldButtonSize.sm => 16,
      OxwaldButtonSize.md => 18,
      OxwaldButtonSize.lg => 20,
    };

    final TextStyle labelStyle = switch (widget.size) {
      OxwaldButtonSize.sm => text.label.copyWith(fontSize: 13),
      OxwaldButtonSize.md => text.label,
      OxwaldButtonSize.lg => text.titleMedium.copyWith(fontSize: 15),
    };

    final _ButtonColors resolved = _resolveColors(
      colors: colors,
      accent: accent,
      variant: widget.variant,
      hovered: _hovered && _isInteractive,
      pressed: _pressed && _isInteractive,
    );

    final BorderRadius borderRadius = BorderRadius.all(Radius.circular(radius));

    final Widget content = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (widget.isLoading) ...<Widget>[
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(resolved.foreground),
            ),
          ),
          const SizedBox(width: OxwaldSpacing.s8),
        ] else if (widget.icon != null) ...<Widget>[
          Icon(
            widget.icon,
            size: iconSize,
            color: resolved.foreground,
          ),
          const SizedBox(width: OxwaldSpacing.s8),
        ],
        Flexible(
          child: Text(
            widget.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: labelStyle.copyWith(color: resolved.foreground),
          ),
        ),
        if (widget.trailing != null) ...<Widget>[
          const SizedBox(width: OxwaldSpacing.s8),
          widget.trailing!,
        ],
      ],
    );

    Widget button = AnimatedScale(
      scale: _pressed && _isInteractive ? 0.98 : 1.0,
      duration: OxwaldMotion.fast,
      curve: OxwaldMotion.curve,
      child: AnimatedContainer(
        duration: OxwaldMotion.hover,
        curve: OxwaldMotion.curve,
        constraints: BoxConstraints(
          minHeight: minHeight,
          minWidth: widget.expand ? double.infinity : 0,
        ),
        padding: padding,
        decoration: BoxDecoration(
          color: resolved.background,
          borderRadius: borderRadius,
          border: resolved.border != null
              ? Border.all(color: resolved.border!)
              : null,
          boxShadow: _focused
              ? <BoxShadow>[
                  BoxShadow(
                    color: accent.accent.withValues(alpha: 0.45),
                    spreadRadius: 2.5,
                  ),
                ]
              : null,
        ),
        child: content,
      ),
    );

    if (!_isEnabled) {
      button = Opacity(opacity: 0.45, child: button);
    }

    return Semantics(
      button: true,
      enabled: _isInteractive,
      label: widget.semanticLabel ?? widget.label,
      child: FocusableActionDetector(
        enabled: _isInteractive,
        mouseCursor: _isInteractive
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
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
          onTap: _isInteractive ? _handleActivate : null,
          onTapDown: _isInteractive
              ? (_) {
                  if (!_pressed) {
                    setState(() => _pressed = true);
                  }
                }
              : null,
          onTapUp: _isInteractive
              ? (_) {
                  if (_pressed) {
                    setState(() => _pressed = false);
                  }
                }
              : null,
          onTapCancel: _isInteractive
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
  }

  _ButtonColors _resolveColors({
    required OxwaldColors colors,
    required OxwaldAccentTheme accent,
    required OxwaldButtonVariant variant,
    required bool hovered,
    required bool pressed,
  }) {
    final bool isDark = colors.brightness == Brightness.dark;
    final Color onDanger =
        isDark ? const Color(0xFF24090F) : const Color(0xFFFFFFFF);

    return switch (variant) {
      OxwaldButtonVariant.primary => _ButtonColors(
          background: pressed
              ? accent.accentStrong
              : hovered
                  ? Color.lerp(accent.accent, accent.accentStrong, 0.5)!
                  : accent.accent,
          foreground: accent.onAccent,
        ),
      OxwaldButtonVariant.tonal => _ButtonColors(
          background: pressed || hovered ? accent.accentTint2 : accent.accentTint,
          foreground: accent.accentLight,
          border: accent.accent.withValues(alpha: hovered ? 0.36 : 0.20),
        ),
      OxwaldButtonVariant.neutral => _ButtonColors(
          background: pressed
              ? colors.sheetTile
              : hovered
                  ? Color.lerp(colors.surface2, colors.borderStrong, 0.25)!
                  : colors.surface2,
          foreground: colors.textPrimary,
          border: hovered ? colors.borderStrong : colors.divider,
        ),
      OxwaldButtonVariant.outline => _ButtonColors(
          background: pressed
              ? colors.surface2
              : hovered
                  ? colors.surface2.withValues(alpha: 0.65)
                  : Colors.transparent,
          foreground: colors.textPrimary,
          border: hovered ? colors.outline : colors.borderStrong,
        ),
      OxwaldButtonVariant.ghost => _ButtonColors(
          background: pressed
              ? colors.surface2
              : hovered
                  ? colors.surface2.withValues(alpha: 0.65)
                  : Colors.transparent,
          foreground: hovered || pressed ? colors.textPrimary : colors.textSecondary,
        ),
      OxwaldButtonVariant.danger => _ButtonColors(
          background: pressed
              ? Color.lerp(colors.danger, Colors.black, 0.18)!
              : hovered
                  ? Color.lerp(colors.danger, Colors.black, 0.08)!
                  : colors.danger,
          foreground: onDanger,
        ),
      OxwaldButtonVariant.dangerOutline => _ButtonColors(
          background: pressed || hovered
              ? colors.dangerTint
              : Colors.transparent,
          foreground: hovered || pressed ? colors.dangerInk : colors.danger,
          border: colors.danger.withValues(alpha: hovered ? 0.75 : 0.50),
        ),
    };
  }
}

class _ButtonColors {
  const _ButtonColors({
    required this.background,
    required this.foreground,
    this.border,
  });

  final Color background;
  final Color foreground;
  final Color? border;
}
