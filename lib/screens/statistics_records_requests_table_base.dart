import 'package:board_datetime_picker/board_datetime_picker.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/group_item_creator.dart';
import 'package:karing/screens/group_item_options.dart';
import 'package:karing/screens/statistics_records_db_define.dart';
import 'package:karing/screens/statistics_summary_range.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:sqlite_async/sqlite_async.dart';
import 'package:tuple/tuple.dart';

abstract class StatisticsRecordsRequestsTableBaseStatefulWidget
    extends StatefulWidget {
  const StatisticsRecordsRequestsTableBaseStatefulWidget({super.key});
}

abstract class StatisticsRecordsRequestsTableBaseStateBase<
  T extends StatisticsRecordsRequestsTableBaseStatefulWidget
>
    extends State<T> {
  late DateTime queryMinDate;
  late DateTime queryMaxDate;
  late DateTime queryBeginDate;
  late DateTime queryEndDate;
  DurationUnit queryUnit = DurationUnit.second;
  final List<StatistcsRecordsRequestInBy> records = [];
  num upload = 0;
  num download = 0;
  int sortColumnIndex = 1;
  bool _loading = true;

  @override
  void initState() {
    queryBeginDate = DateTime.parse(getDatePersistBeginString()).toLocal();
    queryEndDate = DateTime.parse(getDatePersistEndString()).toLocal();
    queryMinDate = queryBeginDate;
    queryMaxDate = queryEndDate;

    preBuildData();
    _buildData();
    super.initState();
  }

  String getTitle();

  String getCoreStartString();
  String getDatePersistBeginString();
  String getDatePersistEndString();
  SqliteDatabase getDB();
  List<DataColumn> getTableColumns(BuildContext context);
  List<DataRow> getTableRows();
  List<GroupItemOptions> getGroupItemOptions() {
    return [];
  }

  Future<void> buildDatas(StatisticsRecordsQueryFormat queryFormat) async {}
  Future<void> preBuildData() async {}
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

    // Summary totals cover the chosen period; chart bucketing caps do not
    // apply to these aggregate tables.
    queryFormat.persistLimit = summaryRangeLimit(queryBeginDate, queryEndDate);
    await buildDatas(queryFormat);

    if (!mounted) {
      return;
    }
    _loading = false;
    setState(() {});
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
                            : DataTable2(
                                columnSpacing: 12,
                                horizontalMargin: 12,
                                sortAscending: false,
                                dividerThickness: 1,
                                columns: getTableColumns(context),
                                rows: getTableRows(),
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
    ];
    options.addAll(getGroupItemOptions());
    return [GroupItem(options: options)];
  }
}
