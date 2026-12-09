// ignore_for_file: non_constant_identifier_names

import 'dart:core';
import 'dart:io';

import 'package:sqlite3/common.dart' as sqlite;

class StatistcsRecordsConnectionsIn {
  DateTime? core_start;
  DateTime? last_start;
  DateTime? persist;
  num total_upload = 0;
  num total_download = 0;
  num total_upload_speed = 0;
  num total_download_speed = 0;
  num total_upload_direct = 0;
  num total_download_direct = 0;
  num connections_in = 0;
  num connections_out = 0;
  num goroutines = 0;
  num thread = 0;
  num memory = 0;
  String session_id = "";
  DateTime? begin;
  DateTime? end;
  String method = "";
  String inbound = "";
  String network = "";
  String protocol = "";
  String process = "";
  String package = "";
  String source_ip = "";
  int source_port = 0;
  String host = "";
  String destination_ip = "";
  int destination_port = 0;
  num upload = 0;
  num download = 0;
  num upload_speed = 0;
  num download_speed = 0;
  String rule0 = "";
  String rule1 = "";
  String chain0 = "";
  String chain1 = "";
  String outbound_type = "";

  String getProcessName() {
    int n = process.lastIndexOf("/");
    if (n > 0) {
      return process.substring(n + 1);
    }
    n = n = process.lastIndexOf("\\");
    if (n > 0) {
      return process.substring(n + 1);
    }

    return process;
  }

  String getMacosAppName() {
    if (!Platform.isMacOS) {
      return "";
    }
    List<String> parts = process.split("/");
    for (var part in parts) {
      if (part.toLowerCase().endsWith(".app")) {
        return part.replaceAll(".app", "");
      }
    }
    return "";
  }

  void fromRow(sqlite.Row row) {
    core_start = DateTime.tryParse(
      row["core_start"] as String? ?? "",
    )?.toLocal();
    last_start = DateTime.tryParse(
      row["last_start"] as String? ?? "",
    )?.toLocal();
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();
    total_upload = row["total_upload"] ?? 0;
    total_download = row["total_download"] ?? 0;
    total_upload_speed = row["total_upload_speed"] ?? 0;
    total_download_speed = row["total_download_speed"] ?? 0;
    total_upload_direct = row["total_upload_direct"] ?? 0;
    total_download_direct = row["total_download_direct"] ?? 0;
    connections_in = row["connections_in"] ?? 0;
    connections_out = row["connections_out"] ?? 0;
    goroutines = row["goroutines"] ?? 0;
    thread = row["thread"] ?? 0;
    memory = row["memory"] ?? 0;
    session_id = row["session_id"] ?? "";
    begin = DateTime.tryParse(row["begin"] as String? ?? "")?.toLocal();
    end = DateTime.tryParse(row["end"] as String? ?? "")?.toLocal();
    method = row["method"] ?? "";
    inbound = row["inbound"] ?? "";
    network = row["network"] ?? "";
    protocol = row["protocol"] ?? "";
    process = row["process"] ?? "";
    if (Platform.isAndroid) {
      process = "";
    }
    package = row["package"] ?? "";
    source_ip = row["source_ip"] ?? "";
    source_port = row["source_port"] ?? 0;
    host = row["host"] ?? "";
    destination_ip = row["destination_ip"] ?? "";
    destination_port = row["destination_port"] ?? 0;
    if (host.isEmpty) {
      host = destination_ip;
    }
    upload = row["upload"] ?? 0;
    download = row["download"] ?? 0;
    upload_speed = row["upload_speed"] ?? 0;
    download_speed = row["download_speed"] ?? 0;
    rule0 = row["rule0"] ?? "";
    rule1 = row["rule1"] ?? "";
    chain0 = row["chain0"] ?? "";
    chain1 = row["chain1"] ?? "";
    outbound_type = row["outbound_type"] ?? "";
  }
}

class StatistcsRecordsRequestIn {
  DateTime? persist;

  DateTime? begin;
  DateTime? end;
  String method = "";

