// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Responsive width thresholds and layout dimensions for Oxwald apps.
abstract final class OxwaldBreakpoints {
  /// Maximum viewport width (exclusive) for [OxwaldBreakpoint.compact].
  static const double compactMax = 600.0;

  /// Maximum viewport width (exclusive) for [OxwaldBreakpoint.medium].
  static const double mediumMax = 1024.0;

  /// Width of the collapsed navigation rail on [OxwaldBreakpoint.medium].
  static const double railWidth = 72.0;

  /// Width of the expanded sidebar on [OxwaldBreakpoint.expanded].
  static const double sidebarWidth = 240.0;

  /// Default width of the optional right-hand detail pane on
  /// [OxwaldBreakpoint.expanded].
  static const double detailPaneWidth = 340.0;
}

/// Responsive layout breakpoint class based on viewport width.
enum OxwaldBreakpoint {
  /// Phone / narrow window (`width < 600`).
  compact,

  /// Tablet / medium window (`600 <= width < 1024`).
  medium,

  /// Desktop / wide window (`width >= 1024`).
  expanded;

  /// Resolves the [OxwaldBreakpoint] for a given viewport [width].
  static OxwaldBreakpoint fromWidth(double width) {
    if (width < OxwaldBreakpoints.compactMax) {
      return OxwaldBreakpoint.compact;
    }
    if (width < OxwaldBreakpoints.mediumMax) {
      return OxwaldBreakpoint.medium;
    }
    return OxwaldBreakpoint.expanded;
  }

  /// Resolves the [OxwaldBreakpoint] for the current [MediaQuery] width.
  static OxwaldBreakpoint of(BuildContext context) {
    return fromWidth(MediaQuery.sizeOf(context).width);
  }

  /// Whether this breakpoint is [OxwaldBreakpoint.compact].
  bool get isCompact => this == OxwaldBreakpoint.compact;

  /// Whether this breakpoint is [OxwaldBreakpoint.medium].
  bool get isMedium => this == OxwaldBreakpoint.medium;

  /// Whether this breakpoint is [OxwaldBreakpoint.expanded].
  bool get isExpanded => this == OxwaldBreakpoint.expanded;
}
