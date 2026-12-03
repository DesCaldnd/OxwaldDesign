// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Corner radius tokens and prebuilt [BorderRadius] values.
abstract final class OxwaldRadius {
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 12;
  static const double tile = 14;
  static const double button = 16;
  static const double card = 18;
  static const double dialog = 22;
  static const double sheet = 28;
  static const double pill = 999;

  static const BorderRadius cardBorder = BorderRadius.all(
    Radius.circular(card),
  );
  static const BorderRadius tileBorder = BorderRadius.all(
    Radius.circular(tile),
  );
  static const BorderRadius buttonBorder = BorderRadius.all(
    Radius.circular(button),
  );
  static const BorderRadius dialogBorder = BorderRadius.all(
    Radius.circular(dialog),
  );
  static const BorderRadius sheetTopBorder = BorderRadius.vertical(
    top: Radius.circular(sheet),
  );
  static const BorderRadius pillBorder = BorderRadius.all(
    Radius.circular(pill),
  );
}

/// 4px-grid spacing tokens and responsive page gutters.
abstract final class OxwaldSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double gutter = 16;
  static const double desktopGutter = 24;
}

/// Standard motion durations and easing curve.
abstract final class OxwaldMotion {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration hover = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 220);
  static const Duration sheet = Duration(milliseconds: 260);
  static const Duration toast = Duration(milliseconds: 2500);
  static const Curve curve = Curves.easeOutCubic;
}

/// Brightness-aware elevation shadows.
///
/// Dark surfaces rely on tonal separation and subtle borders rather than
/// drop shadows; light surfaces use soft neutral elevation shadows.
abstract final class OxwaldElevation {
  static List<BoxShadow> cardShadow(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return const <BoxShadow>[];
    }
    return const <BoxShadow>[
      BoxShadow(
        color: Color(0x0D151226),
        blurRadius: 12,
        offset: Offset(0, 2),
      ),
      BoxShadow(
        color: Color(0x08151226),
        blurRadius: 3,
        offset: Offset(0, 1),
      ),
    ];
  }

  static List<BoxShadow> modalShadow(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return const <BoxShadow>[
        BoxShadow(
          color: Color(0x6606050C),
          blurRadius: 32,
          offset: Offset(0, 16),
        ),
      ];
    }
    return const <BoxShadow>[
      BoxShadow(
        color: Color(0x1F151226),
        blurRadius: 28,
        offset: Offset(0, 12),
      ),
      BoxShadow(
        color: Color(0x0D151226),
        blurRadius: 6,
        offset: Offset(0, 2),
      ),
    ];
  }
}
