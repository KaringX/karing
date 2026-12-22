import 'package:karing/app/modules/board_provider_manager.dart';
import 'package:karing/app/modules/server_manager.dart';
import 'package:karing/app/runtime/return_result.dart';
import 'package:karing/app/utils/app_scheme_actions.dart';
import 'package:karing/app/utils/log.dart';
import 'package:karing/app/utils/platform_utils.dart';
import 'package:karing/app/utils/proxy_conf_utils.dart';
import 'package:karing/app/utils/system_scheme_utils.dart';
import 'package:karing/app/utils/url_launcher_utils.dart';
import 'package:karing/app/utils/vpn_action_handler.dart';
import 'package:karing/app/utils/window_bounds_utils.dart';
import 'package:karing/screens/add_profile_by_link_or_content_screen.dart';
import 'package:karing/screens/dialog_utils.dart';
import 'package:karing/screens/group_helper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tuple/tuple.dart';

class SchemeHandler {
  static Future<Tuple2<ReturnResultError?, bool>> handle(
    BuildContext context,
    String url,
  ) async {
    //clash://install-config?url=trojan://41bec492-cd79-4b57-9a15-7d2bb00fcfca@163.123.192.57:443?allowInsecure=1#%F0%9F%87%BA%F0%9F%87%B8%20_US_%E7%BE%8E%E5%9B%BD|trojan://a8f54f4e-1d9d-44e4-9ef7-50ee7ba89561@jk.jkk.kisskiss.pro:1887?allowInsecure=1#%F0%9F%87%B0%F0%9F%87%B7%20_KR_%E9%9F%A9%E5%9B%BD
    //karing://install-config?url=https%3A%2F%2Fxxxxx.com%2Fclash%2Fconfig&outbound-dns=udp%3A%2F%2F8.8.8.8%2Cudp%3A%2F%2F5.5.5.5
    //stash://install-config?url=https%3A%2F%2Fwww.xxxxx.gay%2Fapi%2Fv1%2Fclient%2Fsubscribe%3Ftoken%3D&name=stars
    //sing-box://import-remote-profile?url=https://xxxxx:8443/proxy/fgram.json#mcivip%F0%9F%87%B9%F0%9F%87%B73%7CArefgram
    //karing://connect?background=false
    //karing://disconnect?background=false
    //karing://reconnect?background=false
    //karing://install-config?url=xxx&name=xxx&&isp-name=xxx&isp-code=xxx&hwid=true;connect; disconnect; reconnect;
    //karing://install-config?url=https%3A%2F%2Fxn--xxxxx.com%2Fsub%2Fa363e83fd1f559df%2Fclash&name=gdy&&isp-name=%E8%B7%9F%E6%96%97%E4%BA%91&isp-code=https%3A%2F%2Fxn--9kq147c4p2a.com%2Fuser
    //karing://restore-backup?url=https%3A%2F%2Fxn--xxxxx.com%2Fsub%2Fa363e83fd1f559df%2Fclash
    //karing://tvos?ips=192.168.1.102&port=4040&uuid=728EC1AB-7AC8-4E8F-8406-3856F6C70506&cport=3057&secret=0191eee9f89d7cd29fda94c0b663efb2&version=1.0.29.293
    Uri? uri = Uri.tryParse(url);
    if (uri == null) {
      return Tuple2(ReturnResultError("parse url failed: $url"), false);
    }
    if (uri.isScheme(SystemSchemeUtils.getClashScheme())) {
      if (uri.host == "install-config") {
        final result = await _installConfig(context, uri);
        return Tuple2(result, false);
      }
    } else if (uri.isScheme(SystemSchemeUtils.getSingboxScheme())) {
      if (uri.host == "import-remote-profile") {
        final result = await _installConfig(context, uri);
        return Tuple2(result, false);
      }
    } else if (uri.isScheme(SystemSchemeUtils.getKaringScheme())) {
      if (uri.host == AppSchemeActions.connectAction()) {
        if (VpnActionHandler.vpnConnect != null) {
          bool background = false;
          try {
            background = uri.queryParameters["background"] == "true";
          } catch (err) {}
          VpnActionHandler.vpnConnect!.call("scheme", background);
        }
        return Tuple2(null, true);
      } else if (uri.host == AppSchemeActions.disconnectAction()) {
        if (VpnActionHandler.vpnDisconnect != null) {
          bool background = false;
          try {
            background = uri.queryParameters["background"] == "true";
          } catch (err) {}
          VpnActionHandler.vpnDisconnect!.call("scheme", background);
        }
        return Tuple2(null, true);
      } else if (uri.host == AppSchemeActions.reconnectAction()) {
        if (VpnActionHandler.vpnReconnect != null) {
          bool background = false;
          try {
            background = uri.queryParameters["background"] == "true";
          } catch (err) {}
          VpnActionHandler.vpnReconnect!.call("scheme", background);
        }
        return Tuple2(null, true);
      } else if (uri.host == AppSchemeActions.installConfigAction()) {
        final result = await _installConfig(context, uri);
        return Tuple2(result, false);
      } else if (uri.host == AppSchemeActions.restoreBackup()) {
        final result = await _restoreBackup(context, uri);
        return Tuple2(result, false);
      } else if (uri.host == AppSchemeActions.appleTVHost()) {
        if (PlatformUtils.isMobile()) {
          final result = await GroupHelper.showAppleTVByUrl(context, url);
          return Tuple2(result, false);
        }
      } else {
        return Tuple2(
          ReturnResultError("unsupport action: ${uri.host}"),
          false,
        );
      }
    }
    return Tuple2(ReturnResultError("unsupport scheme: ${uri.scheme}"), false);
  }

