// Test-only substitute: unrelated upstream color.dart does not compile with
// the available Dart SDK. EmojiText does not use these extension getters.
import 'package:material_ui/material_ui.dart';
extension TestColorOpacity on Color {
  Color get opacity80 => withAlpha(204);
  Color get opacity60 => withAlpha(153);
}
