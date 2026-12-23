// ignore_for_file: empty_catches, unused_catch_stack

import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inapp_notifications/flutter_inapp_notifications.dart';
import 'package:karing/app/modules/biz.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/modules/setting_manager.dart';
import 'package:karing/app/utils/app_args.dart';
import 'package:karing/app/utils/app_lifecycle_state_notify.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/move_to_background_utils.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/sentry_utils.dart';
import 'package:karing/app/utils/system_scheme_utils.dart';
import 'package:karing/app/utils/window_message_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/home_screen.dart';
import 'package:karing/screens/launch_failed_screen.dart';
import 'package:karing/screens/scheme_handler.dart';
import 'package:karing/screens/theme_data_dark.dart';
import 'package:karing/screens/themes.dart';
import 'package:karing/screens/widgets/routes.dart';
import 'package:karing/tray.dart';
import 'package:karing/app/utils/window_utils.dart';
import 'package:provider/provider.dart';
import 'package:vpn_service/vpn_service.dart';
import 'package:nativeapi/nativeapi.dart';

class MyApp extends StatefulWidget {
  final List<String> args;
  final StartFailedReason? startFailedReason;
  final String? startFailedReasonDesc;
  const MyApp({
    super.key,
    required this.args,
    required this.startFailedReason,
    required this.startFailedReasonDesc,
  });
  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> with WidgetsBindingObserver {
  bool _windowVisibleForMac = false;
  Tray? _tray;
  ListenerId _windowListenerId = 0;
  final Themes _themes = Themes();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    initWindow();
    initTray();
    AppLifecycleStateNofity.init();
    String launchStartupArg = widget.args.firstWhere(
      (element) => element == AppArgs.launchStartup,
      orElse: () => '',
    );
    final launchAtStartup = launchStartupArg.isNotEmpty;
    AppLifecycleStateNofity.stateLaunch(launchAtStartup);
    _init(launchAtStartup);
  }

