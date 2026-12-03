import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_breakpoint.dart';
import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Centered placeholder view for empty collections or unpopulated sections.
class OxwaldEmptyState extends StatelessWidget {
  const OxwaldEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.action,
    this.compact = false,
  });

  final IconData icon;
  final String title;
  final String? description;
  final Widget? action;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final double iconBoxSize = compact ? 44 : 56;
    final double iconSize = compact ? 22 : 28;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(
          compact ? OxwaldSpacing.s16 : OxwaldSpacing.s32,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: iconBoxSize,
                height: iconBoxSize,
                decoration: BoxDecoration(
                  color: colors.surface2,
                  borderRadius: OxwaldRadius.cardBorder,
                  border: Border.all(color: colors.divider),
                ),
                alignment: Alignment.center,
                child: Icon(
                  icon,
                  size: iconSize,
                  color: colors.textTertiary,
                ),
              ),
              SizedBox(
                height: compact ? OxwaldSpacing.s12 : OxwaldSpacing.s16,
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: compact ? text.titleSmall : text.titleMedium,
              ),
              if (description != null && description!.isNotEmpty) ...<Widget>[
                const SizedBox(height: OxwaldSpacing.s8),
                Text(
                  description!,
                  textAlign: TextAlign.center,
                  style: text.bodySmall.copyWith(color: colors.textTertiary),
                ),
              ],
              if (action != null) ...<Widget>[
                SizedBox(
                  height: compact ? OxwaldSpacing.s12 : OxwaldSpacing.s20,
                ),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Inline semantic notification banner with optional title, action, and
/// dismiss button.
class OxwaldBanner extends StatelessWidget {
  const OxwaldBanner({
    super.key,
    required this.message,
    this.title,
    this.tone = OxwaldTone.info,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.onDismiss,
  });

  final String message;
  final String? title;
  final OxwaldTone tone;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  static IconData _defaultIconFor(OxwaldTone tone) {
    return switch (tone) {
      OxwaldTone.ok => Icons.check_circle_outline_rounded,
      OxwaldTone.warn => Icons.warning_amber_rounded,
      OxwaldTone.danger => Icons.error_outline_rounded,
      OxwaldTone.info => Icons.info_outline_rounded,
      OxwaldTone.accent => Icons.auto_awesome_outlined,
      OxwaldTone.violet => Icons.bolt_rounded,
      OxwaldTone.neutral => Icons.notifications_none_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final ({Color base, Color tint, Color ink}) tonePalette =
        colors.toneColors(tone, accent);

    final Color borderColor = tone == OxwaldTone.neutral
        ? colors.divider
        : tonePalette.base.withValues(alpha: 0.35);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: OxwaldSpacing.s16,
        vertical: OxwaldSpacing.s12,
      ),
      decoration: BoxDecoration(
        color: tonePalette.tint,
        borderRadius: OxwaldRadius.tileBorder,
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: title != null
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(top: title != null ? 2 : 0),
            child: Icon(
              icon ?? _defaultIconFor(tone),
              size: 18,
              color: tonePalette.base,
            ),
          ),
          const SizedBox(width: OxwaldSpacing.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (title != null && title!.isNotEmpty) ...<Widget>[
                  Text(
                    title!,
                    style: text.titleSmall.copyWith(color: tonePalette.ink),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  message,
                  style: text.bodySmall.copyWith(color: tonePalette.ink),
                ),
              ],
            ),
          ),
          if (actionLabel != null && onAction != null) ...<Widget>[
            const SizedBox(width: OxwaldSpacing.s8),
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onAction,
                borderRadius: OxwaldRadius.pillBorder,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: OxwaldSpacing.s12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: tonePalette.base.withValues(alpha: 0.16),
                    borderRadius: OxwaldRadius.pillBorder,
                  ),
                  child: Text(
                    actionLabel!,
                    style: text.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: tonePalette.ink,
                    ),
                  ),
                ),
              ),
            ),
          ],
          if (onDismiss != null) ...<Widget>[
            const SizedBox(width: OxwaldSpacing.s4),
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onDismiss,
                borderRadius: OxwaldRadius.pillBorder,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: tonePalette.ink,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Convenience danger-toned [OxwaldBanner] with a built-in retry action.
class OxwaldErrorBanner extends StatelessWidget {
  const OxwaldErrorBanner({
    super.key,
    required this.message,
    this.title,
    this.onRetry,
    this.retryLabel = 'Retry',
    this.onDismiss,
    this.icon,
  });

  final String message;
  final String? title;
  final VoidCallback? onRetry;
  final String retryLabel;
  final VoidCallback? onDismiss;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return OxwaldBanner(
      message: message,
      title: title,
      tone: OxwaldTone.danger,
      icon: icon,
      actionLabel: onRetry != null ? retryLabel : null,
      onAction: onRetry,
      onDismiss: onDismiss,
    );
  }
}

/// Animated shimmer placeholder block rendered in `surface2`/`surface1` tones.
///
/// Set [animate] to `false` for deterministic golden tests or reduced-motion
/// snapshots.
class OxwaldSkeleton extends StatefulWidget {
  const OxwaldSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius,
    this.animate = true,
  });

  final double? width;
  final double height;
  final BorderRadius? borderRadius;
  final bool animate;

  @override
  State<OxwaldSkeleton> createState() => _OxwaldSkeletonState();
}

