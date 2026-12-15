import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:karing/app/local_services/vpn_service.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/utils/file_utils.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/path_utils.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_requests_out_destination_screen.dart';
import 'package:karing/screens/statistics_records_requests_out_package_screen.dart';
import 'package:karing/screens/statistics_records_requests_out_process_screen.dart';
import 'package:karing/screens/statistics_records_requests_out_screen.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_diversion_rules_screen.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_goroutines_screen.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_memory_screen.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_screen.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/theme_define.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/sheet.dart';
import 'package:sqlite_async/sqlite_async.dart';

class StatisticsRecordsScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "StatisticsRecordsScreen");
  }

  final String dbPath;
  final bool currentDB;
  const StatisticsRecordsScreen({
    super.key,
    required this.dbPath,
    required this.currentDB,
  });

  @override
  State<StatisticsRecordsScreen> createState() =>
      _StatisticsRecordsScreenState();
}

class _StatisticsRecordsScreenState
    extends LasyRenderingState<StatisticsRecordsScreen> {
  SqliteDatabase? _db;
  final List<StatistcsRecords> _records = [];
  bool _loading = true;
  bool _vpnStarted = false;

  @override
  void initState() {
    _buildData();
    super.initState();
  }

  @override
  void dispose() {
    _db?.close();
    super.dispose();
  }

  void _buildData() async {
    _loading = true;
    if (!mounted) {
      return;
    }

    _vpnStarted = await VPNService.getStarted();
    _db = SqliteDatabase(path: widget.dbPath);
    List<Map<String, dynamic>> tableExists = [];
    try {
      tableExists = await _db!.getAll(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='records';",
      );
    } catch (err, stacktrace) {
      Log.w("StatisticsRecordsScreen._buildData exception: ${err.toString()}");
    }
    if (tableExists.isEmpty) {
      _loading = false;
      Log.w(
        "StatisticsRecordsScreen._buildData: table 'records' does not exist",
      );
      if (!mounted) {
        return;
      }
      setState(() {});
      return;
    }
    if (widget.currentDB) {
      final cacheDays = SettingManager.getConfig().statistics.cacheDays;
      final delSql =
          "DELETE FROM records WHERE core_start < datetime('now', '-$cacheDays day');";
      try {
        await _db!.execute(delSql);
      } catch (err, stacktrace) {
        Log.w(
          "StatisticsRecordsScreen._buildData exception: ${err.toString()}",
        );
      }
    }

    final sql = '''
        WITH core_starts AS (
          SELECT 
            DISTINCT core_start 
          FROM records 
          WHERE 
            method = 'core:start'
        )
        SELECT 
          r.core_start, 
          MIN(r.persist) as min_persist, 
          MAX(r.persist) as max_persist 
        FROM records r
        INNER JOIN core_starts cs ON r.core_start = cs.core_start
        GROUP BY r.core_start 
        ORDER BY r.core_start DESC;''';

    try {
      var results = await _db!.getAll(sql);
      for (var row in results) {
        StatistcsRecords record = StatistcsRecords();
        record.fromRow(row);
        _records.add(record);
      }
      if (!mounted) {
        return;
      }
    } catch (err, stacktrace) {
      Log.w("StatisticsRecordsScreen._buildData exception: ${err.toString()}");
    }
    _loading = false;
    if (!mounted) {
      return;
    }
    setState(() {});

    if (widget.currentDB && !_vpnStarted && _records.isEmpty) {
      await _db?.close();
      _db = null;
      final paths1 = await PathUtils.statisticsDFilePaths();
      for (var path in paths1) {
        await FileUtils.deletePath(path);
      }
    }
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
                        tcontext.meta.records,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: ThemeConfig.kFontWeightTitle,
                          fontSize: ThemeConfig.kFontSizeTitle,
                        ),
                      ),
                    ),
                    SizedBox(width: 50),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _loading
                    ? Center(
                        child: SizedBox(
                          width: 26,
                          height: 26,
                          child: RepaintBoundary(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                      )
                    : _loadListView(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loadListView() {
    return Scrollbar(
      thumbVisibility: true,
      child: ListView.separated(
        itemCount: _records.length,
        itemBuilder: (BuildContext context, int index) {
          var current = _records[index];
          final canDelete = !widget.currentDB || !_vpnStarted || (index != 0);
          return createWidget(current, index, canDelete);
        },
        separatorBuilder: (BuildContext context, int index) {
          return const Divider(height: 1, thickness: 0.3);
        },
      ),
    );
  }

  Widget createWidget(StatistcsRecords current, int index, bool canDelete) {
    final tcontext = Translations.of(context);
    const double indexWidth = 40.0;
    const double rightWidth = 30.0;
    final settings = SettingManager.getConfig();
    final updateTime = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(current.core_start).toLocal());
    final begin = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(current.min_persist).toLocal());
    final end = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(current.max_persist).toLocal());

    return Material(
      borderRadius: ThemeDefine.kBorderRadius,
      child: InkWell(
        onTap: () {
          var widgets = [
            ListTile(
              title: Text(tcontext.meta.requestRecords),
              onTap: () async {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings:
                        StatistcsRecordsRequestsOutTableScreen.routeSettings(),
                    builder: (context) =>
                        StatistcsRecordsRequestsOutTableScreen(
                          db: _db!,
                          dateCoreStart: current.core_start,
                          datePersistBeginString: current.min_persist,
                          datePersistEndString: current.max_persist,
                          title: updateTime,
                        ),
                  ),
                );
              },
            ),
            ListTile(
              title: Text(tcontext.meta.trafficTrendChart),
              onTap: () async {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings:
                        StatisticsRecordsTranfficTrendChartScreen.routeSettings(),
                    builder: (context) =>
                        StatisticsRecordsTranfficTrendChartScreen(
                          db: _db!,
                          dateCoreStart: current.core_start,
                          datePersistBeginString: current.min_persist,
                          datePersistEndString: current.max_persist,
                          title: updateTime,
                        ),
                  ),
                );
              },
            ),
            ListTile(
              title: Text(
                "${tcontext.meta.trafficTrendChart}-${tcontext.meta.diversionRules}",
              ),
              onTap: () async {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings:
                        StatisticsRecordsTranfficTrendChartDiversionRulesScreen.routeSettings(),
                    builder: (context) =>
                        StatisticsRecordsTranfficTrendChartDiversionRulesScreen(
                          db: _db!,
                          dateCoreStart: current.core_start,
                          datePersistBeginString: current.min_persist,
                          datePersistEndString: current.max_persist,
                          title: updateTime,
                        ),
                  ),
                );
              },
            ),
            ListTile(
              title: Text(tcontext.meta.memoryTrendChart),
              onTap: () async {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings:
                        StatisticsRecordsTranfficTrendChartMemoryScreen.routeSettings(),
                    builder: (context) =>
                        StatisticsRecordsTranfficTrendChartMemoryScreen(
                          db: _db!,
                          dateCoreStart: current.core_start,
                          datePersistBeginString: current.min_persist,
                          datePersistEndString: current.max_persist,
                          title: updateTime,
                        ),
                  ),
                );
              },
            ),
            ListTile(
              title: Text(tcontext.meta.goroutinesTrendChart),
              onTap: () async {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings:
                        StatisticsRecordsTranfficTrendChartGoRoutinesScreen.routeSettings(),
                    builder: (context) =>
                        StatisticsRecordsTranfficTrendChartGoRoutinesScreen(
                          db: _db!,
                          dateCoreStart: current.core_start,
                          datePersistBeginString: current.min_persist,
                          datePersistEndString: current.max_persist,
                          title: updateTime,
                        ),
                  ),
                );
              },
            ),
            /*ListTile(
              title: Text(
                tcontext.meta.connectionChart,
              ),
              onTap: () async {
                Navigator.pop(context);
                //todo
              },
            ),*/
            ListTile(
              title: Text(
                "${tcontext.meta.trafficStatistics}-${tcontext.meta.destination}",
              ),
              onTap: () async {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings:
                        StatistcsRecordsRequestsOutDestinationScreen.routeSettings(),
                    builder: (context) =>
                        StatistcsRecordsRequestsOutDestinationScreen(
                          db: _db!,
                          dateCoreStart: current.core_start,
                          datePersistBeginString: current.min_persist,
                          datePersistEndString: current.max_persist,
                          title: updateTime,
                        ),
                  ),
                );
              },
            ),
            if (PlatformUtils.isPC()) ...[
              ListTile(
                title: Text(
                  "${tcontext.meta.trafficStatistics}-${tcontext.meta.processPath}",
                ),
                onTap: () async {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      settings:
                          StatistcsRecordsRequestsOutProcessScreen.routeSettings(),
                      builder: (context) =>
                          StatistcsRecordsRequestsOutProcessScreen(
                            db: _db!,
                            dateCoreStart: current.core_start,
                            datePersistBeginString: current.min_persist,
                            datePersistEndString: current.max_persist,
                            title: updateTime,
                          ),
                    ),
                  );
                },
              ),
            ],
            if (Platform.isAndroid) ...[
              ListTile(
                title: Text(
                  "${tcontext.meta.trafficStatistics}-${tcontext.meta.packageName}",
                ),
                onTap: () async {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      settings:
                          StatistcsRecordsRequestsOutPackageScreen.routeSettings(),
                      builder: (context) =>
                          StatistcsRecordsRequestsOutPackageScreen(
                            db: _db!,
                            dateCoreStart: current.core_start,
                            datePersistBeginString: current.min_persist,
                            datePersistEndString: current.max_persist,
                            title: updateTime,
                          ),
                    ),
                  );
                },
              ),
            ],
          ];
          showSheetWidgets(context: context, widgets: widgets);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          width: double.infinity,
          height: ThemeConfig.kListItemHeight2,
          child: Row(
            children: [
              SizedBox(
                width: indexWidth,
                child: Text(
                  (index + 1).toString(),
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: ThemeConfig.kFontSizeGroupItem),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      updateTime,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: ThemeConfig.kFontSizeGroupItem,
                      ),
                    ),
                    Text(
                      "$begin ~ $end",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: rightWidth,
                height: ThemeConfig.kListItemHeight2 - 2,
                child: !canDelete
                    ? SizedBox.shrink()
                    : InkWell(
                        onTap: () async {
                          onTapDelete(current);
                        },
                        child: const Icon(
                          Icons.remove_circle_outlined,
                          size: 26,
                          color: Colors.red,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onTapDelete(StatistcsRecords record) async {
    final tcontext = Translations.of(context);
    bool? del = await DialogUtils.showConfirmDialog(
      context,
      tcontext.meta.removeConfirm,
    );
    if (del == true) {
      try {
        await _db!.execute(
          "DELETE FROM records WHERE core_start = '${record.core_start}';",
        );
        _records.removeWhere((elem) => elem.core_start == record.core_start);
      } catch (err, stacktrace) {
        if (!mounted) {
          return;
        }
        DialogUtils.showExceptionDialog(context, err, stacktrace);
      }

      setState(() {});
    }
  }
}
