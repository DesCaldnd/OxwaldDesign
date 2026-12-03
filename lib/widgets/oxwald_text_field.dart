// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Styled single- or multi-line text input for the Oxwald design system.
///
/// Adapts height and padding to the active [OxwaldDensityData] and renders a
/// top label, animated focus/error border, optional clear button, and an
/// automatic visibility toggle when [obscureText] is `true`.
class OxwaldTextField extends StatefulWidget {
  const OxwaldTextField({
    super.key,
    this.controller,
    this.label,
    this.optionalLabel,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.obscureText = false,
    this.showClearButton = false,
    this.mono = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String? label;
  final String? optionalLabel;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final IconData? prefixIcon;
  final Widget? suffix;
  final bool obscureText;
  final bool showClearButton;
  final bool mono;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;
  final bool autofocus;

  @override
  State<OxwaldTextField> createState() => _OxwaldTextFieldState();
}

class _OxwaldTextFieldState extends State<OxwaldTextField> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  late bool _obscured;
  bool _hasFocus = false;

  TextEditingController get _effectiveController =>
      widget.controller ?? (_internalController ??= TextEditingController());

  FocusNode get _effectiveFocusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _obscured = widget.obscureText;
    _effectiveFocusNode.addListener(_handleFocusChange);
    _effectiveController.addListener(_handleTextChange);
    _hasFocus = _effectiveFocusNode.hasFocus;
  }