class _OxwaldSkeletonState extends State<OxwaldSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    if (widget.animate) {
      unawaited(_controller.repeat());
    }
  }

  @override
  void didUpdateWidget(OxwaldSkeleton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animate != widget.animate) {
      if (widget.animate) {
        unawaited(_controller.repeat());
      } else {
        _controller.stop();
        _controller.value = 0;
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final BorderRadius resolvedRadius = widget.borderRadius ??
        const BorderRadius.all(Radius.circular(OxwaldRadius.sm));

    if (!widget.animate) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: colors.surface2,
          borderRadius: resolvedRadius,
        ),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final double slide = (_controller.value * 3.0) - 1.5;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: resolvedRadius,
            gradient: LinearGradient(
              begin: Alignment(slide - 1.0, 0),
              end: Alignment(slide + 1.0, 0),
              colors: <Color>[
                colors.surface2,
                colors.surface1,
                colors.surface2,
              ],
              stops: const <double>[0.1, 0.5, 0.9],
            ),
          ),
        );
      },
    );
  }
}

/// Overlay-based floating toast notifications positioned responsively by
/// [OxwaldBreakpoint].
abstract final class OxwaldToast {
  static OverlayEntry? _activeEntry;

  /// Displays a floating toast anchored bottom-center on
  /// [OxwaldBreakpoint.compact] and bottom-right on `medium`/`expanded`.
  static void show(
    BuildContext context, {
    required String message,
    OxwaldTone tone = OxwaldTone.neutral,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = OxwaldMotion.toast,
    double? bottomOffset,
  }) {
    final OverlayState overlay = Overlay.of(context, rootOverlay: true);
    final OxwaldBreakpoint breakpoint = context.oxBreakpoint;
    final double safeBottom = MediaQuery.paddingOf(context).bottom;
    final double resolvedBottom =
        bottomOffset ?? (safeBottom + (breakpoint.isCompact ? 20 : 24));

    _dismissActive();

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (BuildContext overlayContext) {
        return _OxwaldToastOverlay(
          message: message,
          tone: tone,
          actionLabel: actionLabel,
          onAction: onAction,
          duration: duration,
          bottomOffset: resolvedBottom,
          compact: breakpoint.isCompact,
          onDismissed: () {
            if (entry.mounted) {
              entry.remove();
            }
            if (identical(_activeEntry, entry)) {
              _activeEntry = null;
            }
          },
        );
      },
    );

    _activeEntry = entry;
    overlay.insert(entry);
  }

  static void _dismissActive() {
    final OverlayEntry? current = _activeEntry;
    _activeEntry = null;
    if (current != null && current.mounted) {
      current.remove();
    }
  }
}

class _OxwaldToastOverlay extends StatefulWidget {
  const _OxwaldToastOverlay({
    required this.message,
    required this.tone,
    required this.actionLabel,
    required this.onAction,
    required this.duration,
    required this.bottomOffset,
    required this.compact,
    required this.onDismissed,
  });

  final String message;
  final OxwaldTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;
  final double bottomOffset;
  final bool compact;
  final VoidCallback onDismissed;

  @override
  State<_OxwaldToastOverlay> createState() => _OxwaldToastOverlayState();
}

class _OxwaldToastOverlayState extends State<_OxwaldToastOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  Timer? _timer;
  bool _dismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: OxwaldMotion.normal,
      reverseDuration: OxwaldMotion.fast,
    );
    final CurvedAnimation curved = CurvedAnimation(
      parent: _controller,
      curve: OxwaldMotion.curve,
      reverseCurve: Curves.easeInCubic,
    );
    _opacity = curved;
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(curved);

    unawaited(_controller.forward());
    _timer = Timer(widget.duration, _dismiss);
  }

  Future<void> _dismiss() async {
    if (_dismissing || !mounted) {
      return;
    }
    _dismissing = true;
    _timer?.cancel();
    await _controller.reverse();
    if (mounted) {
      widget.onDismissed();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final ({Color base, Color tint, Color ink}) tonePalette =
        colors.toneColors(widget.tone, accent);

    final Widget toastCard = Material(
      type: MaterialType.transparency,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: widget.compact ? 420 : 400,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: OxwaldSpacing.s16,
            vertical: OxwaldSpacing.s12,
          ),
          decoration: BoxDecoration(
            color: colors.toastBg,
            borderRadius: OxwaldRadius.tileBorder,
            border: Border.all(
              color: widget.tone == OxwaldTone.neutral
                  ? colors.divider.withValues(alpha: 0.45)
                  : tonePalette.base.withValues(alpha: 0.45),
            ),
            boxShadow: OxwaldElevation.modalShadow(colors.brightness),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (widget.tone != OxwaldTone.neutral) ...<Widget>[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: tonePalette.base,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: OxwaldSpacing.s12),
              ],
              Flexible(
                child: Text(
                  widget.message,
                  style: text.bodyMedium.copyWith(color: colors.toastFg),
                ),
              ),
              if (widget.actionLabel != null &&
                  widget.onAction != null) ...<Widget>[
                const SizedBox(width: OxwaldSpacing.s12),
                InkWell(
                  onTap: () {
                    widget.onAction?.call();
                    unawaited(_dismiss());
                  },
                  borderRadius: OxwaldRadius.pillBorder,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: OxwaldSpacing.s8,
                      vertical: OxwaldSpacing.s4,
                    ),
                    child: Text(
                      widget.actionLabel!,
                      style: text.label.copyWith(
                        fontSize: 13,
                        color: widget.tone == OxwaldTone.neutral
                            ? accent.accent
                            : tonePalette.base,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );

    final Widget animatedToast = FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: toastCard,
      ),
    );

    if (widget.compact) {
      return Positioned(
        left: OxwaldSpacing.s16,
        right: OxwaldSpacing.s16,
        bottom: widget.bottomOffset,
        child: SafeArea(
          top: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: animatedToast,
          ),
        ),
      );
    }

    return Positioned(
      right: OxwaldSpacing.s24,
      bottom: widget.bottomOffset,
      child: SafeArea(
        top: false,
        child: animatedToast,
      ),
    );
  }
}
