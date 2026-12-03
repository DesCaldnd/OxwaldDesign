// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'oxwald_breakpoint.dart';

/// Input-driven layout density mode.
enum OxwaldDensityMode {
  /// Finger-friendly hit targets for touch devices (Android, iOS, Fuchsia).
  touch,

  /// Compact pointer-friendly metrics for desktop platforms.
  desktop,
}

/// Resolved component sizing metrics for a given [OxwaldDensityMode].
@immutable
class OxwaldDensityData {
  const OxwaldDensityData({
    required this.mode,
    required this.buttonHeightMd,
    required this.buttonHeightSm,
    required this.buttonHeightLg,
    required this.inputHeight,
    required this.listTileMinHeight,
    required this.iconButtonSize,
    required this.navItemHeight,
    required this.pagePadding,
  });

  final OxwaldDensityMode mode;
  final double buttonHeightMd;
  final double buttonHeightSm;
  final double buttonHeightLg;
  final double inputHeight;
  final double listTileMinHeight;
  final double iconButtonSize;
  final double navItemHeight;
  final EdgeInsets pagePadding;

  /// Default touch-density sizing metrics.
  static const OxwaldDensityData touch = OxwaldDensityData(
    mode: OxwaldDensityMode.touch,
    buttonHeightMd: 52,
    buttonHeightSm: 38,
    buttonHeightLg: 60,
    inputHeight: 52,
    listTileMinHeight: 56,
    iconButtonSize: 44,
    navItemHeight: 48,
    pagePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  );

  /// Default desktop-density sizing metrics.
  static const OxwaldDensityData desktop = OxwaldDensityData(
    mode: OxwaldDensityMode.desktop,
    buttonHeightMd: 40,
    buttonHeightSm: 34,
    buttonHeightLg: 52,
    inputHeight: 42,
    listTileMinHeight: 46,
    iconButtonSize: 36,
    navItemHeight: 40,
    pagePadding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
  );

  /// Returns the canonical [OxwaldDensityData] for [mode].
  static OxwaldDensityData forMode(OxwaldDensityMode mode) {
    return switch (mode) {
      OxwaldDensityMode.touch => touch,
      OxwaldDensityMode.desktop => desktop,
    };
  }

  /// Whether this density data uses [OxwaldDensityMode.touch].
  bool get isTouch => mode == OxwaldDensityMode.touch;

  /// Whether this density data uses [OxwaldDensityMode.desktop].
  bool get isDesktop => mode == OxwaldDensityMode.desktop;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is OxwaldDensityData &&
        other.mode == mode &&
        other.buttonHeightMd == buttonHeightMd &&
        other.buttonHeightSm == buttonHeightSm &&
        other.buttonHeightLg == buttonHeightLg &&
        other.inputHeight == inputHeight &&
        other.listTileMinHeight == listTileMinHeight &&
        other.iconButtonSize == iconButtonSize &&
        other.navItemHeight == navItemHeight &&
        other.pagePadding == pagePadding;
  }

  @override
  int get hashCode => Object.hash(
        mode,
        buttonHeightMd,
        buttonHeightSm,
        buttonHeightLg,
        inputHeight,
        listTileMinHeight,
        iconButtonSize,
        navItemHeight,
        pagePadding,
      );
}

/// Inherited override for [OxwaldDensityMode] within a widget subtree.
class OxwaldDensity extends InheritedWidget {
  const OxwaldDensity({
    super.key,
    required this.mode,
    required super.child,
  });

  /// Explicit density mode provided to descendants.
  final OxwaldDensityMode mode;

  /// Resolves the active [OxwaldDensityMode] for [context].
  ///
  /// Uses the nearest ancestor [OxwaldDensity] if present, otherwise
  /// auto-detects from [ThemeData.platform] (`android`, `iOS`, `fuchsia` map
  /// to [OxwaldDensityMode.touch]; all other platforms map to
  /// [OxwaldDensityMode.desktop]).
  static OxwaldDensityMode modeOf(BuildContext context) {
    final OxwaldDensity? inherited =
        context.dependOnInheritedWidgetOfExactType<OxwaldDensity>();
    if (inherited != null) {
      return inherited.mode;
    }
    return switch (Theme.of(context).platform) {
      TargetPlatform.android ||
      TargetPlatform.iOS ||
      TargetPlatform.fuchsia =>
        OxwaldDensityMode.touch,
      TargetPlatform.linux ||
      TargetPlatform.macOS ||
      TargetPlatform.windows =>
        OxwaldDensityMode.desktop,
    };
  }

  /// Returns the resolved [OxwaldDensityData] for [context].
  static OxwaldDensityData of(BuildContext context) {
    return OxwaldDensityData.forMode(modeOf(context));
  }

  @override
  bool updateShouldNotify(OxwaldDensity oldWidget) => mode != oldWidget.mode;
}

/// Convenience layout and density getters on [BuildContext].
extension OxwaldLayoutContextX on BuildContext {
  /// Active [OxwaldDensityData] for this context.
  OxwaldDensityData get oxDensity => OxwaldDensity.of(this);

  /// Active [OxwaldDensityMode] for this context.
  OxwaldDensityMode get oxDensityMode => OxwaldDensity.modeOf(this);

  /// Active [OxwaldBreakpoint] for this context.
  OxwaldBreakpoint get oxBreakpoint => OxwaldBreakpoint.of(this);
}
