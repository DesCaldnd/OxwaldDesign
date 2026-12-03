// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_design/oxwald_design.dart';

Widget _wrap(Widget child, {bool light = false}) {
  return MaterialApp(
    theme: light
        ? OxwaldTheme.light(accent: OxwaldAccents.id)
        : OxwaldTheme.dark(accent: OxwaldAccents.id),
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    ),
  );
}

void main() {
  group('OxwaldSsoButton', () {
    testWidgets('standard mode, 1-click Continue as mode, and isLoading state', (
      WidgetTester tester,
    ) async {
      int standardTaps = 0;
      int oneClickTaps = 0;
      int loadingTaps = 0;

      await tester.pumpWidget(
        _wrap(
          Column(
            children: <Widget>[
              OxwaldSsoButton(
                onPressed: () => standardTaps++,
              ),
              const SizedBox(height: 12),
              OxwaldSsoButton(
                userName: 'Alex Oxwald',
                userSubtitle: 'alex@oxwald.io',
                onPressed: () => oneClickTaps++,
              ),
              const SizedBox(height: 12),
              OxwaldSsoButton(
                label: 'Signing in',
                isLoading: true,
                onPressed: () => loadingTaps++,
              ),
            ],
          ),
        ),
      );

      expect(find.text('Sign in with OxwaldId'), findsOneWidget);
      expect(find.text('Continue as Alex Oxwald'), findsOneWidget);
      expect(find.text('alex@oxwald.io'), findsOneWidget);
      expect(find.text('AO'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.tap(find.text('Sign in with OxwaldId'));
      await tester.pump();
      expect(standardTaps, 1);

      await tester.tap(find.text('Continue as Alex Oxwald'));
      await tester.pump();
      expect(oneClickTaps, 1);

      await tester.tap(find.text('Signing in'));
      await tester.pump();
      expect(loadingTaps, 0);
    });
  });

  group('OxwaldContextSwitcher', () {
    const List<OxwaldContextItem> contexts = <OxwaldContextItem>[
      OxwaldContextItem(
        id: 'personal',
        name: 'Personal',
        kind: OxwaldContextKind.personal,
        subtitle: '@alex',
      ),
      OxwaldContextItem(
        id: 'family',
        name: 'Oxwald Family',
        kind: OxwaldContextKind.family,
        memberCount: 4,
      ),
      OxwaldContextItem(
        id: 'team-core',
        name: 'Core Engineering',
        kind: OxwaldContextKind.team,
        subtitle: 'Admin',
        memberCount: 12,
      ),
    ];

    test('OxwaldContextItem equality and hashCode', () {
      const OxwaldContextItem a = OxwaldContextItem(
        id: '1',
        name: 'Personal',
        kind: OxwaldContextKind.personal,
      );
      const OxwaldContextItem b = OxwaldContextItem(
        id: '1',
        name: 'Personal',
        kind: OxwaldContextKind.personal,
      );
      const OxwaldContextItem c = OxwaldContextItem(
        id: '2',
        name: 'Team',
        kind: OxwaldContextKind.team,
      );
      expect(a, b);
      expect(a.hashCode, b.hashCode);
      expect(a == c, isFalse);
    });

    testWidgets('opens modal, selects context via onSelected, and invokes onManageContexts', (
      WidgetTester tester,
    ) async {
      OxwaldContextItem? picked;
      int manageCalls = 0;

      await tester.pumpWidget(
        _wrap(
          OxwaldContextSwitcher(
            items: contexts,
            selectedId: 'personal',
            onSelected: (OxwaldContextItem item) => picked = item,
            onManageContexts: () => manageCalls++,
          ),
        ),
      );

      expect(find.text('Personal'), findsOneWidget);
      expect(find.text('@alex'), findsOneWidget);

      // Open switcher modal.
      await tester.tap(find.text('Personal'));
      await tester.pumpAndSettle();

      expect(find.text('Switch workspace'), findsOneWidget);
      expect(find.text('Oxwald Family'), findsOneWidget);
      expect(find.text('Core Engineering'), findsOneWidget);
      expect(find.text('Manage groups'), findsOneWidget);

      // Select team context.
      await tester.tap(find.text('Core Engineering'));
      await tester.pumpAndSettle();
      expect(picked?.id, 'team-core');
      expect(find.text('Switch workspace'), findsNothing);

      // Re-open and tap Manage groups.
      await tester.tap(find.text('Personal'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage groups'));
      await tester.pumpAndSettle();
      expect(manageCalls, 1);
      expect(find.text('Switch workspace'), findsNothing);
    });
  });

  group('OxwaldAppIcon', () {
    testWidgets('renders sm, md, lg sizes with badgeText and showBadgeDot', (
      WidgetTester tester,
    ) async {
      for (final bool light in const <bool>[false, true]) {
        await tester.pumpWidget(
          _wrap(
            const Row(
              children: <Widget>[
                OxwaldAppIcon(
                  icon: Icons.vpn_key_rounded,
                  size: OxwaldAppIconSize.sm,
                  semanticLabel: 'OxwaldId Small',
                ),
                SizedBox(width: 12),
                OxwaldAppIcon(
                  icon: Icons.play_arrow_rounded,
                  size: OxwaldAppIconSize.md,
                  badgeText: '3',
                ),
                SizedBox(width: 12),
                OxwaldAppIcon(
                  icon: Icons.restaurant_rounded,
                  size: OxwaldAppIconSize.lg,
                  showBadgeDot: true,
                ),
              ],
            ),
            light: light,
          ),
        );

        expect(find.text('3'), findsOneWidget);
        expect(find.byIcon(Icons.vpn_key_rounded), findsOneWidget);
        expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
        expect(find.byIcon(Icons.restaurant_rounded), findsOneWidget);

        final Size smSize = tester.getSize(find.byType(OxwaldAppIcon).at(0));
        final Size mdSize = tester.getSize(find.byType(OxwaldAppIcon).at(1));
        final Size lgSize = tester.getSize(find.byType(OxwaldAppIcon).at(2));

        expect(smSize, const Size(36, 36));
        expect(mdSize, const Size(48, 48));
        expect(lgSize, const Size(64, 64));
      }
    });
  });

  group('OxwaldUpdateBanner & OxwaldOfflineBanner', () {
    testWidgets('OxwaldUpdateBanner handles Update, Dismiss, and isUpdating', (
      WidgetTester tester,
    ) async {
      int updates = 0;
      int dismisses = 0;
      int updatingTaps = 0;

      await tester.pumpWidget(
        _wrap(
          Column(
            children: <Widget>[
              OxwaldUpdateBanner(
                version: '2.4.0',
                onUpdate: () => updates++,
                onDismiss: () => dismisses++,
              ),
              const SizedBox(height: 12),
              OxwaldUpdateBanner(
                version: '2.4.1',
                isUpdating: true,
                onUpdate: () => updatingTaps++,
              ),
            ],
          ),
        ),
      );

      expect(find.text('Version 2.4.0 available'), findsOneWidget);
      expect(find.text('Version 2.4.1 available'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.tap(find.text('Update'));
      await tester.pump();
      expect(updates, 1);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pump();
      expect(dismisses, 1);

      await tester.tap(find.byType(CircularProgressIndicator));
      await tester.pump();
      expect(updatingTaps, 0);
    });

    testWidgets('OxwaldOfflineBanner renders pendingCount and handles onRetry', (
      WidgetTester tester,
    ) async {
      int retries = 0;

      await tester.pumpWidget(
        _wrap(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              OxwaldOfflineBanner(
                pendingCount: 7,
                onRetry: () => retries++,
              ),
              const SizedBox(height: 12),
              OxwaldOfflineBanner(
                compact: true,
                pendingCount: 2,
                onRetry: () => retries++,
              ),
            ],
          ),
        ),
      );

      expect(find.text('Offline mode (cached session)'), findsNWidgets(2));
      expect(find.text('7 pending'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(retries, 1);

      await tester.tap(find.byIcon(Icons.refresh_rounded).last);
      await tester.pump();
      expect(retries, 2);
    });
  });

  group('OxwaldDropzoneOverlay', () {
    testWidgets('toggles visibility, allowed/disallowed state, and acceptedExtensions', (
      WidgetTester tester,
    ) async {
      int childTaps = 0;

      await tester.pumpWidget(
        _wrap(
          OxwaldDropzoneOverlay(
            isVisible: false,
            title: 'Drop audio files',
            subtitle: 'Release to upload',
            acceptedExtensions: const <String>['.mp3', '.flac'],
            child: Center(
              child: OxwaldButton(
                label: 'Underlying Button',
                onPressed: () => childTaps++,
              ),
            ),
          ),
        ),
      );

      expect(find.text('Drop audio files'), findsNothing);
      await tester.tap(find.text('Underlying Button'));
      await tester.pump();
      expect(childTaps, 1);

      // Visible + allowed.
      await tester.pumpWidget(
        _wrap(
          const OxwaldDropzoneOverlay(
            isVisible: true,
            isAllowed: true,
            title: 'Drop audio files',
            subtitle: 'Release to upload',
            acceptedExtensions: <String>['.mp3', '.flac'],
            child: SizedBox.expand(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Drop audio files'), findsOneWidget);
      expect(find.text('Release to upload'), findsOneWidget);
      expect(find.text('.MP3'), findsOneWidget);
      expect(find.text('.FLAC'), findsOneWidget);
      expect(find.byIcon(Icons.upload_file_rounded), findsOneWidget);

      // Visible + disallowed.
      await tester.pumpWidget(
        _wrap(
          const OxwaldDropzoneOverlay(
            isVisible: true,
            isAllowed: false,
            title: 'Unsupported file type',
            child: SizedBox.expand(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Unsupported file type'), findsOneWidget);
      expect(find.byIcon(Icons.block_rounded), findsOneWidget);
    });
  });
}
