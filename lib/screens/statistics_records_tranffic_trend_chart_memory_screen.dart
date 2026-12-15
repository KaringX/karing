import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_tranffic_define.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_base.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:tuple/tuple.dart';

class StatisticsRecordsTranfficTrendChartMemoryScreen
    extends StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(
      name: "StatisticsRecordsTranfficTrendChartMemoryScreen",
    );
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatisticsRecordsTranfficTrendChartMemoryScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatisticsRecordsTranfficTrendChartMemoryScreen> createState() =>
      _StatisticsRecordsTranfficTrendChartMemoryScreenState();
}

enum TranfficChartLineItemType {
  memory;

  static String getText(TranfficChartLineItemType type) {
    switch (type) {
      case memory:
        return t.meta.memory;
    }
  }
}

class _StatisticsRecordsTranfficTrendChartMemoryScreenState
    extends
        StatisticsRecordsTranfficTrendChartStateBase<
          StatisticsRecordsTranfficTrendChartMemoryScreen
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
    lineItems.addAll([
      Tuple2(
        TranfficChartLineItemType.getText(TranfficChartLineItemType.memory),
        TranfficChartLineItem(color: Colors.blue),
      ),
    ]);
  }

  @override
  Future<void> buildSpotDatas(StatisticsRecordsQueryFormat queryFormat) async {
    final sql =
        '''
        SELECT 
          strftime('${queryFormat.strftimeFormat}', 
          datetime(persist, 'localtime')) AS persist, 
          memory
        FROM records 
        WHERE 
          core_start='${widget.dateCoreStart}' 
          ${queryFormat.persistLimit}  
        GROUP BY 
          strftime('${queryFormat.strftimeFormat}', datetime(persist, 'localtime'));''';

    try {
      var results = await widget.db.getAll(sql);
      if (!mounted) {
        return;
      }
      for (int i = 0; i < lineItems.length; ++i) {
        lineItems[i].item2.spots = List<FlSpot>.generate(
          results.length,
          (i) => FlSpot(0, 0),
        );
      }

      int spot = 0;
      for (var row in results) {
        StatistcsRecordsMemory record = StatistcsRecordsMemory();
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

        lineItems[TranfficChartLineItemType.memory.index].item2.spots[spot] =
            FlSpot(newSpot.toDouble(), record.memory.toDouble());

        if (lineItems[TranfficChartLineItemType.memory.index].item2.maxY <
            record.memory) {
          lineItems[TranfficChartLineItemType.memory.index].item2.maxY = record
              .memory
              .toDouble();
        }

        ++spot;
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficTrendChartMemoryScreen.buildSpotDatas exception: ${err.toString()}",
      );
    }
  }
}
