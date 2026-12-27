import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/utils/network_utils.dart';
import 'package:karing/app/utils/package_manager_android.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/app/utils/ruleset_codes_utils.dart';
import 'package:karing/app/utils/singbox_config_builder.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/listview_multi_parts_builder.dart';
import 'package:karing/screens/multi_select_screen.dart';
import 'package:karing/screens/packageid_multi_select_android_screen.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/theme_define.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/text_field.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:path/path.dart' as path;
import 'package:tuple/tuple.dart';

class DiversionGroupCustomEditOptions {
  bool showLogicOperations = false;
  String? inbound;
  String? ruleSetBuildIn;
  String? ruleSet;
  String? packageName;
  String? packageNameRegex;
  int? userId;
  String? processName;
  String? processPath;
  String? processDir;
  String? domainSuffix;
  String? domain;
  String? domainKeyword;
  String? domainRegex;
  String? ipCidr;
  String? networkType;
  String? network;
  String? wifiSsid;
  String? wifiBssid;
  String? port;
  String? portRange;
  String? protocol;
}

class DiversionGroupCustomEditScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "DiversionGroupCustomEditScreen");
  }

  final String name;
  final DiversionGroupCustomEditOptions options;

  const DiversionGroupCustomEditScreen({
    super.key,
    required this.name,
    required this.options,
  });

  @override
  State<DiversionGroupCustomEditScreen> createState() =>
      _DiversionGroupCustomEditScreenState();
}

enum LogicOperations { or, and }

