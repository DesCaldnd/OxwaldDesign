import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Named color series definition for [OxwaldStackedBarChart].
@immutable
class OxwaldBarSeries {
  const OxwaldBarSeries({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;
}

/// Single stacked bar group containing one value per [OxwaldBarSeries].
@immutable
class OxwaldBarGroup {
  const OxwaldBarGroup({
    required this.label,
    required this.values,
  });

  final String label;
  final List<double> values;
}

/// Zero-dependency stacked vertical bar chart rendered with [CustomPainter].
class OxwaldStackedBarChart extends StatelessWidget {
  const OxwaldStackedBarChart({
    super.key,
    required this.series,
    required this.groups,
    this.height = 180,
    this.showLegend = true,
    this.showGridLines = true,
    this.maxValue,
  });

  final List<OxwaldBarSeries> series;
  final List<OxwaldBarGroup> groups;
  final double height;
  final bool showLegend;
  final bool showGridLines;
  final double? maxValue;

  double _resolveMaxValue() {
    if (maxValue != null && maxValue! > 0) {
      return maxValue!;
    }
    double computed = 0;
    for (final OxwaldBarGroup group in groups) {
      double sum = 0;
      for (final double v in group.values) {
        if (v > 0) {
          sum += v;
        }
      }
      if (sum > computed) {
        computed = sum;
      }
    }
    return computed > 0 ? computed : 1.0;
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final double resolvedMax = _resolveMaxValue();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: height,
          child: CustomPaint(
            painter: _OxwaldStackedBarPainter(
              series: series,
              groups: groups,
              maxValue: resolvedMax,
              showGridLines: showGridLines,
              gridColor: colors.divider,
              labelStyle: text.caption.copyWith(color: colors.textMuted),
              textDirection: Directionality.of(context),
            ),
          ),
        ),
        if (showLegend && series.isNotEmpty) ...<Widget>[
          const SizedBox(height: OxwaldSpacing.s12),
          Wrap(
            spacing: OxwaldSpacing.s16,
            runSpacing: OxwaldSpacing.s8,
            children: <Widget>[
              for (final OxwaldBarSeries item in series)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: item.color,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(2.5),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.label,
                      style: text.caption.copyWith(color: colors.textSecondary),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _OxwaldStackedBarPainter extends CustomPainter {
  const _OxwaldStackedBarPainter({
    required this.series,
    required this.groups,
    required this.maxValue,
    required this.showGridLines,
    required this.gridColor,
    required this.labelStyle,
    required this.textDirection,
  });

  final List<OxwaldBarSeries> series;
  final List<OxwaldBarGroup> groups;
  final double maxValue;
  final bool showGridLines;
  final Color gridColor;
  final TextStyle labelStyle;
  final TextDirection textDirection;

  static const double _labelBandHeight = 24;
  static const double _topPadding = 6;
  static const int _gridDivisions = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final double chartBottom = math.max(0, size.height - _labelBandHeight);
    final double chartHeight = math.max(0, chartBottom - _topPadding);

    if (showGridLines && chartHeight > 0) {
      final Paint gridPaint = Paint()
        ..color = gridColor
        ..strokeWidth = 1.0;

      for (int i = 0; i <= _gridDivisions; i++) {
        final double y =
            _topPadding + (chartHeight * (i / _gridDivisions));
        canvas.drawLine(
          Offset(0, y),
          Offset(size.width, y),
          gridPaint,
        );
      }
    }

    if (groups.isEmpty || size.width <= 0 || chartHeight <= 0) {
      return;
    }

    final double slotWidth = size.width / groups.length;
    final double barWidth = (slotWidth * 0.56).clamp(8.0, 40.0);

    for (int g = 0; g < groups.length; g++) {
      final OxwaldBarGroup group = groups[g];
      final double centerX = (g + 0.5) * slotWidth;
      final double left = centerX - (barWidth / 2);

      int topSeriesIndex = -1;
      final int count = math.min(group.values.length, series.length);
      for (int s = 0; s < count; s++) {
        if (group.values[s] > 0) {
          topSeriesIndex = s;
        }
      }

      double currentBottom = chartBottom;
      for (int s = 0; s < count; s++) {
        final double raw = group.values[s];
        if (raw <= 0) {
          continue;
        }
        final double segHeight =
            ((raw / maxValue) * chartHeight).clamp(0.0, currentBottom - _topPadding);
        if (segHeight <= 0) {
          continue;
        }

        final double segTop = currentBottom - segHeight;
        final Rect rect = Rect.fromLTRB(left, segTop, left + barWidth, currentBottom);
        final Paint barPaint = Paint()..color = series[s].color;

        if (s == topSeriesIndex) {
          const Radius r = Radius.circular(OxwaldRadius.xs);
          canvas.drawRRect(
            RRect.fromRectAndCorners(rect, topLeft: r, topRight: r),
            barPaint,
          );
        } else {
          canvas.drawRect(rect, barPaint);
        }

        currentBottom = segTop;
      }

      final TextPainter tp = TextPainter(
        text: TextSpan(text: group.label, style: labelStyle),
        maxLines: 1,
        ellipsis: '…',
        textDirection: textDirection,
      )..layout(maxWidth: math.max(0, slotWidth - 4));

      final double labelX = centerX - (tp.width / 2);
      final double labelY = chartBottom + 6;
      tp.paint(canvas, Offset(labelX, labelY));
    }
  }

  @override
  bool shouldRepaint(_OxwaldStackedBarPainter oldDelegate) {
    return oldDelegate.series != series ||
        oldDelegate.groups != groups ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.showGridLines != showGridLines ||
        oldDelegate.gridColor != gridColor ||
        oldDelegate.labelStyle != labelStyle ||
        oldDelegate.textDirection != textDirection;
  }
}

/// Compact KPI / metric summary tile with tabular numeric value and optional
/// semantic delta pill.
class OxwaldMetricTile extends StatelessWidget {
  const OxwaldMetricTile({
    super.key,
    required this.label,
    required this.value,
    this.subtitle,
    this.delta,
    this.deltaTone = OxwaldTone.ok,
    this.icon,
    this.onTap,
  });

  final String label;
  final String value;
  final String? subtitle;
  final String? delta;
  final OxwaldTone deltaTone;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final ({Color base, Color tint, Color ink}) deltaPalette =
        colors.toneColors(deltaTone, accent);

    final double padding = density.isTouch ? OxwaldSpacing.s16 : 14;

    final Widget content = Padding(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  label,
                  style: text.caption.copyWith(color: colors.textTertiary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (icon != null) ...<Widget>[
                const SizedBox(width: OxwaldSpacing.s8),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: colors.surface2,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(OxwaldRadius.sm),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    size: 15,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: OxwaldSpacing.s8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Flexible(
                child: Text(
                  value,
                  style: text.monoValue.copyWith(
                    fontSize: 22,
                    color: colors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (delta != null && delta!.isNotEmpty) ...<Widget>[
                const SizedBox(width: OxwaldSpacing.s8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: deltaPalette.tint,
                    borderRadius: OxwaldRadius.pillBorder,
                  ),
                  child: Text(
                    delta!,
                    style: text.caption.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                      color: deltaPalette.ink,
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...<Widget>[
            const SizedBox(height: OxwaldSpacing.s4),
            Text(
              subtitle!,
              style: text.bodySmall.copyWith(color: colors.textMuted),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: OxwaldRadius.cardBorder,
        border: Border.all(color: colors.divider),
        boxShadow: OxwaldElevation.cardShadow(colors.brightness),
      ),
      child: onTap != null
          ? Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                borderRadius: OxwaldRadius.cardBorder,
                child: content,
              ),
            )
          : content,
    );
  }
}
