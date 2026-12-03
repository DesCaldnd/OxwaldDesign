// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/theme.dart';
import 'oxwald_breakpoint.dart';
import 'oxwald_density.dart';

/// A navigation destination rendered by [OxwaldScaffold].
@immutable
class OxwaldNavDestination {
  const OxwaldNavDestination({
    required this.label,
    required this.icon,
    this.selectedIcon,
    this.badgeCount,
    this.showDot = false,
    this.semanticLabel,
  });

  /// Visible label shown in the bottom bar, sidebar, and rail tooltip.
  final String label;

  /// Default icon displayed when this destination is not selected.
  final IconData icon;

  /// Optional icon displayed when this destination is active.
  final IconData? selectedIcon;

  /// Optional numeric badge count (values `<= 0` are hidden).
  final int? badgeCount;

  /// Displays a compact indicator dot when `true` and [badgeCount] is absent.
  final bool showDot;

  /// Optional accessibility label overriding [label].
  final String? semanticLabel;
}

/// Adaptive application shell that switches between bottom navigation
/// ([OxwaldBreakpoint.compact]), a 72px navigation rail
/// ([OxwaldBreakpoint.medium]), and a 240px sidebar with an optional detail
/// pane ([OxwaldBreakpoint.expanded]).
class OxwaldScaffold extends StatelessWidget {
  const OxwaldScaffold({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
    this.title,
    this.titleWidget,
    this.contextSwitcher,
    this.headerActions,
    this.sidebarHeader,
    this.sidebarFooter,
    this.detailPane,
    this.detailPaneWidth = OxwaldBreakpoints.detailPaneWidth,
    this.floatingActionButton,
    this.bottomOverlay,
    this.showBgGlow = true,
    this.breakpointOverride,
  });

  /// Navigation destinations. When empty, no navigation chrome is rendered.
  final List<OxwaldNavDestination> destinations;

  /// Index of the currently active destination in [destinations].
  final int selectedIndex;

  /// Callback invoked when the user selects a destination.
  final ValueChanged<int> onDestinationSelected;

  /// Primary content area of the active screen.
  final Widget body;

  /// Optional plain-text header title.
  final String? title;

  /// Optional custom header title widget (takes precedence over [title]).
  final Widget? titleWidget;

  /// Optional workspace/account/context switcher placed in the header on
  /// compact/medium breakpoints and in the sidebar on expanded breakpoints.
  final Widget? contextSwitcher;

  /// Optional trailing action widgets displayed in the top header bar.
  final List<Widget>? headerActions;

  /// Optional brand/header widget placed at the top of the rail or sidebar.
  final Widget? sidebarHeader;

  /// Optional footer widget pinned to the bottom of the rail or sidebar.
  final Widget? sidebarFooter;

  /// Optional right-hand inspector/detail column shown on
  /// [OxwaldBreakpoint.expanded].
  final Widget? detailPane;

  /// Width of [detailPane] when visible.
  final double detailPaneWidth;

  /// Optional floating action button.
  final Widget? floatingActionButton;

  /// Optional overlay widget docked above the bottom navigation bar (e.g. a
  /// mini-player) on compact screens or at the bottom of the content pane on
  /// medium/expanded screens.
  final Widget? bottomOverlay;

  /// Whether to paint the subtle top radial glow in dark mode.
  final bool showBgGlow;

  /// Optional breakpoint override for tests and Storybook previews.
  final OxwaldBreakpoint? breakpointOverride;

  bool _hasHeader({required bool includeContextSwitcher}) {
    final bool hasActions = headerActions != null && headerActions!.isNotEmpty;
    return titleWidget != null ||
        title != null ||
        (includeContextSwitcher && contextSwitcher != null) ||
        hasActions;
  }

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldBreakpoint breakpoint =
        breakpointOverride ?? context.oxBreakpoint;
    final bool isDark = context.oxIsDark;

    Widget content;
    if (destinations.isEmpty) {
      content = _buildBareLayout(context);
    } else {
      content = switch (breakpoint) {
        OxwaldBreakpoint.compact => _buildCompactLayout(context),
        OxwaldBreakpoint.medium => _buildMediumLayout(context),
        OxwaldBreakpoint.expanded => _buildExpandedLayout(context),
      };
    }

