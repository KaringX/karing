import 'package:material_ui/material_ui.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/theme_config.dart';
import 'package:karing/screens/theme_define.dart';
import 'package:karing/screens/widgets/framework.dart';

class SpeedTestSettingsScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "SpeedTestSettingsScreen");
  }

  const SpeedTestSettingsScreen({super.key});

  @override
  State<SpeedTestSettingsScreen> createState() =>
      _SpeedTestSettingsScreenState();
}

class _SpeedTestSettingsScreenState
    extends LasyRenderingState<SpeedTestSettingsScreen> {
  List _searchedData = [];

  @override
  void initState() {
    _buildData();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    SettingManager.save();
  }

  void _buildData() {
    List<String> list = [];
    for (var item in SettingManager.getConfig().speedTestList) {
      if (!SettingConfig.kSpeedTestList.contains(item)) {
        list.add(item);
      }
    }

    list.addAll(SettingConfig.kSpeedTestList);
    _searchedData = list;
  }

  @override
  Widget build(BuildContext context) {
    final tcontext = Translations.of(context);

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
                        tcontext.meta.speedTestUrl,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: ThemeConfig.kFontWeightTitle,
                          fontSize: ThemeConfig.kFontSizeTitle,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        onTapAdd();
                      },
                      child: const SizedBox(
                        width: 50,
                        height: 30,
                        child: Icon(Icons.add_outlined, size: 26),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(child: _loadListView()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loadListView() {
    return Scrollbar(
      thumbVisibility: true,
      child: ListView.separated(
        itemCount: _searchedData.length,
        itemBuilder: (BuildContext context, int index) {
          var current = _searchedData[index];
          return createWidget(current);
        },
        separatorBuilder: (BuildContext context, int index) {
          return const Divider(height: 1, thickness: 0.3);
        },
      ),
    );
  }

  Widget createWidget(dynamic current) {
    const double rightWidth = 30.0;
    var settingConfig = SettingManager.getConfig();
    return Material(
      color: settingConfig.speedTest == current
          ? ThemeDefine.kColorBlueWithAlpha
          : null,
      borderRadius: ThemeDefine.kBorderRadius,
      child: InkWell(
        onTap: () {
          SettingManager.getConfig().speedTest = current;
          SettingManager.setDirty(true);
          Navigator.pop(context);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          width: double.infinity,
          height: ThemeConfig.kListItemHeight2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      current,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: ThemeConfig.kFontSizeGroupItem,
                      ),
                    ),
                  ),
                  if (!SettingConfig.kSpeedTestList.contains(current)) ...[
                    SizedBox(
                      width: rightWidth,
                      height: ThemeConfig.kListItemHeight2 - 2,
                      child: InkWell(
                        onTap: () async {
                          onTapDelete(current);
                        },
                        child: const Icon(
                          Icons.remove_circle_outlined,
                          size: 26,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onTapAdd() async {
    final tcontext = Translations.of(context);
    String? text = await DialogUtils.showTextInputDialog(
      context,
      tcontext.meta.url,
      "",
      null,
      null,
      null,
      (text) {
        text = text.trim();
        Uri? uri = Uri.tryParse(text);
        if (uri == null || (uri.scheme != "https" && uri.scheme != "http")) {
          DialogUtils.showAlertDialog(context, tcontext.meta.urlInvalid);
          return false;
        }

        return true;
      },
    );
    if (text != null &&
        !SettingConfig.kSpeedTestList.contains(text) &&
        !SettingManager.getConfig().speedTestList.contains(text)) {
      SettingManager.getConfig().speedTestList.add(text);
      SettingManager.save();
      _buildData();
      setState(() {});
    }
  }

  void onTapDelete(String url) {
    var settingConfig = SettingManager.getConfig();
    settingConfig.speedTestList.remove(url);
    if (settingConfig.speedTest == url) {
      settingConfig.speedTest = SettingConfig.kSpeedTestList[0];
      SettingManager.setDirty(true);
    }
    SettingManager.save();
    _buildData();
    setState(() {});
  }
}
