import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_tranffic_define.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_base.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:tuple/tuple.dart';

class StatisticsRecordsTranfficTrendChartDiversionRulesScreen
    extends StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(
      name: "StatisticsRecordsTranfficTrendChartDiversionRulesScreen",
    );
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatisticsRecordsTranfficTrendChartDiversionRulesScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatisticsRecordsTranfficTrendChartDiversionRulesScreen>
  createState() =>
      _StatisticsRecordsTranfficTrendChartDiversionRulesScreenState();
}

class _StatisticsRecordsTranfficTrendChartDiversionRulesScreenState
    extends
        StatisticsRecordsTranfficTrendChartStateBase<
          StatisticsRecordsTranfficTrendChartDiversionRulesScreen
        > {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  String getTitle() {
    return widget.title;
  }

  @override
  String getCoreStartString() {
    return widget.dateCoreStart;
  }

  @override
  String getDatePersistBeginString() {
    return widget.datePersistBeginString;
  }

  @override
  String getDatePersistEndString() {
    return widget.datePersistEndString;
  }

  @override
  SqliteDatabase getDB() {
    return widget.db;
  }

  @override
  String getResultCountText(BuildContext context) {
    return "";
  }

  @override
  Future<void> buildRuleData(StatisticsRecordsQueryFormat queryFormat) async {
    lineItems.clear();
    final sql =
        '''
         SELECT 
            rule0 
         FROM records 
         WHERE 
            core_start='${widget.dateCoreStart}' 
            ${queryFormat.persistLimit} 
            AND rule0 != '' 
         GROUP BY rule0''';
    try {
      var results = await widget.db.getAll(sql);
      for (var item in results) {
        String rule = item.columnAt(0);
        lineItems.add(
          Tuple2(
            rule,
            TranfficChartLineItem(color: randomColor(rule.hashCode, false)),
          ),
        );
        lineItems.add(
          Tuple2(
            rule,
            TranfficChartLineItem(color: randomColor(rule.hashCode, true)),
          ),
        );
      }
      setState(() {});
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget.buildRuleData exception: ${err.toString()}",
      );
    }
  }

  @override
  Future<void> buildSpotDatas(StatisticsRecordsQueryFormat queryFormat) async {
    for (int i = 0; i < lineItems.length;) {
      final color1 = lineItems[i].item2.color;
      final color2 = lineItems[i + 1].item2.color;
      final item = await _buildSpotData(queryFormat, lineItems[i].item1);
      lineItems[i] = Tuple2(lineItems[i].item1, item.item1);
      lineItems[i + 1] = Tuple2(lineItems[i].item1, item.item2);
      lineItems[i].item2.color = color1;
      lineItems[i + 1].item2.color = color2;
      i += 2;
    }
  }

  Future<Tuple2<TranfficChartLineItem, TranfficChartLineItem>> _buildSpotData(
    StatisticsRecordsQueryFormat queryFormat,
    String rule,
  ) async {
    Tuple2<TranfficChartLineItem, TranfficChartLineItem> tupleItem = Tuple2(
      TranfficChartLineItem(),
      TranfficChartLineItem(),
    );
    final sql =
        '''
        SELECT 
          strftime('${queryFormat.strftimeFormat}', datetime(persist, 'localtime')) AS persist, 
          SUM(upload) AS upload, 
          SUM(download) AS download 
        FROM records 
        WHERE 
          core_start='${widget.dateCoreStart}' 
          ${queryFormat.persistLimit} 
          AND rule0 != '' 
          AND end is not NULL 
          AND rule0 = '$rule' 
        GROUP BY strftime('${queryFormat.strftimeFormat}', datetime(persist, 'localtime'));''';
    try {
      var results = await widget.db.getAll(sql);
      if (!mounted) {
        return tupleItem;
      }

      tupleItem.item1.spots = List<FlSpot>.generate(
        results.length,
        (i) => FlSpot(0, 0),
      );
      tupleItem.item2.spots = List<FlSpot>.generate(
        results.length,
        (i) => FlSpot(0, 0),
      );

      int spot = 0;
      num download = 0;
      num upload = 0;
      for (var row in results) {
        StatistcsRecordsTranfficRule record = StatistcsRecordsTranfficRule();
        record.fromRow(row);

        int newSpot = spot;
        final diff = record.persist!.difference(queryBeginDate);
        switch (queryUnit) {
          case DurationUnit.second:
            newSpot = diff.inSeconds;
            break;
          case DurationUnit.minute:
            newSpot = diff.inMinutes;
            break;
          case DurationUnit.hour:
            newSpot = diff.inHours;
            break;
          case DurationUnit.day:
            newSpot = diff.inDays;
            break;
        }

        int index = spot;
        download += record.download;
        upload += record.upload;

        tupleItem.item1.spots[index] = FlSpot(
          newSpot.toDouble(),
          download.toDouble(),
        );

        if (tupleItem.item1.maxY < download) {
          tupleItem.item1.maxY = download.toDouble();
        }

        tupleItem.item2.spots[index] = FlSpot(
          newSpot.toDouble(),
          upload.toDouble(),
        );

        if (tupleItem.item2.maxY < upload) {
          tupleItem.item2.maxY = upload.toDouble();
        }

        ++spot;
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget.buildSpotDatas exception: ${err.toString()}",
      );
    }
    return tupleItem;
  }
}
