// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oxwald_design/oxwald_design.dart';

Future<void> _pumpGolden(
  WidgetTester tester, {
  required Size size,
  required ThemeData theme,
  required Widget child,
  OxwaldDensityMode density = OxwaldDensityMode.desktop,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: OxwaldDensity(
        mode: density,
        child: child,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Widget _buildButtonShowcase() {
  return Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const OxwaldSectionHeader(title: 'Variants'),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              for (final OxwaldButtonVariant variant
                  in OxwaldButtonVariant.values)
                OxwaldButton(
                  label: variant.name,
                  variant: variant,
                  icon: Icons.bolt_rounded,
                  onPressed: () {},
                ),
              const OxwaldButton(
                label: 'disabled',
                onPressed: null,
              ),
            ],
          ),
          const SizedBox(height: 24),
          const OxwaldSectionHeader(title: 'Sizes & Kbd'),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              OxwaldButton(
                label: 'Small',
                size: OxwaldButtonSize.sm,
                onPressed: () {},
              ),
              OxwaldButton(
                label: 'Medium',
                size: OxwaldButtonSize.md,
                trailing: const OxwaldKbd(label: '⌘K'),
                onPressed: () {},
              ),
              OxwaldButton(
                label: 'Large',
                size: OxwaldButtonSize.lg,
                icon: Icons.rocket_launch_rounded,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildCardShowcase() {
  return const Scaffold(
    body: Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          OxwaldCard(
            variant: OxwaldCardVariant.filled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                OxwaldSectionHeader(title: 'Filled Card'),
                OxwaldStatRow(label: 'Status', value: 'Operational'),
                SizedBox(height: 8),
                OxwaldStatRow(label: 'Latency', value: '12 ms', mono: true),
              ],
            ),
          ),
          SizedBox(height: 16),
          OxwaldCard(
            variant: OxwaldCardVariant.inset,
            child: OxwaldStatRow(
              label: 'Inset Surface',
              value: 'Cached',
              mono: true,
            ),
          ),
          SizedBox(height: 16),
          OxwaldCard(
            variant: OxwaldCardVariant.accent,
            child: OxwaldStatRow(
              label: 'Accent Surface',
              value: 'Pro Plan',
            ),
          ),
          SizedBox(height: 16),
          OxwaldCard(
            variant: OxwaldCardVariant.filled,
            selected: true,
            child: OxwaldStatRow(
              label: 'Selected Card',
              value: 'Active',
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildGroupedListShowcase() {
  return Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: OxwaldGroupedList(
        header: 'Account & Sync',
        footer: 'Changes apply immediately across connected Oxwald apps.',
        children: <Widget>[
          OxwaldListTile(
            leading: const OxwaldIconTile(
              icon: Icons.vpn_key_rounded,
              tone: OxwaldTone.accent,
            ),
            title: 'Passkeys',
            subtitle: 'Hardware & biometric sign-in',
            value: '2 keys',
            showChevron: true,
            onTap: () {},
          ),
          OxwaldListTile(
            leading: const OxwaldIconTile(
              icon: Icons.cloud_done_rounded,
              tone: OxwaldTone.ok,
            ),
            title: 'Background Sync',
            trailing: OxwaldSwitch(
              value: true,
              onChanged: (_) {},
            ),
          ),
          OxwaldListTile(
            leading: const OxwaldIconTile(
              icon: Icons.shield_rounded,
              tone: OxwaldTone.info,
            ),
            title: 'Session Security',
            trailing: const OxwaldPill(
              label: 'Verified',
              tone: OxwaldTone.ok,
              showDot: true,
            ),
            showChevron: true,
            onTap: () {},
          ),
        ],
      ),
    ),
  );
}

const List<OxwaldNavDestination> _scaffoldDestinations = <OxwaldNavDestination>[
  OxwaldNavDestination(
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home_rounded,
  ),
  OxwaldNavDestination(
    label: 'Library',
    icon: Icons.library_music_outlined,
    selectedIcon: Icons.library_music_rounded,
    badgeCount: 3,
  ),
  OxwaldNavDestination(
    label: 'Settings',
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings_rounded,
  ),
];

const List<OxwaldContextItem> _contexts = <OxwaldContextItem>[
  OxwaldContextItem(
    id: 'personal',
    name: 'Alex Personal',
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
    id: 'team',
    name: 'Core Engineering',
    kind: OxwaldContextKind.team,
    subtitle: 'Admin',
    memberCount: 12,
  ),
];

Widget _buildScaffoldShowcase({required bool desktop}) {
  return OxwaldScaffold(
    title: 'Overview',
    destinations: _scaffoldDestinations,
    selectedIndex: 1,
    onDestinationSelected: (_) {},
    sidebarHeader: Builder(
      builder: (BuildContext context) {
        return Row(
          children: <Widget>[
            const OxwaldAppIcon(
              icon: Icons.hub_rounded,
              size: OxwaldAppIconSize.sm,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Oxwald',
                style: context.oxText.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
      },
    ),
    contextSwitcher: OxwaldContextSwitcher(
      items: _contexts,
      selectedId: 'personal',
      compact: !desktop,
      onSelected: (_) {},
    ),
    sidebarFooter: const OxwaldPill(
      label: 'Online',
      tone: OxwaldTone.ok,
      showDot: true,
    ),
    detailPane: desktop
        ? const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                OxwaldSectionHeader(title: 'Inspector'),
                OxwaldCard(
                  variant: OxwaldCardVariant.inset,
                  child: Column(
                    children: <Widget>[
                      OxwaldStatRow(label: 'Nodes', value: '4 active'),
                      SizedBox(height: 8),
                      OxwaldStatRow(label: 'Sync', value: '99.9%', mono: true),
                    ],
                  ),
                ),
              ],
            ),
          )
        : null,
    body: Padding(
      padding: EdgeInsets.all(desktop ? 24 : 16),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OxwaldMetricTile(
            label: 'Synced Items',
            value: '1,428',
            delta: '+8.4%',
            subtitle: 'Updated 2m ago',
            icon: Icons.sync_rounded,
          ),
          SizedBox(height: 16),
          OxwaldProgressBar(
            value: 0.64,
            secondaryValue: 0.16,
            label: 'Storage Quota',
            valueText: '80 GB / 100 GB',
          ),
        ],
      ),
    ),
  );
}

Widget _buildContextSwitcherShowcase() {
  return Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const OxwaldSectionHeader(title: 'Sidebar Switcher'),
          OxwaldContextSwitcher(
            items: _contexts,
            selectedId: 'personal',
            onSelected: (_) {},
          ),
          const SizedBox(height: 16),
          const OxwaldSectionHeader(title: 'Compact Header Switcher'),
          Align(
            alignment: Alignment.centerLeft,
            child: OxwaldContextSwitcher(
              items: _contexts,
              selectedId: 'team',
              compact: true,
              onSelected: (_) {},
            ),
          ),
        ],
      ),
    ),
  );
}

