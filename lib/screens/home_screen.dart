// ignore_for_file: prefer_interpolation_to_compose_strings, use_build_context_synchronously, empty_catches, unused_catch_stack

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:after_layout/after_layout.dart';
import 'package:ant_icons_plus/ant_icons_plus.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inapp_notifications/flutter_inapp_notifications.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:karing/app/local_services/vpn_service.dart';
import 'package:karing/app/modules/auto_update_manager.dart';
import 'package:karing/app/modules/biz.dart';
import 'package:karing/app/modules/board_provider_manager.dart';
import 'package:karing/app/modules/board_provider_notice_manager.dart';
import 'package:karing/app/modules/notice_manager.dart';
import 'package:karing/app/modules/proxy_cluster.dart';
import 'package:karing/app/modules/remote_config_manager.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/modules/zashboard.dart';
import 'package:karing/app/runtime/launcher_vpn_start.dart';
import 'package:karing/app/runtime/return_result.dart';
import 'package:karing/app/utils/accessibility_utils.dart';
import 'package:karing/app/utils/app_lifecycle_state_notify.dart';
import 'package:karing/app/utils/app_scheme_actions.dart';
import 'package:karing/app/utils/app_utils.dart';
import 'package:karing/app/utils/clash_api.dart';
import 'package:karing/app/utils/convert_utils.dart';
import 'package:karing/app/utils/diversion_custom_utils.dart';
import 'package:karing/app/utils/emoji_utils.dart';
import 'package:karing/app/utils/error_reporter_utils.dart';
import 'package:karing/app/utils/file_utils.dart';
import 'package:karing/app/utils/http_utils.dart';
import 'package:karing/app/utils/local_notifications_utils.dart';
import 'package:karing/app/utils/local_storage.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/main_channel_utils.dart';
import 'package:karing/app/utils/move_to_background_utils.dart';
import 'package:karing/app/utils/network_utils.dart';
import 'package:karing/app/utils/path_utils.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/app/utils/singbox_config_builder.dart';
import 'package:karing/app/utils/stacktrace_utils.dart';
import 'package:karing/app/utils/system_scheme_utils.dart';
import 'package:karing/app/utils/url_launcher_utils.dart';
import 'package:karing/app/utils/vpn_action_handler.dart';
import 'package:karing/app/utils/window_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/accessibility_screen.dart';
import 'package:karing/screens/common_dialog.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/diversion_rules_custom_set_screen.dart';
import 'package:karing/screens/diversion_rules_screen.dart';
import 'package:karing/screens/group_helper.dart';
import 'package:karing/screens/home_screen_widgets.dart';
import 'package:karing/screens/language_settings_screen.dart';
import 'package:karing/screens/local_image_provider.dart';
import 'package:karing/screens/my_profiles_screen.dart';
import 'package:karing/screens/net_check_screen.dart';
import 'package:karing/screens/net_connections_screen.dart';
import 'package:karing/screens/novice_screen.dart';
import 'package:karing/screens/perapp_android_screen.dart';
import 'package:karing/screens/region_settings_screen.dart';
import 'package:karing/screens/richtext_viewer.screen.dart';
import 'package:karing/screens/scheme_handler.dart';
import 'package:karing/screens/server_select_screen.dart';
import 'package:karing/screens/settings_screen.dart';
import 'package:karing/screens/themes.dart';
import 'package:karing/screens/tv_mode_screen.dart';
import 'package:karing/screens/user_agreement_screen.dart';
import 'package:karing/screens/webview_helper.dart';
import 'package:karing/screens/widgets/fab2.dart';
import 'package:karing/screens/widgets/framework.dart';
import 'package:karing/screens/widgets/grid.dart';
import 'package:karing/screens/widgets/num.dart';
import 'package:karing/screens/widgets/rotation.dart';
import 'package:karing/screens/widgets/sheet.dart';
import 'package:karing/screens/widgets/super_grid.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:permission_handler/permission_handler.dart';
import 'package:protocol_handler/protocol_handler.dart';
import 'package:provider/provider.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tuple/tuple.dart';
import 'package:vpn_service/state.dart';
import 'package:vpn_service/vpn_service.dart';

class WidgetImportExport {
  List<String> widgets = [];

  void fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return;
    }
    widgets = ConvertUtils.getListStringFromDynamic(map["widgets"], false, [])!;
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> ret = {};
    ret['widgets'] = widgets;
    return ret;
  }
}

class HomeScreen extends LasyRenderingStatefulWidget {
  static RouteSettings routeSettings() {
    return const RouteSettings(name: "/");
  }

  final String launchUrl; // await protocolHandler.getInitialUrl();
  const HomeScreen({super.key, required this.launchUrl});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends LasyRenderingState<HomeScreen>
    with WidgetsBindingObserver, ProtocolListener, AfterLayoutMixin {
  final _superGridKey = GlobalKey<SuperGridState>();
  String? _invalidBackgroundImageUrl;

  static const String userAgreementAgreedIdKey = 'userAgreementAgreedKey';

  final FocusNode _focusNodeSwitch = FocusNode(debugLabel: "switch");
  final FocusNode _focusNodeEdit = FocusNode(debugLabel: "edit");

  final FocusNode _focusNodeRuntimeInfo = FocusNode(
    debugLabel: "scroll.${RunTimeInfoCard.id()}",
  );
  final FocusNode _focusNodeMemoryInfo = FocusNode(
    debugLabel: "scroll.${MemoryInfoCard.id()}",
  );
  final FocusNode _focusNodeConnectionsInfo = FocusNode(
    debugLabel: "scroll.${ConnectionsInfoCard.id()}",
  );

  final FocusNode _focusNodeOutletIpByCurrentSelectedInfo = FocusNode(
    debugLabel: "scroll.${OutletIpByCurrentSelectedInfoCard.id()}",
  );
  // final FocusNode _focusNodeOutletIpByDirectInfo =
  //    FocusNode(debugLabel: "scroll.${OutletIpByDirectInfoCard.id()}");

  final FocusNode _focusNodeTrafficTotalInfo = FocusNode(
    debugLabel: "scroll.${TrafficTotalInfoCard.id()}",
  );
  final FocusNode _focusNodeTrafficProxyInfo = FocusNode(
    debugLabel: "scroll.${TrafficProxyInfoCard.id()}",
  );
  final FocusNode _focusNodeTrafficSpeedInfo = FocusNode(
    debugLabel: "scroll.${TrafficSpeedInfoCard.id()}",
  );
  final FocusNode _focusNodeProfileSubTraffic = FocusNode(
    debugLabel: "scroll.${ProfileSubTrafficInfoCard.id()}",
  );
  final FocusNode _focusNodeOutboundMode = FocusNode(
    debugLabel: "scroll.${OutboundModeCard.id()}",
  );
  final FocusNode _focusNodeTun = FocusNode(
    debugLabel: "scroll.${TunCard.id()}",
  );
  final FocusNode _focusNodeTunRouteExclusion = FocusNode(
    debugLabel: "scroll.${TunRouteExclusionCard.id()}",
  );
  final FocusNode _focusNodeSystemProxy = FocusNode(
    debugLabel: "scroll.${SystemProxyCard.id()}",
  );
  final FocusNode _focusNodeSystemProxyBypass = FocusNode(
    debugLabel: "scroll.${SystemProxyBypassCard.id()}",
  );
  final FocusNode _focusNodeMyProfiles = FocusNode(
    debugLabel: "scroll.${MyProfilesCard.id()}",
  );
  final FocusNode _focusNodeAddProfile = FocusNode(
    debugLabel: "scroll.${AddProfileCard.id()}",
  );
  final FocusNode _focusNodePerApp = FocusNode(
    debugLabel: "scroll.${PerAppCard.id()}",
  );
  final FocusNode _focusNodeDns = FocusNode(
    debugLabel: "scroll.${DNSCard.id()}",
  );
  final FocusNode _focusNodeDiversion = FocusNode(
    debugLabel: "scroll.${DiversionCard.id()}",
  );
  final FocusNode _focusNodeDiversionRules = FocusNode(
    debugLabel: "scroll.${DiversionRulesCard.id()}",
  );
  final FocusNode _focusNodeNetCheck = FocusNode(
    debugLabel: "scroll.${NetcheckCard.id()}",
  );
  final FocusNode _focusNodeSpeedTest = FocusNode(
    debugLabel: "scroll.${SpeedTestCard.id()}",
  );
  final FocusNode _focusNodeMyLink = FocusNode(
    debugLabel: "scroll.${MyLinkCard.id()}",
  );
  final FocusNode _focusNodeAppleTv = FocusNode(
    debugLabel: "scroll.${AppleTVCard.id()}",
  );
  final FocusNode _focusNodeHtmlBoard = FocusNode(
    debugLabel: "scroll.${HtmlBoardCard.id()}",
  );
  final FocusNode _focusNodeNetshare = FocusNode(
    debugLabel: "scroll.${NetShareCard.id()}",
  );
  final FocusNode _focusNodeStatistics = FocusNode(
    debugLabel: "scroll.${StatisticsAndAnalysisCard.id()}",
  );
  final FocusNode _focusNodeBackupAndSync = FocusNode(
    debugLabel: "scroll.${BackupAndSyncCard.id()}",
  );

  final _scrollController = ScrollController();
  bool _agreementApproved = false;

  late HomeWidgetOptions _widgetOptions;

  bool _working = false;
  FlutterVpnServiceState _state = FlutterVpnServiceState.disconnected;

  Timer? _timerStateChecker;
  Timer? _timerConnectToCore;
  Timer? _timerCurrentUrltest;
  CurrentServerForUrltest _currentServerForUrltest = CurrentServerForUrltest();

  ProxyConfig _currentServer = ProxyConfig();

  bool _onInitAllFinished = false;
  String _initUrl = "";
  bool _edit = false;
  QuickActions? _quickActions;
  bool _quickActionWorking = false;
  final _androidLauncherVpnStart = LauncherVpnStart();
  int _launcherForegroundRevision = 0;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    protocolHandler.addListener(this);
    Biz.onEventSingletonInstance = (String url) {
      Log.w("onEventSingletonInstance: $url");
      if (!mounted) {
        return;
      }
      SchemeHandler.handle(context, url);
    };
    _initUrl = widget.launchUrl;

    _widgetOptions = HomeWidgetOptions(
      runtimeInfo: HomeWidgetCard1Options(() {}, null, _focusNodeRuntimeInfo),
      memoryInfo: HomeWidgetCard1Options(() {}, null, _focusNodeMemoryInfo),
      connectionsInfo: HomeWidgetCard1Options(
        onConnectionsInfoPressed,
        onConnectionsInfoLongPress,
        _focusNodeConnectionsInfo,
      ),
      outletIpByCurrentSelectedInfo: HomeWidgetCard1Options(
        () {
          onTapOutletIp(context);
        },
        null,
        _focusNodeOutletIpByCurrentSelectedInfo,
      ),
      /*outletIpByDirectInfo: HomeWidgetCard1Options(
        () {},
        null,
        _focusNodeOutletIpByDirectInfo,
      ),*/
      trafficTotalInfo: HomeWidgetCard2Options(
        () {},
        null,
        _focusNodeTrafficTotalInfo,
      ),
      trafficProxyInfo: HomeWidgetCard2Options(
        () {},
        null,
        _focusNodeTrafficProxyInfo,
      ),
      trafficSpeedInfo: HomeWidgetCard2Options(
        () {},
        null,
        _focusNodeTrafficSpeedInfo,
      ),
      profileSubTraffic: HomeWidgetProfileSubTrafficOptions(
        _focusNodeProfileSubTraffic,
      ),
      outboundMode: HomeWidgetOutboundModeOptions(
        onOutboundModeChanged,
        _focusNodeOutboundMode,
      ),
      tun: HomeWidgetSwitchOptions(onTunChanged, () async {
        await checkAndReload("tun");
        setState(() {});
      }, _focusNodeTun),
      tunRouteExclusion: HomeWidgetSwitchOptions(
        onTunRouteExclusionChanged,
        () {},
        _focusNodeTunRouteExclusion,
      ),
      systemProxy: HomeWidgetSwitchOptions(
        (value) {},
        onSystemProxyPressed,
        _focusNodeSystemProxy,
      ),
      systemProxyBypass: HomeWidgetSwitchOptions(
        (value) {},
        () {},
        _focusNodeSystemProxyBypass,
      ),
      myProfiles: HomeWidgetCard0Options(
        onTapMyProfiles,
        null,
        _focusNodeMyProfiles,
      ),
      addProfile: HomeWidgetCard0Options(
        onTapAddProfile,
        null,
        _focusNodeAddProfile,
      ),
      perapp: HomeWidgetCard0Options(onTapPerApp, null, _focusNodePerApp),
      dns: HomeWidgetCard0Options(onTapDNS, null, _focusNodeDns),
      diversion: HomeWidgetCard0Options(
        onTapDiversion,
        null,
        _focusNodeDiversion,
      ),
      diversionRules: HomeWidgetCard0Options(
        onTapDiversionRules,
        null,
        _focusNodeDiversionRules,
      ),
      netCheck: HomeWidgetCard0Options(onTapNetCheck, null, _focusNodeNetCheck),
      speedtest: HomeWidgetCard0Options(
        onTapSpeedTest,
        null,
        _focusNodeSpeedTest,
      ),
      myLink: HomeWidgetCard0Options(onTapLink, null, _focusNodeMyLink),
      appleTv: HomeWidgetCard0Options(onTapAppleTV, null, _focusNodeAppleTv),
      htmlBoard: HomeWidgetCard0Options(
        onTapHtmlBoard,
        null,
        _focusNodeHtmlBoard,
      ),
      netshare: HomeWidgetCard0Options(onTapNetShare, null, _focusNodeNetshare),
      statistics: HomeWidgetCard0Options(
        onTapStatistics,
        null,
        _focusNodeStatistics,
      ),
      backupAndSync: HomeWidgetCard0Options(
        onTapBackupAndSync,
        null,
        _focusNodeBackupAndSync,
      ),
    );

    resetWidgetNotifier();
    _init();
    LocalNotifications.init();
  }

