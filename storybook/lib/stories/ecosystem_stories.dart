// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:oxwald_design/oxwald_design.dart';

import '../storybook_state.dart';
import '../widgets/knobs.dart';

/// Interactive story for [OxwaldSsoButton].
class SsoButtonStory extends StatefulWidget {
  const SsoButtonStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<SsoButtonStory> createState() => _SsoButtonStoryState();
}

class _SsoButtonStoryState extends State<SsoButtonStory> {
  String _label = 'Sign in with OxwaldId';
  bool _oneClick = false;
  String _userName = 'Alexey Petrov';
  String _userSubtitle = 'alexey@oxwald.app';
  bool _isLoading = false;
  bool _enabled = true;
  bool _expand = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldSsoButton',
      description:
          'Branded "Sign in with OxwaldId" CTA supporting standard SSO and 1-click "Continue as <user>" flows.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: OxwaldSsoButton(
          label: _label,
          userName: _oneClick ? _userName : null,
          userSubtitle:
              _oneClick && _userSubtitle.isNotEmpty ? _userSubtitle : null,
          isLoading: _isLoading,
          expand: _expand,
          onPressed: _enabled ? () {} : null,
        ),
      ),
      knobs: <Widget>[
        KnobBool(
          label: '1-Click mode (userName)',
          value: _oneClick,
          onChanged: (bool v) => setState(() => _oneClick = v),
        ),
        KnobText(
          label: 'label (standard mode)',
          value: _label,
          shortSample: 'Sign in with OxwaldId',
          longSample:
              'Authenticate with your encrypted OxwaldId single sign-on key',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobText(
          label: 'userName (1-click)',
          value: _userName,
          shortSample: 'Alexey Petrov',
          longSample: 'Alexander Konstantinovich Volkov',
          onChanged: (String v) => setState(() => _userName = v),
        ),
        KnobText(
          label: 'userSubtitle',
          value: _userSubtitle,
          shortSample: 'alexey@oxwald.app',
          longSample: 'alexander.volkov@enterprise.oxwald.app',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _userSubtitle = v),
        ),
        KnobBool(
          label: 'isLoading',
          value: _isLoading,
          onChanged: (bool v) => setState(() => _isLoading = v),
        ),
        KnobBool(
          label: 'enabled',
          value: _enabled,
          onChanged: (bool v) => setState(() => _enabled = v),
        ),
        KnobBool(
          label: 'expand',
          value: _expand,
          onChanged: (bool v) => setState(() => _expand = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldContextSwitcher].
class ContextSwitcherStory extends StatefulWidget {
  const ContextSwitcherStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<ContextSwitcherStory> createState() => _ContextSwitcherStoryState();
}

class _ContextSwitcherStoryState extends State<ContextSwitcherStory> {
  String _selectedId = 'personal';
  bool _compact = false;
  bool _showManage = true;

  static const List<OxwaldContextItem> _items = <OxwaldContextItem>[
    OxwaldContextItem(
      id: 'personal',
      name: 'Personal',
      kind: OxwaldContextKind.personal,
      subtitle: 'alexey@oxwald.app',
    ),
    OxwaldContextItem(
      id: 'family',
      name: 'Home Media',
      kind: OxwaldContextKind.family,
      memberCount: 4,
    ),
    OxwaldContextItem(
      id: 'team_core',
      name: 'Oxwald Core',
      kind: OxwaldContextKind.team,
      subtitle: 'Engineering',
      memberCount: 12,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldContextSwitcher',
      description:
          'Personal / Family / Team workspace selector that opens an OxwaldAdaptiveModal picker.',
      preview: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: OxwaldContextSwitcher(
          items: _items,
          selectedId: _selectedId,
          compact: _compact,
          onSelected: (OxwaldContextItem item) =>
              setState(() => _selectedId = item.id),
          onManageContexts: _showManage ? () {} : null,
        ),
      ),
      knobs: <Widget>[
        KnobEnum<String>(
          label: 'selectedId',
          values: const <String>['personal', 'family', 'team_core'],
          selected: _selectedId,
          labelOf: (String id) => id,
          onChanged: (String v) => setState(() => _selectedId = v),
        ),
        KnobBool(
          label: 'compact',
          value: _compact,
          onChanged: (bool v) => setState(() => _compact = v),
        ),
        KnobBool(
          label: 'onManageContexts footer',
          value: _showManage,
          onChanged: (bool v) => setState(() => _showManage = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldAppIcon].
class AppIconStory extends StatefulWidget {
  const AppIconStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<AppIconStory> createState() => _AppIconStoryState();
}

class _AppIconStoryState extends State<AppIconStory> {
  OxwaldAppIconSize _size = OxwaldAppIconSize.lg;
  String _badgeText = '';
  bool _showBadgeDot = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldAppIcon',
      description:
          'Branded squircle app icon container with dark/light gradient substrate, accent glow, and optional badge.',
      preview: Wrap(
        spacing: OxwaldSpacing.s20,
        runSpacing: OxwaldSpacing.s16,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          OxwaldAppIcon(
            icon: Icons.vpn_key_rounded,
            size: _size,
            badgeText: _badgeText.isEmpty ? null : _badgeText,
            showBadgeDot: _showBadgeDot,
            semanticLabel: 'Active app icon',
          ),
          OxwaldAppIcon(
            icon: Icons.play_arrow_rounded,
            accentColor: OxwaldAccents.player.accent,
            size: _size,
          ),
          OxwaldAppIcon(
            icon: Icons.restaurant_rounded,
            accentColor: OxwaldAccents.food.accent,
            size: _size,
          ),
          OxwaldAppIcon(
            icon: Icons.chat_bubble_rounded,
            accentColor: OxwaldAccents.chat.accent,
            size: _size,
          ),
        ],
      ),
      knobs: <Widget>[
        KnobEnum<OxwaldAppIconSize>(
          label: 'size',
          values: OxwaldAppIconSize.values,
          selected: _size,
          labelOf: (OxwaldAppIconSize s) =>
              '${s.name} (${s.dimension.toInt()}px)',
          onChanged: (OxwaldAppIconSize v) => setState(() => _size = v),
        ),
        KnobText(
          label: 'badgeText',
          value: _badgeText,
          shortSample: '3',
          longSample: '99+',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _badgeText = v),
        ),
        KnobBool(
          label: 'showBadgeDot',
          value: _showBadgeDot,
          onChanged: (bool v) => setState(() => _showBadgeDot = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldUpdateBanner].
class UpdateBannerStory extends StatefulWidget {
  const UpdateBannerStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<UpdateBannerStory> createState() => _UpdateBannerStoryState();
}

class _UpdateBannerStoryState extends State<UpdateBannerStory> {
  String _version = '2.4.0';
  String _message = '';
  bool _isUpdating = false;
  bool _dismissible = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldUpdateBanner',
      description:
          'Accent-tinted notification bar announcing an available application update with inline progress state.',
      centerPreview: false,
      preview: OxwaldUpdateBanner(
        version: _version,
        message: _message.isEmpty ? null : _message,
        isUpdating: _isUpdating,
        onUpdate: () => setState(() => _isUpdating = true),
        onDismiss: _dismissible ? () {} : null,
      ),
      knobs: <Widget>[
        KnobText(
          label: 'version',
          value: _version,
          shortSample: '2.4.0',
          longSample: '2.4.0-rc.1+build.4829',
          onChanged: (String v) => setState(() => _version = v),
        ),
        KnobText(
          label: 'custom message (optional)',
          value: _message,
          shortSample: 'New release ready',
          longSample:
              'Version 2.4.0 is downloaded and ready to install on restart',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _message = v),
        ),
        KnobBool(
          label: 'isUpdating',
          value: _isUpdating,
          onChanged: (bool v) => setState(() => _isUpdating = v),
        ),
        KnobBool(
          label: 'onDismiss',
          value: _dismissible,
          onChanged: (bool v) => setState(() => _dismissible = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldOfflineBanner].
class OfflineBannerStory extends StatefulWidget {
  const OfflineBannerStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<OfflineBannerStory> createState() => _OfflineBannerStoryState();
}

class _OfflineBannerStoryState extends State<OfflineBannerStory> {
  String _label = 'Offline mode (cached session)';
  double _pendingCount = 4;
  bool _compact = false;
  bool _showRetry = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldOfflineBanner',
      description:
          'Warning pill indicating offline cached-session mode with pending-sync counter and retry button.',
      centerPreview: _compact,
      preview: OxwaldOfflineBanner(
        label: _label,
        pendingCount: _pendingCount.round() > 0 ? _pendingCount.round() : null,
        compact: _compact,
        onRetry: _showRetry ? () {} : null,
      ),
      knobs: <Widget>[
        KnobText(
          label: 'label',
          value: _label,
          shortSample: 'Offline mode',
          longSample:
              'Offline mode (cached session — changes will sync automatically)',
          onChanged: (String v) => setState(() => _label = v),
        ),
        KnobSlider(
          label: 'pendingCount',
          value: _pendingCount,
          min: 0,
          max: 25,
          divisions: 25,
          valueLabel: '${_pendingCount.round()}',
          onChanged: (double v) => setState(() => _pendingCount = v),
        ),
        KnobBool(
          label: 'compact',
          value: _compact,
          onChanged: (bool v) => setState(() => _compact = v),
        ),
        KnobBool(
          label: 'onRetry',
          value: _showRetry,
          onChanged: (bool v) => setState(() => _showRetry = v),
        ),
      ],
    );
  }
}

/// Interactive story for [OxwaldDropzoneOverlay].
class DropzoneOverlayStory extends StatefulWidget {
  const DropzoneOverlayStory({super.key, required this.state});

  final StorybookState state;

  @override
  State<DropzoneOverlayStory> createState() => _DropzoneOverlayStoryState();
}

class _DropzoneOverlayStoryState extends State<DropzoneOverlayStory> {
  bool _isVisible = true;
  bool _isAllowed = true;
  String _title = 'Drop media files to import';
  String _subtitle = 'Release anywhere in the window to add to your queue';
  bool _showExtensions = true;

  @override
  Widget build(BuildContext context) {
    return WidgetStoryFrame(
      state: widget.state,
      title: 'OxwaldDropzoneOverlay',
      description:
          'Animated blurred drag-and-drop overlay with dashed border, extension chips, and allowed/rejected tone.',
      fillPreview: true,
      previewHeight: 340,
      preview: OxwaldDropzoneOverlay(
        isVisible: _isVisible,
        isAllowed: _isAllowed,
        title: _title,
        subtitle: _subtitle.isEmpty ? null : _subtitle,
        acceptedExtensions: _showExtensions
            ? const <String>['.flac', '.mp3', '.epub', '.torrent']
            : const <String>[],
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(OxwaldSpacing.s24),
            child: OxwaldCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text('Underlying Workspace Content', style: context.oxText.titleMedium),
                  const SizedBox(height: OxwaldSpacing.s8),
                  Text(
                    'Toggle isVisible below to reveal or hide the dropzone overlay.',
                    style: context.oxText.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      knobs: <Widget>[
        KnobBool(
          label: 'isVisible',
          value: _isVisible,
          onChanged: (bool v) => setState(() => _isVisible = v),
        ),
        KnobBool(
          label: 'isAllowed',
          subtitle: 'Switches between accent and danger styling',
          value: _isAllowed,
          onChanged: (bool v) => setState(() => _isAllowed = v),
        ),
        KnobText(
          label: 'title',
          value: _title,
          shortSample: 'Drop files here',
          longSample: 'Drop supported audio or book archives into Oxwald library',
          onChanged: (String v) => setState(() => _title = v),
        ),
        KnobText(
          label: 'subtitle',
          value: _subtitle,
          shortSample: 'Release to upload',
          longSample:
              'Files are verified locally and encrypted before syncing to your cluster.',
          allowEmpty: true,
          onChanged: (String v) => setState(() => _subtitle = v),
        ),
        KnobBool(
          label: 'acceptedExtensions',
          value: _showExtensions,
          onChanged: (bool v) => setState(() => _showExtensions = v),
        ),
      ],
    );
  }
}
