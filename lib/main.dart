// ignore_for_file: empty_catches, unused_catch_stack

import 'dart:async';
import 'dart:io';

import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/services.dart';
import 'package:flutter_single_instance/flutter_single_instance.dart';
import 'package:karing/app/local_services/vpn_service.dart';
import 'package:karing/app/modules/auto_update_manager.dart';
import 'package:karing/app/modules/biz.dart';
import 'package:karing/app/modules/board_provider_manager.dart';
import 'package:karing/app/modules/remote_config_manager.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/private/sentry_utils_private.dart';
import 'package:karing/app/utils/app_lifecycle_state_notify.dart';
import 'package:karing/app/utils/app_utils.dart';
import 'package:karing/app/utils/device_utils.dart';
import 'package:karing/app/utils/http_overrides_utils.dart';
//import 'package:karing/app/utils/geoip_subnet_utils.dart';
//import 'package:karing/app/utils/file_utils.dart';

import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/path_utils.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/sentry_utils.dart';
import 'package:karing/app/utils/single_instance_utils.dart';
import 'package:karing/app/utils/system_scheme_utils.dart';
import 'package:karing/app/utils/windows_version_helper.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/my_app.dart';
import 'package:karing/screens/launch_failed_screen.dart';
import 'package:karing/app/utils/window_bounds_utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nativeapi/nativeapi.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:vpn_service/vpn_service.dart';

void main(List<String> args) async {
  /* String dir = "E:\\dev\\KaringX\\karing-ruleset\\geo\\geoip";
  String target = path.join(dir, "geoip_subnets.json");
  var files = FileUtils.recursiveFile(dir, filter: {".json"});
  var subnets = await GeoipSubnetUtils.genClientSubnet(files);
  await GeoipSubnetUtils.saveSubnets(subnets, target);
  return;*/

  WidgetsFlutterBinding.ensureInitialized();
  HttpOverridesUtils.install();
  await LocaleSettings.useDeviceLocale();
  await VPNService.preInit();
  await RemoteConfigManager.init();
  await SettingManager.init();
  await BoardProviderManager.init();
  if (!SettingManager.getConfig().disableAppImproveData) {
    await SentryUtilsPrivate.init(SettingConfig.kMaxDays.inDays);
  }
  if (PlatformUtils.isPC()) {
    await ensureSingleInstanceOrExit(args);
  }

  await run(args);
}

Future<void> run(List<String> args) async {
  StartFailedReason? startFailedReason;
  String? startFailedReasonDesc;

  try {
    do {
      String profileDir = await PathUtils.profileDir();
      if (profileDir.isEmpty) {
        startFailedReason = StartFailedReason.invalidProfile;
        break;
      }
      await Log.init();
      String buildVersion = AppUtils.getBuildinVersion();
      String exePath = "";
      try {
        exePath = Platform.resolvedExecutable;
      } catch (err, stacktrace) {
        startFailedReason = StartFailedReason.invalidProcess;
        startFailedReasonDesc = "Failed to resolve executable path";
        break;
      }
      Log.w(
        'launch $buildVersion $exePath, $args, ${Directory.current.absolute.path}, $profileDir',
      );
      String cache = await PathUtils.cacheDir();
      if (cache.isEmpty) {
        startFailedReason = StartFailedReason.invalidProfile;
        break;
      }
      if (!Platform.isIOS) {
        String version = await AppUtils.getPackgetVersion();
        final buildVersionParts = buildVersion.split(".");
        if (buildVersion != version || buildVersionParts.length != 4) {
          startFailedReason = StartFailedReason.invalidVersion;
          break;
        }
      }
      if (PlatformUtils.isPC()) {
        if (path.basename(exePath).toLowerCase() !=
            PathUtils.getExeName().toLowerCase()) {
          startFailedReason = StartFailedReason.invalidProcess;
          break;
        }
      }
      const inProduction = bool.fromEnvironment("dart.vm.product");
      if (inProduction) {
        if (Platform.isMacOS) {
          if (!path.isWithin("/Applications", exePath)) {
            startFailedReason = StartFailedReason.invalidInstallPath;
            break;
          }
        }
      }
      if (Platform.isWindows) {
        var tmp = await getTemporaryDirectory();
        if (exePath.contains("UNC/") ||
            exePath.contains("UNC\\") ||
            path.isWithin(tmp.absolute.path, exePath)) {
          startFailedReason = StartFailedReason.invalidInstallPath;
          break;
        }

        if (VersionHelper.instance.majorVersion != 0 &&
            VersionHelper.instance.majorVersion < 10) {
          startFailedReason = StartFailedReason.systemVersionLow;
          startFailedReasonDesc =
              "Current: ${VersionHelper.instance.majorVersion}\nMinimum required: >= 10.0";
          break;
        }
      } else if (Platform.isAndroid) {
        String version = await FlutterVpnService.getSystemVersion();
        int? v = int.tryParse(version);
        if (v != null && v < 26) {
          startFailedReason = StartFailedReason.systemVersionLow;
          String osVersion = "";
          if (v == 25) {
            osVersion = "7.1";
          } else if (v == 24) {
            osVersion = "7.0";
          } else if (v == 23) {
            osVersion = "6.0";
          } else {
            osVersion = "< 6.0";
          }
          startFailedReasonDesc =
              "Current: $osVersion\nMinimum required: >= 8.0";
          break;
        }
      }
    } while (false);

    if (PlatformUtils.isPC()) {
      WindowBoundsUtil.getBounds = () {
        final windowConfig = SettingManager.getConfig().window;
        return Rect.fromLTWH(
          windowConfig.x,
          windowConfig.y,
          windowConfig.width,
          windowConfig.height,
        );
      };
      WindowBoundsUtil.saveBounds = () async {
        await SettingManager.save();
      };
      WindowBoundsUtil.updateBounds = (x, y, width, height) {
        final windowConfig = SettingManager.getConfig().window;
        windowConfig.x = x;
        windowConfig.y = y;
        windowConfig.width = width;
        windowConfig.height = height;
      };
      WindowBoundsUtil.getMinWidth = () =>
          SettingConfigItemWindow.kMinWindowSize.width;
      WindowBoundsUtil.getMinHeight = () =>
          SettingConfigItemWindow.kMinWindowSize.height;
      final window = WindowManager.instance.getCurrent();
      if (window != null) {
        const inProduction = bool.fromEnvironment("dart.vm.product");
        if (inProduction) {
          //await windowManager.setResizable(false);
          //await windowManager.setMaximizable(false);
          window.minimumSize = Size(
            width: SettingConfigItemWindow.kMinWindowSize.width,
            height: SettingConfigItemWindow.kMinWindowSize.height,
          );
        }

        if (!await WindowBoundsUtil.loadWindowBounds()) {
          window.center();
        }
      }
    }

    await AutoUpdateManager.init();

    bool disableOrientation = await DeviceUtils.disableOrientation();
    if (!disableOrientation) {
      if (SettingManager.getConfig().ui.autoOrientation) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.portraitDown,
          DeviceOrientation.landscapeRight,
        ]);
      } else {
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      }
    }
  } catch (err, stacktrace) {
    startFailedReason = StartFailedReason.exception;
    startFailedReasonDesc = err.toString();
    String cmdline = args.toString();
    Log.w("main.run exception: ${err.toString()}, $cmdline");
    SentryUtils.captureException(
      'main.run.exception',
      [cmdline],
      err,
      stacktrace,
    );
  }
  try {
    await FastCachedImageConfig.init(subDir: AppUtils.getName());
    SettingConfigItemUIScreen.fastCachedImageConfigInited = true;
  } catch (err, stacktrace) {
    SettingConfigItemUIScreen.fastCachedImageConfigInited = false;
    Log.w("FastCachedImageConfig.init() exception: ${err.toString()}");
  }
  if (Platform.isAndroid) {
    SystemUiOverlayStyle systemUiOverlayStyle = const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    );
    SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }
  runApp(
    TranslationProvider(
      child: MyApp(
        args: args,
        startFailedReason: startFailedReason,
        startFailedReasonDesc: startFailedReasonDesc,
      ),
    ),
  );
}