  static Future<ReturnResultError?> _installConfig(
    BuildContext context,
    Uri uri,
  ) async {
    if (PlatformUtils.isPC()) {
      WindowBoundsUtil.showWindow();
    }
    String? name;
    String? url;
    bool? xhwid;
    String? downloadMode;
    Duration? updateTimeInterval;
    bool? reloadAfterProfileUpdate;
    bool? testLatencyAfterProfileUpdate;
    List<String> outboundDns = [];
    bool? supportX25519MLKEM768;

    String? ispId;
    String? ispUser;

    try {
      name = uri.queryParameters["name"];
      url = uri.queryParameters["url"];
      if (uri.scheme == SystemSchemeUtils.getKaringScheme()) {
        ispId = uri.queryParameters["isp-id"];
        ispUser = uri.queryParameters["isp-user"];
      }
      final dns = uri.queryParameters["outbound-dns"];
      if (dns != null && dns.isNotEmpty) {
        outboundDns = dns.split(",");
      }
      String? xh =
          uri.queryParameters["x-hwid"] ??
          uri.queryParameters["xhwid"] ??
          uri.queryParameters["hwid"];
      if (xh != null) {
        if (xh == "true" || xh == "1" || xh == "yes") {
          xhwid = true;
        } else if (xh == "false" || xh == "0" || xh == "no") {
          xhwid = false;
        }
      }
      downloadMode = uri.queryParameters["download-mode"];
      final ui = uri.queryParameters["update-interval"];
      if (ui != null && ui.isNotEmpty) {
        final hours = int.tryParse(ui);
        if (hours != null && hours > 0) {
          updateTimeInterval = Duration(hours: hours);
        }
      }
      reloadAfterProfileUpdate =
          uri.queryParameters["reload-after-profile-update"] == "true";
      testLatencyAfterProfileUpdate =
          uri.queryParameters["test-latency-after-profile-update"] == "true";
      supportX25519MLKEM768 =
          uri.queryParameters["support-x25519mlkem768"] == "true";
    } catch (err, stacktrace) {
      if (!context.mounted) {
        return null;
      }
      DialogUtils.showExceptionDialog(context, err, stacktrace);
      return ReturnResultError(err.toString(), stacktrace: stacktrace);
    }
    name ??= uri.fragment;
    if (name.isNotEmpty) {
      try {
        name = Uri.decodeComponent(name);
      } catch (err) {}
    }
    if (url != null) {
      try {
        url = Uri.decodeComponent(url);
      } catch (err) {}
    }
    if (ispId != null) {
      try {
        ispId = Uri.decodeComponent(ispId);
      } catch (err) {}
    }
    if (ispUser != null) {
      try {
        ispUser = Uri.decodeComponent(ispUser);
      } catch (err) {}
    }
    if (url == null || url.isEmpty) {
      return ReturnResultError("url empty");
    }
    BoardProviderConfig? provider;
    if (ispId != null && ispId.isNotEmpty) {
      provider = BoardProviderManager.getBindedProvider();
      if (provider == null) {
        final isp = await BoardProviderManager.getProvider(ispId);
        if (isp.error == null) {
          if (isp.data!.id.isNotEmpty) {
            provider = isp.data!;
          }
        }
      }
    }
    if (provider != null) {
      outboundDns = provider.outboundDns;
    }
    if (!context.mounted) {
      return null;
    }
    ReturnResultError? result = await addConfigBySubscriptionLink(
      context,
      url,
      name,
      ispUser,
      provider,
      false,
      xhwid,
      downloadMode,
      updateTimeInterval,
      reloadAfterProfileUpdate,
      testLatencyAfterProfileUpdate,
      outboundDns,
      supportX25519MLKEM768,
    );
    if (result == null) {
      if (provider != null) {
        BoardProviderManager.setBindedProvider(provider.id);
      }
    }

    return result;
  }

