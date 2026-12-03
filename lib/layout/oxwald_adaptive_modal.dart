// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme.dart';
import 'oxwald_breakpoint.dart';
import 'oxwald_density.dart';

/// Adaptive modal presentation helper that renders a bottom sheet on
/// [OxwaldBreakpoint.compact] and a centered dialog on
/// [OxwaldBreakpoint.medium] and [OxwaldBreakpoint.expanded].
abstract final class OxwaldAdaptiveModal {
  /// Shows an adaptive modal surface built by [builder].
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    String? title,
    Widget? headerTrailing,
    double maxWidth = 460,
    bool isDismissible = true,
    bool useRootNavigator = false,
    EdgeInsetsGeometry? padding,
    OxwaldBreakpoint? breakpointOverride,
  }) {
    final OxwaldBreakpoint breakpoint =
        breakpointOverride ?? context.oxBreakpoint;
    final OxwaldColors colors = context.oxColors;

    if (breakpoint.isCompact) {
      return showModalBottomSheet<T>(
        context: context,
        isScrollControlled: true,
        isDismissible: isDismissible,
        enableDrag: isDismissible,
        useRootNavigator: useRootNavigator,
        backgroundColor: Colors.transparent,
        barrierColor: colors.scrim,
        builder: (BuildContext sheetContext) {
          return _OxwaldCompactSheet(
            title: title,
            headerTrailing: headerTrailing,
            isDismissible: isDismissible,
            useRootNavigator: useRootNavigator,
            padding: padding,
            child: builder(sheetContext),
          );
        },
      );
    }

    return showDialog<T>(
      context: context,
      barrierDismissible: isDismissible,
      barrierColor: colors.scrim,
      useRootNavigator: useRootNavigator,
      builder: (BuildContext dialogContext) {
        return _OxwaldDesktopDialog(
          title: title,
          headerTrailing: headerTrailing,
          maxWidth: maxWidth,
          isDismissible: isDismissible,
          useRootNavigator: useRootNavigator,
          padding: padding,
          child: builder(dialogContext),
        );
      },
    );
  }

  /// Shows a standardized adaptive confirmation modal returning `true` when
  /// confirmed, `false` when cancelled, or `null` when dismissed.
  static Future<bool?> confirm({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool isDanger = false,
    IconData? icon,
    OxwaldBreakpoint? breakpointOverride,
  }) {
    final OxwaldBreakpoint breakpoint =
        breakpointOverride ?? context.oxBreakpoint;

    return show<bool>(
      context: context,
      maxWidth: 420,
      breakpointOverride: breakpointOverride,
      padding: breakpoint.isCompact
          ? const EdgeInsets.fromLTRB(
              OxwaldSpacing.s20,
              OxwaldSpacing.s8,
              OxwaldSpacing.s20,
              OxwaldSpacing.s20,
            )
          : const EdgeInsets.all(OxwaldSpacing.s24),
      builder: (BuildContext modalContext) {
        return _OxwaldConfirmBody(
          title: title,
          message: message,
          confirmLabel: confirmLabel,
          cancelLabel: cancelLabel,
          isDanger: isDanger,
          icon: icon,
          isCompact: breakpoint.isCompact,
        );
      },
    );
  }
}

class _OxwaldCompactSheet extends StatelessWidget {
  const _OxwaldCompactSheet({
    required this.child,
    required this.isDismissible,
    required this.useRootNavigator,
    this.title,
    this.headerTrailing,
    this.padding,
  });