Future<void> ensureSingleInstanceOrExit(List<String> args) async {
  FlutterSingleInstance.debugMode = false;
  // Use a stable lock file key. On Linux, process names can vary by launch
  // path (e.g. xdg-open/AppImage), which breaks single-instance detection.
  FlutterSingleInstance.processName = AppUtils.getId();
  FlutterSingleInstance.onFocus = (metadata) async {
    final window = WindowManager.instance.getCurrent();
    if (window != null) {
      if (Platform.isLinux && window.isMinimized) {
        window.restore();
      } else {
        WindowBoundsUtil.showWindow();
        if (Platform.isLinux) {
          AppLifecycleStateNofity.stateResumed("restore");
        }
      }
    }
    var args = metadata["args"] as List<dynamic>?;
    if (args != null && args.isNotEmpty) {
      String schemeArg = args.firstWhere((element) {
        final arg = element.toString().trim();
        return arg.startsWith(SystemSchemeUtils.getKaringSchemeWith()) ||
            arg.startsWith(SystemSchemeUtils.getClashSchemeWith()) ||
            arg.startsWith(SystemSchemeUtils.getSingboxSchemeWith());
      }, orElse: () => '');
      if (schemeArg.isNotEmpty) {
        Biz.onEventSingletonInstance?.call(schemeArg);
      }
    }
  };
  // flutter_single_instance keeps its pid/lock file in the app temporary
  // directory and opens it without creating the parent directory. When that
  // directory is missing (purged by the system or by a cleaner tool), opening
  // the lock file throws, the error is swallowed by the plugin, the instance
  // is reported as a second one, and this process exits without any message.
  var lockDirReady = false;
  try {
    final lockDir = await getTemporaryDirectory();
    if (!await lockDir.exists()) {
      await lockDir.create(recursive: true);
    }
    lockDirReady = await lockDir.exists();
  } catch (err) {
    Log.w("ensure single instance lock dir exception: ${err.toString()}");
  }
  if (!lockDirReady) {
    // Without a usable lock directory the check can only report a false
    // "second instance" and quit on every launch. Skip it instead.
    Log.w("single instance check skipped, lock dir unavailable");
    return;
  }

  final singleInstance = FlutterSingleInstance();
  if (Platform.isLinux) {
    final result = await checkLinuxSingleInstance(
      isFirstInstance: () => singleInstance.isFirstInstance(),
      focus: () => singleInstance.focus({"args": args}),
      hasArguments: args.isNotEmpty,
    );
    if (!result.isFirst) {
      if (result.error != null) {
        stderr.writeln("single instance focus failed: ${result.error}");
      }
      exit(result.error == null ? 0 : 1);
    }
    return;
  }
  var isFirst = true;
  try {
    isFirst = await singleInstance.isFirstInstance(maxRetries: 1);
  } catch (err) {
    Log.w("FlutterSingleInstance.isFirstInstance exception: ${err.toString()}");
  }

  if (!isFirst) {
    try {
      await singleInstance.focus({"args": args});
    } catch (err) {
      Log.w("single instance focus exception: ${err.toString()}");
    }

    // Never continue launching a second process.
    exit(0);
  }
}