  String network = "";
  String protocol = "";
  String process = "";
  String package = "";
  String source_ip = "";
  int source_port = 0;
  String host = "";
  String destination_ip = "";
  int destination_port = 0;
  num upload = 0;
  num download = 0;
  num upload_speed = 0;
  num download_speed = 0;
  String rule0 = "";
  String rule1 = "";
  String chain0 = "";
  String chain1 = "";

  String getProcessName() {
    int n = process.lastIndexOf("/");
    if (n > 0) {
      return process.substring(n + 1);
    }
    n = n = process.lastIndexOf("\\");
    if (n > 0) {
      return process.substring(n + 1);
    }

    return process;
  }

  String getMacosAppName() {
    if (!Platform.isMacOS) {
      return "";
    }
    List<String> parts = process.split("/");
    for (var part in parts) {
      if (part.toLowerCase().endsWith(".app")) {
        return part.replaceAll(".app", "");
      }
    }
    return "";
  }

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();

    begin = DateTime.tryParse(row["begin"] as String? ?? "")?.toLocal();
    end = DateTime.tryParse(row["end"] as String? ?? "")?.toLocal();
    method = row["method"] ?? "";
    network = row["network"] ?? "";
    protocol = row["protocol"] ?? "";
    process = row["process"] ?? "";
    if (Platform.isAndroid) {
      process = "";
    }
    package = row["package"] ?? "";
    source_ip = row["source_ip"] ?? "";
    source_port = row["source_port"] ?? 0;
    host = row["host"] ?? "";
    destination_ip = row["destination_ip"] ?? "";
    destination_port = row["destination_port"] ?? 0;
    if (host.isEmpty) {
      host = destination_ip;
    }
    upload = row["upload"] ?? 0;
    download = row["download"] ?? 0;
    upload_speed = row["upload_speed"] ?? 0;
    download_speed = row["download_speed"] ?? 0;
    rule0 = row["rule0"] ?? "";
    rule1 = row["rule1"] ?? "";
    chain0 = row["chain0"] ?? "";
    chain1 = row["chain1"] ?? "";
  }
}

class StatistcsRecordsRequestInBy {
  DateTime? persist;

  String process = "";
  String package = "";
  String source_ip = "";

  String host = "";
  String destination_ip = "";

  num upload = 0;
  num download = 0;

  String getProcessName() {
    int n = process.lastIndexOf("/");
    if (n > 0) {
      return process.substring(n + 1);
    }
    n = n = process.lastIndexOf("\\");
    if (n > 0) {
      return process.substring(n + 1);
    }

    return process;
  }

  String getMacosAppName() {
    if (!Platform.isMacOS) {
      return "";
    }
    List<String> parts = process.split("/");
    for (var part in parts) {
      if (part.toLowerCase().endsWith(".app")) {
        return part.replaceAll(".app", "");
      }
    }
    return "";
  }

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();

    process = row["process"] ?? "";
    if (Platform.isAndroid) {
      process = "";
    }
    package = row["package"] ?? "";
    source_ip = row["source_ip"] ?? "";

    host = row["host"] ?? "";
    destination_ip = row["destination_ip"] ?? "";
    if (host.isEmpty) {
      host = destination_ip;
    }
    upload = row["upload"] ?? 0;
    download = row["download"] ?? 0;
  }
}

class StatistcsRecordsTranffic {
  DateTime? persist;
  num total_upload = 0;
  num total_download = 0;
  num total_upload_speed = 0;
  num total_download_speed = 0;
  num total_upload_direct = 0;
  num total_download_direct = 0;

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();
    total_upload = row["total_upload"] ?? 0;
    total_download = row["total_download"] ?? 0;
    total_upload_speed = row["total_upload_speed"] ?? 0;
    total_download_speed = row["total_download_speed"] ?? 0;
    total_upload_direct = row["total_upload_direct"] ?? 0;
    total_download_direct = row["total_download_direct"] ?? 0;
  }
}

class StatistcsRecordsMemory {
  DateTime? persist;
  num memory = 0;

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();
    memory = row["memory"] ?? 0;
  }
}