  final Widget child;
  final String? title;
  final Widget? headerTrailing;
  final bool isDismissible;
  final bool useRootNavigator;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final double bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final double maxHeight = MediaQuery.sizeOf(context).height * 0.92;
    final bool hasHeader = title != null || headerTrailing != null;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.sheet,
            borderRadius: OxwaldRadius.sheetTopBorder,
            border: Border(
              top: BorderSide(color: colors.divider),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: OxwaldSpacing.s12),
                Center(
                  child: Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: colors.grabber,
                      borderRadius: OxwaldRadius.pillBorder,
                    ),
                  ),
                ),
                if (hasHeader) ...<Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      OxwaldSpacing.s20,
                      OxwaldSpacing.s16,
                      OxwaldSpacing.s12,
                      OxwaldSpacing.s8,
                    ),
                    child: Row(
                      children: <Widget>[
                        if (title != null)
                          Expanded(
                            child: Text(
                              title!,
                              style: text.titleLarge,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        else
                          const Spacer(),
                        if (headerTrailing != null) ...<Widget>[
                          const SizedBox(width: OxwaldSpacing.s8),
                          headerTrailing!,
                        ],
                        if (isDismissible) ...<Widget>[
                          const SizedBox(width: OxwaldSpacing.s4),
                          _ModalCloseButton(
                            onPressed: () {
                              Navigator.of(
                                context,
                                rootNavigator: useRootNavigator,
                              ).maybePop();
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ] else
                  const SizedBox(height: OxwaldSpacing.s8),
                Flexible(
                  child: SingleChildScrollView(
                    padding: padding ??
                        const EdgeInsets.fromLTRB(
                          OxwaldSpacing.s20,
                          OxwaldSpacing.s8,
                          OxwaldSpacing.s20,
                          OxwaldSpacing.s20,
                        ),
                    child: child,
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

class _OxwaldDesktopDialog extends StatelessWidget {
  const _OxwaldDesktopDialog({
    required this.child,
    required this.maxWidth,
    required this.isDismissible,
    required this.useRootNavigator,
    this.title,
    this.headerTrailing,
    this.padding,
  });

  final Widget child;
  final String? title;
  final Widget? headerTrailing;
  final double maxWidth;
  final bool isDismissible;
  final bool useRootNavigator;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final double maxHeight = MediaQuery.sizeOf(context).height * 0.88;
    final bool hasHeader = title != null || headerTrailing != null;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        if (isDismissible)
          const SingleActivator(LogicalKeyboardKey.escape): () {
            Navigator.of(context, rootNavigator: useRootNavigator).maybePop();
          },
      },
      child: Focus(
        autofocus: true,
        child: Dialog(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.all(OxwaldSpacing.s24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidth,
              maxHeight: maxHeight,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.sheet,
                borderRadius: OxwaldRadius.dialogBorder,
                border: Border.all(color: colors.divider),
                boxShadow: OxwaldElevation.modalShadow(colors.brightness),
              ),
              child: ClipRRect(
                borderRadius: OxwaldRadius.dialogBorder,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (hasHeader)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          OxwaldSpacing.s24,
                          OxwaldSpacing.s20,
                          OxwaldSpacing.s16,
                          OxwaldSpacing.s8,
                        ),
                        child: Row(
                          children: <Widget>[
                            if (title != null)
                              Expanded(
                                child: Text(
                                  title!,
                                  style: text.titleLarge,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            else
                              const Spacer(),
                            if (headerTrailing != null) ...<Widget>[
                              const SizedBox(width: OxwaldSpacing.s8),
                              headerTrailing!,
                            ],
                            if (isDismissible) ...<Widget>[
                              const SizedBox(width: OxwaldSpacing.s4),
                              _ModalCloseButton(
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                    rootNavigator: useRootNavigator,
                                  ).maybePop();
                                },
                              ),
                            ],
                          ],
                        ),
                      ),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: padding ??
                            EdgeInsets.fromLTRB(
                              OxwaldSpacing.s24,
                              hasHeader ? OxwaldSpacing.s8 : OxwaldSpacing.s24,
                              OxwaldSpacing.s24,
                              OxwaldSpacing.s24,
                            ),
                        child: child,
                      ),
                    ),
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

class _ModalCloseButton extends StatefulWidget {
  const _ModalCloseButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_ModalCloseButton> createState() => _ModalCloseButtonState();
}

class _ModalCloseButtonState extends State<_ModalCloseButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final double size = context.oxDensity.iconButtonSize;

    return Semantics(
      button: true,
      label: 'Close',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onPressed,
            borderRadius: OxwaldRadius.tileBorder,
            child: AnimatedContainer(
              duration: OxwaldMotion.hover,
              curve: OxwaldMotion.curve,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: _hovered ? colors.surface2 : Colors.transparent,
                borderRadius: OxwaldRadius.tileBorder,
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.close_rounded,
                size: 20,
                color: colors.textTertiary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OxwaldConfirmBody extends StatelessWidget {
  const _OxwaldConfirmBody({
    required this.title,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.isDanger,
    required this.isCompact,
    this.message,
    this.icon,
  });

  final String title;
  final String? message;
  final String confirmLabel;
  final String cancelLabel;
  final bool isDanger;
  final IconData? icon;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final bool isDark = context.oxIsDark;

    final Color iconBg = isDanger ? colors.dangerTint : accent.accentTint;
    final Color iconFg = isDanger ? colors.danger : accent.accent;

    final Color confirmBg = isDanger ? colors.danger : accent.accent;
    final Color confirmFg = isDanger
        ? (isDark ? const Color(0xFF24090F) : const Color(0xFFFFFFFF))
        : accent.onAccent;

    final Widget confirmButton = _ModalActionButton(
      label: confirmLabel,
      backgroundColor: confirmBg,
      foregroundColor: confirmFg,
      expand: isCompact,
      onPressed: () => Navigator.of(context).pop(true),
    );

    final Widget cancelButton = _ModalActionButton(
      label: cancelLabel,
      backgroundColor: colors.surface2,
      foregroundColor: colors.textPrimary,
      borderColor: colors.divider,
      expand: isCompact,
      onPressed: () => Navigator.of(context).pop(false),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (icon != null) ...<Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: OxwaldRadius.tileBorder,
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 22, color: iconFg),
            ),
          ),
          const SizedBox(height: OxwaldSpacing.s16),
        ],
        Text(title, style: text.titleLarge),
        if (message != null) ...<Widget>[
          const SizedBox(height: OxwaldSpacing.s8),
          Text(
            message!,
            style: text.body.copyWith(color: colors.textSecondary),
          ),
        ],
        const SizedBox(height: OxwaldSpacing.s24),
        if (isCompact)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              confirmButton,
              const SizedBox(height: OxwaldSpacing.s8),
              cancelButton,
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              cancelButton,
              const SizedBox(width: OxwaldSpacing.s12),
              confirmButton,
            ],
          ),
      ],
    );
  }
}

class _ModalActionButton extends StatefulWidget {
  const _ModalActionButton({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.expand,
    required this.onPressed,
    this.borderColor,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;
  final bool expand;
  final VoidCallback onPressed;

  @override
  State<_ModalActionButton> createState() => _ModalActionButtonState();
}

class _ModalActionButtonState extends State<_ModalActionButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldTypography text = context.oxText;
    final double height = context.oxDensity.buttonHeightMd;

    final Color effectiveBg = _pressed
        ? widget.backgroundColor.withValues(alpha: 0.85)
        : _hovered
            ? widget.backgroundColor.withValues(alpha: 0.92)
            : widget.backgroundColor;

    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onPressed,
              borderRadius: OxwaldRadius.buttonBorder,
              child: AnimatedContainer(
                duration: OxwaldMotion.fast,
                curve: OxwaldMotion.curve,
                height: height,
                width: widget.expand ? double.infinity : null,
                padding: const EdgeInsets.symmetric(
                  horizontal: OxwaldSpacing.s20,
                ),
                decoration: BoxDecoration(
                  color: effectiveBg,
                  borderRadius: OxwaldRadius.buttonBorder,
                  border: widget.borderColor != null
                      ? Border.all(color: widget.borderColor!)
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.label,
                  style: text.label.copyWith(color: widget.foregroundColor),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
