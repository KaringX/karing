import 'package:flutter_test/flutter_test.dart';
import 'package:karing/app/utils/singbox_outbound.dart';
import 'package:karing/screens/outbound_required_field.dart';

void main() {
  SingboxOutboundOptions socks(int? port) {
    return SingboxOutboundOptions()
      ..type = 'socks'
      ..socks = (SingboxOutboundSocksOptions()
        ..server = '192.0.2.10'
        ..server_port = port);
  }

  test('SOCKS server_port zero is required', () {
    expect(getOutboundRequiredField(socks(0)), 'server_port');
  });

  test('SOCKS accepts a valid server port', () {
    expect(getOutboundRequiredField(socks(1080)), isNull);
  });

  test('HTTP uses its own required-field validation', () {
    final options = SingboxOutboundOptions()
      ..type = 'http'
      ..http = SingboxOutboundHTTPOptions();
    expect(getOutboundRequiredField(options), options.http!.getRequired());
  });

  test('types with different fields use their own validation', () {
    final tor = SingboxOutboundOptions()
      ..type = 'tor'
      ..tor = SingboxOutboundTorOptions();
    final tailscale = SingboxOutboundOptions()
      ..type = 'tailscale'
      ..tailscale = SingboxOutboundTailscaleOptions();
    expect(getOutboundRequiredField(tor), tor.tor!.getRequired());
    expect(
      getOutboundRequiredField(tailscale),
      tailscale.tailscale!.getRequired(),
    );
  });

  test('every known type rejects a missing matching model', () {
    const types = [
      'shadowsocks',
      'shadowsocksr',
      'shadowtls',
      'vmess',
      'vless',
      'trojan',
      'socks',
      'http',
      'hysteria',
      'hysteria2',
      'wireguard',
      'tuic',
      'tor',
      'ssh',
      'anytls',
      'naive',
      'snell',
      'tailscale',
      'openvpn-client',
      'mieru',
      'sudoku',
      'trusttunnel',
      'masque',
    ];
    for (final type in types) {
      final options = SingboxOutboundOptions()..type = type;
      expect(getOutboundRequiredField(options), '$type configuration');
    }
  });

  test('a model for a different type does not satisfy validation', () {
    final options = SingboxOutboundOptions()
      ..type = 'socks'
      ..http = SingboxOutboundHTTPOptions();
    expect(getOutboundRequiredField(options), 'socks configuration');
  });

  test('unhandled types retain their existing edit behavior', () {
    final options = SingboxOutboundOptions()..type = 'unhandled';
    expect(getOutboundRequiredField(options), isNull);
  });
}
