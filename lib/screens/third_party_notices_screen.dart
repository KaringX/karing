import 'package:flutter/services.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:material_ui/material_ui.dart';

/// An adaptive About entry: its full, explicitly partial label must not be clipped.
class ThirdPartyNoticesEntry extends StatelessWidget {
  const ThirdPartyNoticesEntry({
    super.key,
    required this.label,
    required this.onTap,
  });
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );
}

// Stable asset paths and proper names are separate from localized UI copy.
const _additionalDocuments = <({String title, String asset})>[
  (title: 'Karing — LICENSE.md', asset: 'LICENSE.md'),
  (title: 'GNU GPL 3.0', asset: 'assets/licenses/GPL-3.0.txt'),
  (title: 'CC BY 4.0', asset: 'assets/licenses/CC-BY-4.0.txt'),
  (
    title: 'Three.js r185 — MIT',
    asset: 'assets/licenses/three.js-r185-MIT.txt',
  ),
  (
    title: 'core-js 3.6.5 — MIT',
    asset: 'assets/licenses/core-js-3.6.5-MIT.txt',
  ),
  (title: 'Karing / Zashboard — SOURCES', asset: 'assets/licenses/SOURCES.txt'),
  (
    title: 'Noto Color Emoji / Noto Color Emoji Flags — SIL OFL 1.1',
    asset: 'assets/licenses/Noto-Emoji-OFL-1.1.txt',
  ),
];

/// An explicitly partial view of the notices already bundled with the app.
class ThirdPartyNoticesScreen extends LasyRenderingStatefulWidget {
  const ThirdPartyNoticesScreen({
    super.key,
    required this.title,
    required this.scope,
    required this.registryLabel,
    required this.zashboardLabel,
    required this.loadError,
  }) : localized = false;

  /// Resolve copy in the route's own build so an open route follows locale changes.
  const ThirdPartyNoticesScreen.localized({super.key})
    : title = '',
      scope = '',
      registryLabel = '',
      zashboardLabel = '',
      loadError = '',
      localized = true;

  final bool localized;
  final String title;
  final String scope;
  final String registryLabel;
  final String zashboardLabel;
  final String loadError;
  @override
  State<ThirdPartyNoticesScreen> createState() =>
      _ThirdPartyNoticesScreenState();
}

