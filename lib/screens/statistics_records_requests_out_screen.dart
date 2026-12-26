// ignore_for_file: constant_identifier_names

import 'dart:async';
import 'dart:io';
import 'package:intl/intl.dart';

import 'package:material_ui/material_ui.dart';
import 'package:karing/app/modules/remote_config_manager.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/utils/app_utils.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/package_manager_android.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/app/utils/singbox_config_builder.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/group_item_creator.dart';
import 'package:karing/screens/group_item_options.dart';
import 'package:karing/screens/net_connections_filter_screen.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/theme_define.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/sheet.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:board_datetime_picker/board_datetime_picker.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class StatistcsRecordsRequestsOutTableScreen
    extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "StatistcsRecordsRequestsOutTableScreen");
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatistcsRecordsRequestsOutTableScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatistcsRecordsRequestsOutTableScreen> createState() =>
      _StatistcsRecordsRequestsInScreenState();
}

class _StatistcsRecordsRequestsInScreenState
    extends LasyRenderingState<StatistcsRecordsRequestsOutTableScreen> {
  static const int kMaxLimit = 3000;
  late DateTime _queryMinDate;
  late DateTime _queryMaxDate;
  late DateTime _queryBeginDate;
  late DateTime _queryEndDate;
  bool _loading = true;
  bool _pageLoading = false;

  final Map<String, PackageInfoEx> _applicationInfoList = {};

  final NetConnectionFilter _filterAll = NetConnectionFilter();
  NetConnectionFilter _filter = NetConnectionFilter();

  late final _pagingController =
      PagingController<int, StatistcsRecordsRequestIn>(
        getNextPageKey: (state) {
          if (_loading) {
            return null;
          }
          if (state.lastPageIsEmpty) {
            return null;
          }
          return state.nextIntPageKey;
        },
        fetchPage: (pageKey) {
          _pageLoading = true;
          setState(() {});
          final data = _getData(pageKey);
          _pageLoading = false;
          if (mounted) {
            setState(() {});
          }
          return data;
        },
      );

  @override
  void initState() {
    ServerConfigGroupItem item = ServerManager.getOrCreateCustomGroup();
    item.remark = t.meta.custom;

    ServerDiversionGroupItem? itemDiversion =
        ServerManager.getDiversionCustomGroup();

    itemDiversion.remark = t.meta.custom;

    _queryBeginDate = DateTime.parse(widget.datePersistBeginString).toLocal();
    _queryEndDate = DateTime.parse(widget.datePersistEndString).toLocal();
    _queryMinDate = _queryBeginDate;
    _queryMaxDate = _queryEndDate;

    _preBuildData();

    super.initState();
  }

  void _preBuildData() async {
    _loading = true;
    await getInstalledPackages();
    if (!mounted) {
      return;
    }
    await _getFilterData();
    _loading = false;
    _pagingController.refresh();
  }

  Future<void> _getFilterData() async {
    _filterAll.networks = {"tcp", "udp"};
    _filterAll.hosts = (await _getStringFilter("destination_ip")).toSet();
    if (!mounted) {
      return;
    }
    _filterAll.hosts.addAll((await _getStringFilter("host")).toSet());
    if (!mounted) {
      return;
    }
    _filterAll.ports = (await _getIntFilter("destination_port")).toSet();
    if (!mounted) {
      return;
    }
    _filterAll.process = (await _getStringFilter("process")).toSet();
    if (!mounted) {
      return;
    }
    _filterAll.process.addAll((await _getStringFilter("package")).toSet());
    if (!mounted) {
      return;
    }
    _filterAll.chains = (await _getStringFilter("chain1")).toSet();
    if (!mounted) {
      return;
    }
    _filterAll.rules = (await _getStringFilter("rule0")).toSet();
  }

  Future<List<StatistcsRecordsRequestIn>> _getData(int pageKey) async {
    if (!mounted) {
      return [];
    }

    String filter = "";
    if (_filter.networks.isNotEmpty) {
      for (var item in _filter.networks) {
        if (filter.isNotEmpty) {
          filter += " OR ";
        }
        filter += " network = '$item' ";
      }
    }
    if (_filter.hosts.isNotEmpty) {
      for (var item in _filter.hosts) {
        if (filter.isNotEmpty) {
          filter += " OR ";
        }
        filter += " host = '$item' OR destination_ip  = '$item' ";
      }
    }
    if (_filter.ports.isNotEmpty) {
      for (var item in _filter.ports) {
        if (filter.isNotEmpty) {
          filter += " OR ";
        }
        filter += " destination_port  = '$item'";
      }
    }
    if (_filter.process.isNotEmpty) {
      for (var item in _filter.process) {
        if (filter.isNotEmpty) {
          filter += " OR ";
        }
        filter += " process = '$item' OR package  = '$item' ";
      }
    }
    if (_filter.chains.isNotEmpty) {
      for (var item in _filter.chains) {
        if (filter.isNotEmpty) {
          filter += " OR ";
        }
        filter += " chain1 = '$item' ";
      }
    }
    if (_filter.rules.isNotEmpty) {
      for (var item in _filter.rules) {
        if (filter.isNotEmpty) {
          filter += " OR ";
        }
        filter += " rule0 = '$item' ";
      }
    }
    if (filter.isNotEmpty) {
      filter = " AND ($filter) ";
    }
    int offset = (pageKey - 1) * kMaxLimit;
    final sql =
        '''
        SELECT 
          * 
        FROM records 
        WHERE 
          core_start='${widget.dateCoreStart}' 
          AND ((method != '' AND method != 'track:idle') OR end is not null) 
          AND persist >= '${_queryBeginDate.toLocal()}' 
          AND persist <= '${_queryEndDate.toLocal()}' 
          $filter 
        ORDER BY persist ASC LIMIT $kMaxLimit OFFSET $offset;''';
    try {
      var results = await widget.db.getAll(sql);
      List<StatistcsRecordsRequestIn> records =
          List<StatistcsRecordsRequestIn>.generate(
            results.length,
            (i) => StatistcsRecordsRequestIn(),
          );
      int i = 0;
      for (var row in results) {
        StatistcsRecordsRequestIn record = StatistcsRecordsRequestIn();
        record.fromRow(row);
        if (Platform.isAndroid && record.package.isNotEmpty) {
          PackageInfoEx? info = _applicationInfoList[record.package];
          if (info != null) {
            record.process = info.name;
          }
        }
        records[i] = record;
        ++i;
      }

      return records;
    } catch (err, stacktrace) {
      Log.w(
        "StatistcsRecordsRequestsOutTableScreen._preBuildData exception: ${err.toString()}",
      );
    }

    return [];
  }

  Future<List<String>> _getStringFilter(String fieldName) async {
    List<String> filters = [];
    if (!mounted) {
      return filters;
    }

    final sql =
        '''
        SELECT 
          $fieldName 
        FROM records 
        WHERE 
          core_start='${widget.dateCoreStart}'  
          AND $fieldName != '' 
        GROUP BY $fieldName ORDER BY $fieldName ASC;''';
    try {
      var results = await widget.db.getAll(sql);

      for (var row in results) {
        String field = row[fieldName] ?? "";
        filters.add(field);
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatistcsRecordsRequestsOutTableScreen._getStringFilter exception: ${err.toString()}",
      );
    }
    return filters;
  }

  Future<List<String>> _getIntFilter(String fieldName) async {
    List<String> filters = [];
    if (!mounted) {
      return filters;
    }
    final sql =
        '''
        SELECT 
          $fieldName 
        FROM records 
        WHERE 
          core_start='${widget.dateCoreStart}'  
          AND $fieldName != '' 
        GROUP BY $fieldName ORDER BY $fieldName ASC;''';
    try {
      var results = await widget.db.getAll(sql);

      for (var row in results) {
        int field = row[fieldName] ?? 0;
        filters.add(field.toString());
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatistcsRecordsRequestsOutTableScreen._getIntFilter exception: ${err.toString()}",
      );
    }
    return filters;
  }

  Future<void> getInstalledPackages() async {
    if (Platform.isAndroid) {
      final packages = await PackageManagerAndroid.getInstalledPackages();
      for (var info in packages) {
        _applicationInfoList[info.info.packageName!] = info;
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);

    final settings = SettingManager.getConfig();
    final begin = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(widget.datePersistBeginString).toLocal());
    final end = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(widget.datePersistEndString).toLocal());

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
                          widget.title,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: ThemeConfig.kFontWeightTitle,
                            fontSize: ThemeConfig.kFontSizeTitle,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          onTapMore();
                        },
                        child: Tooltip(
                          message: tcontext.meta.more,
                          child: const SizedBox(
                            width: 50,
                            height: 30,
                            child: Icon(Icons.more_vert_outlined, size: 30),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 20),
                  child: Column(
                    children: [
                      Text("$begin ~ $end", overflow: TextOverflow.ellipsis),
                      SizedBox(height: 5),
                      FutureBuilder(
                        future: getGroupOptions(),
                        builder:
                            (
                              BuildContext context,
                              AsyncSnapshot<List<GroupItem>> snapshot,
                            ) {
                              List<GroupItem> data = snapshot.hasData
                                  ? snapshot.data!
                                  : [];
                              return Column(
                                children: GroupItemCreator.createGroups(
                                  context,
                                  data,
                                ),
                              );
                            },
                      ),
                      SizedBox(height: 5),
                    ],
                  ),
                ),
                Expanded(
                  child: PagingListener(
                    controller: _pagingController,
                    builder: (context, state, fetchNextPage) =>
                        PagedListView<int, StatistcsRecordsRequestIn>.separated(
                          state: state,
                          fetchNextPage: fetchNextPage,
                          itemExtent: 48,
                          builderDelegate: PagedChildBuilderDelegate(
                            animateTransitions: true,
                            itemBuilder: (context, item, index) =>
                                createWidget(item, index + 1),
                          ),
                          separatorBuilder: (context, index) =>
                              const Divider(height: 1, thickness: 0.3),
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String getShortHost(String host) {
    if (host.length > 40) {
      host =
          "${host.substring(0, 20)}...${host.substring(host.length - 20, host.length)}";
    }
    return host;
  }

  String getTagName(String tag) {
    final tcontext = Translations.of(context);
    if (tag == kOutboundTagUrltest) {
      return tcontext.outboundRuleMode.urltest;
    } else if (ServerManager.isUrltestTagForCustom(tag)) {
      tag = ServerManager.removeUrltestTagPrefixForCustom(tag);
      return "${tcontext.outboundRuleMode.urltest}[$tag]";
    } else if (tag == kOutboundTagDirect) {
      return tcontext.outboundRuleMode.direct;
    } else if (tag == kOutboundTagBlock) {
      return tcontext.outboundRuleMode.block;
    }
    return tag;
  }

  String getChain(List<String> chain) {
    if (chain.isEmpty) {
      return "";
    }

    for (var i = 0; i < chain.length; i++) {
      chain[i] = getTagName(chain[i]);
    }
    if (chain.length >= 2) {
      return "${chain[1]} -> ${chain[0]}";
    }
    return chain[0];
  }

  String getRule(String rule) {
    List<String> parts = rule.split("=>");
    if (parts.length != 2) {
      return rule;
    }
    return parts[0].trim();
  }

  Widget createWidget(StatistcsRecordsRequestIn current, int index) {
    bool isself = isSelf(current);
    String durTime = "";

    const double padding = 4;
    double height = 125;
    Image? processIcon;
    String processName = current.getProcessName();
    if (processName.isNotEmpty) {
      String appName = current.getMacosAppName();
      if (appName.isNotEmpty) {
        processName = "$appName[$processName]";
      }
      height += 18;
      if (Platform.isAndroid) {
        if (current.package.isNotEmpty) {
          processIcon = _applicationInfoList[current.package]?.icon;
        }
      } else if (Platform.isWindows) {
      } else if (Platform.isMacOS) {
      } else if (Platform.isLinux) {}
    }
    if (current.package.isNotEmpty) {
      height += 18;
    }

    var settings = SettingManager.getConfig();
    final persist = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(current.persist!);

    String begin = "";
    String end = "";
    if (current.begin != null) {
      begin = DateFormat(
        "HH:mm:ss",
        settings.languageTag,
      ).format(current.begin!);
    }
    if (current.end != null) {
      end = DateFormat("HH:mm:ss", settings.languageTag).format(current.end!);
    }

    return Material(
      borderRadius: ThemeDefine.kBorderRadius,
      child: InkWell(
        onTap: isself
            ? null
            : () {
                onTapItem(current);
              },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: padding),
          width: double.infinity,
          height: height,
          child: Row(
            children: [
              const SizedBox(width: 5),
              SizedBox(
                width: 40,
                child: Text(
                  index.toString(),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: current.method.isNotEmpty
                      ? [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  begin,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  current.method,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],
                          ),
                        ]
                      : [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  persist,
                                  //"$persist Memory:${ProxyConfUtils.convertTrafficToStringDouble(current.memory)}",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: current.persist == current.end
                                        ? Colors.blue
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "$begin ~ $end",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: current.persist == current.end
                                        ? Colors.blue
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "${current.host}:${current.destination_port}",
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              const SizedBox(width: 5),
                              SizedBox(
                                child: Text(
                                  durTime,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "${current.source_ip}:${current.source_port}",
                                style: const TextStyle(fontSize: 12),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                current.protocol,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          if (processName.isNotEmpty) ...[
                            Row(
                              children: [
                                if (processIcon != null) ...[
                                  SizedBox(
                                    width: 12,
                                    height: 12,
                                    child: processIcon,
                                  ),
                                ],
                                Text(
                                  processName,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                          if (current.package.isNotEmpty) ...[
                            Row(
                              children: [
                                Text(
                                  current.package,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                          Row(
                            children: [
                              Text(
                                current.network,
                                style: const TextStyle(fontSize: 12),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "↑ ${ProxyConfUtils.convertTrafficToStringDouble(current.upload)}",
                                style: const TextStyle(fontSize: 12),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "↓ ${ProxyConfUtils.convertTrafficToStringDouble(current.download)}",
                                style: const TextStyle(fontSize: 12),
                              ),
                              if (current.upload_speed != 0) ...[
                                const SizedBox(width: 5),
                                Text(
                                  "↑ ${ProxyConfUtils.convertTrafficToStringDouble(current.upload_speed)}/s",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                              if (current.download_speed != 0) ...[
                                const SizedBox(width: 5),
                                Text(
                                  "↓ ${ProxyConfUtils.convertTrafficToStringDouble(current.download_speed)}/s",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  current.rule0,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  getChain(
                                    current.chain1.isNotEmpty
                                        ? [current.chain1, current.chain0]
                                        : [current.chain0],
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                ),
              ),
              /*Container(
                    padding: const EdgeInsets.all(padding),
                    child: isself
                        ? const SizedBox(
                            width: arrow_forward_ios_rounded,
                          )
                        : const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: arrow_forward_ios_rounded,
                          ),
                  ),*/
            ],
          ),
        ),
      ),
    );
  }

  void onTapMore() {
    final tcontext = Translations.of(context);
    List<Widget> widgets = [
      ListTile(
        title: Text(tcontext.meta.filter),
        leading: Icon(Icons.filter_list_alt),
        onTap: () async {
          Navigator.pop(context);
          onTapFilter();
        },
      ),
    ];

    showSheetWidgets(context: context, widgets: widgets);
  }

  void onTapFilter() async {
    NetConnectionFilter? newFilter = await Navigator.push(
      context,
      MaterialPageRoute(
        settings: NetConnectionsFilterScreen.routeSettings(),
        builder: (context) =>
            NetConnectionsFilterScreen(options: _filterAll, filter: _filter),
      ),
    );
    if (!mounted || newFilter == null) {
      return;
    }

    _filter = newFilter;
    _pagingController.refresh();
  }

  void onTapItem(StatistcsRecordsRequestIn current) async {
    /* final tcontext = Translations.of(context);
    Future<List<GroupItem>> getOptions(
        BuildContext context, SetStateCallback? setstate) async {
      List<GroupItemOptions> options = [];

      if (current.host.isNotEmpty) {
        options.add(GroupItemOptions(
            pushOptions: GroupItemPushOptions(
                name: tcontext.meta.domain,
                text: current.host,
                textWidthPercent: 0.33,
                onPush: () async {
                  DiversionGroupCustomEditOptions options =
                      DiversionGroupCustomEditOptions();
                  options.domain = current.host;

                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: DiversionGroupCustomScreen.routeSettings(),
                          builder: (context) =>
                              DiversionGroupCustomScreen(options: options)));
                })));
      }
      if (current.ip.isNotEmpty) {
        options.add(GroupItemOptions(
            pushOptions: GroupItemPushOptions(
                name: tcontext.meta.ip,
                text: current.ip,
                textWidthPercent: 0.33,
                onPush: () async {
                  DiversionGroupCustomEditOptions options =
                      DiversionGroupCustomEditOptions();
                  options.ipCidr = current.ip;

                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: DiversionGroupCustomScreen.routeSettings(),
                          builder: (context) =>
                              DiversionGroupCustomScreen(options: options)));
                })));
      }
      if (current.port.isNotEmpty) {
        options.add(GroupItemOptions(
            pushOptions: GroupItemPushOptions(
                name: tcontext.meta.port,
                text: current.port,
                textWidthPercent: 0.33,
                onPush: () async {
                  DiversionGroupCustomEditOptions options =
                      DiversionGroupCustomEditOptions();
                  options.port = current.port;

                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: DiversionGroupCustomScreen.routeSettings(),
                          builder: (context) =>
                              DiversionGroupCustomScreen(options: options)));
                })));
      }
      if (Platform.isAndroid && current.package.isNotEmpty) {
        options.add(GroupItemOptions(
            pushOptions: GroupItemPushOptions(
                name: tcontext.meta.packageName,
                text: current.package,
                textWidthPercent: 0.33,
                onPush: () async {
                  DiversionGroupCustomEditOptions options =
                      DiversionGroupCustomEditOptions();
                  options.package = current.package;

                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: DiversionGroupCustomScreen.routeSettings(),
                          builder: (context) =>
                              DiversionGroupCustomScreen(options: options)));
                })));
      }
      if (PlatformUtils.isPC() && current.process.isNotEmpty) {
        String processName = current.getProcessName();

        options.add(GroupItemOptions(
            pushOptions: GroupItemPushOptions(
                name: tcontext.meta.processName,
                text: processName,
                textWidthPercent: 0.33,
                onPush: () async {
                  DiversionGroupCustomEditOptions options =
                      DiversionGroupCustomEditOptions();
                  options.processName = processName;

                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: DiversionGroupCustomScreen.routeSettings(),
                          builder: (context) =>
                              DiversionGroupCustomScreen(options: options)));
                })));

        options.add(GroupItemOptions(
            pushOptions: GroupItemPushOptions(
                name: tcontext.meta.processPath,
                text: "${current.process[0]}:/.../$processName",
                textWidthPercent: 0.4,
                onPush: () async {
                  DiversionGroupCustomEditOptions options =
                      DiversionGroupCustomEditOptions();
                  options.processPath = current.process;

                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: DiversionGroupCustomScreen.routeSettings(),
                          builder: (context) =>
                              DiversionGroupCustomScreen(options: options)));
                })));
      }

      return [GroupItem(options: options)];
    }

    await Navigator.push(
        context,
        MaterialPageRoute(
            settings: GroupScreen.routeSettings("selectType"),
            builder: (context) => GroupScreen(
                  title: tcontext.NetConnectionsScreen.selectType,
                  getOptions: getOptions,
                )));
    setState(() {});*/
  }

  bool isSelf(StatistcsRecordsRequestIn current) {
    var remoteConfig = RemoteConfigManager.getConfig();
    if (current.host.isNotEmpty) {
      if (current.host == remoteConfig.host ||
          current.host.contains(".${remoteConfig.host}") ||
          current.host.contains(remoteConfig.sentry)) {
        return true;
      }
    }
    if (PlatformUtils.isPC()) {
      if (current.process.toLowerCase() ==
          Platform.resolvedExecutable.toLowerCase()) {
        return true;
      }
    }

    if (Platform.isAndroid) {
      if (current.package == AppUtils.getId()) {
        return true;
      }
    }
    String rule = getRule(current.rule0);
    if (rule == "protocol=dns") {
      return true;
    }
    return false;
  }

  Future<List<GroupItem>> getGroupOptions() async {
    final tcontext = Translations.of(context);

    List<GroupItemOptions> options = [
      GroupItemOptions(
        dateTimePeriodPickerOptions: GroupItemDateTimePeriodPickerOptions(
          name: tcontext.meta.dateTimePeriod,
          start: _queryBeginDate,
          end: _queryEndDate,
          minimumDate: _queryMinDate,
          maximumDate: _queryMaxDate,
          pickerType: DateTimePickerType.datetime,
          onPicker: _loading || _pageLoading
              ? null
              : (DateTime begin, DateTime end) async {
                  _queryBeginDate = begin;
                  _queryEndDate = end;
                  _pagingController.refresh();
                },
        ),
      ),
    ];
    return [GroupItem(options: options)];
  }
}
