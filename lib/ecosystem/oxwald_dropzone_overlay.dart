import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/layout.dart';
import '../theme/theme.dart';

/// Fullscreen animated drag-and-drop overlay rendered over [child] when
/// [isVisible] is `true`.
class OxwaldDropzoneOverlay extends StatelessWidget {
  const OxwaldDropzoneOverlay({
    super.key,
    required this.isVisible,
    required this.child,
    this.title = 'Drop files here',
    this.subtitle,
    this.acceptedExtensions = const <String>[],
    this.isAllowed = true,
    this.icon,
  });

  /// Controls visibility of the dropzone overlay.
  final bool isVisible;

  /// Underlying page or container widget.
  final Widget child;

  /// Primary heading displayed in the center of the overlay.
  final String title;

  /// Optional secondary guidance displayed below [title].
  final String? subtitle;

  /// Optional list of accepted file extensions rendered as monospace chips.
  final List<String> acceptedExtensions;

  /// Whether the dragged payload is accepted. Switches between `accent` and
  /// `danger` styling.
  final bool isAllowed;

  /// Optional override icon rendered inside the 72 px circular badge.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final bool isDark = context.oxIsDark;

    final Color toneColor = isAllowed ? accent.accent : colors.danger;
    final Color toneTint = isAllowed ? accent.accentTint : colors.dangerTint;
    final Color titleColor = isAllowed ? colors.textPrimary : colors.dangerInk;
    final IconData resolvedIcon = icon ??
        (isAllowed ? Icons.upload_file_rounded : Icons.block_rounded);

    final double inset =
        density.isDesktop ? OxwaldSpacing.s24 : OxwaldSpacing.s16;

    return Stack(
      fit: StackFit.passthrough,
      children: <Widget>[
        child,
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !isVisible,
            child: AnimatedSwitcher(
              duration: OxwaldMotion.normal,
              switchInCurve: OxwaldMotion.curve,
              switchOutCurve: OxwaldMotion.curve,
              child: isVisible
                  ? Semantics(
                      key: const ValueKey<String>('oxwald_dropzone_visible'),
                      container: true,
                      liveRegion: true,
                      label: subtitle != null ? '$title. $subtitle' : title,
                      child: ClipRect(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                          child: Container(
                            color: colors.bg.withValues(
                              alpha: isDark ? 0.78 : 0.84,
                            ),
                            padding: EdgeInsets.all(inset),
                            child: CustomPaint(
                              painter: _DashedRRectPainter(
                                color: toneColor,
                                radius: 20,
                                strokeWidth: 2,
                                dashLength: 8,
                                gapLength: 6,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: toneTint.withValues(
                                    alpha: isDark ? 0.28 : 0.42,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                alignment: Alignment.center,
                                padding: const EdgeInsets.all(OxwaldSpacing.s24),
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 420,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      Container(
                                        width: 72,
                                        height: 72,
                                        decoration: BoxDecoration(
                                          color: toneTint,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: toneColor.withValues(
                                              alpha: 0.48,
                                            ),
                                            width: 1.5,
                                          ),
                                          boxShadow: <BoxShadow>[
                                            BoxShadow(
                                              color: toneColor.withValues(
                                                alpha: 0.24,
                                              ),
                                              blurRadius: 20,
                                              offset: const Offset(0, 6),
                                            ),
                                          ],
                                        ),
                                        alignment: Alignment.center,
                                        child: Icon(
                                          resolvedIcon,
                                          size: 32,
                                          color: toneColor,
                                        ),
                                      ),
                                      const SizedBox(height: OxwaldSpacing.s20),
                                      Text(
                                        title,
                                        style: text.titleLarge.copyWith(
                                          color: titleColor,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      if (subtitle != null &&
                                          subtitle!.trim().isNotEmpty) ...<Widget>[
                                        const SizedBox(height: OxwaldSpacing.s8),
                                        Text(
                                          subtitle!.trim(),
                                          style: text.bodyMedium.copyWith(
                                            color: colors.textSecondary,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                      if (acceptedExtensions.isNotEmpty) ...<Widget>[
                                        const SizedBox(height: OxwaldSpacing.s16),
                                        Wrap(
                                          spacing: OxwaldSpacing.s8,
                                          runSpacing: OxwaldSpacing.s8,
                                          alignment: WrapAlignment.center,
                                          children: acceptedExtensions
                                              .map(
                                                (String ext) => _ExtensionChip(
                                                  label: ext,
                                                  colors: colors,
                                                  text: text,
                                                ),
                                              )
                                              .toList(),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(
                      key: ValueKey<String>('oxwald_dropzone_hidden'),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ExtensionChip extends StatelessWidget {
  const _ExtensionChip({
    required this.label,
    required this.colors,
    required this.text,
  });

  final String label;
  final OxwaldColors colors;
  final OxwaldTypography text;

  @override
  Widget build(BuildContext context) {
    final String normalized = label.trim().toUpperCase();
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: OxwaldSpacing.s8,
        vertical: OxwaldSpacing.s4,
      ),
      decoration: BoxDecoration(
        color: colors.surface1.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(OxwaldRadius.sm),
        border: Border.all(color: colors.divider),
      ),
      child: Text(
        normalized,
        style: text.kbd.copyWith(color: colors.textSecondary),
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  const _DashedRRectPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
  });

  final Color color;
  final double radius;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        strokeWidth / 2,
        strokeWidth / 2,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      Radius.circular(radius),
    );

    final Path sourcePath = Path()..addRRect(rrect);
    final Path dashedPath = Path();

    for (final PathMetric metric in sourcePath.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double nextDistance =
            (distance + dashLength).clamp(0.0, metric.length);
        dashedPath.addPath(
          metric.extractPath(distance, nextDistance),
          Offset.zero,
        );
        distance += dashLength + gapLength;
      }
    }

    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(_DashedRRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.gapLength != gapLength;
  }
}
