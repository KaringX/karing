import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:karing/app/modules/remote_config_manager.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/runtime/return_result.dart';
import 'package:karing/app/utils/file_utils.dart';
import 'package:karing/app/utils/path_utils.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/app/utils/singbox_config_builder.dart';
import 'package:karing/app/utils/url_launcher_utils.dart';
import 'package:karing/app/utils/windows_tun_fix_utils.dart';
import 'package:karing/i18n/strings.g.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/webview_helper.dart';

class CommonDialog {
  static void handleStartError(
    BuildContext context,
    ReturnResultError err, {
    bool Function()? isCurrent,
  }) async {
    bool canPresent() => context.mounted && (isCurrent?.call() ?? true);
    if (!canPresent()) return;
    final tcontext = Translations.of(context);
    List<String> disableTags = [];
    if (err.stacktrace != null) {
      DialogUtils.showExceptionDialog(
        context,
        err.message,
        err.stacktrace!,
        isCurrent: isCurrent,
      );
      return;
    }
    String errMessage = err.message;
    if (errMessage.contains("install: failed")) {
      if (Platform.isAndroid) {
        errMessage += "\n\n${tcontext.CommonWidget.diableAlwayOnVPN}";
      }
    } else if (errMessage.contains("circular outbound dependency:")) {
      //circular outbound dependency: selector_out -> urltest_out -> FR_Win -> proxy -> g-23401 -> proxy
      List<String> tags = errMessage.split("->");
      for (var tag in tags) {
        tag = tag.trim();
        if (tag != kOutboundTagUrltest) {
          if (!disableTags.contains(tag)) {
            disableTags.add(tag);
          }
        }
      }
    } else if (errMessage.contains("not found for outbound[")) {
      //dependency[de2] not found for outbound[ir2]
      int pos = errMessage.indexOf("not found for outbound[");
      if (pos > 0) {
        String tag = errMessage.substring(
          pos + "not found for outbound[".length,
          errMessage.length,
        );
        int end = tag.lastIndexOf("]");
        if (end > 0) {
          tag = tag.substring(0, end);
          if (!disableTags.contains(tag)) {
            disableTags.add(tag);
          }
        }
      }
    } else if (errMessage.contains(
      "check port failed:SocketException: Failed to create server socket",
    )) {
      errMessage += "\n\n${tcontext.CommonWidget.resetPort}";
    } else if (errMessage.contains("wintun: Failed to setup adapter")) {
      if (Platform.isWindows) {
        WindowsTunFixUtils.removeDriver();
      }
    } else if (errMessage.contains("github.com/sagernet/bbolt") &&
        (errMessage.contains("invalid page type") ||
            errMessage.contains("page type is unknown") ||
            errMessage.contains("Page expected to be"))) {
      await FileUtils.deletePath(await PathUtils.cacheDBFilePath());
    }
    if (disableTags.isNotEmpty) {
      List<ProxyConfig> disableServers = [];
      for (var group in ServerManager.getConfig().items) {
        for (var server in group.servers) {
          if (disableTags.contains(server.tag)) {
            disableServers.add(server);
            break;
          }
        }
        if (disableServers.length == disableTags.length) {
          break;
        }
      }
      if (!canPresent()) {
        return;
      }
      if (disableServers.isNotEmpty) {
        String msg = tcontext.meta.disable;
        for (var server in disableServers) {
          msg +=
              "[${server.tag};${server.type};${server.server};${server.serverport}]";
        }

        bool? yes = await DialogUtils.showConfirmDialog(
          context,
          "$errMessage\n\n$msg?",
        );
        if (yes == true && (isCurrent?.call() ?? true)) {
          for (var server in disableServers) {
            String disableKey = ServerUse.getDisableKey(server);
            ServerManager.getUse().disable.add(disableKey);
          }

          ServerManager.saveUse();
        }
        return;
      }
    }
    if (!canPresent()) {
      return;
    }
    loadFAQByError(context, errMessage, false);
    DialogUtils.showAlertDialog(
      context,
      errMessage,
      showCopy: true,
      showFAQ: true,
      withVersion: true,
      isCurrent: isCurrent,
    );
  }

  static void loadFAQByError(
    BuildContext context,
    String error,
    bool forceOpen,
  ) async {
    if (!forceOpen) {
      if (!PlatformUtils.isPC()) {
        return;
      }
    }

    final tcontext = Translations.of(context);
    var remoteConfig = RemoteConfigManager.getConfig();
    for (var anchor in remoteConfig.faqAnchor) {
      late String anchorNew;
      try {
        anchorNew = utf8.decode(base64.decode(anchor));
      } catch (err) {
        continue;
      }
      if (anchorNew.isEmpty) {
        continue;
      }
      if (error.contains(anchorNew)) {
        String url = await UrlLauncherUtils.reorganizationUrlWithAnchor(
          remoteConfig.faq,
          anchor: anchor.hashCode.toString(),
        );
        if (!context.mounted) {
          return;
        }
        await WebviewHelper.loadUrl(
          context,
          url,
          "loadFAQByError.faq.anchor",
          title: tcontext.meta.faq,
        );

        return;
      }
    }
    if (forceOpen) {
      await WebviewHelper.loadUrl(
        context,
        remoteConfig.faq,
        "loadFAQByError.faq",
        title: tcontext.isp.faq(p: tcontext.meta.faq),
      );
    }
  }
}
