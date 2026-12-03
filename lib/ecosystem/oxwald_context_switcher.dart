// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../layout/layout.dart';
import '../theme/theme.dart';

/// Workspace / account context category in the Oxwald ecosystem.
enum OxwaldContextKind {
  personal,
  family,
  team,
}

/// Immutable descriptor for a selectable workspace or group context.
@immutable
class OxwaldContextItem {
  const OxwaldContextItem({
    required this.id,
    required this.name,
    required this.kind,
    this.subtitle,
    this.memberCount,
    this.accentColor,
  });

  /// Stable identifier for this context.
  final String id;

  /// Human-readable workspace name.
  final String name;

  /// Kind of workspace ([OxwaldContextKind.personal], `family`, or `team`).
  final OxwaldContextKind kind;

  /// Optional descriptive subtitle (e.g. role, plan, or handle).
  final String? subtitle;

  /// Optional member count displayed alongside [kind] when provided.
  final int? memberCount;

  /// Optional override color for this context's avatar tile.
  final Color? accentColor;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is OxwaldContextItem &&
        other.id == id &&
        other.name == name &&
        other.kind == kind &&
        other.subtitle == subtitle &&
        other.memberCount == memberCount &&
        other.accentColor == accentColor;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        kind,
        subtitle,
        memberCount,
        accentColor,
      );
}

/// Workspace switcher trigger that opens an [OxwaldAdaptiveModal] listing
/// personal, family, and team contexts.
class OxwaldContextSwitcher extends StatefulWidget {
  const OxwaldContextSwitcher({
    super.key,
    required this.items,
    required this.selectedId,
    required this.onSelected,
    this.compact = false,
    this.modalTitle = 'Switch workspace',
    this.onManageContexts,
    this.manageLabel = 'Manage groups',
  });

  /// Available contexts displayed inside the switcher modal.
  final List<OxwaldContextItem> items;

  /// Identifier of the currently active [OxwaldContextItem].
  final String selectedId;

  /// Invoked when the user selects a context from the modal.
  final ValueChanged<OxwaldContextItem> onSelected;

  /// Renders a compact single-line trigger suitable for app bars and rail
  /// headers.
  final bool compact;

  /// Title rendered in the [OxwaldAdaptiveModal] header.
  final String modalTitle;

  /// Optional callback for the "Manage groups" footer action in the modal.
  final VoidCallback? onManageContexts;

  /// Label for the optional [onManageContexts] action.
  final String manageLabel;

  @override
  State<OxwaldContextSwitcher> createState() => _OxwaldContextSwitcherState();
}