  @override
  FutureOr<void> afterFirstLayout(BuildContext context) async {
    await AppLifecycleStateNofity.updateState();
    Biz.initHomeFinish();

    ErrorReporterUtils.register(() {
      if (!mounted) {
        return;
      }
      final tcontext = Translations.of(context);
      DialogUtils.showAlertDialog(
        context,
        tcontext.meta.deviceNoSpace,
        showCopy: true,
        showFAQ: true,
        withVersion: true,
      );
    });

    Future.delayed(const Duration(seconds: 0), () async {
      showAgreement();
    });

    Future.delayed(const Duration(seconds: 0), () async {
      if (Platform.isMacOS) {
        await hotKeyManager.unregisterAll();
        HotKey hotKey = HotKey(
          key: PhysicalKeyboardKey.keyW,
          modifiers: [HotKeyModifier.meta],
          scope: HotKeyScope.inapp,
        );
        await hotKeyManager.register(
          hotKey,
          keyDownHandler: (hotKey) {
            WindowUtils.hideWindow();
          },
        );
      }
    });
    var setting = SettingManager.getConfig();
    if (setting.ui.tvMode) {
      _focusNodeSwitch.requestFocus();
    }
  }

  void resetWidgetNotifier() {
    _widgetOptions.runtimeInfo!.notifier.value = "0:00:00";
    _widgetOptions.memoryInfo!.notifier.value = "0 B";
    _widgetOptions.connectionsInfo!.notifier.value = "";
    _widgetOptions.outletIpByCurrentSelectedInfo!.notifier.value = "";

    _widgetOptions.trafficTotalInfo!.notifier.value = "↑ 0 B";
    _widgetOptions.trafficTotalInfo!.notifier2.value = "↓ 0 B";

    _widgetOptions.trafficProxyInfo!.notifier.value = "↑ 0 B";
    _widgetOptions.trafficProxyInfo!.notifier2.value = "↓ 0 B";

    _widgetOptions.trafficSpeedInfo!.notifier.value = "↑ 0 B/s";
    _widgetOptions.trafficSpeedInfo!.notifier2.value = "↓ 0 B/s";
  }

