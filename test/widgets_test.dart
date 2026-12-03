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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    ),
  );
}

void main() {
  group('OxwaldButton & OxwaldIconButton', () {
    testWidgets('renders all variants and sizes in dark and light themes', (
      WidgetTester tester,
    ) async {
      for (final bool light in const <bool>[false, true]) {
        await tester.pumpWidget(
          _wrap(
            Column(
              children: <Widget>[
                for (final OxwaldButtonVariant variant
                    in OxwaldButtonVariant.values)
                  OxwaldButton(
                    label: variant.name,
                    variant: variant,
                    icon: Icons.bolt_rounded,
                    trailing: const OxwaldKbd(label: '⌘K'),
                    onPressed: () {},
                  ),
                for (final OxwaldButtonSize size in OxwaldButtonSize.values)
                  OxwaldButton(
                    label: 'Size ${size.name}',
                    size: size,
                    expand: size == OxwaldButtonSize.lg,
                    onPressed: () {},
                  ),
              ],
            ),
            light: light,
          ),
        );

        for (final OxwaldButtonVariant variant in OxwaldButtonVariant.values) {
          expect(find.text(variant.name), findsOneWidget);
        }
        expect(find.text('⌘K'), findsNWidgets(OxwaldButtonVariant.values.length));
        expect(find.text('Size sm'), findsOneWidget);
        expect(find.text('Size md'), findsOneWidget);
        expect(find.text('Size lg'), findsOneWidget);
      }
    });

    testWidgets('handles tap, blocks tap when isLoading or disabled', (
      WidgetTester tester,
    ) async {
      int activeCount = 0;
      int loadingCount = 0;

      await tester.pumpWidget(
        _wrap(
          Column(
            children: <Widget>[
              OxwaldButton(
                label: 'Active',
                onPressed: () => activeCount++,
              ),
              OxwaldButton(
                label: 'Loading',
                isLoading: true,
                onPressed: () => loadingCount++,
              ),
              const OxwaldButton(
                label: 'Disabled',
                onPressed: null,
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Active'));
      await tester.pump();
      expect(activeCount, 1);

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.text('Loading'));
      await tester.pump();
      expect(loadingCount, 0);

      await tester.tap(find.text('Disabled'));
      await tester.pump();
      expect(activeCount, 1);
    });

    testWidgets('OxwaldIconButton exposes semantics and handles tap', (
      WidgetTester tester,
    ) async {
      int taps = 0;
      final SemanticsHandle semantics = tester.ensureSemantics();

      try {
        await tester.pumpWidget(
          _wrap(
            Row(
              children: <Widget>[
                OxwaldIconButton(
                  icon: Icons.refresh_rounded,
                  semanticLabel: 'Refresh data',
                  tooltip: 'Refresh',
                  bordered: true,
                  tone: OxwaldTone.accent,
                  onPressed: () => taps++,
                ),
                const OxwaldIconButton(
                  icon: Icons.delete_outline_rounded,
                  semanticLabel: 'Disabled delete',
                  tone: OxwaldTone.danger,
                  onPressed: null,
                ),
              ],
            ),
          ),
        );

        expect(find.bySemanticsLabel('Refresh data'), findsOneWidget);
        expect(find.byTooltip('Refresh'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.refresh_rounded));
        await tester.pump();
        expect(taps, 1);

        await tester.tap(find.byIcon(Icons.delete_outline_rounded));
        await tester.pump();
        expect(taps, 1);
      } finally {
        semantics.dispose();
      }
    });
  });

  group('OxwaldCard, OxwaldSectionHeader & OxwaldStatRow', () {
    testWidgets('renders card variants, selected state, tap, section header, and stat row', (
      WidgetTester tester,
    ) async {
      int tapped = 0;

      for (final bool light in const <bool>[false, true]) {
        await tester.pumpWidget(
          _wrap(
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const OxwaldSectionHeader(
                  title: 'Overview',
                  trailing: Text('See all'),
                ),
                OxwaldCard(
                  variant: OxwaldCardVariant.filled,
                  onTap: () => tapped++,
                  child: const OxwaldStatRow(
                    label: 'Latency',
                    value: '14 ms',
                    mono: true,
                    leading: Icon(Icons.speed_rounded, size: 16),
                  ),
                ),
                const OxwaldCard(
                  variant: OxwaldCardVariant.inset,
                  child: Text('Inset Card'),
                ),
                const OxwaldCard(
                  variant: OxwaldCardVariant.accent,
                  selected: true,
                  child: Text('Selected Accent Card'),
                ),
              ],
            ),
            light: light,
          ),
        );

        expect(find.text('OVERVIEW'), findsOneWidget);
        expect(find.text('See all'), findsOneWidget);
        expect(find.text('Latency'), findsOneWidget);
        expect(find.text('14 ms'), findsOneWidget);
        expect(find.text('Inset Card'), findsOneWidget);
        expect(find.text('Selected Accent Card'), findsOneWidget);
      }

      await tester.tap(find.text('Latency'));
      await tester.pump();
      expect(tapped, 1);
    });
  });

  group('OxwaldGroupedList, OxwaldListTile & OxwaldIconTile', () {
    testWidgets('renders grouped list with header, footer, icon tile, chevron, and handles tap', (
      WidgetTester tester,
    ) async {
      int tapped = 0;

      for (final bool light in const <bool>[false, true]) {
        await tester.pumpWidget(
          _wrap(
            OxwaldGroupedList(
              header: 'Preferences',
              footer: 'Synced across your Oxwald devices.',
              children: <Widget>[
                OxwaldListTile(
                  leading: const OxwaldIconTile(
                    icon: Icons.security_rounded,
                    tone: OxwaldTone.ok,
                  ),
                  title: 'Security',
                  subtitle: 'Passkeys & 2FA',
                  value: 'Enabled',
                  showChevron: true,
                  onTap: () => tapped++,
                ),
                OxwaldListTile(
                  title: 'Disabled Row',
                  enabled: false,
                  dense: true,
                  onTap: () => tapped++,
                ),
              ],
            ),
            light: light,
          ),
        );

        expect(find.text('PREFERENCES'), findsOneWidget);
        expect(find.text('Synced across your Oxwald devices.'), findsOneWidget);
        expect(find.text('Security'), findsOneWidget);
        expect(find.text('Passkeys & 2FA'), findsOneWidget);
        expect(find.text('Enabled'), findsOneWidget);
        expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
        expect(find.byType(Divider), findsOneWidget);
      }

      await tester.tap(find.text('Security'));
      await tester.pump();
      expect(tapped, 1);

      await tester.tap(find.text('Disabled Row'));
      await tester.pump();
      expect(tapped, 1);
    });
  });

  group('OxwaldSwitch, OxwaldCheckbox, OxwaldSegmentedControl & OxwaldSliderRow', () {
    testWidgets('switch and checkbox toggle state and ignore taps when disabled', (
      WidgetTester tester,
    ) async {
      bool sw = false;
      bool cb = false;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Column(
                children: <Widget>[
                  OxwaldSwitch(
                    value: sw,
                    semanticLabel: 'Notifications',
                    onChanged: (bool v) => setState(() => sw = v),
                  ),
                  const OxwaldSwitch(
                    value: true,
                    compact: true,
                    onChanged: null,
                  ),
                  OxwaldCheckbox(
                    value: cb,
                    label: 'Remember device',
                    onChanged: (bool v) => setState(() => cb = v),
                  ),
                  const OxwaldCheckbox(
                    value: true,
                    label: 'Locked option',
                    onChanged: null,
                  ),
                ],
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(OxwaldSwitch).first);
      await tester.pumpAndSettle();
      expect(sw, isTrue);

      await tester.tap(find.text('Remember device'));
      await tester.pumpAndSettle();
      expect(cb, isTrue);
    });

    testWidgets('segmented control changes selection in dark and light themes', (
      WidgetTester tester,
    ) async {
      String selected = 'day';

      for (final bool light in const <bool>[false, true]) {
        await tester.pumpWidget(
          _wrap(
            StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return OxwaldSegmentedControl<String>(
                  expand: true,
                  selected: selected,
                  segments: const <OxwaldSegment<String>>[
                    OxwaldSegment<String>(
                      value: 'day',
                      label: 'Day',
                      icon: Icons.today_rounded,
                    ),
                    OxwaldSegment<String>(
                      value: 'week',
                      label: 'Week',
                      icon: Icons.date_range_rounded,
                    ),
                  ],
                  onChanged: (String v) => setState(() => selected = v),
                );
              },
            ),
            light: light,
          ),
        );

        await tester.tap(find.text('Week'));
        await tester.pumpAndSettle();
        expect(selected, 'week');
        selected = 'day';
      }
    });

    testWidgets('slider row supports standard and bipolar modes', (
      WidgetTester tester,
    ) async {
      double standardVal = 0.4;
      double bipolarVal = 0.0;

      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Column(
                children: <Widget>[
                  OxwaldSliderRow(
                    label: 'Volume',
                    value: standardVal,
                    valueLabel: '${(standardVal * 100).round()}%',
                    leftLabel: 'Mute',
                    rightLabel: 'Max',
                    onChanged: (double v) => setState(() => standardVal = v),
                  ),
                  OxwaldSliderRow(
                    label: 'Balance',
                    value: bipolarVal,
                    min: -1,
                    max: 1,
                    bipolar: true,
                    valueLabel: bipolarVal.toStringAsFixed(1),
                    leftLabel: 'L',
                    rightLabel: 'R',
                    onChanged: (double v) => setState(() => bipolarVal = v),
                  ),
                ],
              );
            },
          ),
        ),
      );

      expect(find.text('Volume'), findsOneWidget);
      expect(find.text('40%'), findsOneWidget);
      expect(find.text('Balance'), findsOneWidget);
      expect(find.text('L'), findsOneWidget);
      expect(find.text('R'), findsOneWidget);

      await tester.drag(find.byType(Slider).first, const Offset(100, 0));
      await tester.pumpAndSettle();
      expect(standardVal, greaterThan(0.4));

      await tester.drag(find.byType(Slider).last, const Offset(-80, 0));
      await tester.pumpAndSettle();
      expect(bipolarVal, lessThan(0.0));
    });
  });

  group('OxwaldTextField', () {
    testWidgets('supports text entry, clear button, obscureText toggle, errorText, and mono', (
      WidgetTester tester,
    ) async {
      final TextEditingController controller = TextEditingController();
      addTearDown(controller.dispose);
      String latestValue = '';

      await tester.pumpWidget(
        _wrap(
          Column(
            children: <Widget>[
              OxwaldTextField(
                controller: controller,
                label: 'API Key',
                optionalLabel: 'Optional',
                hintText: 'ox_live_...',
                prefixIcon: Icons.key_rounded,
                showClearButton: true,
                mono: true,
                errorText: 'Invalid key format',
                onChanged: (String value) => latestValue = value,
              ),
              const SizedBox(height: 12),
              const OxwaldTextField(
                label: 'Password',
                obscureText: true,
                helperText: 'At least 12 characters',
              ),
            ],
          ),
        ),
      );

      expect(find.text('API Key'), findsOneWidget);
      expect(find.text('Optional'), findsOneWidget);
      expect(find.text('Invalid key format'), findsOneWidget);
      expect(find.text('At least 12 characters'), findsOneWidget);
      // Clear button hidden while empty.
      expect(find.byIcon(Icons.close_rounded), findsNothing);

      await tester.enterText(find.byType(TextField).first, 'ox_live_12345');
      await tester.pump();
      expect(latestValue, 'ox_live_12345');
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pump();
      expect(controller.text, isEmpty);
      expect(latestValue, isEmpty);

      // Obscure toggle switches from visibility_off_outlined to visibility_outlined.
      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
      TextField passwordField = tester.widget<TextField>(find.byType(TextField).last);
      expect(passwordField.obscureText, isTrue);

      await tester.tap(find.byIcon(Icons.visibility_off_outlined));
      await tester.pump();
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
      passwordField = tester.widget<TextField>(find.byType(TextField).last);
      expect(passwordField.obscureText, isFalse);
    });
  });

  group('OxwaldChip, OxwaldPill, OxwaldBadge & OxwaldProgressBar', () {
    testWidgets('renders status widgets and handles chip tap & progress bar thresholds', (
      WidgetTester tester,
    ) async {
      int chipTaps = 0;

      for (final bool light in const <bool>[false, true]) {
        await tester.pumpWidget(
          _wrap(
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    OxwaldChip(
                      label: 'Active',
                      selected: true,
                      icon: Icons.filter_list_rounded,
                      count: 12,
                      onTap: () => chipTaps++,
                    ),
                    const OxwaldPill(
                      label: 'Healthy',
                      tone: OxwaldTone.ok,
                      showDot: true,
                    ),
                    const OxwaldPill(
                      label: 'v1.4',
                      tone: OxwaldTone.info,
                      icon: Icons.tag_rounded,
                      mono: true,
                      compact: true,
                    ),
                    const OxwaldBadge(label: '99+', tone: OxwaldTone.danger),
                  ],
                ),
                const SizedBox(height: 12),
                const OxwaldProgressBar(
                  value: 0.5,
                  secondaryValue: 0.25,
                  label: 'Storage',
                  valueText: '75%',
                ),
                const SizedBox(height: 8),
                const OxwaldProgressBar(
                  value: 0.85,
                  autoThresholdColors: true,
                ),
                const SizedBox(height: 8),
                const OxwaldProgressBar(
                  value: 0.98,
                  autoThresholdColors: true,
                ),
              ],
            ),
            light: light,
          ),
        );

        expect(find.text('Active'), findsOneWidget);
        expect(find.text('12'), findsOneWidget);
        expect(find.text('Healthy'), findsOneWidget);
        expect(find.text('v1.4'), findsOneWidget);
        expect(find.text('99+'), findsOneWidget);
        expect(find.text('Storage'), findsOneWidget);
        expect(find.text('75%'), findsOneWidget);
      }

      await tester.tap(find.text('Active'));
      await tester.pump();
      expect(chipTaps, 1);
    });
  });

  group('OxwaldEmptyState, OxwaldBanner, OxwaldErrorBanner, OxwaldSkeleton & OxwaldToast', () {
    testWidgets('renders empty state, banners, skeleton, and triggers callbacks', (
      WidgetTester tester,
    ) async {
      int bannerAction = 0;
      int bannerDismiss = 0;
      int retryCount = 0;

      await tester.pumpWidget(
        _wrap(
          Column(
            children: <Widget>[
              OxwaldEmptyState(
                icon: Icons.inbox_outlined,
                title: 'No items yet',
                description: 'Create your first entry to get started.',
                action: OxwaldButton(label: 'Create', onPressed: () {}),
              ),
              OxwaldBanner(
                title: 'Heads up',
                message: 'Background sync is paused.',
                tone: OxwaldTone.warn,
                actionLabel: 'Resume',
                onAction: () => bannerAction++,
                onDismiss: () => bannerDismiss++,
              ),
              OxwaldErrorBanner(
                title: 'Sync failed',
                message: 'Connection timed out.',
                onRetry: () => retryCount++,
              ),
              const OxwaldSkeleton(width: 120, height: 16, animate: false),
            ],
          ),
        ),
      );

      expect(find.text('No items yet'), findsOneWidget);
      expect(find.text('Heads up'), findsOneWidget);
      expect(find.text('Sync failed'), findsOneWidget);

      await tester.tap(find.text('Resume'));
      await tester.pump();
      expect(bannerAction, 1);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pump();
      expect(bannerDismiss, 1);

      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(retryCount, 1);
    });

    testWidgets('OxwaldToast.show displays message, triggers action, and auto-dismisses', (
      WidgetTester tester,
    ) async {
      int undoTaps = 0;

      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (BuildContext context) {
              return OxwaldButton(
                label: 'Show Toast',
                onPressed: () {
                  OxwaldToast.show(
                    context,
                    message: 'Item archived',
                    tone: OxwaldTone.ok,
                    actionLabel: 'Undo',
                    onAction: () => undoTaps++,
                    duration: const Duration(milliseconds: 500),
                  );
                },
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Show Toast'));
      await tester.pumpAndSettle();
      expect(find.text('Item archived'), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(undoTaps, 1);
      expect(find.text('Item archived'), findsNothing);

      // Show again and let it auto-dismiss via timer.
      await tester.tap(find.text('Show Toast'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text('Item archived'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(find.text('Item archived'), findsNothing);
    });
  });

  group('OxwaldStackedBarChart, OxwaldMetricTile, OxwaldTable, OxwaldQrCard & OxwaldFingerprintBox', () {
    testWidgets('renders chart, metric tile, table (rows + empty), QR card, and fingerprint box', (
      WidgetTester tester,
    ) async {
      int metricTaps = 0;
      int? tappedRow;
      int fpCopies = 0;

      await tester.pumpWidget(
        _wrap(
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const OxwaldStackedBarChart(
                series: <OxwaldBarSeries>[
                  OxwaldBarSeries(label: 'Audio', color: Color(0xFF5EEAD4)),
                  OxwaldBarSeries(label: 'Video', color: Color(0xFFA79BFF)),
                ],
                groups: <OxwaldBarGroup>[
                  OxwaldBarGroup(label: 'Mon', values: <double>[12, 8]),
                  OxwaldBarGroup(label: 'Tue', values: <double>[18, 4]),
                ],
              ),
              const SizedBox(height: 12),
              OxwaldMetricTile(
                label: 'Active peers',
                value: '1,284',
                delta: '+12%',
                subtitle: 'Last 24 hours',
                icon: Icons.hub_rounded,
                onTap: () => metricTaps++,
              ),
              const SizedBox(height: 12),
              OxwaldTable(
                columns: const <OxwaldTableColumn>[
                  OxwaldTableColumn(label: 'Name', flex: 2),
                  OxwaldTableColumn(
                    label: 'Size',
                    width: 80,
                    alignment: Alignment.centerRight,
                  ),
                ],
                rows: const <List<Widget>>[
                  <Widget>[Text('archive.tar.gz'), Text('42 MB')],
                  <Widget>[Text('backup.sql'), Text('128 MB')],
                ],
                selectedIndex: 0,
                onRowTap: (int idx) => tappedRow = idx,
              ),
              const SizedBox(height: 12),
              const OxwaldTable(
                columns: <OxwaldTableColumn>[
                  OxwaldTableColumn(label: 'File'),
                ],
                rows: <List<Widget>>[],
                emptyWidget: Text('Custom Empty Table'),
              ),
              const SizedBox(height: 12),
              const OxwaldQrCard(
                title: 'Pair Device',
                caption: 'Scan with OxwaldId mobile',
                code: 'OXW-8821-K9',
                qrWidget: SizedBox(width: 96, height: 96),
              ),
              const SizedBox(height: 12),
              OxwaldFingerprintBox(
                label: 'Public key fingerprint',
                fingerprint: 'SHA256:9f86d081884c7d659a2feaa0c55ad015',
                onCopy: () => fpCopies++,
              ),
            ],
          ),
        ),
      );

      expect(find.text('Audio'), findsOneWidget);
      expect(find.text('Video'), findsOneWidget);
      expect(find.text('Active peers'), findsOneWidget);
      expect(find.text('1,284'), findsOneWidget);
      expect(find.text('+12%'), findsOneWidget);
      expect(find.text('NAME'), findsOneWidget);
      expect(find.text('archive.tar.gz'), findsOneWidget);
      expect(find.text('Custom Empty Table'), findsOneWidget);
      expect(find.text('Pair Device'), findsOneWidget);
      expect(find.text('OXW-8821-K9'), findsOneWidget);
      expect(find.text('PUBLIC KEY FINGERPRINT'), findsOneWidget);

      await tester.tap(find.text('Active peers'));
      await tester.pump();
      expect(metricTaps, 1);

      await tester.tap(find.text('backup.sql'));
      await tester.pump();
      expect(tappedRow, 1);

      await tester.ensureVisible(find.byIcon(Icons.copy_rounded).last);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.copy_rounded).last);
      await tester.pump();
      expect(fpCopies, 1);
      // Advance past the 2s copied-state reset timer.
      await tester.pump(const Duration(seconds: 3));
    });
  });
}
