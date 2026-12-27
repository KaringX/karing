// ignore_for_file: unused_catch_stack

import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:karing/screens/widgets/text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:karing/app/modules/biz.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/runtime/return_result.dart';
import 'package:karing/app/utils/clash_api.dart';
import 'package:karing/app/utils/network_utils.dart';
import 'package:karing/app/utils/singbox_config_builder.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/text_field.dart';
import 'package:tuple/tuple.dart';

class _DetectValue {
  const _DetectValue(this.text, {this.canCopyDiagnostic = false});

  final String text;
  final bool canCopyDiagnostic;
}

class DiversionRuleDetectScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "DiversionRuleDetectScreen");
  }

  const DiversionRuleDetectScreen({super.key});

  @override
  State<DiversionRuleDetectScreen> createState() =>
      _DiversionRuleDetectScreenState();
}

class _DiversionRuleDetectScreenState
    extends LasyRenderingState<DiversionRuleDetectScreen> {
  final _textControllerHost = TextEditingController();
  final _resultScrollController = ScrollController();

  bool _checking = false;
  String _domain = "";
  final ValueNotifier<String> _encoded = ValueNotifier<String>("");
  final ValueNotifier<_DetectValue> _rule = ValueNotifier(_DetectValue(""));
  final ValueNotifier<String> _chain = ValueNotifier<String>("");
  final ValueNotifier<_DetectValue> _ruleset = ValueNotifier(_DetectValue(""));

  @override
  void initState() {
    super.initState();
    _domain = SettingManager.getConfig().ui.diversionRuleDetectDomain;
    _textControllerHost.value = TextEditingValue(text: _domain);
  }

  @override
  void dispose() {
    _resultScrollController.dispose();
    super.dispose();
    if (_domain.isNotEmpty &&
        _domain != SettingManager.getConfig().ui.diversionRuleDetectDomain) {
      SettingManager.getConfig().ui.diversionRuleDetectDomain = _domain;
      SettingManager.save();
    }
  }

  Future<bool> startVPN() async {
    return await Biz.startOrRestartIfDirtyVPN(
      context,
      "DiversionRuleDetectScreen",
    );
  }

  String getTagName(String tag) {
    final tcontext = Translations.of(context);
    if (tag == kOutboundTagUrltest) {
      return tcontext.outboundRuleMode.urltest;
    } else if (tag == kOutboundTagDirect) {
      return tcontext.outboundRuleMode.direct;
    } else if (tag == kOutboundTagBlock) {
      return tcontext.outboundRuleMode.block;
    }
    return tag;
  }

  Map<String, dynamic> decodeDataFromDnsQueryWithDefaultRouter(
    String jsondata,
  ) {
    final tcontext = Translations.of(context);
    Map<String, dynamic> data = jsonDecode(jsondata);
    String tag = data["tag"] ?? "";
    switch (tag) {
      case kDnsTagResolver:
        data["tag"] = tcontext.SettingsScreen.dnsTypeResolver;
        break;
      case kDnsTagOutbound:
        data["tag"] = tcontext.SettingsScreen.dnsTypeOutbound;
        break;
      case kDnsTagDirect:
        data["tag"] = tcontext.SettingsScreen.dnsTypeDirect;
        break;
      case kDnsTagProxy:
        data["tag"] = tcontext.SettingsScreen.dnsTypeProxy;
        break;
      case kDnsTagBlock:
        data["tag"] = "block";
        break;
    }
    return data;
  }

  String getChain(List<String> chain) {
    if (chain.isEmpty) {
      return "";
    }
    for (var i = 0; i < chain.length; i++) {
      chain[i] = getTagName(chain[i]);
    }
    if (chain.length >= 2) {
      return "${chain[0]} -> ${chain[chain.length - 1]}";
    }
    return chain[0];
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
                      tcontext.DiversionRuleDetectScreen.title,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: ThemeConfig.kFontWeightTitle,
                        fontSize: ThemeConfig.kFontSizeTitle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 50),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
                  child: Column(
                    children: [
                      TextFieldEx(
                        controller: _textControllerHost,
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        decoration: const InputDecoration(
                          labelText: "Domain",
                          hintText: "Domain",
                          prefixIcon: Icon(Icons.edit_note_outlined),
                        ),
                      ),
                      const SizedBox(height: 10),
                      !_checking
                          ? SizedBox(
                              height: 45.0,
                              child: ElevatedButton(
                                child: Text(tcontext.meta.detect),
                                onPressed: () async {
                                  onPressCheck();
                                },
                              ),
                            )
                          : const SizedBox(
                              width: 45,
                              height: 45,
                              child: RepaintBoundary(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: SingleChildScrollView(
                          controller: _resultScrollController,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: InkWell(
                                      onTap: () async {
                                        try {
                                          await Clipboard.setData(
                                            ClipboardData(text: _encoded.value),
                                          );
                                        } catch (e) {}
                                      },
                                      child: Text("Domain"),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 2,
                                    child: ValueListenableBuilder<String>(
                                      builder: _encoded.value != _domain
                                          ? _buildWithValueBlue
                                          : _buildWithValue,
                                      valueListenable: _encoded,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      t.DiversionRuleDetectScreen.rule,
                                    ),
                                  ),
                                  Flexible(
                                    flex: 2,
                                    child: ValueListenableBuilder<_DetectValue>(
                                      builder: _buildWithDetectValue,
                                      valueListenable: _rule,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      t.DiversionRuleDetectScreen.outbound,
                                    ),
                                  ),
                                  Flexible(
                                    flex: 2,
                                    child: ValueListenableBuilder<String>(
                                      builder: _buildWithValue,
                                      valueListenable: _chain,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(child: Text("Rule Set:")),
                                  Flexible(
                                    flex: 2,
                                    child: ValueListenableBuilder<_DetectValue>(
                                      builder: _buildWithDetectValue,
                                      valueListenable: _ruleset,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              FutureBuilder(
                                future: ClashApi.getRemoteRulesetsStates(
                                  SettingManager.getConfig().proxy.controlPort,
                                ),
                                builder:
                                    (
                                      BuildContext context,
                                      AsyncSnapshot<
                                        ReturnResult<
                                          Tuple2<
                                            Map<String, DateTime>,
                                            Map<String, String>
                                          >
                                        >
                                      >
                                      snapshot,
                                    ) {
                                      if (!snapshot.hasData ||
                                          snapshot.data == null ||
                                          snapshot.data!.data == null) {
                                        return SizedBox.shrink();
                                      }
                                      List<Widget> widgets = [];
                                      final data = snapshot.data!.data!;
                                      final exist = data.item1;
                                      var fetchErr = data.item2;

                                      exist.forEach((key, value) {
                                        var settings =
                                            SettingManager.getConfig();
                                        var updateTime = DateFormat(
                                          "yyyy-MM-dd HH:mm:ss",
                                          settings.languageTag,
                                        ).format(value);
                                        widgets.add(
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                flex: 1,
                                                child: Text(key),
                                              ),
                                              Flexible(
                                                flex: 1,
                                                child: Text(updateTime),
                                              ),
                                            ],
                                          ),
                                        );
                                        widgets.add(const SizedBox(height: 10));
                                        widgets.add(
                                          const Divider(
                                            height: 1,
                                            thickness: 0.3,
                                          ),
                                        );
                                      });
                                      fetchErr.forEach((key, value) {
                                        widgets.add(
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                flex: 1,
                                                child: Text(key),
                                              ),
                                              Flexible(
                                                flex: 1,
                                                child: _buildCopyableDiagnostic(
                                                  value,
                                                  plainText: true,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                        widgets.add(const SizedBox(height: 10));
                                        widgets.add(
                                          const Divider(
                                            height: 1,
                                            thickness: 0.3,
                                          ),
                                        );
                                      });
                                      return Column(children: [...widgets]);
                                    },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onPressCheck() async {
    if (!mounted) {
      return;
    }
    if (_resultScrollController.hasClients) {
      _resultScrollController.jumpTo(0);
    }

    final tcontext = Translations.of(context);
    _encoded.value = "";
    _rule.value = const _DetectValue("");
    _chain.value = "";
    _ruleset.value = const _DetectValue("");
    var domain = _textControllerHost.text.toString().trim();
    if (!NetworkUtils.isDomain(domain, false)) {
      DialogUtils.showAlertDialog(
        context,
        tcontext.NetCheckScreen.invalidDomain,
        showCopy: true,
      );
      return;
    }
    _domain = domain;
    _encoded.value = NetworkUtils.getRealDomain(_domain) ?? _domain;
    bool ok = await startVPN();
    if (!ok) {
      return;
    }
    _checking = true;
    setState(() {});
    String ip = "";
    var setting = SettingManager.getConfig();
    if (!setting.novice && setting.dns.enableInboundDomainResolve) {
      final resultDns = await ClashApi.dnsQueryWithDefaultRouter(
        SettingManager.getConfig().proxy.controlPort,
        _encoded.value,
        setting.ipStrategy.name,
      );
      if (resultDns.error == null) {
        var config = jsonDecode(resultDns.data!.item2);
        if (config != null) {
          List addr = config["addr"] ?? [];
          //var dns = config["tag"];
          if (addr.isNotEmpty) {
            ip = addr[0] as String;
          }
        }
      }
    }

    final outboundResult = await ClashApi.outboundQuery(
      setting.proxy.controlPort,
      _encoded.value,
      ip,
    );

    if (outboundResult.error == null) {
      try {
        Map<String, dynamic> data = jsonDecode(outboundResult.data!.item2);
        String err = data["err"] ?? "";
        if (err.isEmpty) {
          String rule = data["rule"] ?? "";
          String rulechain = "";

          if (data["chain"] != null) {
            List<String> chain = [];
            for (var i in data["chain"]) {
              chain.add(i);
            }
            rulechain = getChain(chain);
          }
          _rule.value = _DetectValue(rule);
          _chain.value = rulechain;
        } else {
          _rule.value = _DetectValue(err, canCopyDiagnostic: true);
          _chain.value = "";
        }
      } catch (err, stacktrace) {
        _rule.value = _DetectValue(err.toString(), canCopyDiagnostic: true);
        _chain.value = "";
      }
    } else {
      _rule.value = _DetectValue(
        outboundResult.error!.message,
        canCopyDiagnostic: true,
      );
      _chain.value = "";
    }

    var result = await ClashApi.getRemoteRulesetsCount(
      setting.proxy.controlPort,
    );
    if (!mounted) {
      return;
    }

    if (result.error == null) {
      final tcontext = Translations.of(context);

      final statuses = StringBuffer();
      result.data!.forEach((key, value) {
        if (value == 0) {
          statuses.write(
            "$key: ${tcontext.NetCheckScreen.remoteRulesetsDownloadNotOk}\n",
          );
        }
      });
      _ruleset.value = statuses.isEmpty
          ? _DetectValue(tcontext.NetCheckScreen.remoteRulesetsDownloadOk)
          : _DetectValue(statuses.toString(), canCopyDiagnostic: true);
    } else {
      _ruleset.value = _DetectValue(
        result.error!.message,
        canCopyDiagnostic: true,
      );
    }

    _checking = false;

    setState(() {});
  }

  Widget _buildWithDetectValue(
    BuildContext context,
    _DetectValue value,
    Widget? child,
  ) {
    if (!value.canCopyDiagnostic) {
      return _buildWithValue(context, value.text, child);
    }
    return SizedBox(width: 200, child: _buildCopyableDiagnostic(value.text));
  }

  Widget _buildCopyableDiagnostic(String message, {bool plainText = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (plainText)
          Text(message)
        else
          EmojiText(
            message,
            style: TextStyle(fontSize: ThemeConfig.kFontSizeListSubItem),
          ),
        TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            minimumSize: const Size(48, 48),
            alignment: Alignment.centerLeft,
          ),
          onPressed: () async {
            try {
              await Clipboard.setData(ClipboardData(text: message));
            } catch (e) {}
          },
          child: Text(
            Translations.of(context).meta.copy,
            semanticsLabel: '${Translations.of(context).meta.copy}: $message',
          ),
        ),
      ],
    );
  }

  Widget _buildWithValue(BuildContext context, String value, Widget? child) {
    return SizedBox(
      width: 200,
      child: EmojiText(
        value,
        style: TextStyle(fontSize: ThemeConfig.kFontSizeListSubItem),
      ),
    );
  }

  Widget _buildWithValueBlue(
    BuildContext context,
    String value,
    Widget? child,
  ) {
    return SizedBox(
      width: 200,
      child: EmojiText(
        value,
        style: TextStyle(
          fontSize: ThemeConfig.kFontSizeListSubItem,
          color: Colors.blue,
        ),
      ),
    );
  }
}
