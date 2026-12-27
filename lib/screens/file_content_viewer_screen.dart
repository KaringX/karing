// ignore_for_file: empty_catches

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:karing/app/utils/file_utils.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/sentry_utils.dart';
import 'package:karing/app/utils/path_utils.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/app/utils/share_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/widgets/file_content_search_viewer.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/sheet.dart';
import 'package:path/path.dart' as path;
import 'package:share_plus/share_plus.dart';

class FileContentViewerScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "FileContentViewerScreen");
  }

  const FileContentViewerScreen({super.key});

  @override
  State<FileContentViewerScreen> createState() =>
      FileContentViewerScreenState();
}

enum _FileFailureAction { clear, load }

class FileContentViewerScreenState
    extends LasyRenderingState<FileContentViewerScreen>
    with WidgetsBindingObserver {
  final String _tip = t.meta.fileChoose;
  String _fileName = "";
  String _fileSize = "";
  final _editController = FileSearchTextController();
  int _loadRevision = 0;
  bool _isLoading = false;
  final Map<String, Future<void>> _clearing = {};
  final _scrollController = ScrollController();
  final List<(_FileFailureAction, String, Object, StackTrace)> _fileFailures =
      [];
  // The notification is local to the viewer's widget tree, not a Navigator
  // route. It remains behind any covering route (including one removed rather
  // than popped), and failures are removed only by an explicit dismissal.
  final ValueNotifier<int> _fileFailureRevision = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Publish queued failures on resume even if the lazy-rendering parent has
    // deferred its own redraw. No dialog or asynchronous platform call is used.
    if (state == AppLifecycleState.resumed) _fileFailureRevision.value++;
  }

  void _fileFailureChanged() {
    final state = WidgetsBinding.instance.lifecycleState;
    if (state == null || state == AppLifecycleState.resumed) {
      _fileFailureRevision.value++;
    }
  }

  Widget _fileFailureNotice(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _fileFailureRevision,
      builder: (context, _, __) {
        if (_fileFailures.isEmpty) return const SizedBox.shrink();
        final (action, name, error, stack) = _fileFailures.first;
        final strings = Translations.of(context);
        final colors = Theme.of(context).colorScheme;
        return Material(
          color: colors.errorContainer,
          elevation: 4,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 140),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: Semantics(
                      liveRegion: true,
                      child: SelectableText(
                        '${action == _FileFailureAction.clear ? strings.meta.remove : strings.meta.refresh}: ${strings.meta.innerError(p: '$name\n$error')}\n$stack',
                        style: TextStyle(color: colors.onErrorContainer),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  key: const ValueKey('dismiss-file-failure'),
                  tooltip: strings.meta.close,
                  onPressed: () {
                    _fileFailures.removeAt(0);
                    _fileFailureChanged();
                  },
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _recordFileFailure(
    _FileFailureAction action,
    String name,
    Object failure,
    StackTrace stackTrace,
  ) {
    _fileFailures.add((action, name, failure, stackTrace));
    _fileFailureChanged();
    if (action == _FileFailureAction.clear) {
      // Match the previous clear-error diagnostics without adding file names.
      SentryUtils.captureException(
        'showExceptionDialog',
        [],
        failure,
        stackTrace,
      );
      final stack = stackTrace.toString().split("\n").take(5).join("\n");
      Log.w("exception:\n$failure\n\n$stack}");
    }
  }

  Future<void> _loadContent() async {
    final name = _fileName;
    final revision = ++_loadRevision;
    if (name.isEmpty) {
      _isLoading = false;
      setState(() {});
      return;
    }
    _isLoading = true;
    setState(() {});
    try {
      // A refresh started during a clear must not read the pre-clear file.
      await _clearing[name];
      if (!mounted || revision != _loadRevision || name != _fileName) return;
      final filePath = path.join(await PathUtils.profileDir(), name);
      final file = File(filePath);
      final size = name.isNotEmpty && await file.exists()
          ? ProxyConfUtils.convertTrafficToStringDouble(await file.length())
          : "";
      final content = await loadContent(fileName: name);
      if (!mounted || revision != _loadRevision || name != _fileName) return;
      if (_editController.text != content) _editController.text = content;
      _fileSize = size;
      _isLoading = false;
      setState(() {});
    } catch (err, stacktrace) {
      if (!mounted || revision != _loadRevision || name != _fileName) return;
      _isLoading = false;
      setState(() {});
      _recordFileFailure(_FileFailureAction.load, name, err, stacktrace);
    }
  }

  Future<String> loadContent({String? fileName}) async {
    final name = fileName ?? _fileName;
    if (name.isEmpty) return "";
    final filePath = path.join(await PathUtils.profileDir(), name);
    final ext = path.extension(name);
    if (ext == ".db") return "";
    if (ext == ".log") {
      final result = await FileUtils.readAsStringReverse(
        filePath,
        20 * 1024,
        true,
      );
      return result == null ? "" : result.item1;
    }
    final file = File(filePath);
    if (await file.exists()) return await file.readAsString();
    return "";
  }

  Map<String, bool> getFileTupleList() {
    return {
      "": true,
      PathUtils.logFileName(): true,
      PathUtils.serviceLogFileName(): true,
      PathUtils.serviceStdErrorFileName(): true,
      PathUtils.serviceCoreConfigFileName(): true,
      PathUtils.serviceConfigFileName(): true,
      PathUtils.subscribeFileName(): false,
      PathUtils.diversionGroupFileName(): false,
      PathUtils.subscribeUseFileName(): true,
      PathUtils.settingFileName(): true,
      PathUtils.cloudflareWarpFileName(): true,
      PathUtils.remoteConfigFileName(): true,
      PathUtils.remoteISPConfigFileName(): true,
      PathUtils.ispNoticeFileName(): true,
      PathUtils.autoUpdateFileName(): true,
      PathUtils.noticeFileName(): true,
      PathUtils.storageFileName(): true,
      PathUtils.statisticsDBFileName(): false,
      PathUtils.cacheDBFileName(): false,
    };
  }

  List<String> getFileList() {
    List<String> list = [];
    var files = getFileTupleList();
    files.forEach((key, value) {
      list.add(key);
    });

    return list;
  }

  @override
  void dispose() {
    _loadRevision++;
    WidgetsBinding.instance.removeObserver(this);
    _fileFailureRevision.dispose();
    _editController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.zero, child: AppBar()),
      body: SafeArea(
        child: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxHeight < 250;
                // Keep the controls and viewer usable when a keyboard leaves less
                // vertical room than their combined minimum height. In that case
                // the whole screen can scroll instead of overflowing the Column.
                return SingleChildScrollView(
                  child: SizedBox(
                    height: math.max(constraints.maxHeight, 250),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(0, compact ? 0 : 20, 0, 0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () => Navigator.pop(context),
                                child: const SizedBox(
                                  width: 50,
                                  height: 30,
                                  child: Icon(
                                    Icons.arrow_back_ios_outlined,
                                    size: 26,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  tcontext.FileContentViewerScreen.title,
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: ThemeConfig.kFontWeightTitle,
                                    fontSize: ThemeConfig.kFontSizeTitle,
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () async {
                                      onTapMore();
                                    },
                                    child: Tooltip(
                                      message: tcontext.meta.more,
                                      child: const SizedBox(
                                        width: 50,
                                        height: 30,
                                        child: Icon(
                                          Icons.more_vert_outlined,
                                          size: 30,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: compact ? 0 : 10),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: DropdownButton(
                                    isExpanded: true,
                                    hint: Text(_tip),
                                    value: _fileName,
                                    style: TextStyle(
                                      fontSize: ThemeConfig.kFontSizeGroupItem,
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.color,
                                    ),
                                    items: _buildDropButtonList(getFileList()),
                                    onChanged: (String? sel) {
                                      _fileName = sel ?? getFileList().first;
                                      _fileSize = "";
                                      setState(() {});
                                      _editController.clear();
                                      jumpToTop();
                                      _loadContent();
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                InkWell(
                                  onTap: () async {
                                    jumpToTop();
                                  },
                                  child: const SizedBox(
                                    width: 30,
                                    height: 30,
                                    child: Icon(
                                      Icons.arrow_upward_outlined,
                                      size: 30,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                InkWell(
                                  onTap: () async {
                                    jumpToBottom();
                                  },
                                  child: const SizedBox(
                                    width: 30,
                                    height: 30,
                                    child: Icon(
                                      Icons.arrow_downward_outlined,
                                      size: 30,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    _fileSize,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: compact ? 0 : 10),
                          Expanded(
                            child: FileContentSearchViewer(
                              controller: _editController,
                              scrollController: _scrollController,
                              searchLabel: tcontext
                                  .FileContentViewerScreen
                                  .searchInDisplayedContent,
                              previousLabel: tcontext
                                  .FileContentViewerScreen
                                  .previousMatch,
                              nextLabel:
                                  tcontext.FileContentViewerScreen.nextMatch,
                              noMatchesLabel:
                                  tcontext.FileContentViewerScreen.noMatches,
                              matchNumberLabel: (number) =>
                                  tcontext.FileContentViewerScreen.matchNumber(
                                    p: number,
                                  ),
                              caseSensitiveLabel: tcontext
                                  .FileContentViewerScreen
                                  .caseSensitive,
                              loadingLabel: tcontext.meta.loading,
                              isLoading: _isLoading,
                              textStyle: TextStyle(
                                fontSize: ThemeConfig.kFontSizeGroupItem,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _fileFailureNotice(context),
            ),
          ],
        ),
      ),
    );
  }

  void jumpToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.minScrollExtent,
      duration: const Duration(milliseconds: 50),
      curve: Curves.easeOut,
    );
  }

  void jumpToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 50),
      curve: Curves.easeOut,
    );
  }

  void onTapMore() {
    if (_fileName.isEmpty) {
      return;
    }
    String ext = path.extension(_fileName);
    bool canClear = getFileTupleList()[_fileName] == true;
    final tcontext = Translations.of(context);
    List<Widget> widgets = [
      if (ext != ".db") ...[
        ListTile(
          title: Text(tcontext.meta.refresh),
          leading: Icon(Icons.refresh_outlined),
          onTap: () async {
            Navigator.pop(context);
            _loadContent();
          },
        ),
        ListTile(
          title: Text(tcontext.meta.copy),
          leading: Icon(Icons.copy),
          onTap: () async {
            Navigator.pop(context);
            try {
              await Clipboard.setData(
                ClipboardData(text: _editController.text),
              );
            } catch (e) {}
          },
        ),
      ],
      if (ShareUtils.support()) ...[
        ListTile(
          title: Text(tcontext.meta.share),
          leading: Icon(Icons.share_outlined),
          onTap: () async {
            Navigator.pop(context);
            onTapShare();
          },
        ),
      ],
      if (canClear) ...[
        ListTile(
          title: Text(tcontext.meta.remove),
          leading: Icon(Icons.clear_outlined),
          onTap: () async {
            Navigator.pop(context);
            clearContent();
          },
        ),
      ],
    ];

    showSheetWidgets(context: context, widgets: widgets);
  }

  void onTapShare() async {
    final tcontext = Translations.of(context);
    final name = _fileName;
    String filePath = await PathUtils.profileDir();
    if (!mounted || name != _fileName) {
      return;
    }
    filePath = path.join(filePath, name);
    if (!await File(filePath).exists()) {
      if (!mounted) {
        return;
      }
      DialogUtils.showAlertDialog(
        context,
        tcontext.meta.fileNotExist(p: filePath),
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );

      return;
    }
    if (!mounted) {
      return;
    }
    try {
      final box = context.findRenderObject() as RenderBox?;
      final rect = box != null
          ? box.localToGlobal(Offset.zero) & box.size
          : null;
      await SharePlus.instance.share(
        ShareParams(files: [XFile(filePath)], sharePositionOrigin: rect),
      );
    } catch (err, stacktrace) {
      if (!mounted) {
        return;
      }
      DialogUtils.showExceptionDialog(context, err, stacktrace);
    }
  }

  void clearContent() async {
    final tcontext = Translations.of(context);
    final name = _fileName;
    final ext = path.extension(name);

    final del = await DialogUtils.showConfirmDialog(
      context,
      ext == ".log"
          ? tcontext.FileContentViewerScreen.clearFileContent
          : tcontext.FileContentViewerScreen.clearFileContentTips,
    );
    if (del != true || !mounted || name != _fileName) return;
    // Invalidate existing reads and make subsequent reads wait for the write.
    final revision = ++_loadRevision;
    _isLoading = true;
    setState(() {});
    final previousClear = _clearing[name];
    final completed = Completer<void>();
    _clearing[name] = completed.future;
    Object? failure;
    StackTrace? failureStack;
    try {
      await previousClear;
      final filePath = path.join(await PathUtils.profileDir(), name);
      final file = File(filePath);
      if (await file.exists()) await file.writeAsString("", flush: true);
    } catch (err, stacktrace) {
      failure = err;
      failureStack = stacktrace;
    } finally {
      if (identical(_clearing[name], completed.future)) _clearing.remove(name);
      completed.complete();
    }
    if (!mounted) return;
    if (failure != null) {
      // Report the actual failed operation even if a refresh or file switch
      // superseded its display update. Never replace newer displayed content.
      if (name == _fileName && revision == _loadRevision) {
        // The invalidated read may have been the first load.
        unawaited(_loadContent());
      }
      _recordFileFailure(
        _FileFailureAction.clear,
        name,
        failure,
        failureStack!,
      );
      return;
    }
    if (name != _fileName || revision != _loadRevision) return;
    _editController.clear();
    _fileSize = "";
    await _loadContent();
  }

  static List<DropdownMenuItem<String>> _buildDropButtonList(
    List<String> data,
  ) {
    return data.map((String value) {
      return DropdownMenuItem<String>(
        value: value,
        child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
      );
    }).toList();
  }
}
