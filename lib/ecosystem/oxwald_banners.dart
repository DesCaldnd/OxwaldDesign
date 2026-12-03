// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/layout.dart';
import '../theme/theme.dart';

/// Accent-tinted notification bar announcing an available application update.
class OxwaldUpdateBanner extends StatelessWidget {
  const OxwaldUpdateBanner({
    super.key,
    required this.version,
    this.onUpdate,
    this.onDismiss,
    this.message,
    this.actionLabel = 'Update',
    this.isUpdating = false,
  });

  /// Target version string (e.g. `'2.4.0'`).
  final String version;

  /// Invoked when the user triggers the update action.
  final VoidCallback? onUpdate;

  /// Optional dismiss callback. When provided, renders a trailing close icon.
  final VoidCallback? onDismiss;

  /// Custom banner message. Defaults to `'Version $version available'`.
  final String? message;

  /// Label for the primary update button.
  final String actionLabel;

  /// Whether an update download/install is currently in progress.
  final bool isUpdating;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final String effectiveMessage = message ?? 'Version $version available';
    final bool canUpdate = onUpdate != null && !isUpdating;

    return Semantics(
      container: true,
      liveRegion: true,
      label: effectiveMessage,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal:
              density.isDesktop ? OxwaldSpacing.s12 : OxwaldSpacing.s16,
          vertical: density.isDesktop ? OxwaldSpacing.s8 : OxwaldSpacing.s12,
        ),
        decoration: BoxDecoration(
          color: accent.accentTint,
          borderRadius: OxwaldRadius.tileBorder,
          border: Border.all(
            color: accent.accent.withValues(
              alpha: colors.brightness == Brightness.dark ? 0.30 : 0.28,
            ),
          ),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: accent.accentTint2,
                borderRadius: BorderRadius.circular(OxwaldRadius.sm),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.system_update_alt_rounded,
                size: 16,
                color: accent.accentLight,
              ),
            ),
            const SizedBox(width: OxwaldSpacing.s12),
            Expanded(
              child: Text(
                effectiveMessage,
                style: text.bodyMedium.copyWith(
                  color: accent.accentLight,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: OxwaldSpacing.s12),
            _BannerActionButton(
              label: actionLabel,
              backgroundColor: accent.accent,
              foregroundColor: accent.onAccent,
              isLoading: isUpdating,
              onPressed: canUpdate ? onUpdate : null,
            ),
            if (onDismiss != null) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s4),
              _BannerIconButton(
                icon: Icons.close_rounded,
                color: accent.accentLight,
                hoverColor: accent.accentTint2,
                semanticLabel: 'Dismiss',
                onPressed: onDismiss!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Unobtrusive warning pill indicating offline / cached-session operation with
/// an optional pending-sync counter and retry action.
class OxwaldOfflineBanner extends StatelessWidget {
  const OxwaldOfflineBanner({
    super.key,
    this.label = 'Offline mode (cached session)',
    this.pendingCount,
    this.onRetry,
    this.compact = false,
  });

  /// Status label displayed in the pill.
  final String label;

  /// Optional count of queued operations waiting to sync.
  final int? pendingCount;

  /// Optional retry callback rendered as a compact button.
  final VoidCallback? onRetry;

  /// Renders a tighter pill layout suitable for headers and status bars.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final bool hasPending = pendingCount != null && pendingCount! > 0;
    final double horizontalPadding = compact
        ? OxwaldSpacing.s12
        : (density.isDesktop ? OxwaldSpacing.s12 : OxwaldSpacing.s16);
    final double verticalPadding = compact
        ? OxwaldSpacing.s4
        : (density.isDesktop ? OxwaldSpacing.s8 : OxwaldSpacing.s8);

    return Semantics(
      container: true,
      liveRegion: true,
      label: hasPending ? '$label, $pendingCount pending' : label,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        decoration: BoxDecoration(
          color: colors.warnTint,
          borderRadius: OxwaldRadius.pillBorder,
          border: Border.all(
            color: colors.warn.withValues(
              alpha: colors.brightness == Brightness.dark ? 0.32 : 0.30,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
          children: <Widget>[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: colors.warn,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: OxwaldSpacing.s8),
            if (compact)
              Flexible(
                child: Text(
                  label,
                  style: text.caption.copyWith(
                    color: colors.warnInk,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            else
              Expanded(
                child: Text(
                  label,
                  style: text.bodySmall.copyWith(
                    color: colors.warnInk,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            if (hasPending) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: OxwaldSpacing.s8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colors.warn.withValues(alpha: 0.20),
                  borderRadius: OxwaldRadius.pillBorder,
                ),
                child: Text(
                  compact ? '$pendingCount' : '$pendingCount pending',
                  style: text.kbd.copyWith(
                    color: colors.warnInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            if (onRetry != null) ...<Widget>[
              const SizedBox(width: OxwaldSpacing.s8),
              _OfflineRetryButton(
                compact: compact,
                colors: colors,
                text: text,
                onPressed: onRetry!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BannerActionButton extends StatefulWidget {
  const _BannerActionButton({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.isLoading,
    this.onPressed,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  State<_BannerActionButton> createState() => _BannerActionButtonState();
}

class _BannerActionButtonState extends State<_BannerActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final bool enabled = widget.onPressed != null && !widget.isLoading;

    final Color bg = !enabled
        ? widget.backgroundColor.withValues(alpha: 0.65)
        : _hovered
            ? widget.backgroundColor.withValues(alpha: 0.90)
            : widget.backgroundColor;

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: MouseRegion(
        cursor:
            enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? widget.onPressed : null,
            borderRadius: OxwaldRadius.pillBorder,
            child: AnimatedContainer(
              duration: OxwaldMotion.fast,
              curve: OxwaldMotion.curve,
              height: density.isDesktop ? 30 : 34,
              padding: const EdgeInsets.symmetric(
                horizontal: OxwaldSpacing.s12,
              ),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: OxwaldRadius.pillBorder,
              ),
              alignment: Alignment.center,
              child: widget.isLoading
                  ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          widget.foregroundColor,
                        ),
                      ),
                    )
                  : Text(
                      widget.label,
                      style: text.caption.copyWith(
                        color: widget.foregroundColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BannerIconButton extends StatefulWidget {
  const _BannerIconButton({
    required this.icon,
    required this.color,
    required this.hoverColor,
    required this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final Color color;
  final Color hoverColor;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  State<_BannerIconButton> createState() => _BannerIconButtonState();
}

class _BannerIconButtonState extends State<_BannerIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final double size = context.oxDensity.isDesktop ? 28 : 34;

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onPressed,
            borderRadius: OxwaldRadius.pillBorder,
            child: AnimatedContainer(
              duration: OxwaldMotion.fast,
              curve: OxwaldMotion.curve,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: _hovered ? widget.hoverColor : Colors.transparent,
                borderRadius: OxwaldRadius.pillBorder,
              ),
              alignment: Alignment.center,
              child: Icon(
                widget.icon,
                size: 16,
                color: widget.color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OfflineRetryButton extends StatefulWidget {
  const _OfflineRetryButton({
    required this.compact,
    required this.colors,
    required this.text,
    required this.onPressed,
  });

  final bool compact;
  final OxwaldColors colors;
  final OxwaldTypography text;
  final VoidCallback onPressed;

  @override
  State<_OfflineRetryButton> createState() => _OfflineRetryButtonState();
}

class _OfflineRetryButtonState extends State<_OfflineRetryButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Retry',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onPressed,
            borderRadius: OxwaldRadius.pillBorder,
            child: AnimatedContainer(
              duration: OxwaldMotion.fast,
              curve: OxwaldMotion.curve,
              padding: EdgeInsets.symmetric(
                horizontal: widget.compact ? OxwaldSpacing.s4 : OxwaldSpacing.s8,
                vertical: OxwaldSpacing.s4,
              ),
              decoration: BoxDecoration(
                color: _hovered
                    ? widget.colors.warn.withValues(alpha: 0.24)
                    : widget.colors.warn.withValues(alpha: 0.14),
                borderRadius: OxwaldRadius.pillBorder,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.refresh_rounded,
                    size: 14,
                    color: widget.colors.warnInk,
                  ),
                  if (!widget.compact) ...<Widget>[
                    const SizedBox(width: OxwaldSpacing.s4),
                    Text(
                      'Retry',
                      style: widget.text.caption.copyWith(
                        color: widget.colors.warnInk,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
