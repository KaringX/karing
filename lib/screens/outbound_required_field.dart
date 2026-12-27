import 'package:karing/app/utils/singbox_outbound.dart';

/// Uses the same per-type required fields when adding and editing nodes.
/// A known type must also have its matching configuration model.
/// Other outbound types retain their existing edit behavior.
String? getOutboundRequiredField(SingboxOutboundOptions options) {
  return switch (options.type) {
    "shadowsocks" =>
      options.shadowsocks == null
          ? "${options.type} configuration"
          : options.shadowsocks!.getRequired(),
    "shadowsocksr" =>
      options.shadowsocksr == null
          ? "${options.type} configuration"
          : options.shadowsocksr!.getRequired(),
    "shadowtls" =>
      options.shadowtls == null
          ? "${options.type} configuration"
          : options.shadowtls!.getRequired(),
    "vmess" =>
      options.vmess == null
          ? "${options.type} configuration"
          : options.vmess!.getRequired(),
    "vless" =>
      options.vless == null
          ? "${options.type} configuration"
          : options.vless!.getRequired(),
    "trojan" =>
      options.trojan == null
          ? "${options.type} configuration"
          : options.trojan!.getRequired(),
    "socks" =>
      options.socks == null
          ? "${options.type} configuration"
          : options.socks!.getRequired(),
    "http" =>
      options.http == null
          ? "${options.type} configuration"
          : options.http!.getRequired(),
    "hysteria" =>
      options.hysteria == null
          ? "${options.type} configuration"
          : options.hysteria!.getRequired(),
    "hysteria2" =>
      options.hysteria2 == null
          ? "${options.type} configuration"
          : options.hysteria2!.getRequired(),
    "wireguard" =>
      options.wg == null
          ? "${options.type} configuration"
          : options.wg!.getRequired(),
    "tuic" =>
      options.tuic == null
          ? "${options.type} configuration"
          : options.tuic!.getRequired(),
    "tor" =>
      options.tor == null
          ? "${options.type} configuration"
          : options.tor!.getRequired(),
    "ssh" =>
      options.ssh == null
          ? "${options.type} configuration"
          : options.ssh!.getRequired(),
    "anytls" =>
      options.anytls == null
          ? "${options.type} configuration"
          : options.anytls!.getRequired(),
    "naive" =>
      options.naive == null
          ? "${options.type} configuration"
          : options.naive!.getRequired(),
    "snell" =>
      options.snell == null
          ? "${options.type} configuration"
          : options.snell!.getRequired(),
    "tailscale" =>
      options.tailscale == null
          ? "${options.type} configuration"
          : options.tailscale!.getRequired(),
    "openvpn-client" =>
      options.openvpn == null
          ? "${options.type} configuration"
          : options.openvpn!.getRequired(),
    "mieru" =>
      options.mieru == null
          ? "${options.type} configuration"
          : options.mieru!.getRequired(),
    "sudoku" =>
      options.sudoku == null
          ? "${options.type} configuration"
          : options.sudoku!.getRequired(),
    "trusttunnel" =>
      options.trusttunnel == null
          ? "${options.type} configuration"
          : options.trusttunnel!.getRequired(),
    "masque" =>
      options.masque == null
          ? "${options.type} configuration"
          : options.masque!.getRequired(),
    _ => null,
  };
}