void main() {
  group('Golden tests — OxwaldButton', () {
    testWidgets('buttons id dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(640, 320),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.id),
        child: _buildButtonShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/button_id_dark.png'),
      );
    });

    testWidgets('buttons id light', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(640, 320),
        theme: OxwaldTheme.light(accent: OxwaldAccents.id),
        child: _buildButtonShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/button_id_light.png'),
      );
    });

    testWidgets('buttons player dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(640, 320),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.player),
        child: _buildButtonShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/button_player_dark.png'),
      );
    });
  });

  group('Golden tests — OxwaldCard', () {
    testWidgets('cards id dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(480, 440),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.id),
        child: _buildCardShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/card_id_dark.png'),
      );
    });

    testWidgets('cards player dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(480, 440),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.player),
        child: _buildCardShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/card_player_dark.png'),
      );
    });
  });

  group('Golden tests — OxwaldGroupedList', () {
    testWidgets('grouped list id dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(480, 340),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.id),
        child: _buildGroupedListShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/grouped_list_id_dark.png'),
      );
    });

    testWidgets('grouped list player dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(480, 340),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.player),
        child: _buildGroupedListShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/grouped_list_player_dark.png'),
      );
    });
  });

  group('Golden tests — OxwaldScaffold', () {
    testWidgets('scaffold mobile 390x844 id dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(390, 844),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.id),
        density: OxwaldDensityMode.touch,
        child: _buildScaffoldShowcase(desktop: false),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/scaffold_mobile_id_dark.png'),
      );
    });

    testWidgets('scaffold mobile 390x844 player dark', (
      WidgetTester tester,
    ) async {
      await _pumpGolden(
        tester,
        size: const Size(390, 844),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.player),
        density: OxwaldDensityMode.touch,
        child: _buildScaffoldShowcase(desktop: false),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/scaffold_mobile_player_dark.png'),
      );
    });

    testWidgets('scaffold desktop 1280x800 id dark', (
      WidgetTester tester,
    ) async {
      await _pumpGolden(
        tester,
        size: const Size(1280, 800),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.id),
        density: OxwaldDensityMode.desktop,
        child: _buildScaffoldShowcase(desktop: true),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/scaffold_desktop_id_dark.png'),
      );
    });

    testWidgets('scaffold desktop 1280x800 player dark', (
      WidgetTester tester,
    ) async {
      await _pumpGolden(
        tester,
        size: const Size(1280, 800),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.player),
        density: OxwaldDensityMode.desktop,
        child: _buildScaffoldShowcase(desktop: true),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/scaffold_desktop_player_dark.png'),
      );
    });
  });

  group('Golden tests — OxwaldContextSwitcher', () {
    testWidgets('context switcher id dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(380, 240),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.id),
        child: _buildContextSwitcherShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/context_switcher_id_dark.png'),
      );
    });

    testWidgets('context switcher id light', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(380, 240),
        theme: OxwaldTheme.light(accent: OxwaldAccents.id),
        child: _buildContextSwitcherShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/context_switcher_id_light.png'),
      );
    });

    testWidgets('context switcher player dark', (WidgetTester tester) async {
      await _pumpGolden(
        tester,
        size: const Size(380, 240),
        theme: OxwaldTheme.dark(accent: OxwaldAccents.player),
        child: _buildContextSwitcherShowcase(),
      );
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/context_switcher_player_dark.png'),
      );
    });
  });
}
