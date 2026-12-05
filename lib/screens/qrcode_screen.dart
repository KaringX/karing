// ignore_for_file: empty_catches

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:karing/app/utils/file_utils.dart';
import 'package:karing/app/utils/path_utils.dart';
import 'package:karing/app/utils/qrcode_utils.dart';
import 'package:karing/app/utils/share_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/webview_helper.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:path/path.dart' as path;
import 'package:share_plus/share_plus.dart';

class QrcodeScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "QrcodeScreen");
  }

  final String title;
  final String content;
  final void Function()? callback;
  const QrcodeScreen({
    super.key,
    this.title = "",
    required this.content,
    this.callback,
  });

  @override
  State<QrcodeScreen> createState() => _QrcodeScreenState();
}

class _QrcodeScreenState extends LasyRenderingState<QrcodeScreen> {
  String _content = "";
  Image? _image;
  Uri? _url;
  @override
  void initState() {
    super.initState();
    _content = widget.content;
    _image = QrcodeUtils.toImage(_content).data;

    if (_content.startsWith("http://") || _content.startsWith("https://")) {
      _url = Uri.tryParse(_content);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);

    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.zero, child: AppBar()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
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
                      child: Icon(Icons.arrow_back_ios_outlined, size: 26),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      widget.title.isEmpty
                          ? tcontext.meta.qrcode
                          : widget.title,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: ThemeConfig.kFontWeightTitle,
                        fontSize: ThemeConfig.kFontSizeTitle,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      if (_url != null) ...[
                        InkWell(
                          onTap: () async {
                            if (widget.callback != null) {
                              widget.callback!();
                            } else {
                              await WebviewHelper.loadUrl(
                                context,
                                _content,
                                "qrcode",
                              );
                            }
                          },
                          child: Tooltip(
                            message: tcontext.meta.openUrl,
                            child: SizedBox(
                              width: 50,
                              height: 30,
                              child: Icon(Icons.open_in_new_outlined, size: 26),
                            ),
                          ),
                        ),
                      ],
                      InkWell(
                        onTap: () async {
                          try {
                            await Clipboard.setData(
                              ClipboardData(text: _content),
                            );
                          } catch (e) {}
                        },
                        child: Tooltip(
                          message: tcontext.meta.copyUrl,
                          child: SizedBox(
                            width: 50,
                            height: 30,
                            child: Icon(Icons.copy, size: 26),
                          ),
                        ),
                      ),

                      if (_image != null && ShareUtils.support()) ...[
                        InkWell(
                          onTap: () async {
                            _shareQrcode();
                          },
                          child: Tooltip(
                            message: tcontext.meta.qrcodeShare,
                            child: SizedBox(
                              width: 50,
                              height: 30,
                              child: Icon(Icons.share, size: 26),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                          child:
                              _image ??
                              Text(
                                tcontext.meta.qrcodeTooLong,
                                style: const TextStyle(
                                  fontWeight: ThemeConfig.kFontWeightTitle,
                                  fontSize: ThemeConfig.kFontSizeTitle,
                                  color: Colors.red,
                                ),
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                      child: Text(
                        _content,
                        maxLines: 3,
                        style: const TextStyle(
                          fontSize: ThemeConfig.kFontSizeListSubItem,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _shareQrcode() async {
    String savePath = path.join(await PathUtils.cacheDir(), 'qrcode_share.png');
    await FileUtils.deletePath(savePath);
    await QrcodeUtils.saveAsImage(_content, savePath);
    if (!context.mounted) {
      return;
    }
    try {
      final box = context.findRenderObject() as RenderBox?;
      final rect = box != null
          ? box.localToGlobal(Offset.zero) & box.size
          : null;
      await SharePlus.instance.share(
        ShareParams(files: [XFile(savePath)], sharePositionOrigin: rect),
      );
    } catch (err, stacktrace) {
      if (!context.mounted) {
        return;
      }
      DialogUtils.showExceptionDialog(context, err, stacktrace);
    }
  }
}
