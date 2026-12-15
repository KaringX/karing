import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

class TranfficChartLineItem {
  TranfficChartLineItem({this.color = Colors.black});
  Color color = Colors.black;
  List<FlSpot> spots = [];
  double maxY = 0;
  bool show = true;
}

Color randomColor(int hashCode, bool accent) {
  final length = Colors.accents.length;
  if (!accent) {
    final primaries = Colors.primaries[hashCode % length];
    return primaries.shade700;
  }
  final primaries = Colors.accents[hashCode % length];
  return primaries.shade100;
}
