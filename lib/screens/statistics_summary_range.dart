/// Range constraint for aggregate tables, without chart bucketing limits.
String summaryRangeLimit(DateTime begin, DateTime end) =>
    " AND persist >= '${begin.toLocal()}' AND persist <= '${end.toLocal()}'";