  @override
  void didUpdateWidget(OxwaldTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)
          ?.removeListener(_handleFocusChange);
      if (widget.focusNode != null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _effectiveFocusNode.addListener(_handleFocusChange);
      _hasFocus = _effectiveFocusNode.hasFocus;
    }

    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)
          ?.removeListener(_handleTextChange);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      }
      _effectiveController.addListener(_handleTextChange);
    }

    if (oldWidget.obscureText != widget.obscureText) {
      _obscured = widget.obscureText;
    }
  }

  @override
  void dispose() {
    _effectiveFocusNode.removeListener(_handleFocusChange);
    _effectiveController.removeListener(_handleTextChange);
    _internalFocusNode?.dispose();
    _internalController?.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    final bool focused = _effectiveFocusNode.hasFocus;
    if (focused != _hasFocus && mounted) {
      setState(() {
        _hasFocus = focused;
      });
    }
  }

  void _handleTextChange() {
    if (widget.showClearButton && mounted) {
      setState(() {});
    }
  }

  void _handleClear() {
    _effectiveController.clear();
    widget.onChanged?.call('');
  }

  void _toggleObscure() {
    setState(() {
      _obscured = !_obscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final bool hasError =
        widget.errorText != null && widget.errorText!.isNotEmpty;
    final bool isSingleLine = widget.maxLines == 1;
    final bool canShowClear = widget.showClearButton &&
        widget.enabled &&
        !widget.readOnly &&
        _effectiveController.text.isNotEmpty;

    final Color backgroundColor = !widget.enabled
        ? colors.surfaceInset
        : (_hasFocus ? colors.surface1 : colors.surface2);

    final Color borderColor;
    final double borderWidth;
    if (hasError) {
      borderColor = colors.danger;
      borderWidth = 1.5;
    } else if (_hasFocus && widget.enabled) {
      borderColor = accent.accent;
      borderWidth = 1.5;
    } else {
      borderColor = colors.divider;
      borderWidth = 1.0;
    }

    final TextStyle baseInputStyle = widget.mono ? text.mono : text.body;
    final TextStyle inputStyle = baseInputStyle.copyWith(
      color: widget.enabled ? colors.textPrimary : colors.textDisabled,
    );
    final TextStyle hintStyle = baseInputStyle.copyWith(
      color: widget.enabled ? colors.textMuted : colors.textDisabled,
    );

    final Color prefixColor = !widget.enabled
        ? colors.textDisabled
        : (hasError
            ? colors.danger
            : (_hasFocus ? accent.accent : colors.textTertiary));

    final List<Widget> trailingActions = <Widget>[
      if (canShowClear)
        _FieldIconButton(
          icon: Icons.close_rounded,
          tooltip: 'Clear',
          color: colors.textTertiary,
          hoverColor: colors.textPrimary,
          onTap: _handleClear,
        ),
      if (widget.obscureText)
        _FieldIconButton(
          icon: _obscured
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          tooltip: _obscured ? 'Show password' : 'Hide password',
          color: colors.textTertiary,
          hoverColor: colors.textPrimary,
          onTap: widget.enabled ? _toggleObscure : null,
        ),
      if (widget.suffix != null)
        Padding(
          padding: const EdgeInsets.only(left: OxwaldSpacing.s4),
          child: widget.suffix,
        ),
    ];

    final double verticalPadding = isSingleLine
        ? 0
        : (density.isTouch ? OxwaldSpacing.s12 : OxwaldSpacing.s8);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: OxwaldSpacing.s8),
            child: Row(
              children: <Widget>[
                Flexible(
                  child: Text(
                    widget.label!,
                    style: text.label.copyWith(
                      color: widget.enabled
                          ? colors.textPrimary
                          : colors.textDisabled,
                    ),
                  ),
                ),
                if (widget.optionalLabel != null) ...<Widget>[
                  const SizedBox(width: OxwaldSpacing.s8),
                  Text(
                    widget.optionalLabel!,
                    style: text.caption.copyWith(color: colors.textMuted),
                  ),
                ],
              ],
            ),
          ),
        AnimatedContainer(
          duration: OxwaldMotion.fast,
          curve: OxwaldMotion.curve,
          constraints: BoxConstraints(minHeight: density.inputHeight),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: OxwaldRadius.tileBorder,
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          padding: EdgeInsets.only(
            left: widget.prefixIcon != null
                ? OxwaldSpacing.s12
                : OxwaldSpacing.s16,
            right: trailingActions.isNotEmpty
                ? OxwaldSpacing.s8
                : OxwaldSpacing.s16,
            top: verticalPadding,
            bottom: verticalPadding,
          ),
          alignment: isSingleLine ? Alignment.center : Alignment.topLeft,
          child: Row(
            crossAxisAlignment: isSingleLine
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: <Widget>[
              if (widget.prefixIcon != null)
                Padding(
                  padding: EdgeInsets.only(
                    right: OxwaldSpacing.s8,
                    top: isSingleLine ? 0 : 2,
                  ),
                  child: Icon(
                    widget.prefixIcon,
                    size: 18,
                    color: prefixColor,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: _effectiveController,
                  focusNode: _effectiveFocusNode,
                  enabled: widget.enabled,
                  readOnly: widget.readOnly,
                  obscureText: widget.obscureText && _obscured,
                  maxLines: widget.obscureText ? 1 : widget.maxLines,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  autofocus: widget.autofocus,
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  style: inputStyle,
                  cursorColor: hasError ? colors.danger : accent.accent,
                  decoration: InputDecoration(
                    isDense: true,
                    filled: false,
                    hintText: widget.hintText,
                    hintStyle: hintStyle,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: isSingleLine ? OxwaldSpacing.s8 : 2,
                    ),
                  ),
                ),
              ),
              if (trailingActions.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: trailingActions,
                ),
            ],
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: OxwaldSpacing.s8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.error_outline_rounded,
                    size: 14,
                    color: colors.danger,
                  ),
                ),
                const SizedBox(width: OxwaldSpacing.s4),
                Expanded(
                  child: Text(
                    widget.errorText!,
                    style: text.caption.copyWith(color: colors.danger),
                  ),
                ),
              ],
            ),
          )
        else if (widget.helperText != null && widget.helperText!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: OxwaldSpacing.s8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.info_outline_rounded,
                    size: 14,
                    color: colors.textMuted,
                  ),
                ),
                const SizedBox(width: OxwaldSpacing.s4),
                Expanded(
                  child: Text(
                    widget.helperText!,
                    style: text.caption.copyWith(color: colors.textMuted),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _FieldIconButton extends StatefulWidget {
  const _FieldIconButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.hoverColor,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final Color hoverColor;
  final VoidCallback? onTap;

  @override
  State<_FieldIconButton> createState() => _FieldIconButtonState();
}

class _FieldIconButtonState extends State<_FieldIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        cursor: widget.onTap != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: SizedBox(
            width: 32,
            height: 32,
            child: Center(
              child: Icon(
                widget.icon,
                size: 18,
                color: _hovered && widget.onTap != null
                    ? widget.hoverColor
                    : widget.color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
