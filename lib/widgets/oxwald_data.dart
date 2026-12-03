import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../layout/oxwald_density.dart';
import '../theme/theme.dart';

/// Column specification for [OxwaldTable].
@immutable
class OxwaldTableColumn {
  const OxwaldTableColumn({
    required this.label,
    this.flex = 1,
    this.width,
    this.alignment = Alignment.centerLeft,
  });

  final String label;
  final int flex;
  final double? width;
  final Alignment alignment;
}

/// Responsive data table with uppercase overline headers, hover/selection
/// highlights, and automatic column compression via [LayoutBuilder].
class OxwaldTable extends StatelessWidget {
  const OxwaldTable({
    super.key,
    required this.columns,
    required this.rows,
    this.selectedIndex,
    this.onRowTap,
    this.emptyWidget,
  });

  final List<OxwaldTableColumn> columns;
  final List<List<Widget>> rows;
  final int? selectedIndex;
  final ValueChanged<int>? onRowTap;
  final Widget? emptyWidget;

  List<double> _computeColumnWidths(double maxWidth) {
    if (columns.isEmpty || maxWidth <= 0) {
      return const <double>[];
    }

    double totalFixed = 0;
    int totalFlex = 0;
    for (final OxwaldTableColumn col in columns) {
      if (col.width != null) {
        totalFixed += col.width!;
      } else {
        totalFlex += col.flex > 0 ? col.flex : 1;
      }
    }

    if (totalFlex == 0) {
      final double scale = totalFixed > 0 ? maxWidth / totalFixed : 1.0;
      return <double>[
        for (final OxwaldTableColumn col in columns) (col.width ?? 0) * scale,
      ];
    }

    // Reserve at least 35% of available width for flex columns when fixed
    // columns would otherwise starve them.
    final double maxFixedBudget = maxWidth * 0.65;
    final double fixedScale = totalFixed > maxFixedBudget && totalFixed > 0
        ? maxFixedBudget / totalFixed
        : 1.0;
    final double usedFixed = totalFixed * fixedScale;
    final double remaining = (maxWidth - usedFixed).clamp(0.0, maxWidth);

    return <double>[
      for (final OxwaldTableColumn col in columns)
        if (col.width != null)
          col.width! * fixedScale
        else
          remaining * ((col.flex > 0 ? col.flex : 1) / totalFlex),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final double rowMinHeight = density.isTouch ? 52 : 44;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: OxwaldRadius.cardBorder,
        border: Border.all(color: colors.divider),
        boxShadow: OxwaldElevation.cardShadow(colors.brightness),
      ),
      child: ClipRRect(
        borderRadius: OxwaldRadius.cardBorder,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double maxWidth = constraints.maxWidth.isFinite
                ? constraints.maxWidth
                : 600.0;
            final List<double> widths = _computeColumnWidths(maxWidth);

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Container(
                  color: colors.surfaceInset,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: <Widget>[
                      for (int i = 0; i < columns.length; i++)
                        SizedBox(
                          width: i < widths.length ? widths[i] : 0,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: OxwaldSpacing.s12,
                            ),
                            child: Align(
                              alignment: columns[i].alignment,
                              child: Text(
                                columns[i].label.toUpperCase(),
                                style: text.overline.copyWith(
                                  color: colors.textMuted,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Divider(height: 1, thickness: 1, color: colors.divider),
                if (rows.isEmpty)
                  emptyWidget ??
                      Padding(
                        padding: const EdgeInsets.all(OxwaldSpacing.s24),
                        child: Center(
                          child: Text(
                            'No rows',
                            style: text.bodySmall.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        ),
                      )
                else
                  for (int r = 0; r < rows.length; r++) ...<Widget>[
                    _OxwaldTableRow(
                      columns: columns,
                      cells: rows[r],
                      widths: widths,
                      minHeight: rowMinHeight,
                      selected: selectedIndex == r,
                      selectedColor: accent.accentTint,
                      selectedHoverColor: accent.accentTint2,
                      hoverColor: colors.surface2.withValues(alpha: 0.7),
                      onTap: onRowTap != null ? () => onRowTap!(r) : null,
                    ),
                    if (r < rows.length - 1)
                      Divider(height: 1, thickness: 1, color: colors.divider),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _OxwaldTableRow extends StatefulWidget {
  const _OxwaldTableRow({
    required this.columns,
    required this.cells,
    required this.widths,
    required this.minHeight,
    required this.selected,
    required this.selectedColor,
    required this.selectedHoverColor,
    required this.hoverColor,
    required this.onTap,
  });

  final List<OxwaldTableColumn> columns;
  final List<Widget> cells;
  final List<double> widths;
  final double minHeight;
  final bool selected;
  final Color selectedColor;
  final Color selectedHoverColor;
  final Color hoverColor;
  final VoidCallback? onTap;

  @override
  State<_OxwaldTableRow> createState() => _OxwaldTableRowState();
}

class _OxwaldTableRowState extends State<_OxwaldTableRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    if (widget.selected) {
      bg = _hovered ? widget.selectedHoverColor : widget.selectedColor;
    } else if (_hovered && widget.onTap != null) {
      bg = widget.hoverColor;
    } else {
      bg = Colors.transparent;
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: OxwaldMotion.fast,
          curve: OxwaldMotion.curve,
          constraints: BoxConstraints(minHeight: widget.minHeight),
          color: bg,
          padding: const EdgeInsets.symmetric(vertical: OxwaldSpacing.s8),
          child: Row(
            children: <Widget>[
              for (int i = 0; i < widget.columns.length; i++)
                SizedBox(
                  width: i < widget.widths.length ? widget.widths[i] : 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: OxwaldSpacing.s12,
                    ),
                    child: Align(
                      alignment: widget.columns[i].alignment,
                      child: i < widget.cells.length
                          ? widget.cells[i]
                          : const SizedBox.shrink(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// High-contrast QR presentation card with an optional monospace copyable code.
class OxwaldQrCard extends StatelessWidget {
  const OxwaldQrCard({
    super.key,
    required this.qrWidget,
    this.title,
    this.caption,
    this.code,
  });

  final Widget qrWidget;
  final String? title;
  final String? caption;
  final String? code;

  static const Color _qrPlateColor = Color(0xFFF2F1F5);

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return Container(
      padding: const EdgeInsets.all(OxwaldSpacing.s20),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: OxwaldRadius.cardBorder,
        border: Border.all(color: colors.divider),
        boxShadow: OxwaldElevation.cardShadow(colors.brightness),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (title != null && title!.isNotEmpty) ...<Widget>[
            Text(
              title!,
              textAlign: TextAlign.center,
              style: text.titleMedium,
            ),
            const SizedBox(height: OxwaldSpacing.s16),
          ],
          Container(
            padding: const EdgeInsets.all(OxwaldSpacing.s16),
            decoration: const BoxDecoration(
              color: _qrPlateColor,
              borderRadius: BorderRadius.all(Radius.circular(22)),
            ),
            child: qrWidget,
          ),
          if (caption != null && caption!.isNotEmpty) ...<Widget>[
            const SizedBox(height: OxwaldSpacing.s12),
            Text(
              caption!,
              textAlign: TextAlign.center,
              style: text.bodySmall.copyWith(color: colors.textTertiary),
            ),
          ],
          if (code != null && code!.isNotEmpty) ...<Widget>[
            const SizedBox(height: OxwaldSpacing.s16),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: OxwaldSpacing.s12,
                vertical: OxwaldSpacing.s8,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceInset,
                borderRadius: OxwaldRadius.tileBorder,
                border: Border.all(color: colors.divider),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: SelectableText(
                      code!,
                      style: text.monoStrong.copyWith(
                        letterSpacing: 0.5,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: OxwaldSpacing.s8),
                  _CopyIconButton(
                    textToCopy: code!,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Monospace verification box for cryptographic fingerprints or pairing codes.
///
/// Copies [fingerprint] directly to the system [Clipboard] when [onCopy] is
/// omitted.
class OxwaldFingerprintBox extends StatelessWidget {
  const OxwaldFingerprintBox({
    super.key,
    required this.fingerprint,
    this.label,
    this.onCopy,
  });

  final String fingerprint;
  final String? label;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (label != null && label!.isNotEmpty) ...<Widget>[
          Text(
            label!.toUpperCase(),
            style: text.overline.copyWith(color: colors.textMuted),
          ),
          const SizedBox(height: OxwaldSpacing.s8),
        ],
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: OxwaldSpacing.s16,
            vertical: OxwaldSpacing.s12,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceInset,
            borderRadius: OxwaldRadius.tileBorder,
            border: Border.all(color: colors.divider),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: SelectableText(
                  fingerprint,
                  style: text.monoStrong.copyWith(
                    letterSpacing: 0.6,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: OxwaldSpacing.s8),
              _CopyIconButton(
                textToCopy: fingerprint,
                onCopy: onCopy,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CopyIconButton extends StatefulWidget {
  const _CopyIconButton({
    required this.textToCopy,
    this.onCopy,
  });

  final String textToCopy;
  final VoidCallback? onCopy;

  @override
  State<_CopyIconButton> createState() => _CopyIconButtonState();
}

class _CopyIconButtonState extends State<_CopyIconButton> {
  bool _copied = false;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  Future<void> _handleCopy() async {
    if (widget.onCopy != null) {
      widget.onCopy!();
    } else {
      await Clipboard.setData(ClipboardData(text: widget.textToCopy));
    }
    if (!mounted) {
      return;
    }
    setState(() => _copied = true);
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _copied = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;

    return Tooltip(
      message: _copied ? 'Copied' : 'Copy',
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: () => unawaited(_handleCopy()),
          borderRadius: const BorderRadius.all(Radius.circular(OxwaldRadius.sm)),
          child: SizedBox(
            width: 32,
            height: 32,
            child: Center(
              child: Icon(
                _copied ? Icons.check_rounded : Icons.copy_rounded,
                size: 16,
                color: _copied ? colors.ok : colors.textTertiary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