class StatistcsRecordsGoRoutines {
  DateTime? persist;
  num goroutines = 0;

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();
    goroutines = row["goroutines"] ?? 0;
  }
}

class StatistcsRecordsTranfficMethod {
  DateTime? persist;
  DateTime? begin;
  String method = "";

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();
    begin = DateTime.tryParse(row["begin"] as String? ?? "")?.toLocal();
    method = row["method"] ?? "";
  }
}

class StatistcsRecordsTranfficRule {
  DateTime? persist;
  num upload = 0;
  num download = 0;

  void fromRow(sqlite.Row row) {
    persist = DateTime.tryParse(row["persist"] as String? ?? "")?.toLocal();
    upload = row["upload"] ?? 0;
    download = row["download"] ?? 0;
  }
}

class StatistcsRecords {
  String core_start = "";
  String min_persist = "";
  String max_persist = "";

  void fromRow(sqlite.Row row) {
    core_start = row["core_start"] as String? ?? "";
    min_persist = row["min_persist"] as String? ?? "";
    max_persist = row["max_persist"] as String? ?? "";
  }
}

///////////////////
enum DurationUnit {
  second(name: "second"),
  minute(name: "minute"),
  hour(name: "hour"),
  day(name: "day");

  const DurationUnit({required this.name});
  final String name;

  static int get hoursForUnitSecond => 24;
  static int get daysForUnitMinite => 30;
}

class StatisticsRecordsQueryFormat {
  String strftimeFormat = "";
  String datetimeWithoutFormat = "";
  String datetimeFormat = "";
  String datetimeLastFormat = "";
  String persistLimit = "";

  static StatisticsRecordsQueryFormat getByUnit(
    DurationUnit unit,
    DateTime queryBeginDate,
    DateTime queryEndDate,
    int hoursForUnitSecond,
    int daysForUnitMinite,
  ) {
    StatisticsRecordsQueryFormat queryFormat = StatisticsRecordsQueryFormat();
    switch (unit) {
      case DurationUnit.second:
        queryFormat.strftimeFormat = "%Y-%m-%d %H:%M:%S";
        queryFormat.datetimeWithoutFormat = "HH:mm:ss";
        queryFormat.datetimeFormat = "MM-dd HH:mm:ss";
        queryFormat.datetimeLastFormat = "yyyy-MM-dd HH:mm:ss";
        queryFormat.persistLimit =
            " AND persist <= datetime('${queryBeginDate.toLocal()}', '$hoursForUnitSecond hour') AND persist >= '${queryBeginDate.toLocal()}' AND persist <= '${queryEndDate.toLocal()}'";
        break;
      case DurationUnit.minute:
        queryFormat.strftimeFormat = "%Y-%m-%d %H:%M";
        queryFormat.datetimeWithoutFormat = "HH:mm";
        queryFormat.datetimeFormat = "MM-dd HH:mm";
        queryFormat.datetimeLastFormat = "yyyy-MM-dd HH:mm";
        queryFormat.persistLimit =
            " AND persist <= datetime('${queryBeginDate.toLocal()}', '$daysForUnitMinite day') AND persist >= '${queryBeginDate.toLocal()}' AND persist <= '${queryEndDate.toLocal()}'";
        break;
      case DurationUnit.hour:
        queryFormat.strftimeFormat = "%Y-%m-%d %H";
        queryFormat.datetimeWithoutFormat = "HH";
        queryFormat.datetimeFormat = "MM-dd HH";
        queryFormat.datetimeLastFormat = "yyyy-MM-dd HH";
        queryFormat.persistLimit =
            " AND persist >= '${queryBeginDate.toLocal()}' AND persist <= '${queryEndDate.toLocal()}'";
        break;
      case DurationUnit.day:
        queryFormat.strftimeFormat = "%Y-%m-%d";
        queryFormat.datetimeFormat = "MM-dd";
        queryFormat.datetimeLastFormat = "yyyy-MM-dd";
        queryFormat.persistLimit =
            " AND persist >= '${queryBeginDate.toLocal()}' AND persist <= '${queryEndDate.toLocal()}'";
        break;
    }
    return queryFormat;
  }
}