class _DiversionGroupCustomEditScreenState
    extends LasyRenderingState<DiversionGroupCustomEditScreen> {
  LogicOperations? _logicOperation;
  List<String> _invert = [];
  final List<PackageInfoEx> _installedApps = [];

  final List<ListViewMultiPartsItem> _listViewParts = [];

  final _textControllerLinkInbound = TextEditingController();
  final _textControllerLinkRuleSetBuildIn = TextEditingController();
  final _textControllerLinkRuleSet = TextEditingController();
  final _textControllerLinkPackageName = TextEditingController();
  final _textControllerLinkPackageNameRegex = TextEditingController();
  final _textControllerLinkUserId = TextEditingController();
  final _textControllerLinkProcessName = TextEditingController();
  final _textControllerLinkProcessPath = TextEditingController();
  final _textControllerLinkProcessDir = TextEditingController();

  final _textControllerLinkDomainSuffix = TextEditingController();
  final _textControllerLinkDomain = TextEditingController();
  final _textControllerLinkDomainKeyword = TextEditingController();
  final _textControllerLinkDomainRegex = TextEditingController();
  final _textControllerLinkIpCidr = TextEditingController();

  final _textControllerLinkNetworkType = TextEditingController();
  final _textControllerLinkWifiSsid = TextEditingController();
  final _textControllerLinkWifiBSsid = TextEditingController();
  final _textControllerLinkNetwork = TextEditingController();
  final _textControllerLinkPort = TextEditingController();
  final _textControllerLinkPortRange = TextEditingController();
  final _textControllerLinkProtocol = TextEditingController();

  List<String>? _sitecodes;
  List<String>? _ipcodes;
  List<String>? _aclcodes;

  @override
  void initState() {
    super.initState();

    ServerDiversionGroupItem diversionItem =
        ServerManager.getDiversionCustomGroup();
    for (var group in diversionItem.groups) {
      if (group.name != widget.name) {
        continue;
      }
      _initTextController(group);
      _buildData(group);
      break;
    }
  }

  int sort(Tuple2<String, String> a, Tuple2<String, String> b) {
    return a.item2.compareTo(b.item2);
  }

  void _initTextController(DiversionRulesGroup group) {
    _invert = group.invert;
    if (widget.options.inbound != null) {
      if (group.inbound.isNotEmpty) {
        _textControllerLinkInbound.text = group.inbound.join("\n");
        _textControllerLinkInbound.text += "\n";
      }
      if (widget.options.inbound!.isNotEmpty &&
          !group.inbound.contains(widget.options.inbound!)) {
        _textControllerLinkInbound.text += widget.options.inbound!;
        _textControllerLinkInbound.text += "\n";
      }
    }
    if (widget.options.ruleSetBuildIn != null) {
      if (group.ruleSetBuildIn.isNotEmpty) {
        _textControllerLinkRuleSetBuildIn.text = group.ruleSetBuildIn.join(
          "\n",
        );
        _textControllerLinkRuleSetBuildIn.text += "\n";
      }
      if (widget.options.ruleSetBuildIn!.isNotEmpty &&
          !group.ruleSetBuildIn.contains(widget.options.ruleSetBuildIn!)) {
        _textControllerLinkRuleSetBuildIn.text +=
            widget.options.ruleSetBuildIn!;
        _textControllerLinkRuleSetBuildIn.text += "\n";
      }
    }
    if (widget.options.ruleSet != null) {
      if (group.ruleSet.isNotEmpty) {
        _textControllerLinkRuleSet.text = group.ruleSet.join("\n");
        _textControllerLinkRuleSet.text += "\n";
      }
      if (widget.options.ruleSet!.isNotEmpty &&
          !group.ruleSet.contains(widget.options.ruleSet!)) {
        _textControllerLinkRuleSet.text += widget.options.ruleSet!;
        _textControllerLinkRuleSet.text += "\n";
      }
    }

    if (widget.options.packageName != null) {
      if (group.packageName.isNotEmpty) {
        _textControllerLinkPackageName.text = group.packageName.join("\n");
        _textControllerLinkPackageName.text += "\n";
      }
      if (widget.options.packageName!.isNotEmpty &&
          !group.packageName.contains(widget.options.packageName)) {
        _textControllerLinkPackageName.text += widget.options.packageName!;
        _textControllerLinkPackageName.text += "\n";
      }
    }
    if (widget.options.packageNameRegex != null) {
      if (group.packageNameRegex.isNotEmpty) {
        _textControllerLinkPackageNameRegex.text = group.packageNameRegex.join(
          "\n",
        );
        _textControllerLinkPackageNameRegex.text += "\n";
      }
      if (widget.options.packageNameRegex!.isNotEmpty &&
          !group.packageNameRegex.contains(widget.options.packageNameRegex)) {
        _textControllerLinkPackageNameRegex.text +=
            widget.options.packageNameRegex!;
        _textControllerLinkPackageNameRegex.text += "\n";
      }
    }
    if (widget.options.userId != null) {
      if (group.userId.isNotEmpty) {
        _textControllerLinkUserId.text = group.userId.join("\n");
        _textControllerLinkUserId.text += "\n";
      }
    }

    if (widget.options.processName != null) {
      if (group.processName.isNotEmpty) {
        _textControllerLinkProcessName.text = group.processName.join("\n");
        _textControllerLinkProcessName.text += "\n";
      }
      if (widget.options.processName!.isNotEmpty &&
          !group.processName.contains(widget.options.processName)) {
        _textControllerLinkProcessName.text += widget.options.processName!;
        _textControllerLinkProcessName.text += "\n";
      }
    }

    if (widget.options.processPath != null) {
      if (group.processPath.isNotEmpty) {
        _textControllerLinkProcessPath.text = group.processPath.join("\n");
        _textControllerLinkProcessPath.text += "\n";
      }
      if (widget.options.processPath!.isNotEmpty &&
          !group.processPath.contains(widget.options.processPath)) {
        _textControllerLinkProcessPath.text += widget.options.processPath!;
        _textControllerLinkProcessPath.text += "\n";
      }
    }
    if (widget.options.processDir != null) {
      if (group.processDir.isNotEmpty) {
        _textControllerLinkProcessDir.text = group.processDir.join("\n");
        _textControllerLinkProcessDir.text += "\n";
      }
      if (widget.options.processDir!.isNotEmpty &&
          !group.processDir.contains(widget.options.processDir)) {
        _textControllerLinkProcessDir.text += widget.options.processDir!;
        _textControllerLinkProcessDir.text += "\n";
      }
    }

    if (widget.options.domainSuffix != null) {
      if (group.domainSuffix.isNotEmpty) {
        _textControllerLinkDomainSuffix.text = group.domainSuffix.join("\n");
        _textControllerLinkDomainSuffix.text += "\n";
      }
      if (widget.options.domainSuffix!.isNotEmpty &&
          !group.domainSuffix.contains(widget.options.domainSuffix)) {
        _textControllerLinkDomainSuffix.text = group.domainSuffix.join("\n");
        _textControllerLinkDomainSuffix.text += "\n";
      }
    }
    if (widget.options.domain != null) {
      if (group.domain.isNotEmpty) {
        _textControllerLinkDomain.text = group.domain.join("\n");
        _textControllerLinkDomain.text += "\n";
      }
      if (widget.options.domain!.isNotEmpty &&
          !group.domain.contains(widget.options.domain)) {
        _textControllerLinkDomain.text += widget.options.domain!;
        _textControllerLinkDomain.text += "\n";
      }
    }
    if (widget.options.domainKeyword != null) {
      if (group.domainKeyword.isNotEmpty) {
        _textControllerLinkDomainKeyword.text = group.domainKeyword.join("\n");
        _textControllerLinkDomainKeyword.text += "\n";
      }
      if (widget.options.domainKeyword!.isNotEmpty &&
          !group.domainKeyword.contains(widget.options.domainKeyword)) {
        _textControllerLinkDomainKeyword.text += widget.options.domainKeyword!;
        _textControllerLinkDomainKeyword.text += "\n";
      }
    }
    if (widget.options.domainRegex != null) {
      if (group.domainRegex.isNotEmpty) {
        _textControllerLinkDomainRegex.text = group.domainRegex.join("\n");
        _textControllerLinkDomainRegex.text += "\n";
      }
      if (widget.options.domainRegex!.isNotEmpty &&
          !group.domainRegex.contains(widget.options.domainRegex)) {
        _textControllerLinkDomainRegex.text += widget.options.domainRegex!;
        _textControllerLinkDomainRegex.text += "\n";
      }
    }
    if (widget.options.ipCidr != null) {
      String ipcidr = widget.options.ipCidr!.contains(":")
          ? "${widget.options.ipCidr}/128"
          : "${widget.options.ipCidr}/32";
      if (group.ipCidr.isNotEmpty) {
        _textControllerLinkIpCidr.text = group.ipCidr.join("\n");
        _textControllerLinkIpCidr.text += "\n";
      }
      if (widget.options.ipCidr!.isNotEmpty && !group.ipCidr.contains(ipcidr)) {
        _textControllerLinkIpCidr.text += ipcidr;
        _textControllerLinkIpCidr.text += "\n";
      }
    }
    if (widget.options.networkType != null) {
      if (group.networkType.isNotEmpty) {
        _textControllerLinkNetworkType.text = group.networkType.join("\n");
        _textControllerLinkNetworkType.text += "\n";
      }
      if (widget.options.networkType!.isNotEmpty &&
          !group.networkType.contains(widget.options.networkType)) {
        _textControllerLinkNetworkType.text += widget.options.networkType!;
        _textControllerLinkNetworkType.text += "\n";
      }
    }
    if (widget.options.network != null) {
      if (group.network.isNotEmpty) {
        _textControllerLinkNetwork.text = group.network.join("\n");
        _textControllerLinkNetwork.text += "\n";
      }
      if (widget.options.network!.isNotEmpty &&
          !group.network.contains(widget.options.network)) {
        _textControllerLinkNetwork.text += widget.options.network!;
        _textControllerLinkNetwork.text += "\n";
      }
    }
    if (widget.options.wifiSsid != null) {
      if (group.wifiSsid.isNotEmpty) {
        _textControllerLinkWifiSsid.text = group.wifiSsid.join("\n");
        _textControllerLinkWifiSsid.text += "\n";
      }
      if (widget.options.wifiSsid!.isNotEmpty &&
          !group.wifiSsid.contains(widget.options.wifiSsid)) {
        _textControllerLinkWifiSsid.text += widget.options.wifiSsid!;
        _textControllerLinkWifiSsid.text += "\n";
      }
    }
    if (widget.options.wifiBssid != null) {
      if (group.wifiBssid.isNotEmpty) {
        _textControllerLinkWifiBSsid.text = group.wifiBssid.join("\n");
        _textControllerLinkWifiBSsid.text += "\n";
      }
      if (widget.options.wifiBssid!.isNotEmpty &&
          !group.wifiBssid.contains(widget.options.wifiBssid)) {
        _textControllerLinkWifiBSsid.text += widget.options.wifiBssid!;
        _textControllerLinkWifiBSsid.text += "\n";
      }
    }

    if (widget.options.protocol != null) {
      if (group.protocol.isNotEmpty) {
        _textControllerLinkProtocol.text = group.protocol.join("\n");
        _textControllerLinkProtocol.text += "\n";
      }
      if (widget.options.protocol!.isNotEmpty &&
          !group.protocol.contains(widget.options.protocol!)) {
        _textControllerLinkProtocol.text += widget.options.protocol!;
        _textControllerLinkProtocol.text += "\n";
      }
    }
    if (widget.options.port != null) {
      if (group.port.isNotEmpty) {
        _textControllerLinkPort.text = group.port.join("\n");
        _textControllerLinkPort.text += "\n";
      }
      if (widget.options.port!.isNotEmpty &&
          !group.port.contains(int.tryParse(widget.options.port!))) {
        _textControllerLinkPort.text += widget.options.port!;
        _textControllerLinkPort.text += "\n";
      }
    }
    if (widget.options.portRange != null) {
      if (group.portRange.isNotEmpty) {
        _textControllerLinkPortRange.text = group.portRange.join("\n");
        _textControllerLinkPortRange.text += "\n";
      }
      if (widget.options.portRange!.isNotEmpty &&
          !group.portRange.contains(widget.options.portRange!)) {
        _textControllerLinkPortRange.text += widget.options.portRange!;
        _textControllerLinkPortRange.text += "\n";
      }
    }
  }

  void _buildData(DiversionRulesGroup group) {
    _listViewParts.clear();

    _logicOperation = group.or ? LogicOperations.or : LogicOperations.and;
    if (widget.options.inbound != null) {
      _listViewParts.add(createInvert("Inbound", "inbound"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkInbound,
          "Inbound",
          "tun_in",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkInbound.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'Inbound',
                  getData: () async {
                    List<MultiSelectScreenDateItem> allData = [
                      MultiSelectScreenDateItem(
                        key: SingboxInboundTunOptions.tag,
                        text: SingboxInboundTunOptions.tag,
                      ),
                    ];
                    return allData;
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.ruleSetBuildIn != null ||
        widget.options.ruleSet != null) {
      _listViewParts.add(createInvert("Rule Set", "rule_set"));
    }
    if (widget.options.ruleSetBuildIn != null) {
      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkRuleSetBuildIn,
          "Rule Set(build-in)",
          "geosite:fackbook\ngeoip:fackbook\nacl:Fackbook",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkRuleSetBuildIn.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'Rule Set(build-in)',
                  getData: () async {
                    _sitecodes ??= await RulesetCodesUtils.siteCodes();
                    _ipcodes ??= await RulesetCodesUtils.ipCodes();
                    _aclcodes ??= await RulesetCodesUtils.aclCodes();
                    List<MultiSelectScreenDateItem> allData = [];
                    for (var code in _sitecodes!) {
                      allData.add(
                        MultiSelectScreenDateItem(
                          key: "geosite:$code",
                          text: "geosite:$code",
                        ),
                      );
                    }
                    for (var code in _ipcodes!) {
                      allData.add(
                        MultiSelectScreenDateItem(
                          key: "geoip:$code",
                          text: "geoip:$code",
                        ),
                      );
                    }
                    for (var code in _aclcodes!) {
                      allData.add(
                        MultiSelectScreenDateItem(
                          key: "acl:$code",
                          text: "acl:$code",
                        ),
                      );
                    }
                    return allData;
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.ruleSet != null) {
      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextField(
          _textControllerLinkRuleSet,
          "Rule Set",
          "https://raw.githubusercontent.com/SagerNet/sing-geosite/rule-set/geosite-category-ads-all.srs\nhttps://raw.githubusercontent.com/Toperlock/sing-box-geosite/main/wechat.json",
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.packageName != null) {
      _listViewParts.add(createInvert(t.meta.packageName, "package_name"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        if (Platform.isAndroid) {
          return createTextFieldWithSelect(
            _textControllerLinkPackageName,
            "${tcontext.meta.packageName} [android]",
            "com.google.chrome\ncom.facebook.katana",
            () async {
              List<String> selectedData = convertToList(
                _textControllerLinkPackageName.text,
              );

              return await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: PackageIdMultiSelectAndroidScreen.routeSettings(),
                  builder: (context) => PackageIdMultiSelectAndroidScreen(
                    installedApps: _installedApps,
                    selectedData: selectedData,
                  ),
                ),
              );
            },
          );
        }
        return createTextField(
          _textControllerLinkPackageName,
          "${tcontext.meta.packageName} [android]",
          "com.google.chrome\ncom.facebook.katana",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.packageNameRegex != null) {
      _listViewParts.add(
        createInvert(t.meta.packageNameRegex, "package_name_regex"),
      );

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkPackageNameRegex,
          "${tcontext.meta.packageNameRegex} [android]",
          "^com\\.google\\.\n^com\\.facebook\\.",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.userId != null) {
      _listViewParts.add(createInvert("userId", "user_id"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextField(
          _textControllerLinkUserId,
          "userId [android]",
          "0\n1000\n1002",
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.processName != null) {
      _listViewParts.add(createInvert(t.meta.processName, "process_name"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        String processName = Platform.isWindows
            ? "Telegram.exe\nchrome.com"
            : "Google Chrome Helper\nCode Helper";
        if (Platform.isWindows) {
          return createTextFieldWithSelect(
            _textControllerLinkProcessName,
            "${tcontext.meta.processName} [windows,macos,linux]",
            processName,
            () async {
              try {
                List<String> extensions = Platform.isWindows ? ["exe"] : [""];
                final result = await FilePicker.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: extensions,
                  windowsOptions: const WindowsOptions(lockParentWindow: true),
                  linuxOptions: const LinuxOptions(lockParentWindow: true),
                );
                if (result.isNotEmpty) {
                  String filePath = result.first.path!;
                  return [path.basename(filePath)];
                }
              } catch (err, stacktrace) {
                if (!mounted) {
                  return null;
                }
                DialogUtils.showExceptionDialog(context, err, stacktrace);
              }
              return null;
            },
          );
        }

        return createTextField(
          _textControllerLinkProcessName,
          "${tcontext.meta.processName} [windows,macos,linux]",
          processName,
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.processPath != null) {
      _listViewParts.add(createInvert(t.meta.processPath, "process_path"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        String processPath = Platform.isWindows
            ? "C:\\Program Files (x86)\\Telegram Desktop\\Telegram.exe\nC:\\Program Files\\Google\\Chrome\\Application\\chrome.exe"
            : "/Applications/Google Chrome.app/Contents/Frameworks/Google Chrome Framework.framework/Versions/130.0.6723.92/Helpers/Google Chrome Helper.app/Contents/MacOS/Google Chrome Helper\n/Applications/Visual Studio Code.app/Contents/Frameworks/Code Helper.app/Contents/MacOS/Code Helper";
        if (Platform.isWindows) {
          return createTextFieldWithSelect(
            _textControllerLinkProcessPath,
            "${tcontext.meta.processPath} [windows,macos,linux]",
            processPath,
            () async {
              try {
                List<String> extensions = Platform.isWindows ? ["exe"] : [""];
                final result = await FilePicker.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: extensions,
                  windowsOptions: const WindowsOptions(lockParentWindow: true),
                  linuxOptions: const LinuxOptions(lockParentWindow: true),
                );
                if (result.isNotEmpty) {
                  String filePath = result.first.path!;
                  return [filePath];
                }
              } catch (err, stacktrace) {
                if (!mounted) {
                  return null;
                }
                DialogUtils.showExceptionDialog(context, err, stacktrace);
              }
              return null;
            },
          );
        }

        return createTextField(
          _textControllerLinkProcessPath,
          "${tcontext.meta.processPath} [windows,macos,linux]",
          processPath,
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.processDir != null) {
      _listViewParts.add(createInvert(t.meta.processDir, "process_path_regex"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        String processDir = Platform.isWindows
            ? "C:\\Program Files (x86)\\Telegram Desktop\nC:\\Program Files\\Google\\Chrome"
            : "/Applications/Google Chrome.app\n/Applications/Visual Studio Code.app";
        if (PlatformUtils.isPC()) {
          return createTextFieldWithSelect(
            _textControllerLinkProcessDir,
            "${tcontext.meta.processDir} [windows,macos,linux]",
            processDir,
            () async {
              try {
                if (Platform.isMacOS) {
                  List<String> extensions = ["app"];
                  final result = await FilePicker.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: extensions,
                    windowsOptions: const WindowsOptions(
                      lockParentWindow: true,
                    ),
                    linuxOptions: const LinuxOptions(lockParentWindow: true),
                  );
                  if (result.isNotEmpty) {
                    String filePath = result.first.path!;
                    final dirs = ["/Applications/", "/Users/"];
                    for (var dir in dirs) {
                      int index = filePath.indexOf(dir);
                      if (index > 0) {
                        filePath = filePath.substring(index);
                        break;
                      }
                    }
                    return [filePath];
                  }
                } else {
                  final directory = await FilePicker.pickDirectory(
                    dialogTitle: tcontext.meta.processDir,
                  );
                  final result = directory?.toFilePath();
                  if (result != null) {
                    return [result];
                  }
                }
              } catch (err, stacktrace) {
                if (!mounted) {
                  return null;
                }
                DialogUtils.showExceptionDialog(context, err, stacktrace);
              }

              return null;
            },
          );
        }
        return createTextField(
          _textControllerLinkProcessDir,
          "${tcontext.meta.processDir} [windows,macos,linux]",
          processDir,
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.domainSuffix != null) {
      _listViewParts.add(createInvert(t.meta.domainSuffix, "domain_suffix"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkDomainSuffix,
          tcontext.meta.domainSuffix,
          ".google.com\n.facebook.com",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.domain != null) {
      _listViewParts.add(createInvert(t.meta.domain, "domain"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkDomain,
          tcontext.meta.domain,
          "ads.google.com\nad.facebook.com",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.domainKeyword != null) {
      _listViewParts.add(createInvert(t.meta.domainKeyword, "domain_keyword"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkDomainKeyword,
          tcontext.meta.domainKeyword,
          "google\nfacebook",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.domainRegex != null) {
      _listViewParts.add(createInvert(t.meta.domainRegex, "domain_regex"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkDomainRegex,
          tcontext.meta.domainRegex,
          "^google\\..+\n^facebook\\..+",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.ipCidr != null) {
      _listViewParts.add(createInvert("IP Cidr", "ip_cidr"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextField(
          _textControllerLinkIpCidr,
          "IP Cidr",
          "178.0.55.32/32\n2001:4860:4860::8888/128",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.networkType != null) {
      _listViewParts.add(createInvert("Network Type", "network_type"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkNetworkType,
          "Network Type",
          "wifi\ncellular\nethernet\nother",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkNetworkType.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'Network Type',
                  getData: () async {
                    return [
                      MultiSelectScreenDateItem(key: "wifi", text: "wifi"),
                      MultiSelectScreenDateItem(
                        key: "cellular",
                        text: "cellular",
                      ),
                      MultiSelectScreenDateItem(
                        key: "ethernet",
                        text: "ethernet",
                      ),
                      MultiSelectScreenDateItem(key: "other", text: "other"),
                    ];
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.network != null) {
      _listViewParts.add(createInvert("Network", "network"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkNetwork,
          "Network",
          "tcp\nudp\nicmp",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkNetwork.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'Network',
                  getData: () async {
                    return [
                      MultiSelectScreenDateItem(key: "tcp", text: "tcp"),
                      MultiSelectScreenDateItem(key: "udp", text: "udp"),
                      MultiSelectScreenDateItem(key: "icmp", text: "icmp"),
                    ];
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.wifiSsid != null) {
      _listViewParts.add(createInvert("WIFI SSID", "wifi_ssid"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkWifiSsid,
          "WIFI SSID [ios,android,windows,linux]",
          "My WIFI\nWifi ssid",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkWifiSsid.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'WIFI SSID',
                  getData: () async {
                    final info = NetworkInfo();
                    String? wifiName = await info.getWifiName();
                    if (wifiName != null) {
                      if (wifiName.endsWith("\"")) {
                        wifiName = wifiName.substring(0, wifiName.length - 1);
                      }
                      if (wifiName.startsWith("\"")) {
                        wifiName = wifiName.substring(1, wifiName.length);
                      }
                      wifiName = wifiName.trim();
                    }
                    return wifiName != null && wifiName.isNotEmpty
                        ? [
                            MultiSelectScreenDateItem(
                              key: wifiName,
                              text: wifiName,
                            ),
                          ]
                        : [];
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.wifiBssid != null) {
      _listViewParts.add(createInvert("WIFI BSSID", "wifi_bssid"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkWifiBSsid,
          "WIFI BSSID [ios,android,windows,linux]",
          "00:00:00:00:00:00\n0f:0f:0f:0f:0f:0f",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkWifiBSsid.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'WIFI BSSID',
                  getData: () async {
                    final info = NetworkInfo();
                    String? wifiBSSID = await info.getWifiBSSID();
                    wifiBSSID = wifiBSSID?.trim();
                    if (Platform.isAndroid) {
                      if (wifiBSSID == "02:00:00:00:00:00") {
                        //android
                        wifiBSSID = "";
                      }
                    }

                    return wifiBSSID != null && wifiBSSID.isNotEmpty
                        ? [
                            MultiSelectScreenDateItem(
                              key: wifiBSSID,
                              text: wifiBSSID,
                            ),
                          ]
                        : [];
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }

    if (widget.options.port != null) {
      _listViewParts.add(createInvert(t.meta.port, "port"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkPort,
          tcontext.meta.port,
          "443\n53\n",
        ); //:3500\n4500:\n20000:25000\n
      };
      _listViewParts.add(item);
    }
    if (widget.options.portRange != null) {
      _listViewParts.add(createInvert(t.meta.portRange, "port_range"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        final tcontext = Translations.of(context);
        return createTextField(
          _textControllerLinkPortRange,
          tcontext.meta.portRange,
          ":3500\n4500:\n20000:25000\n",
        );
      };
      _listViewParts.add(item);
    }
    if (widget.options.protocol != null) {
      _listViewParts.add(createInvert("Protocol", "protocol"));

      ListViewMultiPartsItem item = ListViewMultiPartsItem();
      item.creator = (data, index, bindNO) {
        return createTextFieldWithSelect(
          _textControllerLinkProtocol,
          "Protocol",
          "quic\nhttp",
          () async {
            List<String> selectedData = convertToList(
              _textControllerLinkProtocol.text,
            );
            return await Navigator.push(
              context,
              MaterialPageRoute(
                settings: MultiSelectScreen.routeSettings(),
                builder: (context) => MultiSelectScreen(
                  title: 'Protocol',
                  getData: () async {
                    return [
                      MultiSelectScreenDateItem(key: "http", text: "http"),
                      MultiSelectScreenDateItem(key: "tls", text: "tls"),
                      MultiSelectScreenDateItem(key: "quic", text: "quic"),
                      MultiSelectScreenDateItem(key: "stun", text: "stun"),
                      MultiSelectScreenDateItem(key: "dns", text: "dns"),
                      MultiSelectScreenDateItem(
                        key: "bittorrent",
                        text: "bittorrent",
                      ),
                      MultiSelectScreenDateItem(key: "dtls", text: "dtls"),
                      MultiSelectScreenDateItem(key: "ssh", text: "ssh"),
                      MultiSelectScreenDateItem(key: "rdp", text: "rdp"),
                    ];
                  },
                  selectedData: selectedData,
                ),
              ),
            );
          },
        );
      };
      _listViewParts.add(item);
    }
  }

  ListViewMultiPartsItem createInvert(String text, String key) {
    return ListViewMultiPartsItem(
      creator: (data, index, bindNO) {
        return Row(
          children: [
            SizedBox(width: 8),
            Switch.adaptive(
              value: _invert.contains(key),
              activeThumbColor: Colors.white,
              activeTrackColor: ThemeDefine.kColorGreenBright,
              onChanged: (value) {
                if (value) {
                  _invert.add(key);
                } else {
                  _invert.remove(key);
                }
                setState(() {});
              },
            ),
            SizedBox(width: 5),
            Expanded(
              child: Text(
                "Invert: $text",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _installedApps.clear();
    _listViewParts.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {},
      child: Scaffold(
        appBar: PreferredSize(preferredSize: Size.zero, child: AppBar()),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  child: Row(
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
                          widget.name,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: ThemeConfig.kFontWeightTitle,
                            fontSize: ThemeConfig.kFontSizeTitle,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          onTapSave();
                        },
                        child: const SizedBox(
                          width: 50,
                          height: 30,
                          child: Icon(Icons.done_outlined, size: 26),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  child: Text(
                    tcontext.DiversionGroupCustomEditScreen.setDiversionRule,
                    style: const TextStyle(
                      fontSize: ThemeConfig.kFontSizeListSubItem,
                      fontWeight: ThemeConfig.kFontWeightListSubItem,
                      color: Colors.red,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (widget.options.showLogicOperations) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                    child: RadioGroup<LogicOperations>(
                      groupValue: _logicOperation,
                      onChanged: (LogicOperations? selected) {
                        _logicOperation = selected;
                        setState(() {});
                      },
                      child: Row(
                        children: [
                          Text(tcontext.meta.logicOperation),
                          const SizedBox(width: 10),
                          _buildLogicOperationOption(
                            label: 'OR',
                            value: LogicOperations.or,
                          ),
                          const SizedBox(width: 20),
                          _buildLogicOperationOption(
                            label: 'AND',
                            value: LogicOperations.and,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                Expanded(
                  child: ListViewMultiPartsBuilder.build(_listViewParts),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget createTextField(
    TextEditingController textControllerLink,
    String label,
    String hint,
  ) {
    return Material(
      borderRadius: ThemeDefine.kBorderRadius,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        child: SingleChildScrollView(
          child: TextFieldEx(
            textInputAction: TextInputAction.newline,
            maxLines: 6,
            controller: textControllerLink,
            decoration: InputDecoration(labelText: label, hintText: hint),
            onChanged: (text) {},
          ),
        ),
      ),
    );
  }

  Widget _buildLogicOperationOption({
    required String label,
    required LogicOperations value,
  }) {
    return InkWell(
      onTap: () {
        _logicOperation = value;
        setState(() {});
      },
      borderRadius: BorderRadius.circular(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio<LogicOperations>(
            value: value,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
          Text(label),
        ],
      ),
    );
  }

  Widget createTextFieldWithSelect(
    TextEditingController textControllerLink,
    String label,
    String hint,
    Future<List<String>?> Function()? getSelected,
  ) {
    return Material(
      borderRadius: ThemeDefine.kBorderRadius,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        child: Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: TextFieldEx(
                  textInputAction: TextInputAction.newline,
                  maxLines: 6,
                  controller: textControllerLink,
                  decoration: InputDecoration(labelText: label, hintText: hint),
                  onChanged: (text) {},
                ),
              ),
            ),
            InkWell(
              onTap: getSelected == null
                  ? null
                  : () async {
                      List<String>? selected = await getSelected();
                      if (selected == null || selected.isEmpty) {
                        return;
                      }
                      List<String> text = convertToList(
                        textControllerLink.text,
                      );
                      for (var textItem in selected) {
                        if (!text.contains(textItem)) {
                          text.add(textItem);
                        }
                      }
                      textControllerLink.text = text.join("\n");
                    },
              child: const SizedBox(
                width: 50,
                height: 30,
                child: Icon(Icons.arrow_forward_ios_outlined, size: 26),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onTapSave() async {
    final tcontext = Translations.of(context);

    ServerDiversionGroupItem diversionItem =
        ServerManager.getDiversionCustomGroup();
    var sitecodesHashCode = await RulesetCodesUtils.siteCodesHashCode();
    var ipcodesHashCode = await RulesetCodesUtils.ipCodesHashCode();
    var aclcodesHashCode = await RulesetCodesUtils.aclCodesHashCode();
    if (!mounted) {
      return;
    }
    for (var group in diversionItem.groups) {
      if (group.name != widget.name) {
        continue;
      }
      DiversionRulesGroup newGroup = group.clone();
      if (widget.options.inbound != null) {
        newGroup.inbound = convertToList(_textControllerLinkInbound.text);
      }

      if (widget.options.ruleSetBuildIn != null) {
        newGroup.ruleSetBuildIn = convertToList(
          _textControllerLinkRuleSetBuildIn.text,
        );
        for (var ruleSet in newGroup.ruleSetBuildIn) {
          List<String> parts = ruleSet.split(":");
          if (parts.length != 2) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalidRuleSetBuildIn(
                p: ruleSet,
              ),
              showCopy: true,
            );
            return;
          }

          switch (parts[0]) {
            case "geosite":
              if (!sitecodesHashCode.contains(parts[1].hashCode)) {
                DialogUtils.showAlertDialog(
                  context,
                  tcontext.DiversionGroupCustomEditScreen.invalidRuleSetBuildIn(
                    p: ruleSet,
                  ),
                  showCopy: true,
                );
                return;
              }
              break;
            case "geoip":
              if (!ipcodesHashCode.contains(parts[1].hashCode)) {
                DialogUtils.showAlertDialog(
                  context,
                  tcontext.DiversionGroupCustomEditScreen.invalidRuleSetBuildIn(
                    p: ruleSet,
                  ),
                  showCopy: true,
                );
                return;
              }
              break;
            case "acl":
              if (!aclcodesHashCode.contains(parts[1].hashCode)) {
                DialogUtils.showAlertDialog(
                  context,
                  tcontext.DiversionGroupCustomEditScreen.invalidRuleSetBuildIn(
                    p: ruleSet,
                  ),
                  showCopy: true,
                );
                return;
              }
              break;
            default:
              DialogUtils.showAlertDialog(
                context,
                tcontext.DiversionGroupCustomEditScreen.invalidRuleSetBuildIn(
                  p: ruleSet,
                ),
                showCopy: true,
              );
              return;
          }
        }
      }
      if (widget.options.ruleSet != null) {
        newGroup.ruleSet = convertToList(_textControllerLinkRuleSet.text);
        for (var ruleSet in newGroup.ruleSet) {
          Uri? nruleSet = Uri.tryParse(ruleSet);
          if (nruleSet == null || !nruleSet.isScheme("https")) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalidRuleSet(
                p: ruleSet,
              ),
              showCopy: true,
            );
            return;
          }
          List<String> paths = nruleSet.path.split("/");
          if (paths.isEmpty) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalidRuleSet(
                p: ruleSet,
              ),
              showCopy: true,
            );
            return;
          }
          const String kSrs = ".srs";
          const String kJson = ".json";
          String path = paths[paths.length - 1];
          if (path.isEmpty || !path.endsWith(kSrs) && !path.endsWith(kJson)) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalidRuleSet(
                p: ruleSet,
              ),
              showCopy: true,
            );
            return;
          }
        }
      }

      if (widget.options.packageName != null) {
        newGroup.packageName = convertToList(
          _textControllerLinkPackageName.text,
        );
        for (int i = 0; i < newGroup.packageName.length; i++) {
          if (newGroup.packageName[i].contains(RegExp(r':|\"|{|}|\[|\]|/')) ||
              !newGroup.packageName[i].contains(".")) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalidPackageId(
                p: newGroup.packageName[i],
              ),
              showCopy: true,
            );
            return;
          }
        }
      }
      if (widget.options.packageNameRegex != null) {
        newGroup.packageNameRegex = convertToList(
          _textControllerLinkPackageNameRegex.text,
        );
      }

      if (widget.options.userId != null) {
        newGroup.userId = convertToList(
          _textControllerLinkUserId.text,
        ).map((e) => int.tryParse(e) ?? 0).toList();
      }

      if (widget.options.processName != null) {
        newGroup.processName = convertToList(
          _textControllerLinkProcessName.text,
        );
      }

      if (widget.options.processPath != null) {
        newGroup.processPath = convertToList(
          _textControllerLinkProcessPath.text,
        );
      }

      if (widget.options.processDir != null) {
        newGroup.processDir = convertToList(_textControllerLinkProcessDir.text);
      }

      for (var ruleSet in newGroup.ruleSet) {
        ServerDiversionGroupRuleSetItem item =
            ServerDiversionGroupRuleSetItem();
        item.type = "remote";
        item.tag = ruleSet;
        item.format = ruleSet.endsWith(".json") ? "source" : "binary";
        item.url = ruleSet;
        if (!ServerManager.getDiversionGroupConfig().ruleSetItems.contains(
          item,
        )) {
          ServerManager.getDiversionGroupConfig().ruleSetItems.add(item);
        }
      }
      if (widget.options.domainSuffix != null) {
        newGroup.domainSuffix = convertToList(
          _textControllerLinkDomainSuffix.text,
        );
      }
      if (widget.options.domain != null) {
        newGroup.domain = convertToList(_textControllerLinkDomain.text);
        for (var domain in newGroup.domain) {
          if (!NetworkUtils.isDomain(domain, false)) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalid(
                p0: tcontext.meta.domain,
                p: domain,
              ),
              showCopy: true,
            );
            return;
          }
        }
      }
      if (widget.options.domainKeyword != null) {
        newGroup.domainKeyword = convertToList(
          _textControllerLinkDomainKeyword.text,
        );
      }
      if (widget.options.domainRegex != null) {
        newGroup.domainRegex = convertToList(
          _textControllerLinkDomainRegex.text,
        );
        /*for (var regx in newGroup.domainRegex) {
          try {
            var _ = RegExp(regx);
          } catch (err, stacktrace) {
            DialogUtils.showAlertDialog(
                context,
                tcontext.DiversionGroupCustomEditScreen.invalidDomain(p: regx)
                );
            return;
          }
        }*/
      }
      if (widget.options.ipCidr != null) {
        newGroup.ipCidr = convertToList(_textControllerLinkIpCidr.text);
        for (var ipCidr in newGroup.ipCidr) {
          if (!NetworkUtils.isIpv4WithMask(ipCidr) &&
              !NetworkUtils.isIpv6WithMask(ipCidr)) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalidIpCidr(p: ipCidr),
              showCopy: true,
            );
            return;
          }
        }
      }
      if (widget.options.network != null) {
        newGroup.network = convertToList(_textControllerLinkNetwork.text);
      }
      if (widget.options.networkType != null) {
        newGroup.networkType = convertToList(
          _textControllerLinkNetworkType.text,
        );
      }
      if (widget.options.wifiSsid != null) {
        newGroup.wifiSsid = convertToList(_textControllerLinkWifiSsid.text);
      }
      if (widget.options.wifiBssid != null) {
        newGroup.wifiBssid = convertToList(_textControllerLinkWifiBSsid.text);
      }
      if (widget.options.port != null) {
        newGroup.port.clear();
        List<String> ports = convertToList(_textControllerLinkPort.text);
        for (var port in ports) {
          int? nport = int.tryParse(port);
          if (nport == null || nport < 0 || nport >= 65536) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.DiversionGroupCustomEditScreen.invalid(
                p0: tcontext.meta.port,
                p: port,
              ),
              showCopy: true,
            );
            return;
          }
          newGroup.port.add(nport);
        }
      }
      if (widget.options.portRange != null) {
        if (_textControllerLinkPortRange.text.contains("-")) {
          DialogUtils.showAlertDialog(
            context,
            tcontext.DiversionGroupCustomEditScreen.invalid(
              p0: tcontext.meta.portRange,
              p: _textControllerLinkPortRange.text,
            ),
            showCopy: true,
          );
          return;
        }
        newGroup.portRange = convertToList(_textControllerLinkPortRange.text);
      }
      if (widget.options.protocol != null) {
        newGroup.protocol = convertToList(_textControllerLinkProtocol.text);
      }

      group.or = _logicOperation == LogicOperations.or;
      group.invert = _invert;
      group.inbound = newGroup.inbound;
      group.ruleSetBuildIn = newGroup.ruleSetBuildIn;
      group.ruleSet = newGroup.ruleSet;
      group.packageName = newGroup.packageName;
      group.packageNameRegex = newGroup.packageNameRegex;
      group.userId = newGroup.userId;
      group.processName = newGroup.processName;
      group.processPath = newGroup.processPath;
      group.processDir = newGroup.processDir;
      group.domainSuffix = newGroup.domainSuffix;
      group.domain = newGroup.domain;
      group.domainKeyword = newGroup.domainKeyword;
      group.domainRegex = newGroup.domainRegex;
      group.ipCidr = newGroup.ipCidr;
      group.ipVersion = newGroup.ipVersion;
      group.network = newGroup.network;
      group.networkType = newGroup.networkType;
      group.wifiSsid = newGroup.wifiSsid;
      group.wifiBssid = newGroup.wifiBssid;
      group.port = newGroup.port;
      group.portRange = newGroup.portRange;
      group.protocol = newGroup.protocol;

      ServerManager.saveDiversionGroupConfig();
      ServerManager.setDirty(true);
      break;
    }

    Navigator.pop(context);
  }

  List<String> convertToList(String text) {
    if (text.isEmpty) {
      return [];
    }
    List<String> list = text.split("\n").toSet().toList();

    for (int i = 0; i < list.length; i++) {
      list[i] = list[i].trim();
      if (list[i].isEmpty) {
        list.removeAt(i);
        i--;
      }
    }
    return list;
  }
}