  void showAgreement() async {
    String? agreement;
    try {
      agreement = await LocalStorage.read(userAgreementAgreedIdKey);
    } catch (e) {}

    if (agreement != null) {
      _agreementApproved = true;
      /*String? installer = await AutoUpdateManager.checkReplace();
      if (installer != null) {
        await Navigator.push(
            context,
            MaterialPageRoute(
                settings: VersionUpdateScreen.routeSettings(),
                fullscreenDialog: true,
                builder: (context) => const VersionUpdateScreen(
                      force: true,
                    )));
      }*/
      AccessibilityUtils.setAccessibilityEnabled(
        AccessibilityUtils.getAccessibilityEnabled(),
      );
      return;
    }

    AccessibilityUtils.setAccessibilityEnabled(true);
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: UserAgreementScreen.routeSettings(),
        fullscreenDialog: true,
        builder: (context) => const UserAgreementScreen(),
      ),
    );

    var tcontext = Translations.of(context);
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: LanguageSettingsScreen.routeSettings(),
        fullscreenDialog: true,
        builder: (context) => LanguageSettingsScreen(
          canPop: false,
          canGoBack: false,
          nextText: () {
            var tcontext = Translations.of(context);
            return tcontext.meta.next;
          },
        ),
      ),
    );
    tcontext = Translations.of(context);

    if (Platform.isAndroid) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          settings: TvModeScreen.routeSettings(),
          fullscreenDialog: true,
          builder: (context) => TvModeScreen(nextText: tcontext.meta.next),
        ),
      );
    } else if (Platform.isWindows) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          settings: AccessibilityScreen.routeSettings(),
          fullscreenDialog: true,
          builder: (context) =>
              AccessibilityScreen(nextText: tcontext.meta.next),
        ),
      );
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: RegionSettingsScreen.routeSettings(),
        fullscreenDialog: true,
        builder: (context) => RegionSettingsScreen(
          canPop: false,
          canGoBack: false,
          nextText: tcontext.meta.next,
        ),
      ),
    );

    var settingConfig = SettingManager.getConfig();
    var regionCode = settingConfig.regionCode.toLowerCase();

    DiversionCustomRules rules =
        (await DiversionCustomRulesPreset.getPreset(regionCode)) ??
        DiversionCustomRules();

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: DiversionRulesCustomSetScreen.routeSettings(),
        fullscreenDialog: true,
        builder: (context) => DiversionRulesCustomSetScreen(
          canPop: false,
          title: tcontext.diversionCustomGroupPreset,
          canGoBack: false,
          nextText: tcontext.meta.next,
          nextIcon: null,
          rules: rules,
          removeOld: true,
        ),
      ),
    );

    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: NoviceScreen.routeSettings(),
        fullscreenDialog: true,
        builder: (context) => const NoviceScreen(),
      ),
    );

    LocalStorage.write(userAgreementAgreedIdKey, "true");
    _agreementApproved = true;
    setState(() {});
    bool noConfig = ServerManager.getConfig().getServersCount(false) == 0;
    if (noConfig) {
      onTapAddProfileByAgreement();
    }
    if (PlatformUtils.isPC()) {
      var remoteConfig = RemoteConfigManager.getConfig();
      String url = await UrlLauncherUtils.reorganizationUrlWithAnchor(
        remoteConfig.tutorial,
      );
      if (!context.mounted) {
        return;
      }
      await WebviewHelper.loadUrl(
        context,
        url,
        "HSS_guide_done",
        title: tcontext.SettingsScreen.tutorial,
      );
    }
    if (Platform.isAndroid) {
      String version = await FlutterVpnService.getSystemVersion();
      int? v = int.tryParse(version);
      if (v != null && v >= 33) {
        final status = await Permission.notification.status;
        if (status != PermissionStatus.granted) {
          await Permission.notification.request();
        }
      }
    }
  }

  void checkError(String from, {bool showAlert = true}) async {
    String errorPath = await PathUtils.serviceStdErrorFilePath();
    //String? content = await FileUtils.readAndDelete(errorPath);
    String? content;
    try {
      var file = File(errorPath);
      if (await file.exists()) {
        content = await file.readAsString();
        content = content.trim();
      }
    } catch (e) {}

    if (content != null && content.isNotEmpty) {
      bool isPanic = content.contains("panic:");
      if (!isPanic) {
        await FileUtils.deletePath(errorPath);
      }
      if (!content.contains("Config expired, Please start from app") &&
          !content.contains("FromSockAddr failed on netmask")) {
        if (showAlert) {
          await DialogUtils.showAlertDialog(
            context,
            content,
            showCopy: true,
            showFAQ: true,
            withVersion: true,
          );
        }
      }
    }
  }

  void _startStateCheckTimer() {
    if (!Platform.isAndroid) {
      return;
    }
    const Duration duration = Duration(seconds: 1);
    _timerStateChecker ??= Timer.periodic(duration, (timer) async {
      if (AppLifecycleStateNofity.isPaused()) {
        return;
      }

      await _checkState();
    });
  }

  void _stopStateCheckTimer() {
    _timerStateChecker?.cancel();
    _timerStateChecker = null;
  }

  Future<void> _checkState() async {
    var state = await VPNService.getState();
    await _onStateChanged(state, {});
  }

  void _connectToCurrent() async {
    if (_currentServer.groupid != ServerManager.getUrltestGroupId()) {
      return;
    }
    if (AppLifecycleStateNofity.isPaused()) {
      return;
    }
    bool started = await VPNService.getStarted();
    if (!started) {
      String now = _currentServerForUrltest.now;
      int delay = _currentServerForUrltest.history.delay;
      _currentServerForUrltest.clear();
      VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
      if (_currentServerForUrltest.now != now ||
          _currentServerForUrltest.history.delay != delay) {
        setState(() {});
      }
      return;
    }
    if (_timerCurrentUrltest != null) {
      return;
    }

    _timerCurrentUrltest ??= Timer.periodic(const Duration(seconds: 1), (
      timer,
    ) async {
      bool started = await VPNService.getStarted();
      if (!started) {
        if (_currentServerForUrltest.now.isNotEmpty ||
            _currentServerForUrltest.history.delay != 0) {
          _currentServerForUrltest.clear();
          VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
          setState(() {});
        }

        return;
      }
      ReturnResult<CurrentServerForUrltest> result =
          await ClashApi.getCurrentServerForUrltest(
            ServerManager.getUrltestTagForCustom(_currentServer.tag),
            SettingManager.getConfig().proxy.controlPort,
          );
      String now = _currentServerForUrltest.now;
      int delay = _currentServerForUrltest.history.delay;
      if (result.error != null) {
        _currentServerForUrltest.clear();
        VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
      } else {
        _currentServerForUrltest = result.data!;
        VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
        _currentServer.latency = _currentServerForUrltest.history.delay > 0
            ? _currentServerForUrltest.history.delay.toString()
            : _currentServerForUrltest.history.error;

        ProxyConfig? proxy = ServerManager.getConfig().getByTag(
          _currentServerForUrltest.now,
        );
        if (proxy != null) {
          proxy.latency = _currentServer.latency;
        }
        if (_currentServer.groupid == ServerManager.getUrltestGroupId() &&
            _currentServer.tag == kOutboundTagUrltest) {
          if (ServerManager.getUse().selectDefault !=
              _currentServerForUrltest.now) {
            ServerManager.getUse().selectDefault = _currentServerForUrltest.now;
            ServerManager.saveUse();
          }
        }
      }
      if (_currentServerForUrltest.now != now ||
          _currentServerForUrltest.history.delay != delay) {
        if (_currentServerForUrltest.now != now) {
          _updateWanIP();
        }
        setState(() {});
      }
    });
  }

  void _disconnectToCurrent() {
    //Log.w("_disconnectToCurrent");
    if (_state != FlutterVpnServiceState.connected) {
      _currentServerForUrltest.clear();
      VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
    }

    _timerCurrentUrltest?.cancel();
    _timerCurrentUrltest = null;
  }

  Future<void> _updateConnections() async {
    String connections = await FlutterVpnService.clashiApiConnections(false);
    Connections con = Connections();
    try {
      var obj = jsonDecode(connections);
      con.fromJson(obj, false);
    } catch (err) {}
    if (con.startTime != null) {
      final startDurationNotify = DateTime.now()
          .difference(con.startTime!)
          .toString()
          .split(".")[0];

      _widgetOptions.runtimeInfo!.notifier.value = startDurationNotify;
    }
    _widgetOptions.trafficTotalInfo!.notifier.value =
        "↑ " + ProxyConfUtils.convertTrafficToStringDouble(con.uploadTotal);

    _widgetOptions.trafficTotalInfo!.notifier2.value =
        "↓ " + ProxyConfUtils.convertTrafficToStringDouble(con.downloadTotal);

    _widgetOptions.trafficProxyInfo!.notifier.value =
        "↑ " +
        ProxyConfUtils.convertTrafficToStringDouble(
          con.uploadTotal - con.uploadTotalDirect,
        );

    _widgetOptions.trafficProxyInfo!.notifier2.value =
        "↓ " +
        ProxyConfUtils.convertTrafficToStringDouble(
          con.downloadTotal - con.downloadTotalDirect,
        );

    _widgetOptions.trafficSpeedInfo!.notifier.value =
        "↑ " +
        ProxyConfUtils.convertTrafficToStringDouble(con.uploadSpeed) +
        "/s";

    _widgetOptions.trafficSpeedInfo!.notifier2.value =
        "↓ " +
        ProxyConfUtils.convertTrafficToStringDouble(con.downloadSpeed) +
        "/s";

    if (SettingManager.getConfig().dev.devMode) {
      _widgetOptions.memoryInfo!.notifier.value =
          "${ProxyConfUtils.convertTrafficToStringDouble(con.memory)}/${ProxyConfUtils.convertTrafficToStringDouble(con.memoryTotal)}/${con.goroutines}";
      _widgetOptions.connectionsInfo!.notifier.value =
          "${con.connectionsInCount}/${con.connectionsOutCount}";
    } else {
      _widgetOptions.memoryInfo!.notifier.value =
          ProxyConfUtils.convertTrafficToStringDouble(con.memory);
      _widgetOptions.connectionsInfo!.notifier.value = con.connectionsInCount
          .toString();
    }
  }

  Future<void> _connectToService() async {
    bool started = await VPNService.getStarted();
    if (!started) {
      return;
    }
    if (AppLifecycleStateNofity.isPaused()) {
      return;
    }
    await _updateConnections();
    const Duration duration = Duration(seconds: 1);
    _timerConnectToCore ??= Timer.periodic(duration, (timer) async {
      if (AppLifecycleStateNofity.isPaused()) {
        return;
      }
      await _updateConnections();
      _updateNetStateLocalNotifications();
    });

    _updateWanIP();
    _updateDirectWanIP();
  }

  Future<void> _disconnectToService() async {
    _removeNetStateLocalNotifications();
    //Log.w("_disconnectToService");
    _timerConnectToCore?.cancel();
    _timerConnectToCore = null;
    resetWidgetNotifier();
  }

  void _updateVpnStateLocalNotifications(String state) {
    /*LocalNotifications.notifiy(
        kLocalNotificationsIdVpnStateId,
        kLocalNotificationsIdVpnState,
        AppUtils.getName(),
        state,
        "",
        () => null);*/
  }
  void _updateWanIP() async {
    var setting = SettingManager.getConfig();
    if (!setting.uiScreen.widgets.contains(
      OutletIpByCurrentSelectedInfoCard.id(),
    )) {
      return;
    }
    bool started = await VPNService.getStarted();
    if (!started) {
      return;
    }

    final iplocal = await NetworkUtils.getOutletIp(
      setting.proxy.mixedForwardPort,
    );

    _widgetOptions.outletIpByCurrentSelectedInfo!.notifier.value =
        iplocal.item1 != null
        ? "${EmojiUtils.countryCodeToEmoji(iplocal.item1!.countryCode)} ${iplocal.item1!.ip}"
        : "";
  }

  void _updateDirectWanIP() async {
    bool started = await VPNService.getStarted();
    if (!started) {
      return;
    }
    var setting = SettingManager.getConfig();

    var now = DateTime.now();
    var last = DateTime.tryParse(setting.dns.clientSubnetLatestUpdate);
    if (setting.dns.clientSubnet.isNotEmpty) {
      if (last != null) {
        Duration dur = now.difference(last);
        if (dur < const Duration(hours: 1)) {
          return;
        }
      }
    }
    setting.dns.clientSubnetLatestUpdate = now.toString();
    final result = await HttpUtils.httpGetRequest(
      "https://checkip.amazonaws.com/",
      setting.proxy.mixedDirectPort,
      null,
      const Duration(seconds: 3),
      null,
      null,
    );

    if (result.error != null) {
      return;
    }
    String ip = result.data!.item2.trim();
    if (NetworkUtils.isIpv4(ip) || NetworkUtils.isIpv6(ip)) {
      if (setting.dns.clientSubnet != ip) {
        setting.dns.clientSubnet = ip;
        SettingManager.save();
      }
    }
    //_widgetOptions.outletIpByDirectInfo!.notifier.value = ip;
  }

  void _updateNetStateLocalNotifications() {
    /*final tcontext = Translations.of(context);
    String title =
        "${tcontext.netSpeed} ↑ $_trafficUpSpeedNotify ↓ $_trafficDownSpeedNotify";

    String content =
        "${tcontext.HomeScreen.trafficProxy} ↑ $_trafficUpTotalProxyNotify ↓ $_trafficDownTotalProxyNotify \n";
    content +=
        "${tcontext.HomeScreen.trafficTotal} ↑ $_trafficUpTotalNotify ↓ $_trafficDownTotalNotify\n";
    LocalNotifications.notifiy(kLocalNotificationsIdNetStateId,
        kLocalNotificationsIdNetState, title, content, "", () => null);*/
  }

  void _removeNetStateLocalNotifications() {
    //LocalNotifications.remove(kLocalNotificationsIdNetStateId);
  }

  void _init() async {
    Biz.onEventInitAllFinish.add(() async {
      if (Platform.isAndroid) {
        if (SettingManager.getConfig().ui.excludeFromRecent) {
          FlutterVpnService.setExcludeFromRecents(true);
        }
      }
      await _onInitAllFinish();
    });
  }

  Future<void> initQuickAction() async {
    if (!Platform.isIOS && !Platform.isAndroid) {
      return;
    }
    String connect = AppSchemeActions.connectAction();
    String disconnect = AppSchemeActions.disconnectAction();
    try {
      _quickActions ??= QuickActions();
      await _quickActions!.initialize((String shortcutType) async {
        if (Platform.isAndroid) {
          if (shortcutType == connect) {
            await _runAndroidLauncherAction(
              LauncherVpnAction.connect,
              "quickAction",
            );
          } else if (shortcutType == disconnect) {
            await _runAndroidLauncherAction(
              LauncherVpnAction.disconnect,
              "quickAction",
            );
          }
          return;
        }
        if (_quickActionWorking) return;
        _quickActionWorking = true;
        try {
          if (shortcutType == connect) {
            final err = await _startIfDisconnected("quickAction");
            if (err == null) {
              MoveToBackgroundUtils.moveToBackground(
                duration: const Duration(milliseconds: 300),
              );
            }
          } else if (shortcutType == disconnect) {
            final state = await VPNService.getState();
            if (state == FlutterVpnServiceState.connected) await stop();
            MoveToBackgroundUtils.moveToBackground(
              duration: const Duration(milliseconds: 300),
            );
          }
        } finally {
          _quickActionWorking = false;
        }
      });

      await _quickActions!.setShortcutItems(<ShortcutItem>[
        ShortcutItem(type: connect, localizedTitle: 'ON', icon: 'ic_launcher'),
        ShortcutItem(
          type: disconnect,
          localizedTitle: 'OFF',
          icon: 'ic_launcher',
        ),
      ]);
    } catch (err, stacktrace) {
      Log.w("initQuickAction exception ${err.toString()}");
    }
  }

  Future<void> _onInitAllFinish() async {
    NoticeManager.onEventCheck.add(() {
      setState(() {});
    });
    BoardProviderNoticeManager.onEventCheck.add(() {
      setState(() {});
    });
    AutoUpdateManager.onEventCheck.add(() {
      setState(() {});
    });
    DialogUtils.faqCallback = (BuildContext context, String text) async {
      CommonDialog.loadFAQByError(context, text, true);
    };

    //checkError("_onInitAllFinish", showAlert: false);

    if (_currentServer.tag.isEmpty) {
      ProxyConfig? config = ServerManager.getMostRecent();
      if (config != null) {
        _currentServer = config;
        if (_currentServer.groupid != ServerManager.getUrltestGroupId()) {
          ProxyConfig? server;
          if (_currentServer.tag.isNotEmpty) {
            if (_currentServer.groupid.isNotEmpty) {
              server = ServerManager.getConfig().getByGroupIdAndTag(
                _currentServer.groupid,
                _currentServer.tag,
              );
            }
            server ??= ServerManager.getConfig().getByTag(_currentServer.tag);
          }
          if (server != null) {
            _currentServer = server;
          }
        } else {
          _currentServer.latency = "";
        }
        VPNService.setCurrent(_currentServer);
        _currentServerForUrltest.clear();
        VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
      } else {
        _currentServer = ServerManager.getUrltest();
        VPNService.setCurrent(_currentServer);
        _currentServerForUrltest.clear();
        VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
        ServerManager.addRecent(_currentServer);
        ServerManager.saveUse();
      }
    }

    Biz.onEventRequestStartVPN = _onRequestStartVPN;

    VPNService.onEventStateChanged.add(_onStateChanged);
    ServerManager.onEventAddConfig(hashCode, _onEventAddConfig);
    ServerManager.onEventUpdateConfig(hashCode, _onEventUpdateConfig);
    ServerManager.onEventLatencyUpdate(hashCode, _onEventLatencyUpdate);
    ServerManager.onEventRemoveConfig(hashCode, _onEventRemoveConfig);
    ServerManager.onEventEnableConfig(hashCode, _onEventEnableConfig);
    ServerManager.onEventRemoteTrafficReload(
      hashCode,
      (String groupid) {
        setState(() {});
      },
      (String groupid) {
        setState(() {});
      },
    );
    ServerManager.onEventReloadFromZip(hashCode, _onEventReloadFromZip);
    ServerManager.onEventTestLatency(hashCode, _onEventTestLatency);
    AppLifecycleStateNofity.onStateResumed(hashCode, _onStateResumed);
    AppLifecycleStateNofity.onStatePaused(hashCode, _onStatePaused);

    if (Platform.isWindows || Platform.isLinux) {
      final registerErr = await SystemSchemeUtils.register(
        SystemSchemeUtils.getKaringScheme(),
      );
      if (registerErr != null) {
        Log.w("register karing scheme failed: $registerErr");
      }
    }

    VpnActionHandler.vpnConnect = _vpnConnect;
    VpnActionHandler.vpnDisconnect = _vpnDisconnect;
    VpnActionHandler.vpnReconnect = _vpnReconnect;
    final quickActionInitialization = initQuickAction();
    _onInitAllFinished = true;

    setState(() {});
    if (!AppLifecycleStateNofity.isPaused()) {
      _onStateResumed();
    }
    bool noConfig = ServerManager.getConfig().getServersCount(true) == 0;
    if (noConfig) {
      bool started = await VPNService.getStarted();

      if (!started) {
        bool hasBackup = await _hasAutoBackup();
        if (hasBackup) {
          var tcontext = Translations.of(context);
          await DialogUtils.showAlertDialog(
            context,
            tcontext.meta.noProfileGotAutoBackup,
            showCopy: false,
            showFAQ: true,
            withVersion: true,
          );
        }
      }
    }

    bool isCmd = false;
    if (Platform.isAndroid) {
      final command = await MainChannel.call("getCommand", {});
      final action = switch (command) {
        "connect" => LauncherVpnAction.connect,
        "disconnect" => LauncherVpnAction.disconnect,
        "reconnect" => LauncherVpnAction.reconnect,
        _ => null,
      };
      if (action != null) {
        isCmd = true;
        await _runAndroidLauncherAction(action, "launch");
      }
      // The Android plugin delivers the initial shortcut before initialize()
      // returns. A cold OFF must take precedence over launch auto-connect.
      await quickActionInitialization;
    }
    if (!mounted) return;
    if (_initUrl.isNotEmpty && !isCmd) {
      final result = await SchemeHandler.handle(context, _initUrl);
      isCmd = result.item2;
      _initUrl = "";
    }
    if (SettingManager.getConfig().autoConnectAfterLaunch && !isCmd) {
      if (Platform.isAndroid) {
        await _androidLauncherVpnStart.autoConnect(
          (guard) => _androidLauncherTransition(guard).connectAutomatically(
            () async => await start("launch", launcherGuard: guard) == null,
          ),
        );
      } else {
        await _startIfDisconnected("launch");
      }
    }

    if (mounted) setState(() {});
  }

  Future<void> _runAndroidLauncherAction(
    LauncherVpnAction action,
    String from, {
    bool background = true,
  }) async {
    final foreground = _launcherForegroundRevision;
    try {
      final success = await _androidLauncherVpnStart.explicit(
        action,
        (guard) async {
          if (!mounted) return false;
          switch (action) {
            case LauncherVpnAction.connect:
              return _connectFromAndroidLauncher(from, guard!);
            case LauncherVpnAction.disconnect:
              return _disconnectFromAndroidLauncher();
            case LauncherVpnAction.reconnect:
              if (!await _disconnectFromAndroidLauncher()) return false;
              final reconnectGuard = guard!;
              if (!reconnectGuard.isCurrent) return false;
              return _connectFromAndroidLauncher(from, reconnectGuard);
          }
        },
        onSuccess: (isCurrent) async {
          if (!background) return;
          await Future<void>.delayed(const Duration(milliseconds: 300));
          if (!mounted || !isCurrent()) return;
          final transition = _androidLauncherTransition();
          final isOff = action == LauncherVpnAction.disconnect;
          final state = isOff
              ? await transition.readOffState()
              : await transition.readState();
          final expected = isOff ? LauncherVpnState.down : LauncherVpnState.up;
          if (state == expected &&
              mounted &&
              isCurrent() &&
              foreground == _launcherForegroundRevision &&
              !AppLifecycleStateNofity.isPaused()) {
            MoveToBackgroundUtils.moveToBackground(duration: Duration.zero);
          }
        },
      );
      if (!success && mounted) {
        Log.w("Android launcher VPN action did not complete ($from, $action)");
      }
    } catch (err) {
      Log.w("Android launcher VPN action failed ($from): $err");
    }
  }

  LauncherVpnTransition _androidLauncherTransition([
    LauncherStartGuard? guard,
  ]) => LauncherVpnTransition(
    readState: () async {
      final state = await VPNService.getState();
      if (state == FlutterVpnServiceState.connected) return LauncherVpnState.up;
      if (state == FlutterVpnServiceState.invalid)
        return LauncherVpnState.unknown;
      if (state == FlutterVpnServiceState.disconnected) {
        return LauncherVpnState.down;
      }
      if (state == FlutterVpnServiceState.disconnecting) {
        return LauncherVpnState.stopping;
      }
      return LauncherVpnState.starting;
    },
    wait: () => Future<void>.delayed(const Duration(milliseconds: 250)),
    isActive: () => mounted && (guard?.isCurrent ?? true),
    startGuard: guard,
    onConfirmedStart: () {
      final tcontext = Translations.of(context);
      AccessibilityUtils.announce(context, tcontext.meta.connected);
    },
  );

  Future<bool> _connectFromAndroidLauncher(
    String from,
    LauncherStartGuard guard,
  ) =>
      _androidLauncherTransition(guard)
          .connect(() async => await start(from, launcherGuard: guard) == null);

  Future<bool> _disconnectFromAndroidLauncher() =>
      _androidLauncherTransition().disconnect(stop);

  Future<ReturnResultError?> _startIfDisconnected(String from) async {
    final state = await VPNService.getState();
    if (state == FlutterVpnServiceState.invalid ||
        state == FlutterVpnServiceState.disconnected) {
      return await start(from);
    }
    return null;
  }

  Future<void> _vpnConnect(String from, bool background) async {
    if (Platform.isAndroid) {
      await _runAndroidLauncherAction(
        LauncherVpnAction.connect,
        from,
        background: background,
      );
      return;
    }
    Future.delayed(const Duration(seconds: 0), () async {
      ReturnResultError? error = await start(from);
      if (error == null) {
        if (background) {
          MoveToBackgroundUtils.moveToBackground(
            duration: const Duration(milliseconds: 300),
          );
        }
      }
    });
  }

  Future<void> _vpnDisconnect(String from, bool background) async {
    if (Platform.isAndroid) {
      await _runAndroidLauncherAction(
        LauncherVpnAction.disconnect,
        from,
        background: background,
      );
      return;
    }
    Future.delayed(const Duration(seconds: 0), () async {
      await stop();
      if (background) {
        MoveToBackgroundUtils.moveToBackground(
          duration: const Duration(milliseconds: 300),
        );
      }
    });
  }

  Future<void> _vpnReconnect(String from, bool background) async {
    if (Platform.isAndroid) {
      await _runAndroidLauncherAction(
        LauncherVpnAction.reconnect,
        from,
        background: background,
      );
      return;
    }
    Future.delayed(const Duration(seconds: 0), () async {
      await stop();
      ReturnResultError? error = await start(from);
      if (error == null) {
        if (background) {
          MoveToBackgroundUtils.moveToBackground(
            duration: const Duration(milliseconds: 300),
          );
        }
      }
    });
  }

  Future<ReturnResultError?> _onRequestStartVPN(String from) async {
    if (ServerManager.getUpdateDirty()) {
      ServerManager.setDirty(true);
    }
    if (_state == FlutterVpnServiceState.connected) {
      return await checkAndReload(from, disableShowAlertDialog: true);
    }
    if (_state == FlutterVpnServiceState.disconnected) {
      return await start(from, disableShowAlertDialog: true);
    }
    return null;
  }

  Future<void> _onStateChanged(
    FlutterVpnServiceState state,
    Map<String, String> params,
  ) async {
    if (_state == state) {
      return;
    }
    //print("_onStateChanged $_state->$state");

    _state = state;
    if (state == FlutterVpnServiceState.disconnected) {
      _disconnectToCurrent();
      _disconnectToService();
      Biz.vpnStateChanged(false);
      _updateVpnStateLocalNotifications("stop");
      //checkError("onStateChanged");
    } else if (state == FlutterVpnServiceState.connecting) {
    } else if (state == FlutterVpnServiceState.connected) {
      if (!AppLifecycleStateNofity.isPaused()) {
        _connectToCurrent();
        _connectToService();
      }

      Biz.vpnStateChanged(true);
      _updateVpnStateLocalNotifications("start");
    } else if (state == FlutterVpnServiceState.reasserting) {
      _disconnectToCurrent();
      _disconnectToService();
      _updateVpnStateLocalNotifications("restart");
    } else if (state == FlutterVpnServiceState.disconnecting) {
      _stopStateCheckTimer();
    } else {
      _disconnectToCurrent();
      _disconnectToService();
      Biz.vpnStateChanged(false);
      _stopStateCheckTimer();
    }

    setState(() {});

    if (Platform.isWindows && params.isNotEmpty) {
      Log.w("VPNService process exit :${params.toString()}");
    }
  }

  Future<void> _onEventAddConfig(ServerConfigGroupItem item) async {
    if (_currentServer.groupid.isEmpty) {
      _currentServer = ServerManager.getUrltest();
      VPNService.setCurrent(_currentServer);

      ServerManager.addRecent(_currentServer);
      ServerManager.saveUse();
    }
    var settingConfig = SettingManager.getConfig();
    if (settingConfig.autoBackup.addProfile) {
      _autoBackup();
    }
  }

  Future<void> _onEventUpdateConfig(List<ServerConfigGroupItem> groups) async {
    bool reload = false;
    for (var group in groups) {
      if (group.enable && group.reloadAfterProfileUpdate) {
        reload = true;
        break;
      }
    }
    if (!reload) {
      setState(() {});
      return;
    }

    await setServerAndReload(
      "onEventUpdateConfig",
      reason: t.meta.appNotifyWithReason(
        p: t.meta.reconnect,
        p1: t.reloadReason.profileUpdate,
      ),
    );
  }

  Future<void> _onEventLatencyUpdate(Set<ServerConfigGroupItem> groups) async {
    bool reload = false;
    for (var group in groups) {
      if (group.enable && group.testLatencyAutoRemove) {
        reload = true;
        break;
      }
    }
    if (!reload) {
      setState(() {});
      return;
    }

    await setServerAndReload(
      "onEventLatencyUpdate",
      reason: t.meta.appNotifyWithReason(
        p: t.meta.reconnect,
        p1: t.reloadReason.latencyTest,
      ),
    );
  }

  Future<void> _onEventRemoveConfig(
    String groupid,
    bool enable,
    bool hasDeviersionGroup,
  ) async {
    bool noConfig = ServerManager.getConfig().getServersCount(false) == 0;
    var settingConfig = SettingManager.getConfig();
    if (settingConfig.autoBackup.removeProfile && !noConfig) {
      _autoBackup();
    }
    /*if (!enable) {
      return;
    }
    bool noConfig = ServerManager.getConfig().getServersCount(false) == 0;
    if (noConfig) {
      _currentServer = ProxyConfig();
      VPNService.setCurrent(_currentServer);

      await stop();

      return;
    }
    if (groupid == _currentServer.groupid) {
      _currentServer = ServerManager.getUrltest();
      VPNService.setCurrent(_currentServer);

      ServerManager.addRecent(_currentServer);
      ServerManager.saveUse();
    }
    await setServerAndReload("onEventRemoveConfig");*/
  }

  Future<void> _onEventEnableConfig(String groupid, bool enable) async {
    /*bool noConfig = ServerManager.getConfig().getServersCount(false) == 0;
    if (noConfig) {
      _currentServer = ProxyConfig();
      VPNService.setCurrent(_currentServer);

      await stop();

      return;
    }
    if (!enable) {
      return;
    }
    if (groupid == _currentServer.groupid) {
      _currentServer = ServerManager.getUrltest();
      VPNService.setCurrent(_currentServer);

      ServerManager.addRecent(_currentServer);
      ServerManager.saveUse();
    }
    await setServerAndReload("onEventEnableConfig");*/
  }

  Future<void> _onEventReloadFromZip() async {
    ProxyConfig? config = ServerManager.getMostRecent();
    if (config != null) {
      _currentServer = config;
      if (_currentServer.groupid != ServerManager.getUrltestGroupId()) {
        ProxyConfig? server;
        if (_currentServer.tag.isNotEmpty) {
          if (_currentServer.groupid.isNotEmpty) {
            server = ServerManager.getConfig().getByGroupIdAndTag(
              _currentServer.groupid,
              _currentServer.tag,
            );
          }
          server ??= ServerManager.getConfig().getByTag(_currentServer.tag);
        }

        if (server != null) {
          _currentServer = server;
        }
      }

      VPNService.setCurrent(_currentServer);
    } else {
      _currentServer = ServerManager.getUrltest();
      VPNService.setCurrent(_currentServer);

      ServerManager.addRecent(_currentServer);
      ServerManager.saveUse();
    }

    setState(() {});
  }

  Future<void> _onEventTestLatency(
    String groupid,
    String tag,
    bool start,
    bool finish,
  ) async {
    if (!mounted) {
      return;
    }

    if ((groupid == _currentServer.groupid && tag == _currentServer.tag) ||
        (tag == _currentServerForUrltest.now)) {
      ServerConfigGroupItem? item = ServerManager.getByGroupId(groupid);
      if (item != null) {
        ProxyConfig? ppc = item.getByTag(tag);
        if (ppc != null) {
          _currentServer.latency = ppc.latency;
          setState(() {});
        }
      }
    }
    if (finish) {
      if (ServerManager.getUrltestGroupId() == _currentServer.groupid) {
        if (SettingManager.getConfig()
            .autoSelect
            .updateCurrentServerAfterManualUrltest) {
          await ClashApi.updateUrltestCheck(
            SettingManager.getConfig().proxy.controlPort,
          );
          ReturnResult<CurrentServerForUrltest> result =
              await ClashApi.getCurrentServerForUrltest(
                ServerManager.getUrltestTagForCustom(_currentServer.tag),
                SettingManager.getConfig().proxy.controlPort,
              );

          if (result.error != null) {
            _currentServerForUrltest.clear();
            VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
          } else {
            _currentServerForUrltest = result.data!;
            VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
            _currentServer.latency = _currentServerForUrltest.history.delay > 0
                ? _currentServerForUrltest.history.delay.toString()
                : _currentServerForUrltest.history.error;

            ProxyConfig? proxy = ServerManager.getConfig().getByTag(
              _currentServerForUrltest.now,
            );
            if (proxy != null) {
              proxy.latency = _currentServer.latency;
            }
            if (_currentServer.groupid == ServerManager.getUrltestGroupId() &&
                _currentServer.tag == kOutboundTagUrltest) {
              if (ServerManager.getUse().selectDefault !=
                  _currentServerForUrltest.now) {
                ServerManager.getUse().selectDefault =
                    _currentServerForUrltest.now;
                ServerManager.saveUse();
              }
            }
          }
        }
      }
    }
  }

  Future<void> _onStateResumed() async {
    _checkState();

    _startStateCheckTimer();

    _connectToCurrent();
    _connectToService();

    _showNotify();
    var setting = SettingManager.getConfig();
    if (!_edit && setting.ui.tvMode) {
      _focusNodeSwitch.requestFocus();
    }
  }

  Future<void> _onStatePaused() async {
    _launcherForegroundRevision++;
    _stopStateCheckTimer();

    _disconnectToCurrent();
    _disconnectToService();
  }

  Future<bool> _hasAutoBackup() async {
    String dir = await PathUtils.backupDir();
    var files = FileUtils.recursionFile(dir, extensionFilter: {".zip"});
    return files.isNotEmpty;
  }

  Future<void> _autoBackup() async {
    var now = DateTime.now();
    String dir = await PathUtils.backupDir();
    String fileName =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}.zip";
    String filePath = path.join(dir, fileName);
    final err = await ServerManager.backupToZip(context, filePath);
    if (err != null) {
      Log.w("autoBackup failed: ${err.toString()}");
    }

    var files = FileUtils.recursionFile(dir, extensionFilter: {".zip"});
    if (files.length < SettingConfigItemAutobackup.kMaxCount) {
      return;
    }

    files.sort((a, b) => b.compareTo(a));
    files.removeRange(0, SettingConfigItemAutobackup.kMaxCount);
    for (var file in files) {
      await FileUtils.deletePath(file);
    }
  }

  Future<Tuple2<ReturnResultError?, int?>> setServer() async {
    final tcontext = Translations.of(context);
    String savePath = await PathUtils.serviceCoreConfigFilePath();
    VPNServiceSetServerOptions options = VPNServiceSetServerOptions();
    options.disabledServerError = tcontext.HomeScreen.disabledServer;
    options.invalidServerError = tcontext.HomeScreen.invalidServer;
    options.expiredServerError = tcontext.HomeScreen.expiredServer;
    ReturnResultError? resultError;
    if (_currentServer.groupid.isEmpty) {
      _currentServer = ServerManager.getUrltest();
    }
    try {
      resultError = await VPNService.setServer(
        _currentServer,
        options,
        SingboxExportType.karing,
        null,
        "",
        savePath,
      );
    } catch (err, stacktrace) {
      resultError = ReturnResultError(
        "${err.toString()}\n\n${StackTraceUtils.trim(stacktrace)}",
      );
      Log.w(
        "setServer exception: ${err.toString()}\n\n${StackTraceUtils.trim(stacktrace)}",
      );
    }

    if (resultError != null) {
      return Tuple2(resultError, options.allOutboundsTags.length);
    }
    if (PlatformUtils.isMobile()) {
      int maxCount = Platform.isIOS ? 3000 : 12000;
      if (options.allOutboundsTags.length > maxCount) {
        String description = Platform.isIOS
            ? tcontext.HomeScreen.tooMuchServers(
                p: options.allOutboundsTags.length,
                p1: maxCount,
              )
            : tcontext.HomeScreen.tooMuchServers2(
                p: options.allOutboundsTags.length,
                p1: maxCount,
              );
        _showNotifyWarningContent(description, ignorePaused: true);
      }
    }

    return Tuple2(null, options.allOutboundsTags.length);
  }

  Future<bool> startVPN() async {
    return await Biz.startOrRestartIfDirtyVPN(context, "HomeScreen");
  }

  Future<ReturnResultError?> setServerAndReload(
    String from, {
    bool disableShowAlertDialog = false,
    String reason = "",
  }) async {
    if (!SettingManager.getConfig().novice) {
      if (SettingManager.getConfig().chainProxy.isNotEmpty) {
        final tcontext = Translations.of(context);
        await DialogUtils.showAlertDialog(
          context,
          tcontext.meta.urlTestCustomGroupChainProxyDeprecated,
          showCopy: true,
          showFAQ: true,
          withVersion: true,
        );
      }
    }
    if (_state != FlutterVpnServiceState.connected) {
      return null;
    }

    SettingManager.setDirty(false);
    ServerManager.setDirty(false);
    ServerManager.setUpdateDirty(false);

    await ProxyCluster.stop();
    _disconnectToCurrent();
    _disconnectToService();
    _currentServerForUrltest.clear();
    VPNService.setCurrentServerForUrltest(_currentServerForUrltest);

    setState(() {});
    var result = await setServer();
    bool tunMode = await VPNService.getTunMode();
    if (result.item1 == null) {
      final tcontext = Translations.of(context);
      AccessibilityUtils.announce(context, tcontext.meta.reconnect);
      var err = await VPNService.reload(
        VPNService.getTimeoutByOutboundCount(result.item2!, tunMode),
      );

      if (err != null) {
        AccessibilityUtils.announce(context, err.message);
        if (!disableShowAlertDialog) {
          CommonDialog.handleStartError(context, err);
        }
        return err;
      }
      AccessibilityUtils.announce(context, tcontext.meta.connected);
      if (PlatformUtils.isPC()) {
        var settingConfig = SettingManager.getConfig();
        if (settingConfig.proxy.enableCluster) {
          String? error = await ProxyCluster.start();
          if (error != null) {
            if (!disableShowAlertDialog) {
              DialogUtils.showAlertDialog(
                context,
                error,
                showCopy: true,
                showFAQ: true,
                withVersion: true,
              );
            }
            return ReturnResultError(error);
          }
        }
      }

      if (reason.isNotEmpty) {
        _showNotifyContent(reason);
      }
    } else {
      await VPNService.stop();
      await Zashboard.stop();
    }

    return null;
  }

  void onTapSetting() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: SettingsScreen.routeSettings(),
        builder: (context) => const SettingsScreen(),
      ),
    );
    await checkAndReload("onTapSetting");
    setState(() {});
  }

  Future<void> onTapShowAddProfile() async {
    await GroupHelper.showAddProfile(context, false);
    await checkAndReload("onTapShowAddProfile");
    setState(() {});
  }

  void onTapSpeedTest() async {
    final tcontext = Translations.of(context);
    var setting = SettingManager.getConfig();
    await WebviewHelper.loadUrl(
      context,
      !setting.novice ? setting.speedTest : SettingConfig.kSpeedTestList[0],
      "HSS_speedTest",
      title: tcontext.SettingsScreen.speedTest,
    );
  }

  void onTapLink() async {
    final tcontext = Translations.of(context);
    if (SettingManager.getConfig().uiScreen.myLink.isEmpty) {
      await DialogUtils.showAlertDialog(
        context,
        tcontext.HomeScreen.myLinkEmpty,
      );
    } else {
      await WebviewHelper.loadUrl(
        context,
        SettingManager.getConfig().uiScreen.myLink,
        "HSS_myLink",
        title: SettingManager.getConfig().uiScreen.myLink,
      );
    }
  }

  void onTapAppleTV() async {
    GroupHelper.showAppleTVByScanQRCode(context);
  }

  void onTapHtmlBoard() async {
    bool ok = await startVPN();
    if (!ok) {
      return;
    }
    GroupHelper.showHtmlBoard(context, "home");
  }

  void onTapNetShare() async {
    await GroupHelper.showNetShare(context, "home");
    await checkAndReload("onTapNetShare");
    setState(() {});
  }

  void onTapStatistics() async {
    await GroupHelper.showStatistics(context, "home");
    await checkAndReload("onTapStatistics");
    setState(() {});
  }

  void onTapBackupAndSync() async {
    await GroupHelper.showBackupAndSync(context);
    await checkAndReload("onTapBackupAndSync");
    setState(() {});
  }

  void onTapMyProfiles() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: MyProfilesScreen.routeSettings(),
        builder: (context) => const MyProfilesScreen(),
      ),
    );
    await checkAndReload("onTapMyProfiles");
    setState(() {});
  }

  void onTapAddProfile() async {
    await GroupHelper.showAddProfile(context, false);
    await checkAndReload("onTapAddProfile");
    setState(() {});
  }

  void onTapAddProfileByAgreement() async {
    await GroupHelper.showAddProfile(context, true);
    await checkAndReload("onTapAddProfileByAgreement");
    setState(() {});
  }

  void onTapAddProfileByStart() async {
    await GroupHelper.showAddProfile(context, false);
    await checkAndReload("onTapAddProfileByStart");
    setState(() {});
  }

  void onTapPerApp() async {
    bool tunMode = await VPNService.getTunMode();
    if (!tunMode) {
      return;
    }
    if (Platform.isAndroid) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          settings: PerAppAndroidScreen.routeSettings(),
          builder: (context) => const PerAppAndroidScreen(),
        ),
      );
    } /*else if (Platform.isMacOS) {
      await Navigator.push(
          context,
          MaterialPageRoute(
              settings: PerAppMacosScreen.routeSettings(),
              builder: (context) => const PerAppMacosScreen()));
    }*/
    await checkAndReload("onTapPerApp");
    setState(() {});
  }

  void onTapDNS() async {
    await GroupHelper.showDns(context);
    await checkAndReload("onTapDNS");
    setState(() {});
  }

  void onTapDiversion() async {
    await GroupHelper.showDeversion(context);
    await checkAndReload("onTapDiversion");
    setState(() {});
  }

  void onTapDiversionRules() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: DiversionRulesScreen.routeSettings(),
        builder: (context) => const DiversionRulesScreen(),
      ),
    );
    await checkAndReload("onTapDiversionRules");
    setState(() {});
  }

  void onTapNetCheck() async {
    Navigator.push(
      context,
      MaterialPageRoute(
        settings: NetCheckScreen.routeSettings(),
        builder: (context) => const NetCheckScreen(),
      ),
    );
  }

  void onTapOutletIp(BuildContext context) async {
    final tcontext = Translations.of(context);
    var widgets = [];
    widgets.add(
      ListTile(
        leading: Icon(Icons.copy),
        title: Text(tcontext.meta.copy),
        onTap: () async {
          Navigator.pop(context);
          try {
            await Clipboard.setData(
              ClipboardData(
                text: _widgetOptions
                    .outletIpByCurrentSelectedInfo!
                    .notifier
                    .value,
              ),
            );
          } catch (e) {}
        },
      ),
    );

    showSheetWidgets(context: context, widgets: widgets);
  }

  void onTapAddWidget(BuildContext context) async {
    final children = _superGridKey.currentState?.children;
    if (children == null) {
      return;
    }

    final exist = children.map((item) => item.id).toList();

    final ids = HomeWidgets.getAllWidgetIds();
    ids.removeWhere((value) {
      return exist.contains(value);
    });

    var widgets = [];
    for (var id in ids) {
      final name = HomeWidgets.getWidgetNameById(context, id);
      widgets.add(
        ListTile(
          leading: Icon(HomeWidgets.getWidgetIconById(context, id)),
          title: Text(name),
          onTap: () async {
            Navigator.pop(context);
            final item = HomeWidgets.createWidget(id, _widgetOptions);
            if (item != null) {
              _superGridKey.currentState?.handleAdd(item);
              setState(() {});
            }
          },
        ),
      );
    }

    showSheetWidgets(context: context, widgets: widgets);
  }

  static Future<ReturnResult<WidgetImportExport>> getWidgetsFromFile(
    String path,
  ) async {
    try {
      var file = File(path);
      if (!await file.exists()) {
        return ReturnResult(error: ReturnResultError("$path not exists"));
      }
      String content = await file.readAsString();
      if (content.isEmpty) {
        return ReturnResult(error: ReturnResultError("$path content is empty"));
      }
      var config = jsonDecode(content);
      WidgetImportExport data = WidgetImportExport();
      data.fromJson(config);
      return ReturnResult(data: data);
    } catch (err) {
      return ReturnResult(error: ReturnResultError(err.toString()));
    }
  }

  void onTapWidgetImport(BuildContext context) async {
    final tcontext = Translations.of(context);
    List<String> extensions = ['json'];
    try {
      final fresult = await FilePicker.pickFiles(
        type: Platform.isAndroid ? FileType.any : FileType.custom,
        allowedExtensions: Platform.isAndroid ? null : extensions,
        windowsOptions: const WindowsOptions(lockParentWindow: true),
        linuxOptions: const LinuxOptions(lockParentWindow: true),
      );
      if (fresult.isNotEmpty) {
        String ext = path
            .extension(fresult.first.name)
            .replaceAll('.', '')
            .toLowerCase();
        if (!extensions.contains(ext)) {
          if (!mounted) {
            return;
          }
          DialogUtils.showAlertDialog(
            context,
            tcontext.meta.fileTypeInvalid(p: ext),
          );
          return;
        }
        ReturnResult<WidgetImportExport> result = await getWidgetsFromFile(
          fresult.first.path!,
        );
        if (result.error != null) {
          if (!mounted) {
            return;
          }
          DialogUtils.showAlertDialog(
            context,
            result.error!.message,
            showCopy: true,
            showFAQ: true,
            withVersion: true,
          );
          return;
        }
        if (result.data!.widgets.isEmpty) {
          if (!mounted) {
            return;
          }
          DialogUtils.showAlertDialog(
            context,
            tcontext.SettingsScreen.widgetsEmpty,
            showCopy: true,
            showFAQ: true,
            withVersion: true,
          );
          return;
        }
        SettingManager.getConfig().uiScreen.widgets = result.data!.widgets;
        SettingManager.save();
        _edit = false;

        setState(() {});
      }
    } catch (err, stacktrace) {
      if (!mounted) {
        return;
      }
      DialogUtils.showExceptionDialog(context, err, stacktrace);
    }
  }

  void onTapWidgetExport(BuildContext context) async {
    try {
      String fileName = "home_widgets_custom.json";
      String? filePath;
      if (PlatformUtils.isMobile()) {
        String dir = await PathUtils.cacheDir();
        filePath = path.join(dir, fileName);
      } else {
        final savePath = await getSaveLocation(suggestedName: fileName);
        if (savePath != null) {
          filePath = savePath.path;
        }
      }
      if (filePath == null) {
        return;
      }
      File file = File(filePath);
      final children = _superGridKey.currentState?.children ?? [];
      WidgetImportExport data = WidgetImportExport();
      data.widgets = children.map((item) => item.id).toList();

      const JsonEncoder encoder = JsonEncoder.withIndent('  ');
      String content = encoder.convert(data);
      try {
        await file.writeAsString(content, flush: true);
      } catch (err) {
        ErrorReporterUtils.tryReportNoSpace(err.toString());
        return;
      }

      if (PlatformUtils.isMobile()) {
        try {
          if (!mounted) {
            return;
          }
          final box = context.findRenderObject() as RenderBox?;
          final rect = box != null
              ? box.localToGlobal(Offset.zero) & box.size
              : null;
          await SharePlus.instance.share(
            ShareParams(files: [XFile(filePath)], sharePositionOrigin: rect),
          );
        } catch (err, stacktrace) {
          if (!mounted) {
            return;
          }
          DialogUtils.showExceptionDialog(context, err, stacktrace);
        }
      }
    } catch (err, stacktrace) {
      if (!mounted) {
        return;
      }
      DialogUtils.showExceptionDialog(context, err, stacktrace);
    }
  }

  void handleWidgetChanged(List<String> added, List<String> removed) {
    if (added.contains(OutletIpByCurrentSelectedInfoCard.id())) {
      _updateWanIP();
    }
  }

  void onTapEditWidget() async {
    if (_edit) {
      final children = _superGridKey.currentState?.children;
      if (children == null) {
        return;
      }
      final oldWidgetIds = SettingManager.getConfig().uiScreen.widgets;
      final newWidgetIds = children.map((item) => item.id).toList();
      SettingManager.getConfig().uiScreen.widgets = newWidgetIds;
      List<String> addedWidgetIds = [];
      List<String> removedWidgetIds = [];
      for (var id in newWidgetIds) {
        if (!oldWidgetIds.contains(id)) {
          addedWidgetIds.add(id);
        }
      }
      for (var id in oldWidgetIds) {
        if (!newWidgetIds.contains(id)) {
          removedWidgetIds.add(id);
        }
      }
      handleWidgetChanged(addedWidgetIds, removedWidgetIds);
      SettingManager.save();
    }

    _edit = !_edit;
    setState(() {});
  }

  void onTapNotice(NoticeItem noticeItem) async {
    InAppNotifications.dismiss();
    if (noticeItem.url.isNotEmpty) {
      String url = await UrlLauncherUtils.reorganizationUrlWithAnchor(
        noticeItem.url,
      );
      if (!context.mounted) {
        return;
      }
      await WebviewHelper.loadUrl(
        context,
        url,
        "HSS_notice",
        title: noticeItem.title,
      );
    } else {
      await Navigator.push(
        context,
        MaterialPageRoute(
          settings: RichtextViewScreen.routeSettings(),
          builder: (context) => RichtextViewScreen(
            title: t.meta.notice,
            file: "",
            content: noticeItem.content,
          ),
        ),
      );
    }
    noticeItem.readed = true;
    NoticeManager.save();
    BoardProviderNoticeManager.save();

    setState(() {});
    Future.delayed(const Duration(seconds: 0), () async {
      if (!mounted) {
        return;
      }
      _showNotify();
    });
  }

  Future<String> getConnectionsUrl(bool noConnections) async {
    return await ClashApi.getConnectionsUrl(
      SettingManager.getConfig().proxy.controlPort,
      noConnections: noConnections,
    );
  }

  Future<void> onTapServerSelect() async {
    ProxyConfig? result = await Navigator.push(
      context,
      MaterialPageRoute(
        settings: ServerSelectScreen.routeSettings(),
        builder: (context) => ServerSelectScreen(
          singleSelect: ServerSelectScreenSingleSelectedOption(
            selectedServer: _currentServer,
            showAutoSelect: true,
            showDirect: true,
            showBlock: true,
            showUrltestGroup: true,
          ),
          multiSelect: null,
          autoUpdateLatencyHistory:
              _currentServer.groupid == ServerManager.getUrltestGroupId(),
        ),
      ),
    );
    if (result != null) {
      if (!_currentServer.isSame(result) || ServerManager.getDirty()) {
        _currentServer = result;
        _currentServerForUrltest.clear();
        VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
        ServerManager.addRecent(result);
        var use = ServerManager.getUse();
        if (use.selectDefault != result.tag &&
            result.latency.isNotEmpty &&
            int.tryParse(result.latency) != null &&
            result.type != kOutboundTypeUrltest) {
          use.selectDefault = result.tag;
        }
        await setServerAndReload("ServerSelectScreen");
      } else {
        _currentServer = result;
      }
      VPNService.setCurrent(_currentServer);
    }
    ServerManager.setDirty(false);
    ServerManager.setUpdateDirty(false);
    setState(() {});
  }

  Future<ReturnResultError?> checkAndReload(
    String from, {
    bool disableShowAlertDialog = false,
  }) async {
    if (_state != FlutterVpnServiceState.connected) {
      return null;
    }
    if (SettingManager.getDirty() || ServerManager.getDirty()) {
      if (_currentServer.groupid.isEmpty) {
        _currentServer = ServerManager.getUrltest();
        VPNService.setCurrent(_currentServer);

        ServerManager.addRecent(_currentServer);
        ServerManager.saveUse();
      }
      if (SettingManager.getDirty()) {
        SettingManager.setDirty(false);
        SettingManager.save();
      }

      ServerManager.setDirty(false);
      ServerManager.setUpdateDirty(false);

      return await setServerAndReload(
        from,
        disableShowAlertDialog: disableShowAlertDialog,
      );
    }
    return null;
  }

  Future<ReturnResultError?> onTapToggle(String from) async {
    bool started = await VPNService.getStarted();
    if (started) {
      await stop();
      return null;
    } else {
      return await start(from);
    }
  }

  Future<void> stop() async {
    _currentServerForUrltest.clear();
    VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
    await ProxyCluster.stop();
    await Zashboard.stop();
    if (_currentServer.groupid == ServerManager.getUrltestGroupId()) {
      _currentServer.latency = "";
      _currentServerForUrltest.history.clear();
    }
    await VPNService.stop();
    final tcontext = Translations.of(context);
    AccessibilityUtils.announce(context, tcontext.meta.disconnected);
  }

  Future<ReturnResultError?> start(
    String from, {
    bool disableShowAlertDialog = false,
    LauncherStartGuard? launcherGuard,
  }) async {
    bool isCurrent() =>
        launcherGuard == null || (mounted && launcherGuard.isCurrent);
    ReturnResultError superseded() =>
        ReturnResultError("launcher start superseded");
    if (!isCurrent()) return superseded();
    if (!SettingManager.getConfig().novice) {
      if (SettingManager.getConfig().chainProxy.isNotEmpty) {
        final tcontext = Translations.of(context);
        final warning = DialogUtils.showAlertDialog(
          context,
          tcontext.meta.urlTestCustomGroupChainProxyDeprecated,
          showCopy: true,
          showFAQ: true,
          withVersion: true,
          dismissWhen: launcherGuard?.cancelled,
          isCurrent: launcherGuard == null ? null : isCurrent,
        );
        if (launcherGuard == null) {
          await warning;
        } else {
          await Future.any([warning, launcherGuard.cancelled]);
          if (!isCurrent()) return superseded();
        }
      }
    }
    _currentServerForUrltest.clear();
    VPNService.setCurrentServerForUrltest(_currentServerForUrltest);
    await ProxyCluster.stop();
    if (!isCurrent()) return superseded();

    if (!_agreementApproved) {
      return ReturnResultError("agreement");
    }

    if (Platform.isWindows) {
      List<String> filePaths = [PathUtils.serviceExePath()];
      List<String> dirPaths = [PathUtils.flutterAssetsDir()];
      for (var filePath in filePaths) {
        var file = File(filePath);
        bool exist = await file.exists();
        if (!exist) {
          final tcontext = Translations.of(context);
          if (!disableShowAlertDialog) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.fileNotExistReinstall(p: filePath),
              showCopy: true,
              showFAQ: true,
              withVersion: true,
            );
          }
          Log.w("start failed: ${tcontext.fileNotExistReinstall(p: filePath)}");
          return ReturnResultError(tcontext.fileNotExistReinstall(p: filePath));
        }
      }
      for (var filePath in dirPaths) {
        var file = Directory(filePath);
        bool exist = await file.exists();
        if (!exist) {
          final tcontext = Translations.of(context);
          if (!disableShowAlertDialog) {
            DialogUtils.showAlertDialog(
              context,
              tcontext.fileNotExistReinstall(p: filePath),
              showCopy: true,
              showFAQ: true,
              withVersion: true,
            );
          }
          Log.w("start failed: ${tcontext.fileNotExistReinstall(p: filePath)}");
          return ReturnResultError(tcontext.fileNotExistReinstall(p: filePath));
        }
      }
    }
    if (Platform.isIOS || Platform.isMacOS) {
      final List<ConnectivityResult> connectivityResult = await (Connectivity()
          .checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.none)) {
        final tcontext = Translations.of(context);
        if (!disableShowAlertDialog) {
          DialogUtils.showAlertDialog(context, tcontext.noNetworkConnect);
        }
        return ReturnResultError(tcontext.noNetworkConnect);
      }
    }

    final state = launcherGuard == null
        ? await VPNService.getState()
        : await launcherGuard.awaitRead(VPNService.getState);
    if (!isCurrent()) return superseded();
    if (state == FlutterVpnServiceState.connecting ||
        state == FlutterVpnServiceState.connected ||
        state == FlutterVpnServiceState.disconnecting ||
        state == FlutterVpnServiceState.reasserting) {
      if (!disableShowAlertDialog) {
        DialogUtils.showAlertDialog(
          context,
          "start failed: wrong state $state",
          showCopy: true,
          showFAQ: true,
          withVersion: true,
        );
      }
      Log.w("start failed: wrong state $state");
      return ReturnResultError("start failed: wrong state $state");
    }

    setState(() {});
    if (Platform.isLinux && await VPNService.getTunMode()) {
      //String? installer = await AutoUpdateManager.checkReplace();
      //if (installer != null) {
      //  return null;
      //}
      final servicePath = PathUtils.serviceExePath();
      if (!await FlutterVpnService.isServiceAuthorized(servicePath)) {
        String? password = await DialogUtils.showPasswordInputDialog(context);
        if (password == null || password.isEmpty) {
          setState(() {});
          return null;
        }
        final result = await FlutterVpnService.authorizeService(
          servicePath,
          password,
        );
        if (result != null) {
          if (!disableShowAlertDialog) {
            await DialogUtils.showAlertDialog(context, result.message);
            return VPNService.convertErr(result);
          } else {
            setState(() {});
            return VPNService.convertErr(result);
          }
        }
      }
    }
    var result = await setServer();
    if (!isCurrent()) return superseded();
    bool tunMode = await VPNService.getTunMode();
    if (!isCurrent()) return superseded();
    if (result.item1 != null) {
      setState(() {});

      if (!disableShowAlertDialog) {
        CommonDialog.handleStartError(
          context,
          result.item1!,
          isCurrent: launcherGuard == null ? null : isCurrent,
        );
      }
      return result.item1;
    }

    SettingManager.setDirty(false);
    ServerManager.setDirty(false);
    ServerManager.setUpdateDirty(false);
    final tcontext = Translations.of(context);
    AccessibilityUtils.announce(context, tcontext.meta.connecting);
    if (!isCurrent()) return superseded();
    var err = await VPNService.start(
      VPNService.getTimeoutByOutboundCount(result.item2!, tunMode),
    );

    if (!isCurrent()) {
      if (err != null) Log.w("Superseded launcher VPN start returned an error");
      return err ?? superseded();
    }
    setState(() {});
    if (err != null) {
      if (err.message == "willCompleteAfterReboot") {
        err.message = t.meta.willCompleteAfterRebootInstall;
      } else if (err.message == "requestNeedsUserApproval") {
        err.message = t.meta.requestNeedsUserApproval;
      } else if (err.message.contains("FullDiskAccessPermissionRequired")) {
        /*try {
          String cmd = await getChmodCmd();
          await Clipboard.setData(ClipboardData(text: cmd));
          if (!context.mounted) {
            return err;
          }
        } catch (ex) {}*/
        Log.w("start failed: FullDiskAccessPermissionRequired ${err.message}");
        err.message = t.meta.FullDiskAccessPermissionRequired;
      }
      if (!disableShowAlertDialog) {
        CommonDialog.handleStartError(
          context,
          err,
          isCurrent: launcherGuard == null ? null : isCurrent,
        );
      }
      // Launcher dialogs announce only after verifying the request is still
      // current, including after the asynchronous Android version lookup.
      if (launcherGuard == null || disableShowAlertDialog) {
        AccessibilityUtils.announce(context, err.message);
      }
      return err;
    }
    if (launcherGuard == null) {
      AccessibilityUtils.announce(context, tcontext.meta.connected);
    }
    if (PlatformUtils.isPC()) {
      var settingConfig = SettingManager.getConfig();
      if (settingConfig.proxy.enableCluster) {
        String? error = await ProxyCluster.start();
        if (error != null) {
          if (!disableShowAlertDialog) {
            DialogUtils.showAlertDialog(
              context,
              error,
              showCopy: true,
              showFAQ: true,
              withVersion: true,
            );
          }
        }
      }
    }
    return null;
  }

  Future<String> getChmodCmd() async {
    Directory? sharedDirectory = await FlutterVpnService.getAppGroupDirectory(
      AppUtils.getGroupId(),
    );
    String dirPath = sharedDirectory!.path.replaceAll(' ', '\\ ');
    return "chmod g+rw $dirPath";
    /*String cmd = "chmod g+rw ${AppUtils.getGroupId()}";
    String workingDirectory = sharedDirectory!.parent.path;
    final result = await Process.run('zsh', ["-c", cmd],
        workingDirectory: workingDirectory);
    //await Process.run('zsh', ["chmod", "g+rw", sharedDirectory!.path]);
    print("${result.exitCode}, ${result.stderr}, ${result.stdout}");*/
  }

  void onOutboundModeChanged(Mode mode) async {
    await setServerAndReload("outbound_mode");
  }

  void onTunChanged(bool value) async {
    await setServerAndReload("tun");
  }

  void onTunRouteExclusionChanged(bool value) async {
    await checkAndReload("tun_route_exclusion");
  }

  void onSystemProxyPressed() async {
    if (Platform.isMacOS || Platform.isLinux) {
      final rulePort = SettingManager.getConfig().proxy.mixedRulePort;
      final forwardPort = SettingManager.getConfig().proxy.mixedForwardPort;
      final rule =
          "export https_proxy=http://127.0.0.1:$rulePort http_proxy=http://127.0.0.1:$rulePort all_proxy=socks5://127.0.0.1:$rulePort";
      final forward =
          "export https_proxy=http://127.0.0.1:$forwardPort http_proxy=http://127.0.0.1:$forwardPort all_proxy=socks5://127.0.0.1:$forwardPort";
      List<Widget> widgets = [
        ListTile(
          title: Text("${t.meta.copy} $rule"),
          onTap: () async {
            Navigator.pop(context);

            try {
              await Clipboard.setData(ClipboardData(text: rule));
            } catch (e) {}
          },
        ),
        ListTile(
          title: Text("${t.meta.copy} $forward"),
          onTap: () async {
            Navigator.pop(context);

            try {
              await Clipboard.setData(ClipboardData(text: forward));
            } catch (e) {}
          },
        ),
      ];

      showSheetWidgets(context: context, widgets: widgets);
    }
  }

  void onConnectionsInfoPressed() async {
    String connectionsUrl = await getConnectionsUrl(false);
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: NetConnectionsScreen.routeSettings(),
        builder: (context) => NetConnectionsScreen(
          connectionsUrl: connectionsUrl,
          checkStarted: true,
        ),
      ),
    );
    await checkAndReload("onConnectionsInfoPressed");
  }

  void onConnectionsInfoLongPress() async {
    final port = SettingManager.getConfig().proxy.controlPort;
    await ClashApi.resetNetwork(port);
    await ClashApi.resetOutboundConnections(port);
  }

  @override
  void onProtocolUrlReceived(String url) {
    Log.i("onProtocolUrlReceived: $url");
    if (!mounted) {
      return;
    }
    if (!_onInitAllFinished) {
      _initUrl = url;
      return;
    }
    SchemeHandler.handle(context, url);
  }

  @override
  void dispose() {
    _focusNodeSwitch.dispose();
    _focusNodeEdit.dispose();
    _widgetOptions.focusToKeys.clear();
    _focusNodeRuntimeInfo.dispose();
    _focusNodeMemoryInfo.dispose();
    _focusNodeConnectionsInfo.dispose();
    _focusNodeOutletIpByCurrentSelectedInfo.dispose();
    // _focusNodeOutletIpByDirectInfo.dispose();
    _focusNodeTrafficTotalInfo.dispose();
    _focusNodeTrafficProxyInfo.dispose();
    _focusNodeTrafficSpeedInfo.dispose();
    _focusNodeProfileSubTraffic.dispose();
    _focusNodeOutboundMode.dispose();
    _focusNodeTun.dispose();
    _focusNodeTunRouteExclusion.dispose();
    _focusNodeSystemProxy.dispose();
    _focusNodeSystemProxyBypass.dispose();
    _focusNodeMyProfiles.dispose();
    _focusNodeAddProfile.dispose();
    _focusNodePerApp.dispose();
    _focusNodeDns.dispose();
    _focusNodeDiversion.dispose();
    _focusNodeDiversionRules.dispose();
    _focusNodeNetCheck.dispose();
    _focusNodeSpeedTest.dispose();
    _focusNodeMyLink.dispose();
    _focusNodeAppleTv.dispose();
    _focusNodeHtmlBoard.dispose();
    _focusNodeNetshare.dispose();
    _focusNodeStatistics.dispose();
    _focusNodeBackupAndSync.dispose();

    VPNService.onEventStateChanged.remove(_onStateChanged);
    ServerManager.removeListener(hashCode);
    AppLifecycleStateNofity.onStateResumed(hashCode, null);
    AppLifecycleStateNofity.onStatePaused(hashCode, null);

    ErrorReporterUtils.register(null);
    _stopStateCheckTimer();

    _disconnectToService();
    _disconnectToCurrent();

    protocolHandler.removeListener(this);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tcontext = Translations.of(context);
    Size windowSize = MediaQuery.of(context).size;
    var settingConfig = SettingManager.getConfig();
    AutoUpdateCheckVersion checkVersion = AutoUpdateManager.getVersionCheck();
    final notices = NoticeManager.getNotices();
    final providerNotices = BoardProviderNoticeManager.getNotices();
    NoticeItem? noticeItem;
    BoardProviderNoticeItem? providerNoticeItem;
    for (var notice in notices) {
      noticeItem = notice.getFirstUnread();
      if (noticeItem != null) {
        break;
      }
    }
    for (var notice in providerNotices) {
      var provider = BoardProviderManager.getBindedProvider();
      if (provider != null) {
        providerNoticeItem = notice.getFirstUnread(provider.id);
        if (providerNoticeItem != null) {
          break;
        }
      }
    }

    var themes = Provider.of<Themes>(context, listen: false);
    Color? color = theme.colorScheme.surface;
    final groupid = getCurrentGroupId();
    if (_widgetOptions.profileSubTraffic!.notifier.value != groupid) {
      _widgetOptions.profileSubTraffic!.notifier.value = groupid;
    }

    final columns = max(4 * (((windowSize.width - 50) / 320).ceil()), 8);
    final spacing = 10.ap;
    List<GridItem> widgets = HomeWidgets.getWidgets(_widgetOptions);

    final working =
        _working ||
        _state == FlutterVpnServiceState.connecting ||
        _state == FlutterVpnServiceState.disconnecting ||
        _state == FlutterVpnServiceState.reasserting;
    String stateTooltip = "";
    if (working) {
      stateTooltip = tcontext.meta.connecting;
    } else if (_state == FlutterVpnServiceState.connected) {
      stateTooltip = tcontext.meta.connected;
    } else {
      stateTooltip = tcontext.meta.disconnected;
    }
    const double convexHeight = 80;
    const double convexIconSize = 50;
    final decoration = getBackgroundDecoration();
    int alpha = SettingManager.getConfig().uiScreen.getWidgetAlpha();
    return Focus(
      onKeyEvent: onKeyEvent,
      canRequestFocus: false,
      skipTraversal: true,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.zero,
          child: AppBar(
            systemOverlayStyle: SystemUiOverlayStyle(
              systemNavigationBarIconBrightness: decoration == null
                  ? themes.getStatusBarIconBrightness(context)
                  : Brightness
                        .light, //must be light if has decoration, or transparent does not work if light theme on android
              systemNavigationBarColor: decoration == null
                  ? color
                  : Colors.transparent,
              systemNavigationBarDividerColor: Colors.transparent,
              statusBarColor: decoration == null ? color : Colors.transparent,
              statusBarBrightness: themes.getStatusBarBrightness(context),
              statusBarIconBrightness: themes.getStatusBarIconBrightness(
                context,
              ),
              systemStatusBarContrastEnforced: true,
            ),
          ),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: decoration,
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (!_edit) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Tooltip(
                              message: tcontext.meta.setting,
                              child: InkWell(
                                //autofocus: settingConfig.ui.tvMode,
                                //focusNode: _focusNodeSettings,
                                onTap: () async {
                                  onTapSetting();
                                },
                                child: Stack(
                                  children: [
                                    const SizedBox(
                                      width: 50,
                                      height: 30,
                                      child: Icon(
                                        Icons.settings_outlined,
                                        size: 26,
                                      ),
                                    ),
                                    if (checkVersion.newVersion ||
                                        noticeItem != null ||
                                        providerNoticeItem != null) ...[
                                      Positioned(
                                        left: 10,
                                        top: 0,
                                        child: Container(
                                          width: 8,
                                          height: 8,
                                          decoration: const BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (_edit) ...[
                        Tooltip(
                          message: tcontext.meta.add,
                          child: InkWell(
                            onTap: () async {
                              onTapAddWidget(context);
                            },
                            child: const SizedBox(
                              width: 50,
                              height: 30,
                              child: Icon(Icons.add, size: 26),
                            ),
                          ),
                        ),
                        Tooltip(
                          message: tcontext.meta.import,
                          child: InkWell(
                            onTap: () async {
                              onTapWidgetImport(context);
                            },
                            child: const SizedBox(
                              width: 50,
                              height: 30,
                              child: Icon(AntIcons.importOutlined, size: 26),
                            ),
                          ),
                        ),
                        Tooltip(
                          message: tcontext.meta.export,
                          child: InkWell(
                            onTap: () async {
                              onTapWidgetExport(context);
                            },
                            child: const SizedBox(
                              width: 50,
                              height: 30,
                              child: Icon(AntIcons.exportOutlined, size: 26),
                            ),
                          ),
                        ),
                      ],
                      Tooltip(
                        message: _edit
                            ? tcontext.meta.save
                            : tcontext.meta.edit,
                        child: InkWell(
                          focusNode: _focusNodeEdit,
                          onTap: () async {
                            onTapEditWidget();
                          },
                          child: SizedBox(
                            width: 50,
                            height: 30,
                            child: Icon(
                              _edit ? Icons.done_outlined : Icons.edit_outlined,
                              size: 26,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        right: 0,
                        bottom: (_edit ? 0 : 60),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                          controller: _scrollController,
                          child: Column(
                            children: [
                              _edit
                                  ? SuperGrid(
                                      key: _superGridKey,
                                      crossAxisCount: columns,
                                      crossAxisSpacing: spacing,
                                      mainAxisSpacing: spacing,
                                      onUpdate: () {},
                                      deleteOnTap: settingConfig.ui.tvMode,
                                      children: widgets,
                                    )
                                  : Grid(
                                      key: _superGridKey,
                                      crossAxisCount: columns,
                                      crossAxisSpacing: spacing,
                                      mainAxisSpacing: spacing,
                                      children: widgets,
                                    ),
                              if (!_edit) ...[SizedBox(height: convexIconSize)],
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Column(
                          children: [
                            if (!_edit) ...[
                              ConvexButton2.fab2(
                                thickness: 60,
                                top: 60,
                                size: convexHeight,
                                color:
                                    _state == FlutterVpnServiceState.connected
                                    ? Colors.green
                                    : Colors.red,
                                backgroundColor: theme
                                    .colorScheme
                                    .surfaceContainerLow
                                    .withAlpha(alpha),
                                thicknessChild: ServerSelectCard(
                                  server: _currentServer,
                                  serverUrltest: _currentServerForUrltest,
                                  onTap: () async {
                                    await onTapServerSelect();
                                  },
                                ),
                                child: SizedBox(
                                  height: convexIconSize,
                                  width: convexIconSize,
                                  child: Tooltip(
                                    message: stateTooltip,
                                    child: Semantics(
                                      label: stateTooltip,
                                      button: true,
                                      enabled: !working,
                                      toggled:
                                          _state ==
                                          FlutterVpnServiceState.connected,
                                      child: IconButton(
                                        tooltip: stateTooltip,
                                        focusNode: _focusNodeSwitch,
                                        iconSize: 32,
                                        onPressed: working
                                            ? null
                                            : () async {
                                                _working = true;
                                                await onTapToggle("switch");
                                                _working = false;
                                                setState(() {});
                                              },
                                        icon: working
                                            ? RepaintBoundary(
                                                child: Rotation(
                                                  child: Icon(
                                                    CupertinoIcons
                                                        .checkmark_shield,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              )
                                            : Icon(
                                                _state ==
                                                        FlutterVpnServiceState
                                                            .connected
                                                    ? CupertinoIcons
                                                          .checkmark_shield
                                                    : CupertinoIcons
                                                          .xmark_shield,
                                                color:
                                                    _state ==
                                                        FlutterVpnServiceState
                                                            .connected
                                                    ? Colors.green
                                                    : Colors.red,
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration? getBackgroundDecoration() {
    var settingConfig = SettingManager.getConfig();
    if (settingConfig.uiScreen.backgroundImageType ==
        SettingConfigItemUIScreen.backgroundTypeDisable) {
      return null;
    }
    if (settingConfig.uiScreen.backgroundImageType ==
            SettingConfigItemUIScreen.backgroundTypeLocal &&
        settingConfig.uiScreen.backgroundImageLocal.isNotEmpty) {
      return BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fitHeight,
          image: LocalImageProvider(
            settingConfig.uiScreen.backgroundImageLocal,
          ),
        ),
      );
    }
    if (settingConfig.uiScreen.backgroundImageType ==
            SettingConfigItemUIScreen.backgroundTypeRemote &&
        settingConfig.uiScreen.backgroundImageUrl.isNotEmpty &&
        SettingConfigItemUIScreen.fastCachedImageConfigInited) {
      final backgroundImageUrl = settingConfig.uiScreen.backgroundImageUrl;
      if (_invalidBackgroundImageUrl == backgroundImageUrl) {
        return null;
      }
      final tcontext = Translations.of(context);
      return BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fitHeight,
          image: FastCachedImageProvider(backgroundImageUrl),
          onError: (Object error, StackTrace? stackTrace) {
            Log.w(
              "fast_cached_network_image background image: $backgroundImageUrl error:${error.toString()}",
            );
            _showNotifyWarningContent(
              "${tcontext.SettingsScreen.backgroundImage}: ${error.toString()}",
              ignorePaused: true,
            );
            unawaited(
              FastCachedImageConfig.deleteCachedImage(
                imageUrl: backgroundImageUrl,
                showLog: false,
              ),
            );
            if (_invalidBackgroundImageUrl == backgroundImageUrl || !mounted) {
              return;
            }
            setState(() {
              _invalidBackgroundImageUrl = backgroundImageUrl;
            });
          },
        ),
      );
    }
    return null;
  }

  KeyEventResult onKeyEvent(FocusNode node, KeyEvent event) {
    //flutter\packages\flutter\lib\src\widgets\focus_traversal.dart  _findNextFocusInDirection
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final focus = FocusScope.of(context).focusedChild;
    if (event.logicalKey == LogicalKeyboardKey.contextMenu) {
      var focus = _edit ? _focusNodeEdit : _focusNodeSwitch;
      focus.requestFocus();
      return KeyEventResult.handled;
    }

    if (event.logicalKey == LogicalKeyboardKey.arrowDown ||
        event.logicalKey == LogicalKeyboardKey.arrowUp) {
      if (focus != null) {
        final key = _widgetOptions.focusToKeys[focus];
        if (key != null) {
          final BuildContext? currentContext = key.currentContext;
          if (currentContext != null) {
            final Size? size = currentContext.size;
            if (size != null) {
              final maxScroll =
                  _scrollController.offset + size.height + 10.ap >
                      _scrollController.position.maxScrollExtent
                  ? _scrollController.position.maxScrollExtent
                  : _scrollController.offset + size.height + 10.ap;
              final minScroll =
                  _scrollController.offset - size.height - 10.ap <
                      _scrollController.position.minScrollExtent
                  ? _scrollController.position.minScrollExtent
                  : _scrollController.offset - size.height - 10.ap;
              _scrollController.animateTo(
                event.logicalKey == LogicalKeyboardKey.arrowDown
                    ? maxScroll
                    : minScroll,
                duration: const Duration(milliseconds: 50),
                curve: Curves.easeOut,
              );
            }
          }
        }
      }
    }

    return KeyEventResult.ignored;
  }

  String getCurrentGroupId() {
    String groupid = _currentServer.groupid;
    if (groupid == ServerManager.getUrltestGroupId()) {
      List<ServerConfigGroupItem> items = ServerManager.getConfig().items;

      if (_currentServerForUrltest.now.isNotEmpty) {
        String newGroupId = "";
        for (var item in items) {
          if (!item.enable) {
            continue;
          }
          for (var server in item.servers) {
            if (server.tag == _currentServerForUrltest.now) {
              newGroupId = item.groupid;
              break;
            }
          }
          if (newGroupId.isNotEmpty) {
            groupid = newGroupId;
            break;
          }
        }
      } else if (items.length == 1) {
        groupid = items[0].groupid;
      }
    }
    return groupid;
  }

  void _showNotify() {
    if (AppLifecycleStateNofity.isPaused()) {
      return;
    }
    List<Notice> notices = NoticeManager.getNotices();
    NoticeItem? noticeItem;
    for (var notice in notices) {
      noticeItem = notice.getFirstUnread();
      if (noticeItem != null) {
        break;
      }
    }
    if (noticeItem == null) {
      return;
    }

    final tcontext = Translations.of(context);
    InAppNotifications.show(
      title: tcontext.meta.notice,
      duration: const Duration(seconds: 60),
      description: noticeItem.title,
      onTap: () {
        onTapNotice(noticeItem!);
      },
    );
  }

  void _showNotifyContent(String content, {bool ignorePaused = false}) {
    if (AppLifecycleStateNofity.isPaused() && !ignorePaused) {
      return;
    }

    final tcontext = Translations.of(context);
    InAppNotifications.show(
      title: tcontext.meta.tips,
      duration: const Duration(seconds: 3),
      description: content,
      onTap: () {
        InAppNotifications.dismiss();
      },
    );
  }

  void _showNotifyWarningContent(String content, {bool ignorePaused = false}) {
    if (AppLifecycleStateNofity.isPaused() && !ignorePaused) {
      return;
    }

    final tcontext = Translations.of(context);
    InAppNotifications.show(
      title: tcontext.meta.tips,
      duration: const Duration(seconds: 3),
      leading: const Icon(Icons.warning, color: Colors.yellow, size: 50),
      description: content,
      onTap: () {
        InAppNotifications.dismiss();
      },
    );
  }
}
