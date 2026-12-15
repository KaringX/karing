import 'package:material_ui/material_ui.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/group_item_options.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_requests_table_base.dart';
import 'package:karing/screens/theme_define.dart';
import 'package:sqlite_async/sqlite_async.dart';

class StatistcsRecordsRequestsOutDestinationScreen
    extends StatisticsRecordsRequestsTableBaseStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(
      name: "StatistcsRecordsRequestsOutDestinationScreen",
    );
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatistcsRecordsRequestsOutDestinationScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatistcsRecordsRequestsOutDestinationScreen> createState() =>
      _StatistcsRecordsRequestsOutDestinationScreenState();
}

class _StatistcsRecordsRequestsOutDestinationScreenState
    extends
        StatisticsRecordsRequestsTableBaseStateBase<
          StatistcsRecordsRequestsOutDestinationScreen
        > {
  bool _top100 = true;
  @override
  void initState() {
    sortColumnIndex = 2;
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
  List<DataColumn> getTableColumns(BuildContext context) {
    final tcontext = Translations.of(context);
    return [
      DataColumn(
        tooltip: tcontext.meta.destination,
        label: Text(
          tcontext.meta.destination,
          style: TextStyle(
            color: sortColumnIndex == 0 ? ThemeDefine.kColorBlue : null,
          ),
        ),
        columnWidth: IntrinsicColumnWidth(flex: 0.5),
        onSort: (int columnIndex, bool ascending) {
          sortColumnIndex = columnIndex;
          setState(() {});
        },
      ),
      DataColumn(
        tooltip: '↑ ${tcontext.meta.traffic}',
        label: Text(
          '↑ ${tcontext.meta.traffic}',
          style: TextStyle(
            color: sortColumnIndex == 1 ? ThemeDefine.kColorBlue : null,
          ),
        ),
        columnWidth: IntrinsicColumnWidth(flex: 0.2),
        numeric: true,
        onSort: (int columnIndex, bool ascending) {
          sortColumnIndex = columnIndex;
          setState(() {});
        },
      ),
      DataColumn(
        tooltip: '↓ ${tcontext.meta.traffic}',
        label: Text(
          '↓ ${tcontext.meta.traffic}',
          style: TextStyle(
            color: sortColumnIndex == 2 ? ThemeDefine.kColorBlue : null,
          ),
        ),
        columnWidth: IntrinsicColumnWidth(flex: 0.2),
        numeric: true,
        onSort: (int columnIndex, bool ascending) {
          sortColumnIndex = columnIndex;
          setState(() {});
        },
      ),
      DataColumn(
        tooltip: '↑ ${tcontext.meta.percentage}',
        label: Text(
          '↑ ${tcontext.meta.percentage}',
          style: TextStyle(
            color: sortColumnIndex == 3 ? ThemeDefine.kColorBlue : null,
          ),
        ),
        columnWidth: IntrinsicColumnWidth(flex: 0.1),
        numeric: true,
        onSort: (int columnIndex, bool ascending) {
          sortColumnIndex = columnIndex;
          setState(() {});
        },
      ),
      DataColumn(
        tooltip: '↓ ${tcontext.meta.percentage}',
        label: Text(
          '↓ ${tcontext.meta.percentage}',
          style: TextStyle(
            color: sortColumnIndex == 4 ? ThemeDefine.kColorBlue : null,
          ),
        ),
        columnWidth: IntrinsicColumnWidth(flex: 0.1),
        numeric: true,
        onSort: (int columnIndex, bool ascending) {
          sortColumnIndex = columnIndex;
          setState(() {});
        },
      ),
    ];
  }

  @override
  List<DataRow> getTableRows() {
    if (sortColumnIndex == 0) {
      records.sort((a, b) => a.host.compareTo(b.host));
    } else if (sortColumnIndex == 1 || sortColumnIndex == 3) {
      records.sort((a, b) => (b.upload - a.upload).toInt());
    } else if (sortColumnIndex == 2 || sortColumnIndex == 4) {
      records.sort((a, b) => (b.download - a.download).toInt());
    }

    List<DataRow> dataRows = [];
    for (var record in records) {
      if (_top100) {
        if (dataRows.length >= 100) {
          break;
        }
      }
      dataRows.add(
        DataRow(
          cells: [
            DataCell(
              Tooltip(
                message: record.host,
                child: Text(record.host, style: TextStyle(fontSize: 12)),
              ),
              /*onTap: () async {
            try {
              await Clipboard.setData(ClipboardData(text: record.host));
            } catch (e) {}
          },*/
            ),
            DataCell(
              Text(
                ProxyConfUtils.convertTrafficToStringDouble(record.upload),
                style: TextStyle(fontSize: 12),
              ),
            ),
            DataCell(
              Text(
                ProxyConfUtils.convertTrafficToStringDouble(record.download),
                style: TextStyle(fontSize: 12),
              ),
            ),
            DataCell(
              Text(
                upload == 0
                    ? '0.00%'
                    : '${(100 * record.upload / upload).toStringAsFixed(2)}%',
                style: TextStyle(fontSize: 12),
              ),
            ),
            DataCell(
              Text(
                download == 0
                    ? '0.00%'
                    : '${(100 * record.download / download).toStringAsFixed(2)}%',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      );
    }
    return dataRows;
  }

  @override
  List<GroupItemOptions> getGroupItemOptions() {
    return [
      GroupItemOptions(
        switchOptions: GroupItemSwitchOptions(
          name: "TOP100",
          switchValue: _top100,
          onSwitch: (value) async {
            _top100 = value;
            setState(() {});
          },
        ),
      ),
    ];
  }

  @override
  Future<void> buildDatas(StatisticsRecordsQueryFormat queryFormat) async {
    records.clear();
    upload = 0;
    download = 0;
    final sql =
        '''
         SELECT 
            host,
            destination_ip,
            SUM(upload) AS upload,
            SUM(download) AS download
         FROM records 
         WHERE 
            core_start='${widget.dateCoreStart}' 
            ${queryFormat.persistLimit} 
            AND end is not null
            AND (host != '' || destination_ip != '')
            GROUP BY host, destination_ip 
          ''';

    try {
      var results = await widget.db.getAll(sql);
      for (var row in results) {
        StatistcsRecordsRequestInBy record = StatistcsRecordsRequestInBy();
        record.fromRow(row);
        records.add(record);
      }
      setState(() {});
    } catch (err, stacktrace) {
      Log.w(
        "StatistcsRecordsRequestsOutDestinationScreen.buildDatas exception: ${err.toString()}",
      );
    }

    for (var record in records) {
      upload += record.upload;
      download += record.download;
    }
  }
}
