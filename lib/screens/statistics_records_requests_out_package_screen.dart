import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/package_manager_android.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_records_requests_table_base.dart';
import 'package:karing/screens/theme_define.dart';
import 'package:sqlite_async/sqlite_async.dart';

class StatistcsRecordsRequestsOutPackageScreen
    extends StatisticsRecordsRequestsTableBaseStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(
      name: "StatistcsRecordsRequestsOutPackageScreen",
    );
  }

  final SqliteDatabase db;
  final String dateCoreStart;
  final String datePersistBeginString;
  final String datePersistEndString;
  final String title;
  const StatistcsRecordsRequestsOutPackageScreen({
    super.key,
    required this.db,
    required this.dateCoreStart,
    required this.datePersistBeginString,
    required this.datePersistEndString,
    required this.title,
  });

  @override
  State<StatistcsRecordsRequestsOutPackageScreen> createState() =>
      _StatistcsRecordsRequestsOutPackageScreenState();
}

class _StatistcsRecordsRequestsOutPackageScreenState
    extends
        StatisticsRecordsRequestsTableBaseStateBase<
          StatistcsRecordsRequestsOutPackageScreen
        > {
  final Map<String, PackageInfoEx> _applicationInfoList = {};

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
  Future<void> preBuildData() async {
    await getInstalledPackages();
    if (!mounted) {
      return;
    }
    setState(() {});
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
        tooltip: tcontext.meta.packageName,
        label: Text(
          tcontext.meta.packageName,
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
    for (var record in records) {
      PackageInfoEx? info = _applicationInfoList[record.package];
      if (info != null) {
        record.process = info.name;
      }
    }
    if (sortColumnIndex == 0) {
      records.sort((a, b) {
        if (_applicationInfoList.isNotEmpty) {
          return a.process.compareTo(b.process);
        }
        return a.package.compareTo(b.package);
      });
    } else if (sortColumnIndex == 1 || sortColumnIndex == 3) {
      records.sort((a, b) => (b.upload - a.upload).toInt());
    } else if (sortColumnIndex == 2 || sortColumnIndex == 4) {
      records.sort((a, b) => (b.download - a.download).toInt());
    }

    List<DataRow> dataRows = [];
    for (var record in records) {
      dataRows.add(
        DataRow(
          cells: [
            DataCell(
              Tooltip(
                message: record.package,
                child: Text(
                  record.process.isNotEmpty ? record.process : record.package,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              /*onTap: () async {
            try {
              await Clipboard.setData(ClipboardData(text: record.package));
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
  Future<void> buildDatas(StatisticsRecordsQueryFormat queryFormat) async {
    records.clear();
    upload = 0;
    download = 0;
    final sql =
        '''
         SELECT 
            package,
            SUM(upload) AS upload,
            SUM(download) AS download
         FROM records 
         WHERE 
            core_start='${widget.dateCoreStart}' 
            ${queryFormat.persistLimit} 
            AND end is not null
            AND package != ''
            GROUP BY package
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
        "StatistcsRecordsRequestsOutPackageScreen.buildDatas exception: ${err.toString()}",
      );
    }

    for (var record in records) {
      upload += record.upload;
      download += record.download;
    }
  }
}
