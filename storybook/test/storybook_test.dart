// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_design/oxwald_design.dart';
import 'package:oxwald_design_storybook/storybook_shell.dart';
import 'package:oxwald_design_storybook/storybook_state.dart';

void main() {
  testWidgets('StorybookApp launches, navigates stories, and switches theme/accent',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final StorybookState state = StorybookState();
    addTearDown(state.dispose);

    await tester.pumpWidget(StorybookApp(state: state));
    await tester.pumpAndSettle();

    // Default story is Colors token showcase.
    expect(find.text('BACKGROUNDS & SURFACES'), findsOneWidget);
    expect(state.brightness, Brightness.dark);

    // Switch to Accents token story and pick OxwaldPlayer preset.
    await tester.tap(find.byKey(const ValueKey<String>('sidebar_tokens_accents')));
    await tester.pumpAndSettle();
    expect(find.text('OXWALDACCENTTHEME.FROMSEED LAB'), findsOneWidget);

    await tester.tap(find.text('OxwaldPlayer'));
    await tester.pumpAndSettle();
    expect(state.activePreset.id, 'player');

    // Toggle theme from Dark to Light via Addons bar.
    await tester.tap(find.byKey(const ValueKey<String>('addon_theme_toggle')));
    await tester.pumpAndSettle();
    expect(state.brightness, Brightness.light);
    expect(find.text('Light'), findsOneWidget);

    // Navigate to OxwaldButton widget story and verify Live Preview + Knobs.
    await tester.tap(find.byKey(const ValueKey<String>('sidebar_widget_button')));
    await tester.pumpAndSettle();
    expect(find.text('LIVE PREVIEW'), findsOneWidget);
    expect(find.text('KNOBS / CONTROLS'), findsOneWidget);
    expect(find.byType(OxwaldButton), findsWidgets);
  });
}
