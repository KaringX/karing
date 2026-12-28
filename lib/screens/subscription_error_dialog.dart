import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/subscription_error_hint.dart';

/// Shows a privacy-preserving subscription error. The classifier must return
/// a localized, fixed safe hint, never text derived from [rawError].
Future<void> showSubscriptionErrorDialog(
  BuildContext context,
  String rawError, {
  bool isLocalFile = false,
}) async {
  if (!context.mounted) return;
  final translations = Translations.of(context);
  final hint = isLocalFile
      ? translations.meta.addFailed(p: '')
      : subscriptionErrorHint(rawError, translations);
  await showDialog<void>(
    context: context,
    builder: (_) => _SubscriptionErrorDialog(rawError: rawError, hint: hint),
  );
}

class _SubscriptionErrorDialog extends StatefulWidget {
  const _SubscriptionErrorDialog({required this.rawError, required this.hint});

  final String rawError;
  final String hint;

  @override
  State<_SubscriptionErrorDialog> createState() =>
      _SubscriptionErrorDialogState();
}

class _SubscriptionErrorDialogState extends State<_SubscriptionErrorDialog> {
  bool _revealed = false;
  bool _confirming = false;

  Future<void> _confirmReveal() async {
    if (_confirming) return;
    _confirming = true;
    final meta = Translations.of(context).meta;
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => _scrollableDialog(
          content: [Text(meta.subscriptionRevealWarning)],
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(meta.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(meta.ok),
            ),
          ],
        ),
      );
      if (!mounted) return;
      if (confirmed == true) setState(() => _revealed = true);
    } finally {
      _confirming = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final meta = Translations.of(context).meta;
    // The ordinary copy is deliberately constructed exclusively from safe UI
    // strings; it must not use rawError, even after an explicit reveal.
    final safeContent = '${widget.hint}\n\n${meta.subscriptionDetailsHidden}';
    return _scrollableDialog(
      content: [
        Text(widget.hint),
        const SizedBox(height: 12),
        Text(meta.subscriptionDetailsHidden),
        if (_revealed) ...[
          const SizedBox(height: 12),
          SelectableText(widget.rawError),
        ],
      ],
      actions: [
        TextButton(
          onPressed: () => Clipboard.setData(ClipboardData(text: safeContent)),
          child: Text(meta.copy),
        ),
        if (!_revealed)
          TextButton(
            onPressed: _confirmReveal,
            child: Text(meta.subscriptionShowOriginal),
          )
        else
          TextButton(
            onPressed: () =>
                Clipboard.setData(ClipboardData(text: widget.rawError)),
            child: Text(meta.subscriptionCopyOriginal),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(meta.close),
        ),
      ],
    );
  }
}

// AlertDialog's actions slot stays outside its scroll view, even when
// scrollable is true. Put every action inside the same scrollable content so
// neither dialog overflows on small screens or with large text.
Widget _scrollableDialog({
  required List<Widget> content,
  required List<Widget> actions,
}) {
  return AlertDialog(
    scrollable: true,
    content: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ...content,
        const SizedBox(height: 12),
        for (final action in actions)
          Align(alignment: Alignment.centerRight, child: action),
      ],
    ),
  );
}
