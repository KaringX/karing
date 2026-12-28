import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Highlights only the current match; normal text selection remains independent.
class FileSearchTextController extends TextEditingController {
  TextRange? _match;

  void highlight(TextRange? match) {
    if (_match == match) return;
    _match = match;
    notifyListeners();
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final match = _match;
    final value = text;
    if (match == null || !match.isValid || match.end > value.length) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    final color = Theme.of(context).colorScheme.primary;
    return TextSpan(
      style: style,
      children: [
        TextSpan(text: value.substring(0, match.start)),
        TextSpan(
          text: value.substring(match.start, match.end),
          // Background spans paint over Flutter's selection highlight. An
          // underline stays visible without hiding a normal user selection.
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline,
            decorationColor: color,
            decorationThickness: 2,
          ),
        ),
        TextSpan(text: value.substring(match.end)),
      ],
    );
  }
}

/// Searches exactly [controller]'s displayed text, not the backing file.
class FileContentSearchViewer extends StatefulWidget {
  const FileContentSearchViewer({
    super.key,
    required this.controller,
    required this.scrollController,
    required this.searchLabel,
    required this.previousLabel,
    required this.nextLabel,
    required this.noMatchesLabel,
    required this.matchNumberLabel,
    required this.caseSensitiveLabel,
    required this.loadingLabel,
    this.isLoading = false,
    required this.textStyle,
  });

  final FileSearchTextController controller;
  final ScrollController scrollController;
  final String searchLabel;
  final String previousLabel;
  final String nextLabel;
  final String noMatchesLabel;
  final String Function(int) matchNumberLabel;
  final String caseSensitiveLabel;
  final String loadingLabel;
  final bool isLoading;
  final TextStyle textStyle;

  @override
  State<FileContentSearchViewer> createState() =>
      _FileContentSearchViewerState();
}

class _FileContentSearchViewerState extends State<FileContentSearchViewer> {
  final _query = TextEditingController();
  final _viewerKey = GlobalKey();
  Timer? _debounce;
  late String _lastText;
  int? _match;
  int _ordinal = 0;
  int? _totalMatches;
  bool _searched = false;
  int _revision = 0;
  bool _contentChangedWhileLoading = false;

  @override
  void initState() {
    super.initState();
    _lastText = widget.controller.text;
    widget.controller.addListener(_contentChanged);
  }

