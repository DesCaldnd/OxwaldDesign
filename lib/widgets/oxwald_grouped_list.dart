// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';
import 'oxwald_card.dart';

/// Square rounded icon tile commonly used as the leading visual in
/// [OxwaldListTile] and cards.
class OxwaldIconTile extends StatelessWidget {
  const OxwaldIconTile({
    super.key,
    required this.icon,
    this.tone = OxwaldTone.accent,
    this.size = 36,
    this.iconSize,
    this.backgroundColor,
    this.iconColor,
  });

  /// Icon displayed at the center of the tile.
  final IconData icon;

  /// Semantic tone used to derive default background tint and icon ink.
  final OxwaldTone tone;

  /// Square width and height of the tile (defaults to `36`).
  final double size;

  /// Optional explicit icon size; defaults to `size * 0.52`.
  final double? iconSize;

  /// Optional background color override.
  final Color? backgroundColor;

  /// Optional foreground icon color override.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final ({Color base, Color tint, Color ink}) palette =
        colors.toneColors(tone, accent);

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? palette.tint,
        borderRadius: const BorderRadius.all(
          Radius.circular(OxwaldRadius.md),
        ),
      ),
      child: Icon(
        icon,
        size: iconSize ?? (size * 0.52),
        color: iconColor ?? palette.ink,
      ),
    );
  }
}

/// Interactive list row designed for settings, menus, and [OxwaldGroupedList].
class OxwaldListTile extends StatefulWidget {
  const OxwaldListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.value,
    this.leading,
    this.trailing,
    this.showChevron = false,
    this.onTap,
    this.enabled = true,
    this.dense = false,
  });

  /// Primary row title.
  final String title;

  /// Optional secondary description below [title].
  final String? subtitle;

  /// Optional trailing value string shown before [trailing] and chevron.
  final String? value;

  /// Optional leading widget (for example [OxwaldIconTile]).
  final Widget? leading;

  /// Optional trailing widget (for example a switch or badge).
  final Widget? trailing;

  /// Appends a trailing navigation chevron when `true`.
  final bool showChevron;

  /// Optional tap callback.
  final VoidCallback? onTap;

  /// Whether the tile is enabled for interaction.
  final bool enabled;

  /// Uses compact vertical padding and minimum height when `true`.
  final bool dense;

  @override
  State<OxwaldListTile> createState() => _OxwaldListTileState();
}

class _OxwaldListTileState extends State<OxwaldListTile> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _isInteractive => widget.enabled && widget.onTap != null;

  void _handleActivate() {
    if (_isInteractive) {
      widget.onTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final double minHeight = widget.dense
        ? (density.listTileMinHeight - 8).clamp(36.0, 64.0)
        : density.listTileMinHeight;

    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: OxwaldSpacing.s16,
      vertical: widget.dense ? OxwaldSpacing.s8 : 10,
    );

    final Color background = _pressed && _isInteractive
        ? colors.surface2
        : _hovered && _isInteractive
            ? colors.surface2.withValues(alpha: 0.65)
            : Colors.transparent;

    Widget tile = AnimatedContainer(
      duration: OxwaldMotion.hover,
      curve: OxwaldMotion.curve,
      constraints: BoxConstraints(minHeight: minHeight),
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        border: _focused
            ? Border.all(color: accent.accent, width: 1.5)
            : null,
      ),
      child: Row(
        children: <Widget>[
          if (widget.leading != null) ...<Widget>[
            widget.leading!,
            const SizedBox(width: OxwaldSpacing.s12),
          ],
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (widget.dense ? text.bodyMedium : text.body).copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (widget.subtitle != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    widget.subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodySmall.copyWith(color: colors.textTertiary),
                  ),
                ],
              ],
            ),
          ),
          if (widget.value != null) ...<Widget>[
            const SizedBox(width: OxwaldSpacing.s12),
            Text(
              widget.value!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.bodySmall.copyWith(color: colors.textTertiary),
            ),
          ],
          if (widget.trailing != null) ...<Widget>[
            const SizedBox(width: OxwaldSpacing.s12),
            widget.trailing!,
          ],
          if (widget.showChevron) ...<Widget>[
            const SizedBox(width: OxwaldSpacing.s8),
            Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: colors.textMuted,
            ),
          ],
        ],
      ),
    );

    if (!widget.enabled) {
      tile = Opacity(opacity: 0.45, child: tile);
    }

    if (!_isInteractive) {
      return Semantics(
        enabled: widget.enabled,
        child: tile,
      );
    }

    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.title,
      child: FocusableActionDetector(
        enabled: _isInteractive,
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
              _handleActivate();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _handleActivate,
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
          child: tile,
        ),
      ),
    );
  }
}

/// Grouped surface container with 1px internal dividers and optional section
/// header and footer text.
class OxwaldGroupedList extends StatelessWidget {
  const OxwaldGroupedList({
    super.key,
    required this.children,
    this.header,
    this.footer,
    this.dividerIndent,
  });

  /// Rows rendered inside the grouped container.
  final List<Widget> children;

  /// Optional uppercase section header rendered above the container.
  final String? header;

  /// Optional caption footer rendered below the container.
  final String? footer;

  /// Optional explicit left indent for internal dividers. When `null`,
  /// [OxwaldListTile] rows with a `leading` widget use a `64px` indent and
  /// other rows use `16px`.
  final double? dividerIndent;

  double _indentFor(Widget child) {
    if (dividerIndent != null) {
      return dividerIndent!;
    }
    if (child is OxwaldListTile && child.leading != null) {
      return 64;
    }
    return OxwaldSpacing.s16;
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final List<Widget> rows = <Widget>[];
    for (int i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i < children.length - 1) {
        rows.add(
          Divider(
            height: 1,
            thickness: 1,
            indent: _indentFor(children[i]),
            color: colors.divider,
          ),
        );
      }
    }

    final Widget container = Container(
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: OxwaldRadius.cardBorder,
        border: Border.all(color: colors.divider),
        boxShadow: OxwaldElevation.cardShadow(colors.brightness),
      ),
      child: ClipRRect(
        borderRadius: OxwaldRadius.cardBorder,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        ),
      ),
    );

    if (header == null && footer == null) {
      return container;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (header != null)
          OxwaldSectionHeader(
            title: header!,
            padding: const EdgeInsets.fromLTRB(4, 0, 4, OxwaldSpacing.s8),
          ),
        container,
        if (footer != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, OxwaldSpacing.s8, 4, 0),
            child: Text(
              footer!,
              style: text.caption.copyWith(color: colors.textMuted),
            ),
          ),
      ],
    );
  }
}