class _OxwaldContextSwitcherState extends State<OxwaldContextSwitcher> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  OxwaldContextItem? get _selectedItem {
    if (widget.items.isEmpty) {
      return null;
    }
    for (final OxwaldContextItem item in widget.items) {
      if (item.id == widget.selectedId) {
        return item;
      }
    }
    return widget.items.first;
  }

  Future<void> _openPicker() async {
    if (widget.items.isEmpty) {
      return;
    }
    await OxwaldAdaptiveModal.show<void>(
      context: context,
      title: widget.modalTitle,
      maxWidth: 440,
      builder: (BuildContext modalContext) {
        return _ContextPickerSheet(
          items: widget.items,
          selectedId: widget.selectedId,
          manageLabel: widget.manageLabel,
          onSelect: (OxwaldContextItem item) {
            Navigator.of(modalContext).pop();
            widget.onSelected(item);
          },
          onManage: widget.onManageContexts == null
              ? null
              : () {
                  Navigator.of(modalContext).pop();
                  widget.onManageContexts!();
                },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;
    final OxwaldContextItem? selected = _selectedItem;

    final bool enabled = selected != null;
    final Color bg = !enabled
        ? colors.surface1
        : _pressed
            ? colors.sheetTile
            : _hovered
                ? colors.surface2
                : colors.surface1;

    final Color borderColor = _focused
        ? accent.accent
        : (_hovered && enabled ? colors.borderStrong : colors.divider);

    final BorderRadius borderRadius =
        widget.compact ? OxwaldRadius.tileBorder : OxwaldRadius.buttonBorder;

    final double minHeight =
        widget.compact ? density.buttonHeightSm : density.listTileMinHeight;

    final Widget content;
    if (selected == null) {
      content = Text(
        widget.modalTitle,
        style: text.bodyMedium.copyWith(color: colors.textMuted),
      );
    } else if (widget.compact) {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _ContextAvatarTile(
            item: selected,
            size: 24,
            colors: colors,
            accent: accent,
          ),
          const SizedBox(width: OxwaldSpacing.s8),
          Flexible(
            child: Text(
              selected.name,
              style: text.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: OxwaldSpacing.s4),
          Icon(
            Icons.unfold_more_rounded,
            size: 16,
            color: colors.textTertiary,
          ),
        ],
      );
    } else {
      final String meta = _contextMeta(selected);
      content = Row(
        children: <Widget>[
          _ContextAvatarTile(
            item: selected,
            size: density.isDesktop ? 34 : 38,
            colors: colors,
            accent: accent,
          ),
          const SizedBox(width: OxwaldSpacing.s12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  selected.name,
                  style: text.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  meta,
                  style: text.caption.copyWith(color: colors.textTertiary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: OxwaldSpacing.s8),
          Icon(
            Icons.unfold_more_rounded,
            size: 18,
            color: colors.textTertiary,
          ),
        ],
      );
    }

    return Semantics(
      button: true,
      enabled: enabled,
      label: selected != null
          ? '${widget.modalTitle}: ${selected.name}'
          : widget.modalTitle,
      child: MouseRegion(
        cursor:
            enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? _openPicker : null,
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
            borderRadius: borderRadius,
            child: AnimatedContainer(
              duration: OxwaldMotion.fast,
              curve: OxwaldMotion.curve,
              constraints: BoxConstraints(minHeight: minHeight),
              padding: widget.compact
                  ? const EdgeInsets.symmetric(
                      horizontal: OxwaldSpacing.s8,
                      vertical: OxwaldSpacing.s4,
                    )
                  : const EdgeInsets.symmetric(
                      horizontal: OxwaldSpacing.s12,
                      vertical: OxwaldSpacing.s8,
                    ),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: borderRadius,
                border: Border.all(
                  color: borderColor,
                  width: _focused ? 1.5 : 1.0,
                ),
                boxShadow: _focused
                    ? <BoxShadow>[
                        BoxShadow(
                          color: accent.accent.withValues(alpha: 0.28),
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

class _ContextPickerSheet extends StatelessWidget {
  const _ContextPickerSheet({
    required this.items,
    required this.selectedId,
    required this.manageLabel,
    required this.onSelect,
    this.onManage,
  });

  final List<OxwaldContextItem> items;
  final String selectedId;
  final String manageLabel;
  final ValueChanged<OxwaldContextItem> onSelect;
  final VoidCallback? onManage;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final Map<OxwaldContextKind, List<OxwaldContextItem>> grouped =
        <OxwaldContextKind, List<OxwaldContextItem>>{};
    for (final OxwaldContextItem item in items) {
      grouped.putIfAbsent(item.kind, () => <OxwaldContextItem>[]).add(item);
    }

    final bool showGroupHeaders = grouped.length > 1;
    final List<Widget> children = <Widget>[];

    const List<OxwaldContextKind> orderedKinds = <OxwaldContextKind>[
      OxwaldContextKind.personal,
      OxwaldContextKind.family,
      OxwaldContextKind.team,
    ];

    for (final OxwaldContextKind kind in orderedKinds) {
      final List<OxwaldContextItem>? groupItems = grouped[kind];
      if (groupItems == null || groupItems.isEmpty) {
        continue;
      }
      if (showGroupHeaders) {
        if (children.isNotEmpty) {
          children.add(const SizedBox(height: OxwaldSpacing.s12));
        }
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(
              OxwaldSpacing.s4,
              OxwaldSpacing.s4,
              OxwaldSpacing.s4,
              OxwaldSpacing.s8,
            ),
            child: Text(
              _kindSectionLabel(kind).toUpperCase(),
              style: text.overline,
            ),
          ),
        );
      }

      for (int i = 0; i < groupItems.length; i++) {
        final OxwaldContextItem item = groupItems[i];
        children.add(
          _ContextPickerRow(
            item: item,
            isSelected: item.id == selectedId,
            onTap: () => onSelect(item),
          ),
        );
        if (i < groupItems.length - 1) {
          children.add(const SizedBox(height: OxwaldSpacing.s4));
        }
      }
    }

    if (onManage != null) {
      children.addAll(<Widget>[
        const SizedBox(height: OxwaldSpacing.s12),
        Divider(color: colors.divider, height: 1),
        const SizedBox(height: OxwaldSpacing.s12),
        _ManageContextsRow(
          label: manageLabel,
          onTap: onManage!,
        ),
      ]);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}

class _ContextPickerRow extends StatefulWidget {
  const _ContextPickerRow({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final OxwaldContextItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ContextPickerRow> createState() => _ContextPickerRowState();
}

class _ContextPickerRowState extends State<_ContextPickerRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    final Color bg = widget.isSelected
        ? accent.accentTint
        : _hovered
            ? colors.sheetTile
            : Colors.transparent;

    final Color borderColor = widget.isSelected
        ? accent.accent.withValues(alpha: 0.35)
        : Colors.transparent;

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: widget.item.name,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: OxwaldRadius.tileBorder,
            child: AnimatedContainer(
              duration: OxwaldMotion.fast,
              curve: OxwaldMotion.curve,
              constraints: BoxConstraints(minHeight: density.listTileMinHeight),
              padding: const EdgeInsets.symmetric(
                horizontal: OxwaldSpacing.s12,
                vertical: OxwaldSpacing.s8,
              ),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: OxwaldRadius.tileBorder,
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: <Widget>[
                  _ContextAvatarTile(
                    item: widget.item,
                    size: 36,
                    colors: colors,
                    accent: accent,
                  ),
                  const SizedBox(width: OxwaldSpacing.s12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          widget.item.name,
                          style: text.titleSmall.copyWith(
                            color: widget.isSelected
                                ? accent.accentLight
                                : colors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1),
                        Text(
                          _contextMeta(widget.item),
                          style: text.caption.copyWith(
                            color: widget.isSelected
                                ? accent.accentLight.withValues(alpha: 0.8)
                                : colors.textTertiary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (widget.isSelected) ...<Widget>[
                    const SizedBox(width: OxwaldSpacing.s8),
                    Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: accent.accent,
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

class _ManageContextsRow extends StatefulWidget {
  const _ManageContextsRow({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  State<_ManageContextsRow> createState() => _ManageContextsRowState();
}

class _ManageContextsRowState extends State<_ManageContextsRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;
    final OxwaldDensityData density = context.oxDensity;

    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: OxwaldRadius.tileBorder,
            child: AnimatedContainer(
              duration: OxwaldMotion.fast,
              curve: OxwaldMotion.curve,
              constraints: BoxConstraints(minHeight: density.buttonHeightMd),
              padding: const EdgeInsets.symmetric(
                horizontal: OxwaldSpacing.s12,
                vertical: OxwaldSpacing.s8,
              ),
              decoration: BoxDecoration(
                color: _hovered ? colors.sheetTile : Colors.transparent,
                borderRadius: OxwaldRadius.tileBorder,
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: colors.textSecondary,
                  ),
                  const SizedBox(width: OxwaldSpacing.s12),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: text.label.copyWith(color: colors.textSecondary),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: colors.textMuted,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContextAvatarTile extends StatelessWidget {
  const _ContextAvatarTile({
    required this.item,
    required this.size,
    required this.colors,
    required this.accent,
  });

  final OxwaldContextItem item;
  final double size;
  final OxwaldColors colors;
  final OxwaldAccentTheme accent;

  @override
  Widget build(BuildContext context) {
    final Color baseColor = item.accentColor ??
        switch (item.kind) {
          OxwaldContextKind.personal => accent.accent,
          OxwaldContextKind.family => colors.ok,
          OxwaldContextKind.team => colors.violet,
        };

    final Color bg = baseColor.withValues(
      alpha: colors.brightness == Brightness.dark ? 0.18 : 0.14,
    );
    final Color border = baseColor.withValues(
      alpha: colors.brightness == Brightness.dark ? 0.34 : 0.28,
    );
    final IconData iconData = switch (item.kind) {
      OxwaldContextKind.personal => Icons.person_rounded,
      OxwaldContextKind.family => Icons.home_rounded,
      OxwaldContextKind.team => Icons.groups_rounded,
    };

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(color: border),
      ),
      alignment: Alignment.center,
      child: Icon(
        iconData,
        size: size * 0.56,
        color: baseColor,
      ),
    );
  }
}

String _kindLabel(OxwaldContextKind kind) {
  return switch (kind) {
    OxwaldContextKind.personal => 'Personal',
    OxwaldContextKind.family => 'Family',
    OxwaldContextKind.team => 'Team',
  };
}

String _kindSectionLabel(OxwaldContextKind kind) {
  return switch (kind) {
    OxwaldContextKind.personal => 'Personal',
    OxwaldContextKind.family => 'Family',
    OxwaldContextKind.team => 'Teams',
  };
}

String _contextMeta(OxwaldContextItem item) {
  final String? sub = item.subtitle?.trim();
  if (sub != null && sub.isNotEmpty) {
    if (item.memberCount != null) {
      final int count = item.memberCount!;
      return '$sub · $count ${count == 1 ? 'member' : 'members'}';
    }
    return sub;
  }
  final String kindText = _kindLabel(item.kind);
  if (item.memberCount != null) {
    final int count = item.memberCount!;
    return '$kindText · $count ${count == 1 ? 'member' : 'members'}';
  }
  return kindText;
}