  static Future<ReturnResultError?> _restoreBackup(
    BuildContext context,
    Uri uri,
  ) async {
    if (PlatformUtils.isPC()) {
      WindowBoundsUtil.showWindow();
    }
    String? url = uri.queryParameters["url"];
    if (url != null) {
      try {
        url = Uri.decodeComponent(url);
      } catch (err) {}
    }
    if (url == null || url.isEmpty) {
      return ReturnResultError("decode query param url failed");
    }
    if (!context.mounted) {
      return ReturnResultError("page unmounted");
    }
    return GroupHelper.restoreBackupFromUrl(context, url);
  }

  static Future<ReturnResultError?> addConfigBySubscriptionLink(
    BuildContext context,
    String urlOrContent,
    String? name,
    String? ispUser,
    BoardProviderConfig? ispConfig,
    bool autoAdd,
    bool? xhwid,
    String? downloadMode,
    Duration? updateTimeInterval,
    bool? reloadAfterProfileUpdate,
    bool? testLatencyAfterProfileUpdate,
    List<String> outboundDns,
    bool? supportX25519MLKEM768,
  ) async {
    ServerConfigGroupItem? item = ServerManager.getGroupByUrlOrPath(
      urlOrContent,
    );
    if (item != null) {
      Log.w("$urlOrContent already exists, skip add");
      return null;
    }
    int kMaxPush = 1;
    if (AddProfileByLinkOrContentScreen.pushed >= kMaxPush) {
      return ReturnResultError("addprofile request already exists");
    }
    UrlLauncherUtils.closeWebview();
    if (!context.mounted) {
      return null;
    }

    bool? ok = await Navigator.push(
      context,
      MaterialPageRoute(
        settings: AddProfileByLinkOrContentScreen.routeSettings(),
        builder: (context) => AddProfileByLinkOrContentScreen(
          urlOrContent: urlOrContent,
          name: name,
          ispId: ispConfig?.id,
          ispUser: ispUser,
          autoAdd: autoAdd,
          xhwid: xhwid,
          downloadMode: downloadMode,
          updateTimeInterval: updateTimeInterval,
          reloadAfterProfileUpdate: reloadAfterProfileUpdate,
          testLatencyAfterProfileUpdate: testLatencyAfterProfileUpdate,
          outboundDns: outboundDns,
          supportX25519MLKEM768: supportX25519MLKEM768,
        ),
      ),
    );
    if (ok != true) {
      return ReturnResultError("addprofile failed or canceled by user");
    }

    return null;
  }
}
