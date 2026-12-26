import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/helpers/server_sort.dart';
import 'package:karing/screens/widgets/sheet.dart';
import 'package:material_ui/material_ui.dart';

String serverSortLabel(BuildContext context, ServerSortMode mode) {
  final tcontext = Translations.of(context);
  switch (mode) {
    case ServerSortMode.original:
      return tcontext.meta.bydefault;
    case ServerSortMode.latency:
      return tcontext.meta.latency;
    case ServerSortMode.nameAscending:
      return '${tcontext.meta.name} (A–Z)';
    case ServerSortMode.nameDescending:
      return '${tcontext.meta.name} (Z–A)';
  }
}

Future<ServerSortMode?> chooseServerSortMode(
  BuildContext context,
  ServerSortMode selected,
) {
  return showSheet<ServerSortMode>(
    context: context,
    body: Builder(
      builder: (sheetContext) => SizedBox(
        height: 280,
        child: ListView(
          children: [
            for (final mode in ServerSortMode.values)
              ListTile(
                title: Text(serverSortLabel(sheetContext, mode)),
                trailing: mode == selected ? const Icon(Icons.check) : null,
                onTap: () => Navigator.of(sheetContext).pop(mode),
              ),
          ],
        ),
      ),
    ),
  );
}
