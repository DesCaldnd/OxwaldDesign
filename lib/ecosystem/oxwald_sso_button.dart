// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/layout.dart';
import '../theme/theme.dart';

/// Branded "Sign in with OxwaldId" button supporting both standard SSO and
/// 1-click "Continue as `userName`" flows.
class OxwaldSsoButton extends StatefulWidget {
  const OxwaldSsoButton({
    super.key,
    this.onPressed,
    this.label = 'Sign in with OxwaldId',
    this.userName,
    this.userSubtitle,
    this.avatar,
    this.avatarInitials,
    this.isLoading = false,
    this.expand = true,
    this.continuePrefix = 'Continue as',
  });

  /// Tap callback. When `null` or while [isLoading] is `true`, the button is
  /// disabled.
  final VoidCallback? onPressed;

  /// Primary label shown in standard SSO mode (when [userName] is `null`).
  final String label;

  /// Active OxwaldId display name. When non-empty, switches the button into
  /// 1-click "Continue as [userName]" mode.
  final String? userName;

  /// Secondary line shown below [userName] in 1-click mode (e.g. email or
  /// handle).
  final String? userSubtitle;

  /// Custom avatar widget rendered in 1-click mode.
  final Widget? avatar;

  /// Fallback initials rendered inside the circular avatar in 1-click mode when
  /// [avatar] is omitted.
  final String? avatarInitials;

  /// Whether an authentication request is currently in flight.
  final bool isLoading;

  /// Whether the button expands horizontally to fill its parent width.
  final bool expand;

  /// Prefix prepended to [userName] in 1-click mode.
  final String continuePrefix;

  @override
  State<OxwaldSsoButton> createState() => _OxwaldSsoButtonState();
}

