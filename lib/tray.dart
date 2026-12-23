import 'dart:async';
import 'dart:io';

import 'package:karing/app/utils/app_utils.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/vpn_action_handler.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart';

class TrayMenuConnected {
  Future<void> Function()? onDisconnect;
  Future<void> Function()? onOpen;
  Future<void> Function()? onExit;
  Menu? _menu;

  void init({
    bool openExitOnly = false,
    Future<void> Function()? onOpen,
    Future<void> Function()? onExit,
    Future<void> Function()? onDisconnect,
  }) {
    this.onOpen = onOpen;
    this.onExit = onExit;
    this.onDisconnect = onDisconnect;
    _menu = Menu.create();
    if (_menu == null) {
      Log.w("Tray Menu creation failed");
      return;
    }

    final menuItemDisconnect = MenuItem.createWithLabelAndType(
      t.meta.disconnect,
      MenuItemType.normal,
    )!;

    final menuItemOpen = MenuItem.createWithLabelAndType(
      t.main.tray.menuOpen,
      MenuItemType.normal,
    )!;
    final menuItemExit = MenuItem.createWithLabelAndType(
      t.main.tray.menuExit,
      MenuItemType.normal,
    )!;

    menuItemDisconnect.addListener((event) async {
      if (event is MenuItemClickedEvent) {
        await onDisconnect?.call();
      }
    });

    menuItemOpen.addListener((event) async {
      if (event is MenuItemClickedEvent) {
        await onOpen?.call();
      }
    });
    menuItemExit.addListener((event) async {
      if (event is MenuItemClickedEvent) {
        await onExit?.call();
      }
    });

    if (!openExitOnly) {
      _menu!.addItem(menuItemDisconnect);
      _menu!.addSeparator();
    }

    _menu!.addItem(menuItemOpen);
    _menu!.addItem(menuItemExit);
  }

  void uninit() {
    _menu?.dispose();
  }

  Menu? getMenu() {
    return _menu;
  }
}

class TrayMenuDisconnected {
  Future<void> Function()? onConnect;
  Future<void> Function()? onOpen;
  Future<void> Function()? onExit;
  Menu? _menu;

  void init({
    bool openExitOnly = false,
    Future<void> Function()? onOpen,
    Future<void> Function()? onExit,
    Future<void> Function()? onConnect,
  }) {
    this.onOpen = onOpen;
    this.onExit = onExit;
    this.onConnect = onConnect;

    _menu = Menu.create();
    if (_menu == null) {
      Log.w("Tray Menu creation failed");
      return;
    }

    final menuItemConnect = MenuItem.createWithLabelAndType(
      t.meta.connect,
      MenuItemType.normal,
    )!;

    final menuItemOpen = MenuItem.createWithLabelAndType(
      t.main.tray.menuOpen,
      MenuItemType.normal,
    )!;
    final menuItemExit = MenuItem.createWithLabelAndType(
      t.main.tray.menuExit,
      MenuItemType.normal,
    )!;

    menuItemConnect.addListener((event) async {
      if (event is MenuItemClickedEvent) {
        await onConnect?.call();
      }
    });

    menuItemOpen.addListener((event) async {
      if (event is MenuItemClickedEvent) {
        await onOpen?.call();
      }
    });
    menuItemExit.addListener((event) async {
      if (event is MenuItemClickedEvent) {
        await onExit?.call();
      }
    });

    if (!openExitOnly) {
      _menu!.addItem(menuItemConnect);
      _menu!.addSeparator();
    }

    _menu!.addItem(menuItemOpen);
    _menu!.addItem(menuItemExit);
  }

  void uninit() {
    _menu?.dispose();
  }

  Menu? getMenu() {
    return _menu;
  }
}

class Tray {
  TrayIcon? _trayIcon;
  final TrayMenuConnected _trayConnected = TrayMenuConnected();
  final TrayMenuDisconnected _trayDisconnected = TrayMenuDisconnected();
  bool _isConnected = false;
  bool _openExitOnly = false;
  Future<void> Function()? _onOpen;
  Future<void> Function()? _onExit;

  void init({
    bool openExitOnly = false,
    Future<void> Function()? onOpen,
    Future<void> Function()? onExit,
  }) {
    if (!PlatformUtils.isPC()) {
      return;
    }
    if (!TrayManager.instance.isSupported()) {
      Log.w("Tray icon is not supported on this desktop/session");
      return;
    }
    _openExitOnly = openExitOnly;
    _onOpen = onOpen;
    _onExit = onExit;
    try {
      _trayIcon = TrayIcon.create();
      if (_trayIcon == null) {
        Log.w(" Tray Icon creation failed");
        return;
      }
      _trayIcon!.addListener((event) async {
        if (event is TrayIconClickedEvent) {
          await onOpen?.call();
        } else if (event is TrayIconRightClickedEvent) {
          _trayIcon!.closeContextMenu();
          _updateContextMenu();
          _trayIcon!.openContextMenu();
        }
      });
      _trayIcon!.icon = ImageAsset.fromAsset(_getIconDisconnected());
      if (!_trayIcon!.setVisible(true)) {
        Log.w("Tray icon could not be shown");
      }

      if (!Platform.isLinux) {
        _trayIcon!.setTooltip(AppUtils.getName());
      }
    } catch (e) {
      Log.e("Tray Icon initialization exception: $e");
    }
    LocaleSettings.getLocaleStream().listen((event) {
      _reloadMenu();
    });
    _initMenus();
    _updateContextMenu();

    if (Platform.isLinux) {
      _trayIcon!.setContextMenuTrigger(ContextMenuTrigger.clicked);
      _trayIcon!.setContextMenuTrigger(ContextMenuTrigger.rightClicked);
    }
  }

  void _initMenus() {
    _trayConnected.init(
      openExitOnly: _openExitOnly,
      onOpen: _onOpen,
      onExit: _onExit,
      onDisconnect: () async {
        VpnActionHandler.vpnDisconnect?.call("menu", false);
      },
    );
    _trayDisconnected.init(
      openExitOnly: _openExitOnly,
      onOpen: _onOpen,
      onExit: _onExit,
      onConnect: () async {
        VpnActionHandler.vpnConnect?.call("menu", false);
      },
    );
  }

  void _reloadMenu() {
    if (_trayIcon == null) {
      return;
    }
    _trayConnected.uninit();
    _trayDisconnected.uninit();
    _initMenus();
    _updateContextMenu();
  }

  void dispose() {
    _trayConnected.uninit();
    _trayDisconnected.uninit();
  }

  void _updateContextMenu() {
    _trayIcon?.setContextMenu(
      _isConnected ? _trayConnected.getMenu() : _trayDisconnected.getMenu(),
    );
  }

  String _getIconConnected() {
    if (Platform.isWindows) {
      return 'assets/images/tray.ico';
    }
    return 'assets/images/tray.png';
  }

  String _getIconDisconnected() {
    if (Platform.isWindows) {
      return 'assets/images/grey_tray.ico';
    }
    return 'assets/images/grey_tray.png';
  }

  void setConnected(bool connected) {
    if (_trayIcon == null) {
      return;
    }
    if (connected == _isConnected) {
      return;
    }
    _isConnected = connected;
    _updateContextMenu();
    _trayIcon!.icon = ImageAsset.fromAsset(
      _isConnected ? _getIconConnected() : _getIconDisconnected(),
    );
  }

  void setTitle(String title) {
    if (_trayIcon == null) {
      return;
    }
    _trayIcon!.setTitle(title);
  }
}
