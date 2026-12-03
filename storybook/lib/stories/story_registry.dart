// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../storybook_state.dart';
import 'button_stories.dart';
import 'card_list_stories.dart';
import 'ecosystem_stories.dart';
import 'input_stories.dart';
import 'layout_stories.dart';
import 'status_chart_stories.dart';
import 'token_stories.dart';

/// Descriptor for a single Storybook catalog item.
@immutable
class StoryEntry {
  const StoryEntry({
    required this.id,
    required this.title,
    required this.section,
    required this.icon,
    required this.isToken,
    required this.builder,
  });

  final String id;
  final String title;
  final String section;
  final IconData icon;
  final bool isToken;
  final Widget Function(BuildContext context, StorybookState state) builder;
}

/// Ordered group of stories shown in the sidebar.
@immutable
class StorySection {
  const StorySection({
    required this.title,
    required this.entries,
  });

  final String title;
  final List<StoryEntry> entries;
}

/// Canonical catalog covering all design tokens and 100% of public widgets.
final List<StorySection> storybookSections = <StorySection>[
  StorySection(
    title: 'Tokens',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'tokens_colors',
        title: 'Colors',
        section: 'Tokens',
        icon: Icons.palette_outlined,
        isToken: true,
        builder: (_, _) => const ColorsTokenStory(),
      ),
      StoryEntry(
        id: 'tokens_accents',
        title: 'Accents',
        section: 'Tokens',
        icon: Icons.color_lens_outlined,
        isToken: true,
        builder: (_, StorybookState state) => AccentsTokenStory(state: state),
      ),
      StoryEntry(
        id: 'tokens_typography',
        title: 'Typography',
        section: 'Tokens',
        icon: Icons.text_fields_rounded,
        isToken: true,
        builder: (_, _) => const TypographyTokenStory(),
      ),
      StoryEntry(
        id: 'tokens_spacing',
        title: 'Spacing & Sizes',
        section: 'Tokens',
        icon: Icons.straighten_rounded,
        isToken: true,
        builder: (_, _) => const SpacingSizesTokenStory(),
      ),
      StoryEntry(
        id: 'tokens_radii',
        title: 'Radii & Motion',
        section: 'Tokens',
        icon: Icons.rounded_corner_rounded,
        isToken: true,
        builder: (_, _) => const RadiiMotionTokenStory(),
      ),
    ],
  ),
  StorySection(
    title: 'Layout',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'widget_scaffold',
        title: 'OxwaldScaffold',
        section: 'Layout',
        icon: Icons.view_sidebar_outlined,
        isToken: false,
        builder: (_, StorybookState state) => ScaffoldStory(state: state),
      ),
      StoryEntry(
        id: 'widget_modal',
        title: 'OxwaldAdaptiveModal',
        section: 'Layout',
        icon: Icons.web_asset_rounded,
        isToken: false,
        builder: (_, StorybookState state) => AdaptiveModalStory(state: state),
      ),
    ],
  ),
  StorySection(
    title: 'Buttons',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'widget_button',
        title: 'OxwaldButton',
        section: 'Buttons',
        icon: Icons.smart_button_rounded,
        isToken: false,
        builder: (_, StorybookState state) => ButtonStory(state: state),
      ),
      StoryEntry(
        id: 'widget_icon_button',
        title: 'OxwaldIconButton',
        section: 'Buttons',
        icon: Icons.touch_app_outlined,
        isToken: false,
        builder: (_, StorybookState state) => IconButtonStory(state: state),
      ),
      StoryEntry(
        id: 'widget_kbd',
        title: 'OxwaldKbd',
        section: 'Buttons',
        icon: Icons.keyboard_outlined,
        isToken: false,
        builder: (_, StorybookState state) => KbdStory(state: state),
      ),
    ],
  ),
  StorySection(
    title: 'Inputs & Controls',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'widget_text_field',
        title: 'OxwaldTextField',
        section: 'Inputs & Controls',
        icon: Icons.edit_note_rounded,
        isToken: false,
        builder: (_, StorybookState state) => TextFieldStory(state: state),
      ),
      StoryEntry(
        id: 'widget_switch',
        title: 'OxwaldSwitch',
        section: 'Inputs & Controls',
        icon: Icons.toggle_on_outlined,
        isToken: false,
        builder: (_, StorybookState state) => SwitchStory(state: state),
      ),
      StoryEntry(
        id: 'widget_checkbox',
        title: 'OxwaldCheckbox',
        section: 'Inputs & Controls',
        icon: Icons.check_box_outlined,
        isToken: false,
        builder: (_, StorybookState state) => CheckboxStory(state: state),
      ),
      StoryEntry(
        id: 'widget_segmented',
        title: 'OxwaldSegmentedControl',
        section: 'Inputs & Controls',
        icon: Icons.view_week_outlined,
        isToken: false,
        builder: (_, StorybookState state) =>
            SegmentedControlStory(state: state),
      ),
      StoryEntry(
        id: 'widget_slider',
        title: 'OxwaldSliderRow',
        section: 'Inputs & Controls',
        icon: Icons.tune_rounded,
        isToken: false,
        builder: (_, StorybookState state) => SliderRowStory(state: state),
      ),
    ],
  ),
  StorySection(
    title: 'Cards & Lists',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'widget_card',
        title: 'OxwaldCard',
        section: 'Cards & Lists',
        icon: Icons.crop_landscape_rounded,
        isToken: false,
        builder: (_, StorybookState state) => CardStory(state: state),
      ),
      StoryEntry(
        id: 'widget_grouped_list',
        title: 'OxwaldGroupedList',
        section: 'Cards & Lists',
        icon: Icons.list_alt_rounded,
        isToken: false,
        builder: (_, StorybookState state) => GroupedListStory(state: state),
      ),
      StoryEntry(
        id: 'widget_section_stat',
        title: 'OxwaldSectionHeader & StatRow',
        section: 'Cards & Lists',
        icon: Icons.table_rows_outlined,
        isToken: false,
        builder: (_, StorybookState state) => SectionStatStory(state: state),
      ),
      StoryEntry(
        id: 'widget_table',
        title: 'OxwaldTable',
        section: 'Cards & Lists',
        icon: Icons.grid_on_rounded,
        isToken: false,
        builder: (_, StorybookState state) => TableStory(state: state),
      ),
    ],
  ),
  StorySection(
    title: 'Status & Charts',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'widget_chip',
        title: 'OxwaldChip',
        section: 'Status & Charts',
        icon: Icons.label_outline_rounded,
        isToken: false,
        builder: (_, StorybookState state) => ChipStory(state: state),
      ),
      StoryEntry(
        id: 'widget_pill',
        title: 'OxwaldPill',
        section: 'Status & Charts',
        icon: Icons.fiber_manual_record_outlined,
        isToken: false,
        builder: (_, StorybookState state) => PillStory(state: state),
      ),
      StoryEntry(
        id: 'widget_badge',
        title: 'OxwaldBadge',
        section: 'Status & Charts',
        icon: Icons.mark_chat_unread_outlined,
        isToken: false,
        builder: (_, StorybookState state) => BadgeStory(state: state),
      ),
      StoryEntry(
        id: 'widget_progress',
        title: 'OxwaldProgressBar',
        section: 'Status & Charts',
        icon: Icons.linear_scale_rounded,
        isToken: false,
        builder: (_, StorybookState state) => ProgressBarStory(state: state),
      ),
      StoryEntry(
        id: 'widget_empty',
        title: 'OxwaldEmptyState',
        section: 'Status & Charts',
        icon: Icons.inbox_outlined,
        isToken: false,
        builder: (_, StorybookState state) => EmptyStateStory(state: state),
      ),
      StoryEntry(
        id: 'widget_banner',
        title: 'OxwaldBanner & ErrorBanner',
        section: 'Status & Charts',
        icon: Icons.campaign_outlined,
        isToken: false,
        builder: (_, StorybookState state) => BannerStory(state: state),
      ),
      StoryEntry(
        id: 'widget_skeleton',
        title: 'OxwaldSkeleton',
        section: 'Status & Charts',
        icon: Icons.blur_linear_rounded,
        isToken: false,
        builder: (_, StorybookState state) => SkeletonStory(state: state),
      ),
      StoryEntry(
        id: 'widget_toast',
        title: 'OxwaldToast',
        section: 'Status & Charts',
        icon: Icons.announcement_outlined,
        isToken: false,
        builder: (_, StorybookState state) => ToastStory(state: state),
      ),
      StoryEntry(
        id: 'widget_chart',
        title: 'OxwaldStackedBarChart',
        section: 'Status & Charts',
        icon: Icons.bar_chart_rounded,
        isToken: false,
        builder: (_, StorybookState state) =>
            StackedBarChartStory(state: state),
      ),
      StoryEntry(
        id: 'widget_metric',
        title: 'OxwaldMetricTile',
        section: 'Status & Charts',
        icon: Icons.analytics_outlined,
        isToken: false,
        builder: (_, StorybookState state) => MetricTileStory(state: state),
      ),
      StoryEntry(
        id: 'widget_qr_fp',
        title: 'OxwaldQrCard & FingerprintBox',
        section: 'Status & Charts',
        icon: Icons.qr_code_rounded,
        isToken: false,
        builder: (_, StorybookState state) => QrFingerprintStory(state: state),
      ),
    ],
  ),
  StorySection(
    title: 'Ecosystem',
    entries: <StoryEntry>[
      StoryEntry(
        id: 'widget_sso',
        title: 'OxwaldSsoButton',
        section: 'Ecosystem',
        icon: Icons.vpn_key_outlined,
        isToken: false,
        builder: (_, StorybookState state) => SsoButtonStory(state: state),
      ),
      StoryEntry(
        id: 'widget_context_switcher',
        title: 'OxwaldContextSwitcher',
        section: 'Ecosystem',
        icon: Icons.swap_horiz_rounded,
        isToken: false,
        builder: (_, StorybookState state) =>
            ContextSwitcherStory(state: state),
      ),
      StoryEntry(
        id: 'widget_app_icon',
        title: 'OxwaldAppIcon',
        section: 'Ecosystem',
        icon: Icons.apps_rounded,
        isToken: false,
        builder: (_, StorybookState state) => AppIconStory(state: state),
      ),
      StoryEntry(
        id: 'widget_update_banner',
        title: 'OxwaldUpdateBanner',
        section: 'Ecosystem',
        icon: Icons.system_update_alt_rounded,
        isToken: false,
        builder: (_, StorybookState state) => UpdateBannerStory(state: state),
      ),
      StoryEntry(
        id: 'widget_offline_banner',
        title: 'OxwaldOfflineBanner',
        section: 'Ecosystem',
        icon: Icons.cloud_off_rounded,
        isToken: false,
        builder: (_, StorybookState state) => OfflineBannerStory(state: state),
      ),
      StoryEntry(
        id: 'widget_dropzone',
        title: 'OxwaldDropzoneOverlay',
        section: 'Ecosystem',
        icon: Icons.upload_file_rounded,
        isToken: false,
        builder: (_, StorybookState state) =>
            DropzoneOverlayStory(state: state),
      ),
    ],
  ),
];

/// Looks up a [StoryEntry] by [id], falling back to the first entry.
StoryEntry findStoryById(String id) {
  for (final StorySection section in storybookSections) {
    for (final StoryEntry entry in section.entries) {
      if (entry.id == id) {
        return entry;
      }
    }
  }
  return storybookSections.first.entries.first;
}
