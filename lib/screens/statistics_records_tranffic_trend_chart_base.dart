import 'package:board_datetime_picker/board_datetime_picker.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/group_item_creator.dart';
import 'package:karing/screens/group_item_options.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_tranffic_define.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/widgets/multi_checkbox.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:tuple/tuple.dart';

abstract class StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget
    extends StatefulWidget {
  const StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget({super.key});
}

abstract class StatisticsRecordsTranfficTrendChartStateBase<
  T extends StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget
>
    extends State<T> {
  late DateTime queryMinDate;
  late DateTime queryMaxDate;
  late DateTime queryBeginDate;
  late DateTime queryEndDate;
  DurationUnit queryUnit = DurationUnit.second;
  bool showArrow = true;

  final Map<String, String> _xWithEvent = {};
  final List<String> _toolTips = [];
  final List<Tuple2<String, TranfficChartLineItem>> lineItems = [];
  bool _loading = true;

  @override
  void initState() {
    queryBeginDate = DateTime.parse(getDatePersistBeginString()).toLocal();
    queryEndDate = DateTime.parse(getDatePersistEndString()).toLocal();
    queryMinDate = queryBeginDate;
    queryMaxDate = queryEndDate;
    final durations = queryMaxDate.difference(queryMinDate);
    if (durations.inHours > 0) {
      queryUnit = DurationUnit.minute;
    }

    _buildData();
    super.initState();
  }

  String getTitle();
  String getResultCountText(BuildContext context);
  String getCoreStartString();
  String getDatePersistBeginString();
  String getDatePersistEndString();
  SqliteDatabase getDB();
  Future<void> buildRuleData(StatisticsRecordsQueryFormat queryFormat) async {}
  Future<void> buildSpotDatas(StatisticsRecordsQueryFormat queryFormat) async {}

  void _buildData() async {
    _loading = true;
    if (!mounted) {
      return;
    }
    setState(() {});

    final queryFormat = StatisticsRecordsQueryFormat.getByUnit(
      queryUnit,
      queryBeginDate,
      queryEndDate,
      DurationUnit.hoursForUnitSecond,
      DurationUnit.daysForUnitMinite,
    );

    await buildRuleData(queryFormat);
    await buildEventData(queryFormat);
    await buildSpotDatas(queryFormat);

    if (!mounted) {
      return;
    }
    _loading = false;
    setState(() {});
  }

  Future<void> buildEventData(StatisticsRecordsQueryFormat queryFormat) async {
    _xWithEvent.clear();
    var settings = SettingManager.getConfig();
    final sql =
        '''
        SELECT 
          strftime('${queryFormat.strftimeFormat}', datetime(persist, 'localtime')) AS persist, 
          begin,
          method 
        FROM records 
        WHERE 
          core_start='${getCoreStartString()}'
          ${queryFormat.persistLimit} 
          AND method !='';''';
    try {
      var results = await getDB().getAll(sql);
      if (!mounted) {
        return;
      }

      for (var row in results) {
        StatistcsRecordsTranfficMethod record =
            StatistcsRecordsTranfficMethod();
        record.fromRow(row);

        if (record.persist != null) {
          final date1 = DateFormat(
            queryFormat.datetimeFormat,
            settings.languageTag,
          ).format(record.persist!);
          if (record.method.isNotEmpty && record.method != "track:idle") {
            _xWithEvent[date1] = record.method;
          }
        }
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget.buildEventData exception: ${err.toString()}",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingManager.getConfig();
    final begin = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(getDatePersistBeginString()).toLocal());
    final end = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
      settings.languageTag,
    ).format(DateTime.parse(getDatePersistEndString()).toLocal());
    String resultCount = getResultCountText(context);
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
                        getTitle(),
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
                      Text(resultCount),
                      SizedBox(height: 5),
                      MultiCheckBox(
                        options: getTexts(),
                        optionsColors: getColors(),
                        selectedIndexs: getSelectIndexs(),
                        onOptionsSelected: (indexs) {
                          for (int i = 0; i < lineItems.length; ++i) {
                            lineItems[i].item2.show = indexs.contains(i);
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

                                          if (touchedSpots[0].barIndex ==
                                              touchedSpot.barIndex) {
                                            late Duration duration;
                                            switch (queryUnit) {
                                              case DurationUnit.second:
                                                duration = Duration(
                                                  seconds: touchedSpots.first.x
                                                      .toInt(),
                                                );
                                              case DurationUnit.minute:
                                                duration = Duration(
                                                  minutes: touchedSpots.first.x
                                                      .toInt(),
                                                );
                                              case DurationUnit.hour:
                                                duration = Duration(
                                                  hours: touchedSpots.first.x
                                                      .toInt(),
                                                );
                                              case DurationUnit.day:
                                                duration = Duration(
                                                  days: touchedSpots.first.x
                                                      .toInt(),
                                                );
                                            }
                                            DateTime dt = queryBeginDate.add(
                                              duration,
                                            );
                                            final queryFormat =
                                                StatisticsRecordsQueryFormat.getByUnit(
                                                  queryUnit,
                                                  queryBeginDate,
                                                  queryEndDate,
                                                  DurationUnit
                                                      .hoursForUnitSecond,
                                                  DurationUnit
                                                      .daysForUnitMinite,
                                                );
                                            final settings =
                                                SettingManager.getConfig();
                                            final date = DateFormat(
                                              queryFormat.datetimeFormat,
                                              settings.languageTag,
                                            ).format(dt);
                                            final event = _xWithEvent[date];
                                            if (event != null &&
                                                event.isNotEmpty) {
                                              type = "$date\n$event\n$type";
                                            } else {
                                              type = "$date\n$type";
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
                                              lineTouch.lineBarSpots == null ||
                                              lineTouch.lineBarSpots!.isEmpty) {
                                            setState(() {
                                              // _interactedSpotIndex = -1;
                                            });

                                            return;
                                          }
                                          setState(() {
                                            // _interactedSpotIndex = lineTouch
                                            //     .lineBarSpots!.first.spotIndex;
                                          });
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
                                  minY: 0,
                                  maxX: maxX(),
                                  maxY: maxY(),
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
    for (int i = 0; i < lineItems.length; ++i) {
      if (showArrow) {
        if (i % 2 == 0) {
          texts.add("↓ ${lineItems[i].item1}");
        } else {
          texts.add("↑ ${lineItems[i].item1}");
        }
      } else {
        if (i % 2 == 0) {
          texts.add(lineItems[i].item1);
        } else {
          texts.add(lineItems[i].item1);
        }
      }
    }
    return texts;
  }

  List<Color> getColors() {
    List<Color> colors = [];
    for (var item in lineItems) {
      colors.add(item.item2.color);
    }
    return colors;
  }

  List<int> getSelectIndexs() {
    List<int> indexs = [];
    for (int i = 0; i < lineItems.length; ++i) {
      if (lineItems[i].item2.show) {
        indexs.add(i);
      }
    }
    return indexs;
  }

  double maxX() {
    double value = 0;
    var diff = queryEndDate.difference(queryBeginDate);
    switch (queryUnit) {
      case DurationUnit.second:
        if (diff.inHours > DurationUnit.hoursForUnitSecond) {
          diff = Duration(hours: DurationUnit.hoursForUnitSecond);
        }
        value = diff.inSeconds.toDouble();
        break;
      case DurationUnit.minute:
        if (diff.inDays > DurationUnit.daysForUnitMinite) {
          diff = Duration(days: DurationUnit.daysForUnitMinite);
        }
        value = diff.inMinutes.toDouble();
        break;
      case DurationUnit.hour:
        value = diff.inHours.toDouble();
        break;
      case DurationUnit.day:
        value = diff.inDays.toDouble();
        break;
    }
    return value;
  }

  double maxY() {
    List<double> ys = [];
    for (var item in lineItems) {
      if (item.item2.show) {
        ys.add(item.item2.maxY);
      }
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
    _toolTips.clear();
    List<LineChartBarData> data = [];
    for (int i = 0; i < lineItems.length; ++i) {
      if (lineItems[i].item2.show) {
        if (showArrow) {
          if (i % 2 == 0) {
            _toolTips.add("↓ ${lineItems[i].item1}");
          } else {
            _toolTips.add("↑ ${lineItems[i].item1}");
          }
        } else {
          if (i % 2 == 0) {
            _toolTips.add(lineItems[i].item1);
          } else {
            _toolTips.add(lineItems[i].item1);
          }
        }

        data.add(
          getLineChartBarData(
            lineItems[i].item2.color,
            lineItems[i].item2.spots,
          ),
        );
      }
    }

    return data;
  }

  LineChartBarData getLineChartBarData(Color color, List<FlSpot> spots) {
    return LineChartBarData(
      isCurved: true,
      curveSmoothness: 0,
      color: color,
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(show: false),
      spots: spots,
    );
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 10);
    late Duration duration;
    switch (queryUnit) {
      case DurationUnit.second:
        duration = Duration(seconds: value.toInt());
      case DurationUnit.minute:
        duration = Duration(minutes: value.toInt());
      case DurationUnit.hour:
        duration = Duration(hours: value.toInt());
      case DurationUnit.day:
        duration = Duration(days: value.toInt());
    }
    DateTime dt = queryBeginDate.add(duration);
    final queryFormat = StatisticsRecordsQueryFormat.getByUnit(
      queryUnit,
      queryBeginDate,
      queryEndDate,
      DurationUnit.hoursForUnitSecond,
      DurationUnit.daysForUnitMinite,
    );
    final settings = SettingManager.getConfig();
    final date = DateFormat(
      queryFormat.datetimeWithoutFormat,
      settings.languageTag,
    ).format(dt);

    return SideTitleWidget(
      meta: meta,
      child: Text(date, style: style),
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

  Future<List<GroupItem>> getGroupOptions() async {
    final tcontext = Translations.of(context);

    List<Tuple2<String, String>> tupleStrings = [
      Tuple2(DurationUnit.second.name, tcontext.meta.seconds),
    ];
    final durations = queryMaxDate.difference(queryMinDate);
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
          start: queryBeginDate,
          end: queryEndDate,
          minimumDate: queryMinDate,
          maximumDate: queryMaxDate,
          pickerType: DateTimePickerType.datetime,
          onPicker: _loading
              ? null
              : (DateTime begin, DateTime end) async {
                  queryBeginDate = begin;
                  queryEndDate = end;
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
          selected: queryUnit.name,
          tupleStrings: tupleStrings,
          onPicker: _loading
              ? null
              : (String? selected) async {
                  if (selected == DurationUnit.second.name) {
                    queryUnit = DurationUnit.second;
                  } else if (selected == DurationUnit.minute.name) {
                    queryUnit = DurationUnit.minute;
                  } else if (selected == DurationUnit.hour.name) {
                    queryUnit = DurationUnit.hour;
                  } else if (selected == DurationUnit.day.name) {
                    queryUnit = DurationUnit.day;
                  }
                  setState(() {});
                  _buildData();
                },
        ),
      ),
    ];
    return [GroupItem(options: options)];
  }
}