  @override
  void didUpdateWidget(covariant FileContentSearchViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_contentChanged);
      oldWidget.controller.highlight(null);
      _lastText = widget.controller.text;
      widget.controller.addListener(_contentChanged);
      _scheduleSearch();
    }
    if (oldWidget.isLoading != widget.isLoading) {
      if (widget.isLoading) {
        _debounce?.cancel();
        _revision++;
      } else if (_contentChangedWhileLoading ||
          (!_searched && _query.text.isNotEmpty)) {
        _contentChangedWhileLoading = false;
        _scheduleSearch();
      }
    }
  }

  void _contentChanged() {
    // Selection and highlight notifications must not reset the search.
    if (_lastText == widget.controller.text) return;
    _lastText = widget.controller.text;
    if (widget.isLoading) {
      _contentChangedWhileLoading = true;
      return;
    }
    _scheduleSearch();
  }

  void _scheduleSearch() {
    _debounce?.cancel();
    _revision++;
    _match = null;
    _ordinal = 0;
    _totalMatches = null;
    _searched = false;
    widget.controller.highlight(null);
    if (mounted) setState(() {});
    if (_query.text.isEmpty || widget.isLoading) return;
    // Avoid a full scan on every keystroke; no list of match offsets is stored.
    _debounce = Timer(const Duration(milliseconds: 180), _findFirst);
  }

  void _findFirst() {
    if (!mounted || widget.isLoading || _query.text.isEmpty) return;
    _setMatch(widget.controller.text.indexOf(_query.text), 1);
  }

  void _move(bool forward) {
    _debounce?.cancel();
    final query = _query.text;
    if (query.isEmpty || widget.isLoading) return;
    final text = widget.controller.text;
    final current = _match;
    int index;
    int ordinal;
    if (current == null) {
      index = forward ? text.indexOf(query) : text.lastIndexOf(query);
      ordinal = forward || index < 0 ? 1 : _countMatches(text, query);
    } else if (forward) {
      index = text.indexOf(query, current + 1);
      if (index < 0) {
        _totalMatches = _ordinal;
        index = text.indexOf(query);
        ordinal = 1;
      } else {
        ordinal = _ordinal + 1;
      }
    } else {
      index = current == 0 ? -1 : text.lastIndexOf(query, current - 1);
      if (index < 0) {
        index = text.lastIndexOf(query);
        ordinal = _totalMatches ??= _countMatches(text, query);
      } else {
        ordinal = _ordinal - 1;
      }
    }
    _setMatch(index, ordinal);
  }

  // Only needed once per search when wrapping backwards before reaching the
  // end. Normal navigation updates the ordinal in constant time.
  int _countMatches(String text, String query) {
    var count = 0;
    var from = 0;
    while (true) {
      final found = text.indexOf(query, from);
      if (found < 0) return count;
      count++;
      from = found + 1; // Overlapping matches count too.
    }
  }

  void _setMatch(int index, int ordinal) {
    final revision = ++_revision;
    setState(() {
      _searched = true;
      _match = index < 0 ? null : index;
      _ordinal = index < 0 ? 0 : ordinal;
    });
    widget.controller.highlight(
      index < 0
          ? null
          : TextRange(start: index, end: index + _query.text.length),
    );
    if (index < 0) return;
    // A TextField scrolls its own EditableText, not an outer scrollable.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || revision != _revision) return;
      EditableTextState? editable;
      void visit(Element element) {
        if (element is StatefulElement && element.state is EditableTextState) {
          editable = element.state as EditableTextState;
        } else if (editable == null) {
          element.visitChildren(visit);
        }
      }

      _viewerKey.currentContext?.visitChildElements(visit);
      editable?.bringIntoView(TextPosition(offset: index));
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _revision++;
    widget.controller.removeListener(_contentChanged);
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.isLoading
        ? widget.loadingLabel
        : !_searched
        ? null
        : _match == null
        ? widget.noMatchesLabel
        : widget.matchNumberLabel(_ordinal);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  key: const ValueKey('file-search-query'),
                  controller: _query,
                  autocorrect: false,
                  enableSuggestions: false,
                  textCapitalization: TextCapitalization.none,
                  textInputAction: TextInputAction.search,
                  onEditingComplete: () {},
                  decoration: InputDecoration(
                    labelText:
                        '${widget.searchLabel} (${widget.caseSensitiveLabel})',
                    hintText: widget.caseSensitiveLabel,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    prefixIcon: const Icon(Icons.search_outlined),
                    suffixIcon: IconButton(
                      tooltip: MaterialLocalizations.of(context)
                          .clearButtonTooltip,
                      icon: const Icon(Icons.clear_outlined),
                      onPressed: _query.text.isEmpty
                          ? null
                          : () {
                              _query.clear();
                              _scheduleSearch();
                            },
                    ),
                  ),
                  onChanged: (_) => _scheduleSearch(),
                  onSubmitted: (_) => _move(true),
                ),
              ),
              IconButton(
                tooltip: widget.previousLabel,
                onPressed: widget.isLoading || _match == null
                    ? null
                    : () => _move(false),
                icon: const Icon(Icons.keyboard_arrow_up),
              ),
              IconButton(
                tooltip: widget.nextLabel,
                onPressed: widget.isLoading || _match == null
                    ? null
                    : () => _move(true),
                icon: const Icon(Icons.keyboard_arrow_down),
              ),
            ],
          ),
        ),
        if (status != null)
          Semantics(
            liveRegion: true,
            label: status,
            child: ExcludeSemantics(
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    status,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            child: TextField(
              key: _viewerKey,
              readOnly: true,
              expands: true,
              maxLines: null,
              minLines: null,
              controller: widget.controller,
              scrollController: widget.scrollController,
              style: widget.textStyle,
            ),
          ),
        ),
      ],
    );
  }
}
