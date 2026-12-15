import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/utils/log.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/group_item_creator.dart';
import 'package:karing/screens/group_item_options.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/multi_checkbox.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:tuple/tuple.dart';
import 'package:board_datetime_picker/board_datetime_picker.dart';

class StatisticsRecordsTranfficDistributionChartScreen
    extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(
      name: "StatisticsRecordsTranfficDistributionChartScreen",
    );
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatisticsRecordsTranfficDistributionChartScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatisticsRecordsTranfficDistributionChartScreen> createState() =>
      _StatisticsRecordsTranfficDistributionChartScreenState();
}

enum DurationUnit {
  second(name: "second"),
  minute(name: "minute"),
  hour(name: "hour"),
  day(name: "day");

  const DurationUnit({required this.name});
  final String name;
}

enum TranfficChartLineItemType {
  totalDownload,
  totalUpload,
  directDownload,
  directUpload,
  proxyDownload,
  proxyUpload;

  static String getText(BuildContext context, TranfficChartLineItemType type) {
    final tcontext = Translations.of(context);
    switch (type) {
      case totalDownload:
        return "↓ ${tcontext.meta.trafficTotal}";
      case totalUpload:
        return "↑ ${tcontext.meta.trafficTotal}";
      case directDownload:
        return "↓ ${tcontext.meta.trafficDirect}";
      case directUpload:
        return "↑ ${tcontext.meta.trafficDirect}";
      case proxyDownload:
        return "↓ ${tcontext.meta.trafficProxy}";
      case proxyUpload:
        return "↑ ${tcontext.meta.trafficProxy}";
    }
  }

  static List<int> getIndexs() {
    return [
      totalDownload.index,
      totalUpload.index,
      directDownload.index,
      directUpload.index,
      proxyDownload.index,
      proxyUpload.index,
    ];
  }
}

class TranfficChartLineItem {
  TranfficChartLineItem({required this.type, required this.color});
  TranfficChartLineItemType type;
  Color color;
  List<FlSpot> spots = [];
  double maxY = 0;
  bool show = true;
}