class _ThirdPartyNoticesScreenState
    extends LasyRenderingState<ThirdPartyNoticesScreen> {
  @override
  Widget build(BuildContext context) {
    final labels = widget.localized
        ? Translations.of(context).AboutScreen
        : null;
    final title = labels?.thirdPartyNotices ?? widget.title;
    final scope = labels?.thirdPartyNoticesScope ?? widget.scope;
    final registryLabel =
        labels?.flutterLicenseRegistry ?? widget.registryLabel;
    final zashboardLabel =
        labels?.zashboardAttribution ?? widget.zashboardLabel;
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ),
          Padding(padding: const EdgeInsets.all(16), child: Text(scope)),
          ListTile(
            title: Text(registryLabel),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              final navigator = Navigator.of(context);
              final themes = InheritedTheme.capture(
                from: context,
                to: navigator.context,
              );
              navigator.push(
                MaterialPageRoute<void>(
                  settings: const RouteSettings(
                    name: 'ThirdPartyLicenseRegistry',
                  ),
                  builder: (_) => themes.wrap(const _TrackedLicensePage()),
                ),
              );
            },
          ),
          ListTile(
            title: Text(zashboardLabel),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                settings: const RouteSettings(name: 'ZashboardAttribution'),
                builder: (_) => _BundledNoticeScreen(
                  title: zashboardLabel,
                  asset: 'assets/zashboard/THIRD_PARTY_NOTICES.md',
                  loadError: widget.loadError,
                  localized: widget.localized,
                ),
              ),
            ),
          ),
          for (final document in _additionalDocuments)
            ListTile(
              title: Text(document.title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  settings: RouteSettings(name: document.asset),
                  builder: (_) => _BundledNoticeScreen(
                    title: document.title,
                    asset: document.asset,
                    loadError: widget.loadError,
                    localized: widget.localized,
                    localizedTitle: false,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Remains in the project lifecycle stack while LicensePage's own detail routes
// are displayed, so the underlying About/notices pages stay inactive.
class _TrackedLicensePage extends LasyRenderingStatefulWidget {
  const _TrackedLicensePage();
  @override
  State<_TrackedLicensePage> createState() => _TrackedLicensePageState();
}

class _TrackedLicensePageState extends LasyRenderingState<_TrackedLicensePage> {
  @override
  Widget build(BuildContext context) =>
      const LicensePage(applicationName: 'Karing');
}

class _BundledNoticeScreen extends LasyRenderingStatefulWidget {
  const _BundledNoticeScreen({
    required this.title,
    required this.asset,
    required this.loadError,
    required this.localized,
    this.localizedTitle = true,
  });
  final bool localized;
  final bool localizedTitle;
  final String title;
  final String asset;
  final String loadError;
  @override
  State<_BundledNoticeScreen> createState() => _BundledNoticeScreenState();
}

class _BundledNoticeScreenState
    extends LasyRenderingState<_BundledNoticeScreen> {
  final ScrollController _scroll = ScrollController();
  final FocusNode _bodyFocus = FocusNode(debugLabel: 'notice scroll');
  final FocusNode _backFocus = FocusNode(debugLabel: 'notice back');
  late final FocusNode _textFocus = FocusNode(
    debugLabel: 'notice selectable text',
    onKeyEvent: _handleKey,
  );
  AssetBundle? _bundle;
  late Future<String> _noticeFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bundle = DefaultAssetBundle.of(context);
    if (_bundle != bundle) {
      _bundle = bundle;
      _noticeFuture = bundle.loadString(widget.asset);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _bodyFocus.dispose();
    _backFocus.dispose();
    _textFocus.dispose();
    super.dispose();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent)
      return KeyEventResult.ignored;
    // Let modified arrows retain the editor's keyboard selection behavior.
    final keyboard = HardwareKeyboard.instance;
    if (node == _textFocus &&
        (keyboard.isShiftPressed ||
            keyboard.isControlPressed ||
            keyboard.isAltPressed ||
            keyboard.isMetaPressed)) {
      return KeyEventResult.ignored;
    }
    final direction = event.logicalKey == LogicalKeyboardKey.arrowDown
        ? 1
        : event.logicalKey == LogicalKeyboardKey.arrowUp
        ? -1
        : 0;
    if (direction == 0 || !_scroll.hasClients || !node.hasPrimaryFocus)
      return KeyEventResult.ignored;
    final position = _scroll.position;
    if (direction < 0 && position.pixels <= position.minScrollExtent) {
      _backFocus.requestFocus();
      return KeyEventResult.handled;
    }
    if (direction > 0 && position.pixels >= position.maxScrollExtent) {
      return KeyEventResult.ignored;
    }
    _scroll.jumpTo(
      (position.pixels + direction * 120).clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      ),
    );
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final labels = widget.localized
        ? Translations.of(context).AboutScreen
        : null;
    final title = widget.localizedTitle
        ? labels?.zashboardAttribution ?? widget.title
        : widget.title;
    final error = labels?.noticeLoadError ?? widget.loadError;
    return Scaffold(
      appBar: AppBar(
        leading: Focus(
          canRequestFocus: false,
          onKeyEvent: (node, event) {
            if ((event is KeyDownEvent || event is KeyRepeatEvent) &&
                event.logicalKey == LogicalKeyboardKey.arrowDown &&
                _bodyFocus.context != null) {
              _bodyFocus.requestFocus();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: IconButton(
            focusNode: _backFocus,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            icon: const BackButtonIcon(),
            onPressed: () => Navigator.maybePop(context),
          ),
        ),
      ),
      body: FutureBuilder<String>(
        future: _noticeFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(error),
                ],
              ),
            );
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());
          return Focus(
            autofocus: true,
            focusNode: _bodyFocus,
            onKeyEvent: _handleKey,
            child: Scrollbar(
              controller: _scroll,
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (widget.asset ==
                        'assets/licenses/Noto-Emoji-OFL-1.1.txt') ...[
                      const Text(
                        'Noto Color Emoji / Noto Color Emoji Flags — '
                        'Copyright 2022 Google Inc. (font metadata). '
                        'The source font binaries are not byte-identical to '
                        'the published builds referenced by their metadata; '
                        'their exact build and transformation chain is unknown. '
                        'See SOURCES for the source paths and limitations.',
                      ),
                      const SizedBox(height: 16),
                    ],
                    SelectableText(snapshot.data!, focusNode: _textFocus),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