    return ColoredBox(
      color: colors.bg,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          if (showBgGlow && isDark)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0.0, -1.1),
                      radius: 1.15,
                      colors: <Color>[
                        colors.bgGlow,
                        colors.bgGlow.withValues(alpha: 0.0),
                      ],
                      stops: const <double>[0.0, 0.85],
                    ),
                  ),
                ),
              ),
            ),
          content,
        ],
      ),
    );
  }

  Widget _buildBareLayout(BuildContext context) {
    final bool showHeader = _hasHeader(includeContextSwitcher: true);
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: floatingActionButton,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (showHeader)
            _OxwaldTopHeader(
              title: title,
              titleWidget: titleWidget,
              contextSwitcher: contextSwitcher,
              headerActions: headerActions,
              safeTop: true,
              horizontalPadding: context.oxDensity.pagePadding.left,
            ),
          Expanded(child: body),
          ?bottomOverlay,
        ],
      ),
    );
  }

  Widget _buildCompactLayout(BuildContext context) {
    final bool showHeader = _hasHeader(includeContextSwitcher: true);
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: floatingActionButton,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (showHeader)
            _OxwaldTopHeader(
              title: title,
              titleWidget: titleWidget,
              contextSwitcher: contextSwitcher,
              headerActions: headerActions,
              safeTop: true,
              horizontalPadding: OxwaldSpacing.s16,
            ),
          Expanded(child: body),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ?bottomOverlay,
          _OxwaldBottomNav(
            destinations: destinations,
            selectedIndex: selectedIndex,
            onSelected: onDestinationSelected,
          ),
        ],
      ),
    );
  }

  Widget _buildMediumLayout(BuildContext context) {
    final bool showHeader = _hasHeader(includeContextSwitcher: true);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _OxwaldNavRail(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onSelected: onDestinationSelected,
          header: sidebarHeader,
          footer: sidebarFooter,
        ),
        Expanded(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            floatingActionButton: floatingActionButton,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (showHeader)
                  _OxwaldTopHeader(
                    title: title,
                    titleWidget: titleWidget,
                    contextSwitcher: contextSwitcher,
                    headerActions: headerActions,
                    safeTop: true,
                    horizontalPadding: OxwaldSpacing.s24,
                  ),
                Expanded(child: body),
                ?bottomOverlay,
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExpandedLayout(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final bool showHeader = _hasHeader(includeContextSwitcher: false);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _OxwaldSidebar(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onSelected: onDestinationSelected,
          header: sidebarHeader,
          contextSwitcher: contextSwitcher,
          footer: sidebarFooter,
        ),
        Expanded(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            floatingActionButton: floatingActionButton,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (showHeader)
                  _OxwaldTopHeader(
                    title: title,
                    titleWidget: titleWidget,
                    contextSwitcher: null,
                    headerActions: headerActions,
                    safeTop: true,
                    horizontalPadding: OxwaldSpacing.s24,
                  ),
                Expanded(child: body),
                ?bottomOverlay,
              ],
            ),
          ),
        ),
        if (detailPane != null)
          SizedBox(
            width: detailPaneWidth,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface1,
                border: Border(
                  left: BorderSide(color: colors.divider),
                ),
              ),
              child: detailPane,
            ),
          ),
      ],
    );
  }
}

class _OxwaldTopHeader extends StatelessWidget {
  const _OxwaldTopHeader({
    required this.title,
    required this.titleWidget,
    required this.contextSwitcher,
    required this.headerActions,
    required this.safeTop,
    required this.horizontalPadding,
  });

  final String? title;
  final Widget? titleWidget;
  final Widget? contextSwitcher;
  final List<Widget>? headerActions;
  final bool safeTop;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldTypography text = context.oxText;

