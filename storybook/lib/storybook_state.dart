// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

/// Simulated viewport frame presets for responsive previewing.
enum ViewportPreset {
  auto(label: 'Auto', size: null),
  compact(label: 'Compact 390×844', size: Size(390, 844)),
  medium(label: 'Medium 768×1024', size: Size(768, 1024)),
  expanded(label: 'Expanded 1280×800', size: Size(1280, 800));

  const ViewportPreset({required this.label, required this.size});

  final String label;
  final Size? size;

  OxwaldBreakpoint? get breakpointOverride {
    return switch (this) {
      ViewportPreset.auto => null,
      ViewportPreset.compact => OxwaldBreakpoint.compact,
      ViewportPreset.medium => OxwaldBreakpoint.medium,
      ViewportPreset.expanded => OxwaldBreakpoint.expanded,
    };
  }
}

/// Global Storybook addon state (theme, accent, density, viewport, text scale).
class StorybookState extends ChangeNotifier {
  Brightness _brightness = Brightness.dark;
  int _presetIndex = 0;
  bool _useCustomSeed = false;
  double _customHue = 170;
  double _customSaturation = 0.78;
  double _customLightness = 0.62;
  OxwaldDensityMode _densityMode = OxwaldDensityMode.desktop;
  ViewportPreset _viewportPreset = ViewportPreset.auto;
  double _textScale = 1.0;
  String _selectedStoryId = 'tokens_colors';

  Brightness get brightness => _brightness;
  bool get isDark => _brightness == Brightness.dark;
  int get presetIndex => _presetIndex;
  bool get useCustomSeed => _useCustomSeed;
  double get customHue => _customHue;
  double get customSaturation => _customSaturation;
  double get customLightness => _customLightness;
  OxwaldDensityMode get densityMode => _densityMode;
  ViewportPreset get viewportPreset => _viewportPreset;
  double get textScale => _textScale;
  String get selectedStoryId => _selectedStoryId;

  Color get customSeedColor => HSLColor.fromAHSL(
        1.0,
        _customHue,
        _customSaturation,
        _customLightness,
      ).toColor();

  OxwaldAccentPreset get activePreset => OxwaldAccents.presets[_presetIndex];

  OxwaldAccentTheme get resolvedAccent {
    if (_useCustomSeed) {
      return OxwaldAccentTheme.fromSeed(
        customSeedColor,
        brightness: _brightness,
      );
    }
    return activePreset.theme.forBrightness(_brightness);
  }

  ThemeData get themeData {
    final OxwaldAccentTheme accent = _useCustomSeed
        ? OxwaldAccentTheme.fromSeed(customSeedColor, brightness: _brightness)
        : activePreset.theme;
    return _brightness == Brightness.dark
        ? OxwaldTheme.dark(accent: accent)
        : OxwaldTheme.light(accent: accent);
  }

  void setBrightness(Brightness value) {
    if (_brightness != value) {
      _brightness = value;
      notifyListeners();
    }
  }

  void toggleBrightness() {
    setBrightness(isDark ? Brightness.light : Brightness.dark);
  }

  void selectPreset(int index) {
    if (index < 0 || index >= OxwaldAccents.presets.length) {
      return;
    }
    _presetIndex = index;
    _useCustomSeed = false;
    notifyListeners();
  }

  void enableCustomSeed() {
    if (!_useCustomSeed) {
      _useCustomSeed = true;
      notifyListeners();
    }
  }

  void setCustomHue(double hue) {
    _customHue = hue.clamp(0.0, 360.0);
    _useCustomSeed = true;
    notifyListeners();
  }

  void setCustomSaturation(double sat) {
    _customSaturation = sat.clamp(0.15, 1.0);
    _useCustomSeed = true;
    notifyListeners();
  }

  void setCustomLightness(double light) {
    _customLightness = light.clamp(0.25, 0.80);
    _useCustomSeed = true;
    notifyListeners();
  }

  void setDensityMode(OxwaldDensityMode mode) {
    if (_densityMode != mode) {
      _densityMode = mode;
      notifyListeners();
    }
  }

  void setViewportPreset(ViewportPreset preset) {
    if (_viewportPreset != preset) {
      _viewportPreset = preset;
      notifyListeners();
    }
  }

  void setTextScale(double scale) {
    if (_textScale != scale) {
      _textScale = scale;
      notifyListeners();
    }
  }

  void selectStory(String id) {
    if (_selectedStoryId != id) {
      _selectedStoryId = id;
      notifyListeners();
    }
  }
}

/// Formats a [Color] as uppercase `#RRGGBB` (or `#AARRGGBB` when translucent).
String formatHex(Color color) {
  final int argb = color.toARGB32();
  final int alpha = (argb >> 24) & 0xFF;
  final int rgb = argb & 0xFFFFFF;
  if (alpha == 0xFF) {
    return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
  return '#${argb.toRadixString(16).padLeft(8, '0').toUpperCase()}';
}