class _OxwaldSsoButtonState extends State<OxwaldSsoButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _isOneClick =>
      widget.userName != null && widget.userName!.trim().isNotEmpty;

  bool get _hasSubtitle =>
      _isOneClick &&
      widget.userSubtitle != null &&
      widget.userSubtitle!.trim().isNotEmpty;

  bool get _isEnabled => widget.onPressed != null && !widget.isLoading;

  String _resolvedInitials() {
    final String? explicit = widget.avatarInitials?.trim();
    if (explicit != null && explicit.isNotEmpty) {
      return explicit.length > 2
          ? explicit.substring(0, 2).toUpperCase()
          : explicit.toUpperCase();
    }
    final String name = widget.userName?.trim() ?? '';
    if (name.isEmpty) {
      return 'OX';
    }
    final List<String> parts = name.split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.length >= 2
        ? name.substring(0, 2).toUpperCase()
        : name[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final OxwaldAccentTheme idAccent =
        OxwaldAccents.id.forBrightness(colors.brightness);

    final double minHeight =
        _hasSubtitle ? density.buttonHeightLg : density.buttonHeightMd;
    final double horizontalPadding =
        density.isDesktop ? OxwaldSpacing.s16 : OxwaldSpacing.s16;
    final double verticalPadding =
        _hasSubtitle ? OxwaldSpacing.s8 : OxwaldSpacing.s8;

    final Color backgroundColor;
    if (!_isEnabled) {
      backgroundColor = colors.surface1;
    } else if (_pressed) {
      backgroundColor = Color.alphaBlend(
        idAccent.accent.withValues(alpha: 0.10),
        colors.surface2,
      );
    } else if (_hovered) {
      backgroundColor = colors.surface2;
    } else {
      backgroundColor = colors.surface1;
    }

    final Color borderColor;
    if (_focused) {
      borderColor = idAccent.accent;
    } else if (_isEnabled && (_hovered || _pressed)) {
      borderColor = idAccent.accent.withValues(alpha: 0.55);
    } else {
      borderColor = colors.borderStrong;
    }

    final List<BoxShadow> shadows = <BoxShadow>[
      ...OxwaldElevation.cardShadow(colors.brightness),
      if (_focused)
        BoxShadow(
          color: idAccent.accent.withValues(alpha: 0.30),
          blurRadius: 0,
          spreadRadius: 2.5,
        ),
    ];

    final String primaryText = _isOneClick
        ? '${widget.continuePrefix} ${widget.userName!.trim()}'
        : widget.label;

    final Widget leading = _isOneClick
        ? _OneClickAvatar(
            avatar: widget.avatar,
            initials: _resolvedInitials(),
            idAccent: idAccent,
            colors: colors,
            text: text,
            size: density.isDesktop ? 32 : 36,
          )
        : _OxwaldIdBadge(
            idAccent: idAccent,
            size: density.isDesktop ? 26 : 30,
          );

    final Widget textBlock = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          primaryText,
          style: text.label.copyWith(color: colors.textPrimary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (_hasSubtitle) ...<Widget>[
          const SizedBox(height: 1),
          Text(
            widget.userSubtitle!.trim(),
            style: text.caption.copyWith(color: colors.textTertiary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );

    final Widget trailing;
    if (widget.isLoading) {
      trailing = SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(idAccent.accent),
        ),
      );
    } else if (_isOneClick) {
      trailing = _OxwaldIdBadge(
        idAccent: idAccent,
        size: 22,
        iconSize: 13,
      );
    } else {
      trailing = Icon(
        Icons.arrow_forward_rounded,
        size: 18,
        color: _hovered && _isEnabled ? idAccent.accent : colors.textMuted,
      );
    }

    return Semantics(
      button: true,
      enabled: _isEnabled,
      label: _hasSubtitle ? '$primaryText, ${widget.userSubtitle}' : primaryText,
      child: Opacity(
        opacity: _isEnabled || widget.isLoading ? 1.0 : 0.48,
        child: MouseRegion(
          cursor: _isEnabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _isEnabled ? widget.onPressed : null,
              onHighlightChanged: (bool value) {
                if (_pressed != value) {
                  setState(() => _pressed = value);
                }
              },
              onFocusChange: (bool value) {
                if (_focused != value) {
                  setState(() => _focused = value);
                }
              },
              borderRadius: OxwaldRadius.buttonBorder,
              child: AnimatedContainer(
                duration: OxwaldMotion.fast,
                curve: OxwaldMotion.curve,
                width: widget.expand ? double.infinity : null,
                constraints: BoxConstraints(minHeight: minHeight),
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: OxwaldRadius.buttonBorder,
                  border: Border.all(
                    color: borderColor,
                    width: _focused ? 1.5 : 1.0,
                  ),
                  boxShadow: shadows,
                ),
                child: Row(
                  mainAxisSize:
                      widget.expand ? MainAxisSize.max : MainAxisSize.min,
                  children: <Widget>[
                    leading,
                    const SizedBox(width: OxwaldSpacing.s12),
                    if (widget.expand)
                      Expanded(child: textBlock)
                    else
                      Flexible(child: textBlock),
                    const SizedBox(width: OxwaldSpacing.s12),
                    trailing,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OxwaldIdBadge extends StatelessWidget {
  const _OxwaldIdBadge({
    required this.idAccent,
    required this.size,
    this.iconSize,
  });

  final OxwaldAccentTheme idAccent;
  final double size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final double radius = size * 0.32;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            idAccent.accent,
            idAccent.accentStrong,
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: idAccent.accent.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.vpn_key_rounded,
        size: iconSize ?? size * 0.56,
        color: idAccent.onAccent,
      ),
    );
  }
}

class _OneClickAvatar extends StatelessWidget {
  const _OneClickAvatar({
    required this.initials,
    required this.idAccent,
    required this.colors,
    required this.text,
    required this.size,
    this.avatar,
  });

  final Widget? avatar;
  final String initials;
  final OxwaldAccentTheme idAccent;
  final OxwaldColors colors;
  final OxwaldTypography text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: idAccent.accentTint,
        border: Border.all(
          color: idAccent.accent.withValues(alpha: 0.45),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: avatar ??
          Text(
            initials,
            style: text.caption.copyWith(
              color: idAccent.accentLight,
              fontWeight: FontWeight.w700,
              fontSize: size * 0.36,
            ),
          ),
    );
  }
}