    final Widget? resolvedTitle = titleWidget ??
        (title != null
            ? Text(
                title!,
                style: text.titleLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colors.divider),
        ),
      ),
      child: SafeArea(
        top: safeTop,
        bottom: false,
        left: false,
        right: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: OxwaldSpacing.s12,
          ),
          child: Row(
            children: <Widget>[
              if (resolvedTitle != null)
                Expanded(child: resolvedTitle)
              else if (contextSwitcher == null)
                const Spacer(),
              if (contextSwitcher != null) ...<Widget>[
                if (resolvedTitle != null)
                  const SizedBox(width: OxwaldSpacing.s12),
                Flexible(
                  flex: resolvedTitle == null ? 1 : 0,
                  child: contextSwitcher!,
                ),
                if (resolvedTitle == null) const Spacer(),
              ],
              if (headerActions != null &&
                  headerActions!.isNotEmpty) ...<Widget>[
                const SizedBox(width: OxwaldSpacing.s12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    for (int i = 0; i < headerActions!.length; i++) ...<Widget>[
                      if (i > 0) const SizedBox(width: OxwaldSpacing.s8),
                      headerActions![i],
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OxwaldBottomNav extends StatelessWidget {
  const _OxwaldBottomNav({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<OxwaldNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface1,
          border: Border(
            top: BorderSide(color: colors.divider),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: <Widget>[
                for (int i = 0; i < destinations.length; i++)
                  Expanded(
                    child: _BottomNavItem(
                      destination: destinations[i],
                      isSelected: i == selectedIndex,
                      colors: colors,
                      accent: accent,
                      text: text,
                      onTap: () => onSelected(i),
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

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.destination,
    required this.isSelected,
    required this.colors,
    required this.accent,
    required this.text,
    required this.onTap,
  });

  final OxwaldNavDestination destination;
  final bool isSelected;
  final OxwaldColors colors;
  final OxwaldAccentTheme accent;
  final OxwaldTypography text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color fgColor = isSelected ? accent.accent : colors.textMuted;
    final IconData iconData =
        isSelected ? (destination.selectedIcon ?? destination.icon) : destination.icon;

    return Semantics(
      button: true,
      selected: isSelected,
      label: destination.semanticLabel ?? destination.label,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: OxwaldSpacing.s4,
            vertical: OxwaldSpacing.s8,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  AnimatedContainer(
                    duration: OxwaldMotion.hover,
                    curve: OxwaldMotion.curve,
                    padding: const EdgeInsets.symmetric(
                      horizontal: OxwaldSpacing.s12,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? accent.accentTint : Colors.transparent,
                      borderRadius: OxwaldRadius.pillBorder,
                    ),
                    child: Icon(iconData, size: 22, color: fgColor),
                  ),
                  if (_hasBadge(destination))
                    Positioned(
                      right: 2,
                      top: -3,
                      child: _NavBadge(
                        count: destination.badgeCount,
                        showDot: destination.showDot,
                        accent: accent,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                destination.label,
                style: text.overline.copyWith(
                  color: fgColor,
                  letterSpacing: 0.1,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OxwaldNavRail extends StatelessWidget {
  const _OxwaldNavRail({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    this.header,
    this.footer,
  });

  final List<OxwaldNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget? header;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    return SizedBox(
      width: OxwaldBreakpoints.railWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface1,
          border: Border(
            right: BorderSide(color: colors.divider),
          ),
        ),
        child: SafeArea(
          right: false,
          child: Column(
            children: <Widget>[
              if (header != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s16,
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s12,
                  ),
                  child: Center(child: header),
                )
              else
                const SizedBox(height: OxwaldSpacing.s12),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: OxwaldSpacing.s12,
                    vertical: OxwaldSpacing.s4,
                  ),
                  itemCount: destinations.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: OxwaldSpacing.s8),
                  itemBuilder: (BuildContext context, int index) {
                    return _NavRailItem(
                      destination: destinations[index],
                      isSelected: index == selectedIndex,
                      onTap: () => onSelected(index),
                    );
                  },
                ),
              ),
              if (footer != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s8,
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s16,
                  ),
                  child: Center(child: footer),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavRailItem extends StatefulWidget {
  const _NavRailItem({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  final OxwaldNavDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_NavRailItem> createState() => _NavRailItemState();
}

class _NavRailItemState extends State<_NavRailItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final IconData iconData = widget.isSelected
        ? (widget.destination.selectedIcon ?? widget.destination.icon)
        : widget.destination.icon;

    final Color bgColor = widget.isSelected
        ? accent.accentTint2
        : _hovered
            ? colors.surface2
            : Colors.transparent;
    final Color iconColor =
        widget.isSelected ? accent.accent : colors.textSecondary;

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: widget.destination.semanticLabel ?? widget.destination.label,
      child: Tooltip(
        message: widget.destination.label,
        waitDuration: const Duration(milliseconds: 350),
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
                duration: OxwaldMotion.hover,
                curve: OxwaldMotion.curve,
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: OxwaldRadius.tileBorder,
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: <Widget>[
                    Icon(iconData, size: 22, color: iconColor),
                    if (_hasBadge(widget.destination))
                      Positioned(
                        right: 4,
                        top: 4,
                        child: _NavBadge(
                          count: widget.destination.badgeCount,
                          showDot: widget.destination.showDot,
                          accent: accent,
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

class _OxwaldSidebar extends StatelessWidget {
  const _OxwaldSidebar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    this.header,
    this.contextSwitcher,
    this.footer,
  });

  final List<OxwaldNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget? header;
  final Widget? contextSwitcher;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    return SizedBox(
      width: OxwaldBreakpoints.sidebarWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface1,
          border: Border(
            right: BorderSide(color: colors.divider),
          ),
        ),
        child: SafeArea(
          right: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (header != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    OxwaldSpacing.s16,
                    OxwaldSpacing.s16,
                    OxwaldSpacing.s16,
                    OxwaldSpacing.s12,
                  ),
                  child: header,
                )
              else
                const SizedBox(height: OxwaldSpacing.s12),
              if (contextSwitcher != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    OxwaldSpacing.s12,
                    0,
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s12,
                  ),
                  child: contextSwitcher,
                ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: OxwaldSpacing.s12,
                    vertical: OxwaldSpacing.s4,
                  ),
                  itemCount: destinations.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: OxwaldSpacing.s4),
                  itemBuilder: (BuildContext context, int index) {
                    return _SidebarNavItem(
                      destination: destinations[index],
                      isSelected: index == selectedIndex,
                      onTap: () => onSelected(index),
                    );
                  },
                ),
              ),
              if (footer != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s8,
                    OxwaldSpacing.s12,
                    OxwaldSpacing.s16,
                  ),
                  child: footer,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarNavItem extends StatefulWidget {
  const _SidebarNavItem({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  final OxwaldNavDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_SidebarNavItem> createState() => _SidebarNavItemState();
}

class _SidebarNavItemState extends State<_SidebarNavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final OxwaldColors colors = context.oxColors;
    final OxwaldAccentTheme accent = context.oxAccent;
    final OxwaldTypography text = context.oxText;
    final double itemHeight = context.oxDensity.navItemHeight;

    final IconData iconData = widget.isSelected
        ? (widget.destination.selectedIcon ?? widget.destination.icon)
        : widget.destination.icon;

    final Color bgColor = widget.isSelected
        ? accent.accentTint2
        : _hovered
            ? colors.surface2
            : Colors.transparent;
    final Color iconColor =
        widget.isSelected ? accent.accent : colors.textSecondary;
    final Color labelColor =
        widget.isSelected ? accent.accentLight : colors.textSecondary;

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: widget.destination.semanticLabel ?? widget.destination.label,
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
              duration: OxwaldMotion.hover,
              curve: OxwaldMotion.curve,
              height: itemHeight,
              padding: const EdgeInsets.symmetric(horizontal: OxwaldSpacing.s12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: OxwaldRadius.tileBorder,
              ),
              child: Row(
                children: <Widget>[
                  Icon(iconData, size: 20, color: iconColor),
                  const SizedBox(width: OxwaldSpacing.s12),
                  Expanded(
                    child: Text(
                      widget.destination.label,
                      style: text.label.copyWith(
                        color: labelColor,
                        fontWeight: widget.isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (_hasBadge(widget.destination)) ...<Widget>[
                    const SizedBox(width: OxwaldSpacing.s8),
                    _NavBadge(
                      count: widget.destination.badgeCount,
                      showDot: widget.destination.showDot,
                      accent: accent,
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

bool _hasBadge(OxwaldNavDestination destination) {
  return (destination.badgeCount != null && destination.badgeCount! > 0) ||
      destination.showDot;
}

class _NavBadge extends StatelessWidget {
  const _NavBadge({
    required this.count,
    required this.showDot,
    required this.accent,
  });

  final int? count;
  final bool showDot;
  final OxwaldAccentTheme accent;

  @override
  Widget build(BuildContext context) {
    if (count != null && count! > 0) {
      final String label = count! > 99 ? '99+' : '$count';
      return Container(
        constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
        decoration: BoxDecoration(
          color: accent.accent,
          borderRadius: OxwaldRadius.pillBorder,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: context.oxText.overline.copyWith(
            color: accent.onAccent,
            fontSize: 10,
            height: 1.2,
            letterSpacing: 0,
          ),
        ),
      );
    }

    if (showDot) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: accent.accent,
          shape: BoxShape.circle,
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