class _StatisticsRecordsTranfficDistributionChartScreenState
    extends
        LasyRenderingState<StatisticsRecordsTranfficDistributionChartScreen> {
  late DateTime _queryMinDate;
  late DateTime _queryMaxDate;
  late DateTime _queryBeginDate;
  late DateTime _queryEndDate;
  DurationUnit _queryUnit = DurationUnit.second;
  String _begin = "";
  String _end = "";
  final Map<double, String> _xWithoutDate = {};
  final Map<double, String> _xWithDate = {};
  final Map<String, String> _xWithEvent = {};

  final List<String> _toolTips = [];
  final List<TranfficChartLineItem> _lineItems = [
    TranfficChartLineItem(
      type: TranfficChartLineItemType.totalDownload,
      color: Colors.red,
    ),
    TranfficChartLineItem(
      type: TranfficChartLineItemType.totalUpload,
      color: Colors.purple,
    ),
    TranfficChartLineItem(
      type: TranfficChartLineItemType.directDownload,
      color: Colors.blue,
    ),
    TranfficChartLineItem(
      type: TranfficChartLineItemType.directUpload,
      color: Colors.brown,
    ),
    TranfficChartLineItem(
      type: TranfficChartLineItemType.proxyDownload,
      color: Colors.green,
    ),
    TranfficChartLineItem(
      type: TranfficChartLineItemType.proxyUpload,
      color: Colors.greenAccent,
    ),
  ];
  bool _loading = true;

  @override
  void initState() {
    _queryBeginDate = DateTime.parse(widget.datePersistBeginString).toLocal();
    _queryEndDate = DateTime.parse(widget.datePersistEndString).toLocal();
    _queryMinDate = _queryBeginDate;
    _queryMaxDate = _queryEndDate;
    final durations = _queryMaxDate.difference(_queryMinDate);
    if (durations.inHours > 0) {
      _queryUnit = DurationUnit.minute;
    }

    _buildData();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _buildData() async {
    _loading = true;
    if (!mounted) {
      return;
    }
    setState(() {});

    _end = "";
    for (int index = 0; index < _lineItems.length; ++index) {
      _lineItems[index].spots = [];
    }
    _xWithoutDate.clear();
    _xWithDate.clear();
    _xWithEvent.clear();
    String strftimeFormat = "";
    String datetimeWithoutFormat = "";
    String datetimeFormat = "";
    String datetimeLastFormat = "";
    String persistLimit = "";
    switch (_queryUnit) {
      case DurationUnit.second:
        strftimeFormat = "%Y-%m-%d %H:%M:%S";
        datetimeWithoutFormat = "HH:mm:ss";
        datetimeFormat = "MM-dd HH:mm:ss";
        datetimeLastFormat = "yyyy-MM-dd HH:mm:ss";
        persistLimit =
            " AND persist <= datetime(core_start, '24 hour') AND persist >= '${_queryBeginDate.toLocal()}' AND persist <= '${_queryEndDate.toLocal()}'";
        break;
      case DurationUnit.minute:
        strftimeFormat = "%Y-%m-%d %H:%M";
        datetimeWithoutFormat = "HH:mm";
        datetimeFormat = "MM-dd HH:mm";
        datetimeLastFormat = "yyyy-MM-dd HH:mm";
        persistLimit =
            " AND persist <= datetime(core_start, '30 day') AND persist >= '${_queryBeginDate.toLocal()}' AND persist <= '${_queryEndDate.toLocal()}'";
        break;
      case DurationUnit.hour:
        strftimeFormat = "%Y-%m-%d %H";
        datetimeWithoutFormat = "HH";
        datetimeFormat = "MM-dd HH";
        datetimeLastFormat = "yyyy-MM-dd HH";
        persistLimit =
            " AND persist >= '${_queryBeginDate.toLocal()}' AND persist <= '${_queryEndDate.toLocal()}'";
        break;
      case DurationUnit.day:
        strftimeFormat = "%Y-%m-%d";
        datetimeFormat = "MM-dd";
        datetimeLastFormat = "yyyy-MM-dd";
        persistLimit =
            " AND persist >= '${_queryBeginDate.toLocal()}' AND persist <= '${_queryEndDate.toLocal()}'";
        break;
    }
    var settings = SettingManager.getConfig();
    _begin = DateFormat(
      datetimeLastFormat,
      settings.languageTag,
    ).format(DateTime.parse(widget.datePersistBeginString).toLocal());

    final sql =
        "SELECT strftime('$strftimeFormat', datetime(persist, 'localtime')) AS persist, total_upload, total_download, total_upload_direct, total_download_direct FROM records WHERE core_start='${widget.dateCoreStart}' $persistLimit  GROUP BY strftime('$strftimeFormat', datetime(persist, 'localtime'));";
    final sqlEvent =
        "SELECT strftime('$strftimeFormat', datetime(persist, 'localtime')) AS persist, begin, method FROM records WHERE core_start='${widget.dateCoreStart}' $persistLimit AND method !='';";

    try {
      var results = await widget.db.getAll(sql);
      if (!mounted) {
        return;
      }

      for (int index = 0; index < _lineItems.length; ++index) {
        _lineItems[index].maxY = 0;
        _lineItems[index].spots = List<FlSpot>.generate(
          results.length,
          (i) => FlSpot(0, 0),
        );
      }
      int spot = 0;
      for (var row in results) {
        StatistcsRecordsTranffic record = StatistcsRecordsTranffic();
        record.fromRow(row);
        int index = spot;
        _lineItems[TranfficChartLineItemType.totalDownload.index].spots[index] =
            FlSpot(spot.toDouble(), record.total_download.toDouble());
        _lineItems[TranfficChartLineItemType.totalUpload.index].spots[index] =
            FlSpot(spot.toDouble(), record.total_upload.toDouble());

        _lineItems[TranfficChartLineItemType.directDownload.index]
            .spots[index] = FlSpot(
          spot.toDouble(),
          record.total_download_direct.toDouble(),
        );
        _lineItems[TranfficChartLineItemType.directUpload.index].spots[index] =
            (FlSpot(spot.toDouble(), record.total_upload_direct.toDouble()));

        _lineItems[TranfficChartLineItemType.proxyDownload.index].spots[index] =
            FlSpot(
              spot.toDouble(),
              (record.total_download - record.total_download_direct).toDouble(),
            );
        _lineItems[TranfficChartLineItemType.proxyUpload.index].spots[index] =
            FlSpot(
              spot.toDouble(),
              (record.total_upload - record.total_upload_direct).toDouble(),
            );

        if (_lineItems[TranfficChartLineItemType.totalDownload.index].maxY <
            record.total_download) {
          _lineItems[TranfficChartLineItemType.totalDownload.index].maxY =
              record.total_download.toDouble();
        }
        if (_lineItems[TranfficChartLineItemType.totalUpload.index].maxY <
            record.total_upload) {
          _lineItems[TranfficChartLineItemType.totalUpload.index].maxY = record
              .total_upload
              .toDouble();
        }

        if (_lineItems[TranfficChartLineItemType.directDownload.index].maxY <
            record.total_download_direct) {
          _lineItems[TranfficChartLineItemType.directDownload.index].maxY =
              record.total_download_direct.toDouble();
        }
        if (_lineItems[TranfficChartLineItemType.directUpload.index].maxY <
            record.total_upload_direct) {
          _lineItems[TranfficChartLineItemType.directUpload.index].maxY = record
              .total_upload_direct
              .toDouble();
        }

        if (_lineItems[TranfficChartLineItemType.proxyDownload.index].maxY <
            (record.total_download - record.total_download_direct)) {
          _lineItems[TranfficChartLineItemType.proxyDownload.index].maxY =
              (record.total_download - record.total_download_direct).toDouble();
        }

        if (_lineItems[TranfficChartLineItemType.proxyUpload.index].maxY <
            (record.total_upload - record.total_upload_direct)) {
          _lineItems[TranfficChartLineItemType.proxyUpload.index].maxY =
              (record.total_upload - record.total_upload_direct).toDouble();
        }

        if (record.persist != null) {
          final date = DateFormat(
            datetimeWithoutFormat,
            settings.languageTag,
          ).format(record.persist!);
          final date1 = DateFormat(
            datetimeFormat,
            settings.languageTag,
          ).format(record.persist!);
          _xWithoutDate[spot.toDouble()] = date;
          _xWithDate[spot.toDouble()] = date1;

          _end = DateFormat(
            datetimeLastFormat,
            settings.languageTag,
          ).format(record.persist!);
        }

        ++spot;
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficDistributionChartScreen._buildData exception: ${err.toString()}",
      );
    }
    try {
      var results = await widget.db.getAll(sqlEvent);
      if (!mounted) {
        return;
      }

      for (var row in results) {
        StatistcsRecordsTranfficMethod record =
            StatistcsRecordsTranfficMethod();
        record.fromRow(row);

        if (record.persist != null) {
          final date1 = DateFormat(
            datetimeFormat,
            settings.languageTag,
          ).format(record.persist!);
          _xWithEvent[date1] = record.method != "track:idle"
              ? record.method
              : "";
        }
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficDistributionChartScreen._buildData exception: ${err.toString()}",
      );
    }
    if (!mounted) {
      return;
    }
    _loading = false;
    setState(() {});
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
                        widget.title,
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
                child: Padding(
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
                      Text("$_begin ~ $_end"),
                      SizedBox(height: 5),
                      Text(
                        "${tcontext.meta.queryResultCount}:${_lineItems[TranfficChartLineItemType.totalDownload.index].spots.length}",
                      ),
                      SizedBox(height: 5),
                      MultiCheckBox(
                        options: getTexts(),
                        optionsColors: getColors(),
                        selectedIndexs: getSelectIndexs(),
                        onOptionsSelected: (indexs) {
                          for (int i = 0; i < _lineItems.length; ++i) {
                            _lineItems[i].show = indexs.contains(i);
                          }
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 5),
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
                            : LineChart(
                                LineChartData(
                                  lineTouchData: LineTouchData(
                                    handleBuiltInTouches: true,
                                    touchTooltipData: LineTouchTooltipData(
                                      maxContentWidth: 300,
                                      getTooltipColor: (touchedSpot) =>
                                          Colors.blueGrey,
                                      getTooltipItems: (touchedSpots) {
                                        touchedSpots.sort((a, b) {
                                          return a.barIndex - b.barIndex;
                                        });
                                        return touchedSpots.map((
                                          LineBarSpot touchedSpot,
                                        ) {
                                          final textStyle = TextStyle(
                                            color:
                                                touchedSpot
                                                    .bar
                                                    .gradient
                                                    ?.colors
                                                    .first ??
                                                touchedSpot.bar.color ??
                                                Colors.blueGrey,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          );
                                          String type =
                                              _toolTips[touchedSpot.barIndex];

                                          if (touchedSpot.barIndex == 0) {
                                            final date =
                                                _xWithDate[touchedSpots
                                                    .first
                                                    .x];

                                            if (date != null &&
                                                date.isNotEmpty) {
                                              final event = _xWithEvent[date];
                                              if (event != null &&
                                                  event.isNotEmpty) {
                                                type = "$date\n$event\n$type";
                                              } else {
                                                type = "$date\n$type";
                                              }
                                            }
                                          }
                                          final tranffic =
                                              ProxyConfUtils.convertTrafficToStringDouble(
                                                touchedSpot.y,
                                              );
                                          return LineTooltipItem(
                                            "$type:$tranffic",
                                            textStyle,
                                          );
                                        }).toList();
                                      },
                                    ),
                                    touchCallback:
                                        (
                                          FlTouchEvent event,
                                          LineTouchResponse? lineTouch,
                                        ) {
                                          if (!event
                                                  .isInterestedForInteractions ||
                                              lineTouch == null ||
                                              lineTouch.lineBarSpots == null) {
                                            return;
                                          }
                                          //todo
                                        },
                                  ),
                                  gridData: const FlGridData(show: true),
                                  titlesData: FlTitlesData(
                                    rightTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: rightTitleWidgets,
                                        reservedSize: 65,
                                      ),
                                    ),
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: bottomTitleWidgets,
                                        reservedSize: 40,
                                      ),
                                    ),
                                    topTitles: const AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    leftTitles: AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                  ),
                                  borderData: null,
                                  lineBarsData: lineBarsData(),
                                  minX: 0,
                                  maxX: 0,
                                  maxY: maxY(),
                                  minY: 0,
                                ),
                                duration: const Duration(milliseconds: 250),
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

  List<String> getTexts() {
    List<String> texts = [];
    for (var item in _lineItems) {
      texts.add(TranfficChartLineItemType.getText(context, item.type));
    }
    return texts;
  }

  List<Color> getColors() {
    List<Color> colors = [];
    for (var item in _lineItems) {
      colors.add(item.color);
    }
    return colors;
  }

  List<int> getSelectIndexs() {
    List<int> indexs = [];
    for (int i = 0; i < _lineItems.length; ++i) {
      if (_lineItems[i].show) {
        indexs.add(i);
      }
    }
    return indexs;
  }

  Future<List<GroupItem>> getGroupOptions() async {
    final tcontext = Translations.of(context);

    List<Tuple2<String, String>> tupleStrings = [
      Tuple2(DurationUnit.second.name, tcontext.meta.seconds),
    ];
    final durations = _queryMaxDate.difference(_queryMinDate);
    if (durations.inMinutes > 0) {
      tupleStrings.add(Tuple2(DurationUnit.minute.name, tcontext.meta.minutes));
    }
    if (durations.inHours > 0) {
      tupleStrings.add(Tuple2(DurationUnit.hour.name, tcontext.meta.hours));
    }
    if (durations.inDays > 0) {
      tupleStrings.add(Tuple2(DurationUnit.day.name, tcontext.meta.days));
    }
    final samplingUnitSecondTips = tcontext.meta.queryLimit(
      p: "1${tcontext.meta.days}",
    );
    final samplingUnitMiniteTips = tcontext.meta.queryLimit(
      p: "30${tcontext.meta.days}",
    );
    List<GroupItemOptions> options = [
      GroupItemOptions(
        dateTimePeriodPickerOptions: GroupItemDateTimePeriodPickerOptions(
          name: tcontext.meta.dateTimePeriod,
          start: _queryBeginDate,
          end: _queryEndDate,
          minimumDate: _queryMinDate,
          maximumDate: _queryMaxDate,
          pickerType: DateTimePickerType.datetime,
          onPicker: _loading
              ? null
              : (DateTime begin, DateTime end) async {
                  _queryBeginDate = begin;
                  _queryEndDate = end;
                  setState(() {});
                  _buildData();
                },
        ),
      ),
      GroupItemOptions(
        stringPickerOptions: GroupItemStringPickerOptions(
          name: tcontext.meta.samplingUnit,
          tips:
              "${tcontext.meta.seconds}:$samplingUnitSecondTips\n${tcontext.meta.minutes}:$samplingUnitMiniteTips",
          selected: _queryUnit.name,
          tupleStrings: tupleStrings,
          onPicker: _loading
              ? null
              : (String? selected) async {
                  if (selected == DurationUnit.second.name) {
                    _queryUnit = DurationUnit.second;
                  } else if (selected == DurationUnit.minute.name) {
                    _queryUnit = DurationUnit.minute;
                  } else if (selected == DurationUnit.hour.name) {
                    _queryUnit = DurationUnit.hour;
                  } else if (selected == DurationUnit.day.name) {
                    _queryUnit = DurationUnit.day;
                  }
                  setState(() {});
                  _buildData();
                },
        ),
      ),
    ];
    return [GroupItem(options: options)];
  }

  double maxY() {
    List<double> ys = [];
    if (_lineItems[TranfficChartLineItemType.totalDownload.index].show) {
      ys.add(_lineItems[TranfficChartLineItemType.totalDownload.index].maxY);
    }
    if (_lineItems[TranfficChartLineItemType.totalUpload.index].show) {
      ys.add(_lineItems[TranfficChartLineItemType.totalUpload.index].maxY);
    }
    if (_lineItems[TranfficChartLineItemType.directDownload.index].show) {
      ys.add(_lineItems[TranfficChartLineItemType.directDownload.index].maxY);
    }
    if (_lineItems[TranfficChartLineItemType.directUpload.index].show) {
      ys.add(_lineItems[TranfficChartLineItemType.directUpload.index].maxY);
    }
    if (_lineItems[TranfficChartLineItemType.proxyDownload.index].show) {
      ys.add(_lineItems[TranfficChartLineItemType.proxyDownload.index].maxY);
    }
    if (_lineItems[TranfficChartLineItemType.proxyUpload.index].show) {
      ys.add(_lineItems[TranfficChartLineItemType.proxyUpload.index].maxY);
    }
    if (ys.isEmpty) {
      return 0;
    }
    ys.sort(sort);
    return ys[0];
  }

  int sort(double a, double b) {
    if (a == b) {
      return 0;
    }
    return b - a > 0 ? 1 : -1;
  }

  List<LineChartBarData> lineBarsData() {
    final tcontext = Translations.of(context);
    _toolTips.clear();
    if (_lineItems[TranfficChartLineItemType.totalDownload.index].show) {
      _toolTips.add("↓ ${tcontext.meta.trafficTotal}");
    }
    if (_lineItems[TranfficChartLineItemType.totalUpload.index].show) {
      _toolTips.add("↑ ${tcontext.meta.trafficTotal}");
    }
    if (_lineItems[TranfficChartLineItemType.directDownload.index].show) {
      _toolTips.add("↓ ${tcontext.meta.trafficDirect}");
    }
    if (_lineItems[TranfficChartLineItemType.directUpload.index].show) {
      _toolTips.add("↑ ${tcontext.meta.trafficDirect}");
    }
    if (_lineItems[TranfficChartLineItemType.proxyDownload.index].show) {
      _toolTips.add("↓ ${tcontext.meta.trafficProxy}");
    }
    if (_lineItems[TranfficChartLineItemType.proxyUpload.index].show) {
      _toolTips.add("↑ ${tcontext.meta.trafficProxy}");
    }
    final data = [
      if (_lineItems[TranfficChartLineItemType.totalDownload.index].show) ...[
        lineChartBarData1TotalDownload,
      ],
      if (_lineItems[TranfficChartLineItemType.totalUpload.index].show) ...[
        lineChartBarData1TotalUpload,
      ],
      if (_lineItems[TranfficChartLineItemType.directDownload.index].show) ...[
        lineChartBarData1DirectDownload,
      ],
      if (_lineItems[TranfficChartLineItemType.directUpload.index].show) ...[
        lineChartBarData1DirectUpload,
      ],
      if (_lineItems[TranfficChartLineItemType.proxyDownload.index].show) ...[
        lineChartBarData1ProxyDownload,
      ],
      if (_lineItems[TranfficChartLineItemType.proxyUpload.index].show) ...[
        lineChartBarData1ProxyUpload,
      ],
    ];
    return data;
  }

  LineChartBarData get lineChartBarData1TotalDownload => LineChartBarData(
    isCurved: true,
    curveSmoothness: 0,
    color: _lineItems[TranfficChartLineItemType.totalDownload.index].color,
    barWidth: 2,
    isStrokeCapRound: true,
    dotData: const FlDotData(show: false),
    belowBarData: BarAreaData(show: false),
    spots: _lineItems[TranfficChartLineItemType.totalDownload.index].spots,
  );

  LineChartBarData get lineChartBarData1TotalUpload => LineChartBarData(
    isCurved: true,
    curveSmoothness: 0,
    color: _lineItems[TranfficChartLineItemType.totalUpload.index].color,
    barWidth: 2,
    isStrokeCapRound: true,
    dotData: const FlDotData(show: false),
    belowBarData: BarAreaData(show: false),
    spots: _lineItems[TranfficChartLineItemType.totalUpload.index].spots,
  );

  LineChartBarData get lineChartBarData1DirectDownload => LineChartBarData(
    isCurved: true,
    curveSmoothness: 0,
    color: _lineItems[TranfficChartLineItemType.directDownload.index].color,
    barWidth: 2,
    isStrokeCapRound: true,
    dotData: const FlDotData(show: false),
    belowBarData: BarAreaData(show: false),
    spots: _lineItems[TranfficChartLineItemType.directDownload.index].spots,
  );

  LineChartBarData get lineChartBarData1DirectUpload => LineChartBarData(
    isCurved: true,
    curveSmoothness: 0,
    color: _lineItems[TranfficChartLineItemType.directUpload.index].color,
    barWidth: 2,
    isStrokeCapRound: true,
    dotData: const FlDotData(show: false),
    belowBarData: BarAreaData(show: false),
    spots: _lineItems[TranfficChartLineItemType.directUpload.index].spots,
  );

  LineChartBarData get lineChartBarData1ProxyDownload => LineChartBarData(
    isCurved: true,
    curveSmoothness: 0,
    color: _lineItems[TranfficChartLineItemType.proxyDownload.index].color,
    barWidth: 2,
    isStrokeCapRound: true,
    dotData: const FlDotData(show: false),
    belowBarData: BarAreaData(show: false),
    spots: _lineItems[TranfficChartLineItemType.proxyDownload.index].spots,
  );

  LineChartBarData get lineChartBarData1ProxyUpload => LineChartBarData(
    isCurved: true,
    curveSmoothness: 0,
    color: _lineItems[TranfficChartLineItemType.proxyUpload.index].color,
    barWidth: 2,
    isStrokeCapRound: true,
    dotData: const FlDotData(show: false),
    belowBarData: BarAreaData(show: false),
    spots: _lineItems[TranfficChartLineItemType.proxyUpload.index].spots,
  );

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 10);
    final text = _xWithoutDate[value] ?? "";

    return SideTitleWidget(
      meta: meta,
      child: Text(text, style: style),
    );
  }

  Widget rightTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 10);

    return SideTitleWidget(
      meta: meta,
      child: Text(
        ProxyConfUtils.convertTrafficToStringDouble(value, fixed: 2),
        style: style,
      ),
    );
  }
}
