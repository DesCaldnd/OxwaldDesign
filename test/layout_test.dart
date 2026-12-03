import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_design/oxwald_design.dart';

void main() {
  group('OxwaldBreakpoint', () {
    test('fromWidth classifies boundary widths accurately', () {
      expect(OxwaldBreakpoint.fromWidth(390), OxwaldBreakpoint.compact);
      expect(OxwaldBreakpoint.fromWidth(599), OxwaldBreakpoint.compact);
      expect(OxwaldBreakpoint.fromWidth(600), OxwaldBreakpoint.medium);
      expect(OxwaldBreakpoint.fromWidth(1023), OxwaldBreakpoint.medium);
      expect(OxwaldBreakpoint.fromWidth(1024), OxwaldBreakpoint.expanded);
      expect(OxwaldBreakpoint.fromWidth(1440), OxwaldBreakpoint.expanded);

      expect(OxwaldBreakpoint.compact.isCompact, isTrue);
      expect(OxwaldBreakpoint.compact.isMedium, isFalse);
      expect(OxwaldBreakpoint.medium.isMedium, isTrue);
      expect(OxwaldBreakpoint.expanded.isExpanded, isTrue);
    });

    testWidgets('of(context) and oxBreakpoint read MediaQuery width', (
      WidgetTester tester,
    ) async {
      late OxwaldBreakpoint resolved;
      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: MediaQuery(
            data: const MediaQueryData(size: Size(720, 900)),
            child: Builder(
              builder: (BuildContext context) {
                resolved = context.oxBreakpoint;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(resolved, OxwaldBreakpoint.medium);
    });
  });

  group('OxwaldDensity', () {
    test('OxwaldDensityData.forMode returns canonical touch and desktop metrics', () {
      expect(
        OxwaldDensityData.forMode(OxwaldDensityMode.touch),
        OxwaldDensityData.touch,
      );
      expect(
        OxwaldDensityData.forMode(OxwaldDensityMode.desktop),
        OxwaldDensityData.desktop,
      );
      expect(OxwaldDensityData.touch.isTouch, isTrue);
      expect(OxwaldDensityData.touch.isDesktop, isFalse);
      expect(OxwaldDensityData.desktop.isDesktop, isTrue);
      expect(OxwaldDensityData.desktop.isTouch, isFalse);
      expect(OxwaldDensityData.touch == OxwaldDensityData.desktop, isFalse);
      expect(
        OxwaldDensityData.touch.hashCode,
        OxwaldDensityData.forMode(OxwaldDensityMode.touch).hashCode,
      );
    });

    testWidgets('auto-detects touch vs desktop from TargetPlatform', (
      WidgetTester tester,
    ) async {
      late OxwaldDensityMode mode;

      for (final TargetPlatform platform in const <TargetPlatform>[
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.fuchsia,
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: OxwaldTheme.dark().copyWith(platform: platform),
            home: Builder(
              builder: (BuildContext context) {
                mode = context.oxDensityMode;
                return const SizedBox.shrink();
              },
            ),
          ),
        );
        expect(mode, OxwaldDensityMode.touch, reason: 'Expected touch on $platform');
      }

      for (final TargetPlatform platform in const <TargetPlatform>[
        TargetPlatform.linux,
        TargetPlatform.macOS,
        TargetPlatform.windows,
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: OxwaldTheme.dark().copyWith(platform: platform),
            home: Builder(
              builder: (BuildContext context) {
                mode = context.oxDensityMode;
                return const SizedBox.shrink();
              },
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          mode,
          OxwaldDensityMode.desktop,
          reason: 'Expected desktop on $platform',
        );
      }
    });

    testWidgets('explicit OxwaldDensity overrides platform detection', (
      WidgetTester tester,
    ) async {
      late OxwaldDensityData resolved;

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark().copyWith(platform: TargetPlatform.linux),
          home: OxwaldDensity(
            mode: OxwaldDensityMode.touch,
            child: Builder(
              builder: (BuildContext context) {
                resolved = context.oxDensity;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(resolved, OxwaldDensityData.touch);

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark().copyWith(platform: TargetPlatform.android),
          home: OxwaldDensity(
            mode: OxwaldDensityMode.desktop,
            child: Builder(
              builder: (BuildContext context) {
                resolved = context.oxDensity;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(resolved, OxwaldDensityData.desktop);
    });
  });

  group('OxwaldScaffold', () {
    const List<OxwaldNavDestination> destinations = <OxwaldNavDestination>[
      OxwaldNavDestination(
        label: 'Home',
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
      ),
      OxwaldNavDestination(
        label: 'Inbox',
        icon: Icons.inbox_outlined,
        selectedIcon: Icons.inbox_rounded,
        badgeCount: 5,
      ),
      OxwaldNavDestination(
        label: 'Settings',
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings_rounded,
        showDot: true,
      ),
    ];

    testWidgets('renders compact BottomNav, displays badge, and handles tab tap', (
      WidgetTester tester,
    ) async {
      int selected = 0;

      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return OxwaldScaffold(
                title: 'Dashboard',
                destinations: destinations,
                selectedIndex: selected,
                onDestinationSelected: (int index) {
                  setState(() => selected = index);
                },
                detailPane: const Text('Inspector Pane'),
                body: Center(child: Text('Tab $selected')),
              );
            },
          ),
        ),
      );

      expect(find.text('Dashboard'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Inbox'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
      expect(find.text('Tab 0'), findsOneWidget);
      // Detail pane is hidden on compact.
      expect(find.text('Inspector Pane'), findsNothing);

      await tester.tap(find.text('Inbox'));
      await tester.pumpAndSettle();

      expect(selected, 1);
      expect(find.text('Tab 1'), findsOneWidget);
    });

    testWidgets('renders medium NavigationRail and handles selection', (
      WidgetTester tester,
    ) async {
      int selected = 0;

      tester.view.physicalSize = const Size(768, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return OxwaldScaffold(
                title: 'Medium Shell',
                destinations: destinations,
                selectedIndex: selected,
                onDestinationSelected: (int index) {
                  setState(() => selected = index);
                },
                sidebarHeader: const Text('Logo'),
                sidebarFooter: const Text('Foot'),
                body: Center(child: Text('Body $selected')),
              );
            },
          ),
        ),
      );

      expect(find.text('Medium Shell'), findsOneWidget);
      expect(find.text('Logo'), findsOneWidget);
      expect(find.text('Foot'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
      // Rail shows icons with Tooltips rather than inline text labels.
      expect(find.byType(Tooltip), findsNWidgets(3));

      await tester.tap(find.byIcon(Icons.inbox_outlined));
      await tester.pumpAndSettle();
      expect(selected, 1);
      expect(find.text('Body 1'), findsOneWidget);
    });

    testWidgets('renders expanded Sidebar with contextSwitcher, sidebarFooter, and detailPane', (
      WidgetTester tester,
    ) async {
      int selected = 0;

      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return OxwaldScaffold(
                title: 'Expanded Shell',
                destinations: destinations,
                selectedIndex: selected,
                onDestinationSelected: (int index) {
                  setState(() => selected = index);
                },
                sidebarHeader: const Text('Oxwald App'),
                contextSwitcher: const Text('Personal Workspace'),
                sidebarFooter: const Text('v0.1.0'),
                detailPane: const Text('Detail Inspector'),
                body: Center(child: Text('Main $selected')),
              );
            },
          ),
        ),
      );

      expect(find.text('Expanded Shell'), findsOneWidget);
      expect(find.text('Oxwald App'), findsOneWidget);
      expect(find.text('Personal Workspace'), findsOneWidget);
      expect(find.text('v0.1.0'), findsOneWidget);
      expect(find.text('Detail Inspector'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Inbox'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(selected, 2);
      expect(find.text('Main 2'), findsOneWidget);
    });

    testWidgets('renders bare layout without navigation chrome when destinations is empty', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: OxwaldScaffold(
            title: 'Bare Screen',
            destinations: const <OxwaldNavDestination>[],
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            body: const Center(child: Text('Bare Content')),
          ),
        ),
      );

      expect(find.text('Bare Screen'), findsOneWidget);
      expect(find.text('Bare Content'), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
    });
  });

  group('OxwaldAdaptiveModal', () {
    testWidgets('show and confirm on compact render BottomSheet with grabber', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      bool? confirmResult;

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return Column(
                  children: <Widget>[
                    OxwaldButton(
                      label: 'Open Sheet',
                      onPressed: () {
                        unawaited(
                          OxwaldAdaptiveModal.show<void>(
                            context: context,
                            title: 'Sheet Title',
                            builder: (_) => const Text('Sheet Body'),
                          ),
                        );
                      },
                    ),
                    OxwaldButton(
                      label: 'Open Confirm',
                      onPressed: () async {
                        confirmResult = await OxwaldAdaptiveModal.confirm(
                          context: context,
                          title: 'Delete Item?',
                          message: 'This cannot be undone.',
                          confirmLabel: 'Delete',
                          cancelLabel: 'Keep',
                          isDanger: true,
                          icon: Icons.delete_outline_rounded,
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Sheet Title'), findsOneWidget);
      expect(find.text('Sheet Body'), findsOneWidget);
      expect(find.byType(Dialog), findsNothing);
      // Verify grabber container (40x5) is rendered inside compact sheet.
      final Finder grabberFinder = find.byWidgetPredicate((Widget w) {
        if (w is Container && w.constraints != null) {
          return w.constraints!.maxWidth == 40 &&
              w.constraints!.maxHeight == 5;
        }
        return false;
      });
      expect(grabberFinder, findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Sheet Body'), findsNothing);

      // Test confirm returning true.
      await tester.tap(find.text('Open Confirm'));
      await tester.pumpAndSettle();
      expect(find.text('Delete Item?'), findsOneWidget);
      expect(find.text('This cannot be undone.'), findsOneWidget);

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(confirmResult, isTrue);

      // Test confirm returning false.
      await tester.tap(find.text('Open Confirm'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keep'));
      await tester.pumpAndSettle();
      expect(confirmResult, isFalse);
    });

    testWidgets('show and confirm on expanded render Dialog, close by button/Esc, and return true/false', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      bool? confirmResult;

      await tester.pumpWidget(
        MaterialApp(
          theme: OxwaldTheme.dark(),
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                return Column(
                  children: <Widget>[
                    OxwaldButton(
                      label: 'Open Dialog',
                      onPressed: () {
                        unawaited(
                          OxwaldAdaptiveModal.show<void>(
                            context: context,
                            title: 'Desktop Modal',
                            builder: (_) => const Text('Dialog Body'),
                          ),
                        );
                      },
                    ),
                    OxwaldButton(
                      label: 'Open Confirm',
                      onPressed: () async {
                        confirmResult = await OxwaldAdaptiveModal.confirm(
                          context: context,
                          title: 'Proceed?',
                          message: 'Confirm desktop action.',
                          confirmLabel: 'Yes',
                          cancelLabel: 'No',
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );

      // Open dialog and close via close icon button.
      await tester.tap(find.text('Open Dialog'));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);
      expect(find.text('Desktop Modal'), findsOneWidget);
      expect(find.text('Dialog Body'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);

      // Open dialog and close via Escape key.
      await tester.tap(find.text('Open Dialog'));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);

      // Confirm -> true.
      await tester.tap(find.text('Open Confirm'));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsOneWidget);
      await tester.tap(find.text('Yes'));
      await tester.pumpAndSettle();
      expect(confirmResult, isTrue);

      // Confirm -> false.
      await tester.tap(find.text('Open Confirm'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('No'));
      await tester.pumpAndSettle();
      expect(confirmResult, isFalse);
    });
  });
}
