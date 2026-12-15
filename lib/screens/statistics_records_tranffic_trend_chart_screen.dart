import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_tranffic_define.dart';
import 'package:karing/screens/statistics_records_tranffic_trend_chart_base.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:tuple/tuple.dart';

class StatisticsRecordsTranfficTrendChartScreen
    extends StatisticsRecordsTranfficTrendChartStateBaseStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(
      name: "StatisticsRecordsTranfficTrendChartScreen",
    );
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatisticsRecordsTranfficTrendChartScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatisticsRecordsTranfficTrendChartScreen> createState() =>
      _StatisticsRecordsTranfficTrendChartScreenState();
}

enum TranfficChartLineItemType {
  totalDownload,
  totalUpload,
  directDownload,
  directUpload,
  proxyDownload,
  proxyUpload;

  static String getText(TranfficChartLineItemType type) {
    switch (type) {
      case totalDownload:
      case totalUpload:
        return t.meta.trafficTotal;
      case directDownload:
      case directUpload:
        return t.meta.trafficDirect;
      case proxyDownload:
      case proxyUpload:
        return t.meta.trafficProxy;
    }
  }
}

class _StatisticsRecordsTranfficTrendChartScreenState
    extends
        StatisticsRecordsTranfficTrendChartStateBase<
          StatisticsRecordsTranfficTrendChartScreen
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
        TranfficChartLineItemType.getText(
          TranfficChartLineItemType.totalDownload,
        ),
        TranfficChartLineItem(color: Colors.red),
      ),
      Tuple2(
        TranfficChartLineItemType.getText(
          TranfficChartLineItemType.totalUpload,
        ),
        TranfficChartLineItem(color: Colors.purple),
      ),
      Tuple2(
        TranfficChartLineItemType.getText(
          TranfficChartLineItemType.directDownload,
        ),
        TranfficChartLineItem(color: Colors.blue),
      ),
      Tuple2(
        TranfficChartLineItemType.getText(
          TranfficChartLineItemType.directUpload,
        ),
        TranfficChartLineItem(color: Colors.brown),
      ),
      Tuple2(
        TranfficChartLineItemType.getText(
          TranfficChartLineItemType.proxyDownload,
        ),
        TranfficChartLineItem(color: Colors.green),
      ),
      Tuple2(
        TranfficChartLineItemType.getText(
          TranfficChartLineItemType.proxyUpload,
        ),
        TranfficChartLineItem(color: Colors.greenAccent),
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
          total_upload, 
          total_download, 
          total_upload_direct, 
          total_download_direct 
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
        StatistcsRecordsTranffic record = StatistcsRecordsTranffic();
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
        lineItems[TranfficChartLineItemType.totalDownload.index]
            .item2
            .spots[index] = FlSpot(
          newSpot.toDouble(),
          record.total_download.toDouble(),
        );
        lineItems[TranfficChartLineItemType.totalUpload.index]
            .item2
            .spots[index] = FlSpot(
          newSpot.toDouble(),
          record.total_upload.toDouble(),
        );

        lineItems[TranfficChartLineItemType.directDownload.index]
            .item2
            .spots[index] = FlSpot(
          newSpot.toDouble(),
          record.total_download_direct.toDouble(),
        );
        lineItems[TranfficChartLineItemType.directUpload.index]
            .item2
            .spots[index] = (FlSpot(
          newSpot.toDouble(),
          record.total_upload_direct.toDouble(),
        ));

        lineItems[TranfficChartLineItemType.proxyDownload.index]
            .item2
            .spots[index] = FlSpot(
          newSpot.toDouble(),
          (record.total_download - record.total_download_direct).toDouble(),
        );
        lineItems[TranfficChartLineItemType.proxyUpload.index]
            .item2
            .spots[index] = FlSpot(
          newSpot.toDouble(),
          (record.total_upload - record.total_upload_direct).toDouble(),
        );

        if (lineItems[TranfficChartLineItemType.totalDownload.index]
                .item2
                .maxY <
            record.total_download) {
          lineItems[TranfficChartLineItemType.totalDownload.index].item2.maxY =
              record.total_download.toDouble();
        }
        if (lineItems[TranfficChartLineItemType.totalUpload.index].item2.maxY <
            record.total_upload) {
          lineItems[TranfficChartLineItemType.totalUpload.index].item2.maxY =
              record.total_upload.toDouble();
        }

        if (lineItems[TranfficChartLineItemType.directDownload.index]
                .item2
                .maxY <
            record.total_download_direct) {
          lineItems[TranfficChartLineItemType.directDownload.index].item2.maxY =
              record.total_download_direct.toDouble();
        }
        if (lineItems[TranfficChartLineItemType.directUpload.index].item2.maxY <
            record.total_upload_direct) {
          lineItems[TranfficChartLineItemType.directUpload.index].item2.maxY =
              record.total_upload_direct.toDouble();
        }

        if (lineItems[TranfficChartLineItemType.proxyDownload.index]
                .item2
                .maxY <
            (record.total_download - record.total_download_direct)) {
          lineItems[TranfficChartLineItemType.proxyDownload.index].item2.maxY =
              (record.total_download - record.total_download_direct).toDouble();
        }

        if (lineItems[TranfficChartLineItemType.proxyUpload.index].item2.maxY <
            (record.total_upload - record.total_upload_direct)) {
          lineItems[TranfficChartLineItemType.proxyUpload.index].item2.maxY =
              (record.total_upload - record.total_upload_direct).toDouble();
        }

        ++spot;
      }
    } catch (err, stacktrace) {
      Log.w(
        "StatisticsRecordsTranfficTrendChartScreen.buildSpotDatas exception: ${err.toString()}",
      );
    }
  }
}