  @override
  void dispose() {
    AppLifecycleStateNofity.uninit();
    WidgetsBinding.instance.removeObserver(this);
    uninitWindow();
    uninitTray();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.resumed:
        AppLifecycleStateNofity.stateResumed("resumed");
        break;
      case AppLifecycleState.inactive:
        AppLifecycleStateNofity.stateInactive("inactive");
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.paused:
        AppLifecycleStateNofity.statePaused("paused");
        break;
      case AppLifecycleState.hidden:
        AppLifecycleStateNofity.stateInactive("hidden");
        break;
    }
  }

  @override
  Future<AppExitResponse> didRequestAppExit() async {
    await _quit();
    return AppExitResponse.cancel;
  }

  @override
  void didHaveMemoryPressure() {
    Log.w("memoryPressure");
  }

  @override
  Widget build(BuildContext context) {
    String schemeArg = widget.args.firstWhere((element) {
      return element.trim().startsWith(
            SystemSchemeUtils.getKaringSchemeWith(),
          ) ||
          element.trim().startsWith(SystemSchemeUtils.getClashSchemeWith()) ||
          element.trim().startsWith(SystemSchemeUtils.getSingboxSchemeWith());
    }, orElse: () => '');

    List<NavigatorObserver> observers = [];

    observers.add(AppRouteObserver.instance);
    if (!SettingManager.getConfig().disableAppImproveData) {
      observers.add(SentryUtils.getOvserver());
    }

    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => _themes)],
      child: Consumer<Themes>(
        builder: (context, appTheme, _) {
          _themes.setTheme(SettingManager.getConfig().ui.theme, false);
          return Shortcuts(
            shortcuts: const {
              SingleActivator(LogicalKeyboardKey.select):
                  ActivateIntent(), // for android tv OK/Select button
            },
            child: MaterialApp(
              //showSemanticsDebugger: false,
              debugShowCheckedModeBanner: false,
              locale: TranslationProvider.of(context).flutterLocale,
              supportedLocales: AppLocaleUtils.supportedLocales,
              localizationsDelegates: [
                ...GlobalMaterialLocalizations.delegates,
              ],
              navigatorObservers: observers,
              // Deep links delivered by the engine arrive as route names; without
              // this fallback Flutter crashes in _onUnknownRoute. The placeholder
              // dispatches karing:// URLs to SchemeHandler and is then removed.
              onUnknownRoute: (settings) => !Platform.isAndroid
                  ? null
                  : PageRouteBuilder<void>(
                      settings: settings,
                      opaque: false,
                      transitionDuration: Duration.zero,
                      reverseTransitionDuration: Duration.zero,
                      pageBuilder: (context, _, _) {
                        final name = settings.name ?? '';
                        final route = ModalRoute.of(context);
                        Log.w(
                          'onUnknownRoute: name:$name args: ${settings.arguments} \n',
                        );
                        WidgetsBinding.instance.addPostFrameCallback((_) async {
                          final navigator = Navigator.maybeOf(context);
                          if (name.startsWith(
                                SystemSchemeUtils.getKaringSchemeWith(),
                              ) &&
                              context.mounted) {
                            await SchemeHandler.handle(context, name);
                          }
                          if (navigator != null &&
                              route != null &&
                              route.isActive) {
                            navigator.removeRoute(route);
                          }
                        });
                        return const SizedBox.shrink();
                      },
                    ),
              /*shortcuts: {
                  ...WidgetsApp.defaultShortcuts,
                  const SingleActivator(LogicalKeyboardKey.select):
                      const ActivateIntent(),
                },*/
              home: PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, result) {
                  if (Platform.isAndroid || Platform.isIOS) {
                    MoveToBackgroundUtils.moveToBackground();
                  }
                },
                child: widget.startFailedReason != null
                    ? LaunchFailedScreen(
                        startFailedReason: widget.startFailedReason!,
                        startFailedReasonDesc: widget.startFailedReasonDesc,
                      )
                    : HomeScreen(launchUrl: schemeArg.trim()),
              ),
              builder: InAppNotifications.init(
                builder: SettingManager.getConfig().ui.disableFontScaler
                    ? (context, widget) {
                        return MediaQuery(
                          data: MediaQuery.of(
                            context,
                          ).copyWith(textScaler: TextScaler.noScaling),
                          child: widget!,
                        );
                      }
                    : null,
              ),
              themeMode: appTheme.themeMode(),
              theme: appTheme.themeData(context),
              darkTheme: ThemeDataDark.theme(context),
            ),
          );
        },
      ),
    );
  }

  void onWindowEvent(WindowEvent event) {
    if (event is WindowFocusedEvent) {
      if (Platform.isMacOS) {
        if (!_windowVisibleForMac) {
          Log.d("onWindowFocus");
          _windowVisibleForMac = true;
          AppLifecycleStateNofity.stateResumed("restore");
        }
      }
    } else if (event is WindowBlurredEvent) {
    } else if (event is WindowMinimizedEvent) {
      Log.d("onWindowMinimize");
      _windowVisibleForMac = false;
      AppLifecycleStateNofity.statePaused("minimize");
      WindowUtils.saveWindowBounds();
    } else if (event is WindowMaximizedEvent) {
      WindowUtils.updateWindowBounds();
    } else if (event is WindowRestoredEvent) {
      onWindowRestore();
      WindowUtils.updateWindowBounds();
    } else if (event is WindowCreatedEvent) {
    } else if (event is WindowMovedEvent) {
      WindowUtils.updateWindowBounds();
    } else if (event is WindowResizedEvent) {
      WindowUtils.updateWindowBounds();
    } else if (event is WindowCloseRequestedEvent) {
      event.request.cancel();
      Log.d("onWindowClose");
      _windowVisibleForMac = false;
      AppLifecycleStateNofity.statePaused("close");
      WindowUtils.updateWindowBounds();
      WindowUtils.saveWindowBounds();
      WindowUtils.hideWindow();
    } else if (event is WindowClosedEvent) {
      Log.d("onWindowClosed");
      _windowVisibleForMac = false;
      AppLifecycleStateNofity.statePaused("close");
      WindowUtils.saveWindowBounds();
    }
  }

  void onWindowRestore() {
    _windowVisibleForMac = true;
    Log.d("onWindowRestore");
    AppLifecycleStateNofity.stateResumed("restore");
  }

  void initTray() {
    _tray = Tray();
    _tray!.init(
      openExitOnly: widget.startFailedReason != null,
      onOpen: () async {
        WindowUtils.showWindow();
        onWindowRestore();
      },
      onExit: () async {
        await _quit();
      },
    );
  }

  void uninitTray() {
    if (!PlatformUtils.isPC()) {
      return;
    }
    _tray?.dispose();
    _tray = null;
  }

  void initWindow() {
    if (!PlatformUtils.isPC()) {
      return;
    }
    WindowUtils.getBounds = () {
      final windowConfig = SettingManager.getConfig().window;
      return Rect.fromLTWH(
        windowConfig.x,
        windowConfig.y,
        windowConfig.width,
        windowConfig.height,
      );
    };
    WindowUtils.saveBounds = () async {
      await SettingManager.save();
    };
    WindowUtils.updateBounds = (x, y, width, height) {
      final windowConfig = SettingManager.getConfig().window;
      windowConfig.x = x;
      windowConfig.y = y;
      windowConfig.width = width;
      windowConfig.height = height;
    };
    WindowUtils.getMinWidth = () =>
        SettingConfigItemWindow.kMinWindowSize.width;
    WindowUtils.getMinHeight = () =>
        SettingConfigItemWindow.kMinWindowSize.height;
    final window = WindowUtils.getWindow();
    if (window == null) {
      return;
    }
    _windowListenerId = window.addListener(onWindowEvent);
    const inProduction = bool.fromEnvironment("dart.vm.product");
    if (inProduction) {
      //await windowManager.setResizable(false);
      //await windowManager.setMaximizable(false);
      window.minimumSize = Size(
        width: SettingConfigItemWindow.kMinWindowSize.width,
        height: SettingConfigItemWindow.kMinWindowSize.height,
      );
    }
  }

  void firstShowWindow(bool forceShow) async {
    if (!PlatformUtils.isPC()) {
      return;
    }
    final ui = SettingManager.getConfig().ui;
    if (Platform.isMacOS && ui.hideDockIcon) {
      FlutterVpnService.hideDockIcon(true);
    }
    final window = WindowUtils.getWindow();
    if (window == null) {
      return;
    }
    if (!await WindowUtils.loadWindowBounds()) {
      window.center();
    }
    if (forceShow || !ui.hideAfterLaunch) {
      WindowUtils.showWindow();
      onWindowRestore();
    } else {
      WindowUtils.hideWindow();
    }
  }

  void uninitWindow() {
    if (!PlatformUtils.isPC()) {
      return;
    }
    final window = WindowUtils.getWindow();
    if (window == null) {
      return;
    }
    window.removeListener(_windowListenerId);
  }

  Future<void> _init(bool launchAtStartup) async {
    Biz.onEventExit = (() {
      _quit();
    });

    Biz.onEventVPNStateChanged = ((bool connected) {
      if (PlatformUtils.isPC()) {
        _tray?.setConnected(connected);
      }
    });
    if (widget.startFailedReason == null) {
      Biz.onEventInitHomeFinish.add(() {
        firstShowWindow(false);
      });

      await Biz.init(launchAtStartup);
    } else {
      firstShowWindow(true);
    }
    ServerManager.onEventReloadFromZip(hashCode, () async {
      if (!mounted) {
        return;
      }
      _themes.setTheme(SettingManager.getConfig().ui.theme, false);
      setState(() {});
    });
    if (Platform.isWindows) {
      WindowMessageUtils.setMessageEventCallback(
        WindowMessageUtils.WTS_CONSOLE_DISCONNECT,
        (message, wparam, lparam) async {
          await _quit();
        },
      );
      WindowMessageUtils.setMessageEventCallback(
        WindowMessageUtils.WM_WTSSESSION_CHANGE,
        (message, wparam, lparam) async {
          if (WindowMessageUtils.WTS_CONSOLE_DISCONNECT == wparam) {
            if (SettingManager.getConfig().quitWhenSwitchSystemUser) {
              await _quit();
            }
          }
        },
      );
    }
  }

  Future<void> _uninit() async {
    if (PlatformUtils.isPC()) {
      WindowMessageUtils.cancelAllMessageEventCallback();

      await WindowUtils.saveWindowBounds();
      WindowUtils.hideWindow();
    }
    if (widget.startFailedReason == null) {
      await Biz.uninit();
    }
  }

  Future<void> _quit() async {
    await _uninit();
    Future.delayed(const Duration(seconds: 0), () async {
      await Log.uninit();
      await ServicesBinding.instance.exitApplication(AppExitType.required);
    });
  }
}
