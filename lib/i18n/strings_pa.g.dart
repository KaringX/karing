///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsPa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pa,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pa>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsPa _root = this; // ignore: unused_field

	@override 
	TranslationsPa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$AboutScreen$pa AboutScreen = _Translations$AboutScreen$pa._(_root);
	@override late final _Translations$BackupAndSyncWebdavScreen$pa BackupAndSyncWebdavScreen = _Translations$BackupAndSyncWebdavScreen$pa._(_root);
	@override late final _Translations$DiversionGroupCustomEditScreen$pa DiversionGroupCustomEditScreen = _Translations$DiversionGroupCustomEditScreen$pa._(_root);
	@override late final _Translations$DiversionRuleDetectScreen$pa DiversionRuleDetectScreen = _Translations$DiversionRuleDetectScreen$pa._(_root);
	@override late final _Translations$DiversionRulesScreen$pa DiversionRulesScreen = _Translations$DiversionRulesScreen$pa._(_root);
	@override late final _Translations$DnsSettingsScreen$pa DnsSettingsScreen = _Translations$DnsSettingsScreen$pa._(_root);
	@override late final _Translations$FileContentViewerScreen$pa FileContentViewerScreen = _Translations$FileContentViewerScreen$pa._(_root);
	@override late final _Translations$HomeScreen$pa HomeScreen = _Translations$HomeScreen$pa._(_root);
	@override late final _Translations$LaunchFailedScreen$pa LaunchFailedScreen = _Translations$LaunchFailedScreen$pa._(_root);
	@override late final _Translations$MyProfilesMergeScreen$pa MyProfilesMergeScreen = _Translations$MyProfilesMergeScreen$pa._(_root);
	@override late final _Translations$NetCheckScreen$pa NetCheckScreen = _Translations$NetCheckScreen$pa._(_root);
	@override late final _Translations$NetConnectionsFilterScreen$pa NetConnectionsFilterScreen = _Translations$NetConnectionsFilterScreen$pa._(_root);
	@override late final _Translations$NetConnectionsScreen$pa NetConnectionsScreen = _Translations$NetConnectionsScreen$pa._(_root);
	@override late final _Translations$PerAppAndroidScreen$pa PerAppAndroidScreen = _Translations$PerAppAndroidScreen$pa._(_root);
	@override late final _Translations$RegionSettingsScreen$pa RegionSettingsScreen = _Translations$RegionSettingsScreen$pa._(_root);
	@override late final _Translations$ServerSelectScreen$pa ServerSelectScreen = _Translations$ServerSelectScreen$pa._(_root);
	@override late final _Translations$SettingsScreen$pa SettingsScreen = _Translations$SettingsScreen$pa._(_root);
	@override late final _Translations$UserAgreementScreen$pa UserAgreementScreen = _Translations$UserAgreementScreen$pa._(_root);
	@override late final _Translations$VersionUpdateScreen$pa VersionUpdateScreen = _Translations$VersionUpdateScreen$pa._(_root);
	@override late final _Translations$loginScreen$pa loginScreen = _Translations$loginScreen$pa._(_root);
	@override late final _Translations$CommonWidget$pa CommonWidget = _Translations$CommonWidget$pa._(_root);
	@override late final _Translations$main$pa main = _Translations$main$pa._(_root);
	@override late final _Translations$meta$pa meta = _Translations$meta$pa._(_root);
	@override String get diversionRulesKeep => '[${_root.meta.isp}] ਦੇ ${_root.meta.diversionRules} ਰੱਖੋ';
	@override String get diversionCustomGroupPreset => 'ਪ੍ਰੀਸੈੱਟ [${_root.meta.diversionCustomGroup}]';
	@override String get diversionCustomGroupPresetTips => 'ਨੋਟ: ਸਮਰੱਥ ਕੀਤੀਆਂ ਆਈਟਮਾਂ [${_root.meta.diversionCustomGroup}] ਅਤੇ [${_root.meta.diversionRules}] ਵਿੱਚ ਜੋੜੀਆਂ/ਓਵਰਰਾਈਟ ਕੀਤੀਆਂ ਜਾਣਗੀਆਂ';
	@override String get diversionCustomGroupAddTips => 'ਨੋਟ: ਜੋੜਨ ਤੋਂ ਬਾਅਦ, ਤੁਹਾਨੂੰ ਕ੍ਰਮ ਨੂੰ ਖੁਦ ਵਿਵਸਥਿਤ ਕਰਨ ਦੀ ਲੋੜ ਪੈ ਸਕਦੀ ਹੈ, ਨਹੀਂ ਤਾਂ ਨਵਾਂ ਜੋੜਿਆ ਗਿਆ ਡਾਇਵਰਸ਼ਨ ਲਾਗੂ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String get rulesetEnableTips => 'ਸੁਝਾਅ: ਵਿਕਲਪਾਂ ਨੂੰ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਕਿਰਪਾ ਕਰਕੇ ਸੰਬੰਧਿਤ ਨਿਯਮ ਸੈੱਟ ਕਰਨ ਲਈ [${_root.meta.diversionRules}] \'ਤੇ ਜਾਓ, ਨਹੀਂ ਤਾਂ ਉਹ ਲਾਗੂ ਨਹੀਂ ਹੋਣਗੇ';
	@override String get ispUserAgentTips => '[${_root.meta.isp}] [HTTP] ਬੇਨਤੀ ਵਿੱਚ [UserAgent] ਦੇ ਆਧਾਰ \'ਤੇ ਵੱਖ-ਵੱਖ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਕਿਸਮਾਂ ਦਾ ਡੇਟਾ ਭੇਜੇਗਾ';
	@override String get ispDiversionTips => '[${_root.meta.isp}] ਟ੍ਰੈਫਿਕ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ; [V2Ray] ਕਿਸਮ ਦੀਆਂ ਸਬਸਕ੍ਰਿਪਸ਼ਨਾਂ ਟ੍ਰੈਫਿਕ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦੀਆਂ';
	@override late final _Translations$isp$pa isp = _Translations$isp$pa._(_root);
	@override late final _Translations$permission$pa permission = _Translations$permission$pa._(_root);
	@override late final _Translations$tls$pa tls = _Translations$tls$pa._(_root);
	@override late final _Translations$outboundRuleMode$pa outboundRuleMode = _Translations$outboundRuleMode$pa._(_root);
	@override late final _Translations$dnsProxyResolveMode$pa dnsProxyResolveMode = _Translations$dnsProxyResolveMode$pa._(_root);
	@override late final _Translations$proxyStrategy$pa proxyStrategy = _Translations$proxyStrategy$pa._(_root);
	@override late final _Translations$reloadReason$pa reloadReason = _Translations$reloadReason$pa._(_root);
	@override late final _Translations$theme$pa theme = _Translations$theme$pa._(_root);
	@override String get downloadProxyStrategy => 'ਡਾਊਨਲੋਡ ਚੈਨਲ';
	@override String get dnsProxyResolveModeTips => '[${_root.dnsProxyResolveMode.proxy}]: ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰਨ ਲਈ ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ DNS ਸਰਵਰ ਨਾਲ ਕਨੈਕਟ ਕਰੋ\n[${_root.dnsProxyResolveMode.direct}]: ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰਨ ਲਈ ਸਿੱਧੇ DNS ਸਰਵਰ ਨਾਲ ਕਨੈਕਟ ਕਰੋ\n[${_root.dnsProxyResolveMode.fakeip}]: ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਤੁਹਾਡੀ ਤਰਫੋਂ ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰਦਾ ਹੈ; ਜੇਕਰ ਤੁਸੀਂ VPN ਕਨੈਕਸ਼ਨ ਡਿਸਕਨੈਕਟ ਕਰਦੇ ਹੋ, ਤਾਂ ਤੁਹਾਡੀ ਐਪਲੀਕੇਸ਼ਨ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਪੈ ਸਕਦੀ ਹੈ; ਸਿਰਫ਼ [TUN] ਇਨਬਾਊਂਡ ਟ੍ਰੈਫਿਕ ਲਈ ਪ੍ਰਭਾਵੀ';
	@override String get routeFinal => 'final';
	@override String get protocolSniff => 'ਪ੍ਰੋਟੋਕੋਲ ਸਨੀਫ';
	@override String sendOrReceiveNotMatch({required Object p}) => 'ਕਿਰਪਾ ਕਰਕੇ [${p}] ਵਰਤੋ';
	@override String get turnOffPrivateDirect => 'ਕਿਰਪਾ ਕਰਕੇ ਪਹਿਲਾਂ [ਨਿੱਜੀ ਨੈੱਟਵਰਕ ਸਿੱਧਾ ਕਨੈਕਸ਼ਨ] ਚਾਲੂ ਕਰੋ';
	@override String targetConnectFailed({required Object p}) => '[${p}] ਨਾਲ ਕਨੈਕਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ. ਕਿਰਪਾ ਕਰਕੇ ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਡਿਵਾਈਸ ਇੱਕੋ LAN ਵਿੱਚ ਹਨ';
	@override String get appleTVSync => 'ਮੌਜੂਦਾ ਕੋਰ ਕੌਂਫਿਗਰੇਸ਼ਨ ਨੂੰ Apple TV - Karing ਨਾਲ ਸਿੰਕ ਕਰੋ';
	@override String get appleTVSyncDone => 'ਸਿੰਕ ਪੂਰਾ ਹੋ ਗਿਆ ਹੈ. ਕਨੈਕਸ਼ਨ ਸ਼ੁਰੂ/ਮੁੜ-ਚਾਲੂ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ Apple TV - Karing \'ਤੇ ਜਾਓ';
	@override String get appleTVRemoveCoreConfig => 'Apple TV - Karing ਕੋਰ ਕੌਂਫਿਗਰੇਸ਼ਨ ਮਿਟਾਓ';
	@override String get appleTVRemoveCoreConfigDone => 'Apple TV - Karing ਦੀ ਕੋਰ ਕੌਂਫਿਗਰੇਸ਼ਨ ਮਿਟਾ ਦਿੱਤੀ ਗਈ; VPN ਸੇਵਾ ਡਿਸਕਨੈਕਟ ਹੋ ਗਈ';
	@override String get appleTVUrlInvalid => 'ਅਵੈਧ URL, ਕਿਰਪਾ ਕਰਕੇ Apple TV - Karing ਖੋਲ੍ਹੋ ਅਤੇ Karing ਦੁਆਰਾ ਦਿਖਾਇਆ ਗਿਆ QR ਕੋਡ ਸਕੈਨ ਕਰੋ';
	@override String appleTV404({required Object p}) => 'AppleTV:Karing[${p}] ਵਿੱਚ ਇਹ ਫੰਕਸ਼ਨ ਨਹੀਂ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਅੱਪਗ੍ਰੇਡ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
	@override String appleCoreVersionNotMatch({required Object p}) => 'ਕੋਰ ਮੁੱਖ ਸੰਸਕਰਣ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ, ਕਿਰਪਾ ਕਰਕੇ [${p}] ਅੱਪਗ੍ਰੇਡ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
	@override String get remoteProfileEditConfirm => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਹੋਣ ਤੋਂ ਬਾਅਦ, ਨੋਡ ਬਦਲਾਅ ਮੁੜ-ਬਹਾਲ ਹੋ ਜਾਣਗੇ. ਜਾਰੀ ਰੱਖੋ?';
	@override String get continueConnectConfirm => 'ਕੀ ਤੁਸੀਂ ਕਨੈਕਟ ਕਰਨਾ ਜਾਰੀ ਰੱਖਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
	@override String get mustBeValidHttpsURL => 'ਵੈਧ https URL ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';
	@override String fileNotExistReinstall({required Object p}) => 'ਫਾਈਲ ਗੁੰਮ ਹੈ [${p}], ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਇੰਸਟਾਲ ਕਰੋ';
	@override String get noNetworkConnect => 'ਕੋਈ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਨਹੀਂ';
	@override String get sudoPassword => 'sudo ਪਾਸਵਰਡ (TUN ਮੋਡ ਲਈ ਲੋੜੀਂਦਾ)';
	@override String get turnOffNetworkBeforeInstall => 'ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ [ਏਅਰਪਲੇਨ ਮੋਡ] \'ਤੇ ਸਵਿੱਚ ਕਰਨ ਦੀ ਸਿਫਾਰਸ਼ ਕੀਤੀ ਜਾਂਦੀ ਹੈ';
	@override String get latencyTestResolveIP => 'ਮੈਨੁਅਲ ਜਾਂਚ ਕਰਦੇ ਸਮੇਂ, ਆਊਟਲੈੱਟ IP ਹੱਲ ਕਰੋ';
	@override String get latencyTestConcurrency => 'ਸਮਵਰਤੀਤਾ';
	@override String get edgeRuntimeNotInstalled => 'ਮੌਜੂਦਾ ਡਿਵਾਈਸ ਵਿੱਚ Edge WebView2 ਰਨਟਾਈਮ ਇੰਸਟਾਲ ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਪੰਨਾ ਨਹੀਂ ਦਿਖਾਇਆ ਜਾ ਸਕਦਾ. ਕਿਰਪਾ ਕਰਕੇ Edge WebView2 ਰਨਟਾਈਮ (x64) ਡਾਊਨਲੋਡ ਅਤੇ ਇੰਸਟਾਲ ਕਰੋ, ਐਪ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.';
	@override Map<String, String> get locales => {
		'en': 'English',
		'zh-CN': '简体中文',
		'zh-TW': '繁體中文',
		'ja': '日本語',
		'ko': '한국어',
		'fr': 'Français',
		'es': 'Español',
		'ar': 'عربي',
		'ru': 'Русский',
		'fa': 'فارسی',
		'de': 'Deutsch',
		'pt': 'Português',
		'it': 'Italiano',
		'uk': 'Українська',
		'pl': 'Polski',
		'nl': 'Nederlands',
		'sv': 'Svenska',
		'no': 'Norsk',
		'da': 'Dansk',
		'hi': 'हिन्दी',
		'id': 'Bahasa Indonesia',
		'ur': 'اردو',
		'bn': 'বাংলা',
		'el': 'Ελληνικά',
		'vi': 'Tiếng Việt',
		'tr': 'Türkçe',
		'th': 'ไทย',
		'pa': 'ਪੰਜਾਬੀ',
	};
}

// Path: AboutScreen
class _Translations$AboutScreen$pa extends Translations$AboutScreen$en {
	_Translations$AboutScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get installRefer => 'ਇੰਸਟਾਲੇਸ਼ਨ ਸਰੋਤ';
	@override String get installTime => 'ਇੰਸਟਾਲੇਸ਼ਨ ਦਾ ਸਮਾਂ';
	@override String get versionChannel => 'ਆਟੋ ਅੱਪਡੇਟ ਚੈਨਲ';
	@override String get checkByProxy => 'ਸਿਰਫ਼ ਮੌਜੂਦਾ ਪ੍ਰੌਕਸੀ ਨੋਡ ਰਾਹੀਂ ਹੀ ਅੱਪਡੇਟਾਂ ਦੀ ਜਾਂਚ ਕਰੋ';
	@override String get autoDownloadPkg => 'ਅੱਪਡੇਟ ਪੈਕੇਜ ਆਪਣੇ ਆਪ ਡਾਊਨਲੋਡ ਕਰੋ';
	@override String get disableAppImproveData => 'ਐਪਲੀਕੇਸ਼ਨ ਸੁਧਾਰ ਡੇਟਾ';
	@override String get disableUAReportTip => '[${_root.AboutScreen.disableAppImproveData}] ਨੂੰ ਸਮਰੱਥ ਕਰਨ ਨਾਲ ਸਾਨੂੰ ਉਤਪਾਦ ਦੀ ਸਥਿਰਤਾ ਅਤੇ ਵਰਤੋਂਯੋਗਤਾ ਨੂੰ ਬਿਹਤਰ ਬਣਾਉਣ ਵਿੱਚ ਮਦਦ ਮਿਲਦੀ ਹੈ; ਅਸੀਂ ਕੋਈ ਵੀ ਨਿੱਜੀ ਗੋਪਨੀਯਤਾ ਡੇਟਾ ਇਕੱਠਾ ਨਹੀਂ ਕਰਦੇ. ਇਸਨੂੰ ਅਸਮਰੱਥ ਕਰਨ ਨਾਲ ਐਪ ਕੋਈ ਵੀ ਡੇਟਾ ਇਕੱਠਾ ਨਹੀਂ ਕਰੇਗੀ.';
	@override String get devOptions => 'ਡਿਵੈਲਪਰ ਵਿਕਲਪ';
	@override String get logLevel => 'ਲੌਗ ਪੱਧਰ';
	@override String get viewFilsContent => 'ਫਾਈਲਾਂ ਦੇਖੋ';
	@override String get enablePprof => 'pprof ਸਮਰੱਥ ਕਰੋ';
	@override String get pprofPanel => 'pprof ਪੈਨਲ';
	@override String get allowRemoteAccessPprof => '${_root.AboutScreen.pprofPanel} ਤੱਕ ਰਿਮੋਟ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String get allowRemoteAccessHtmlBoard => '${_root.SettingsScreen.htmlBoard} ਤੱਕ ਰਿਮੋਟ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String get useOriginalSBProfile => 'ਮੂਲ sing-box ਪ੍ਰੋਫਾਈਲ ਵਰਤੋ';
}

// Path: BackupAndSyncWebdavScreen
class _Translations$BackupAndSyncWebdavScreen$pa extends Translations$BackupAndSyncWebdavScreen$en {
	_Translations$BackupAndSyncWebdavScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get webdavServerUrl => 'ਸਰਵਰ URL';
	@override String get webdavRequired => 'ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String get webdavLoginFailed => 'ਲੌਗਇਨ ਅਸਫਲ ਰਿਹਾ:';
	@override String get webdavListFailed => 'ਫਾਈਲ ਸੂਚੀ ਪ੍ਰਾਪਤ ਕਰਨ ਵਿੱਚ ਅਸਫਲ:';
}

// Path: DiversionGroupCustomEditScreen
class _Translations$DiversionGroupCustomEditScreen$pa extends Translations$DiversionGroupCustomEditScreen$en {
	_Translations$DiversionGroupCustomEditScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String invalidDomain({required Object p}) => 'ਅਵੈਧ [ਡੋਮੇਨ]:${p}';
	@override String invalidIpCidr({required Object p}) => 'ਅਵੈਧ [IP Cidr]:${p}';
	@override String invalid({required Object p0, required Object p}) => 'ਅਵੈਧ [${p0}]:${p}';
	@override String invalidRuleSet({required Object p}) => 'ਅਵੈਧ [ਨਿਯਮ ਸੈੱਟ]:${p}, URL ਇੱਕ ਵੈਧ https URL ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ ਅਤੇ .srs ਐਕਸਟੈਂਸ਼ਨ ਵਾਲੀ ਬਾਈਨਰੀ ਫਾਈਲ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ';
	@override String invalidRuleSetBuildIn({required Object p}) => 'ਅਵੈਧ [ਨਿਯਮ ਸੈੱਟ (ਬਿਲਟ-ਇਨ)]:${p}, ਫਾਰਮੈਟ geosite:xxx ਜਾਂ geoip:xxx ਜਾਂ acl:xxx ਹੈ, ਅਤੇ xxx ਇੱਕ ਵੈਧ ਨਿਯਮ ਦਾ ਨਾਮ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';
	@override String invalidPackageId({required Object p}) => 'ਅਵੈਧ [${_root.meta.packageName}]:${p}';
	@override String get setDiversionRule => 'ਸੁਝਾਅ: ਸੁਰੱਖਿਅਤ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਕਿਰਪਾ ਕਰਕੇ ਸੰਬੰਧਿਤ ਨਿਯਮ ਸੈੱਟ ਕਰਨ ਲਈ [${_root.meta.diversionRules}] \'ਤੇ ਜਾਓ, ਨਹੀਂ ਤਾਂ ਉਹ ਪ੍ਰਭਾਵੀ ਨਹੀਂ ਹੋਣਗੇ';
}

// Path: DiversionRuleDetectScreen
class _Translations$DiversionRuleDetectScreen$pa extends Translations$DiversionRuleDetectScreen$en {
	_Translations$DiversionRuleDetectScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਪਛਾਣ';
	@override String get rule => 'ਨਿਯਮ:';
	@override String get outbound => 'ਪ੍ਰੌਕਸੀ ਸਰਵਰ:';
}

// Path: DiversionRulesScreen
class _Translations$DiversionRulesScreen$pa extends Translations$DiversionRulesScreen$en {
	_Translations$DiversionRulesScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get diversionRulesMatchTips => 'ਸੁਝਾਅ: ਨਿਯਮਾਂ ਨੂੰ ਉੱਪਰ ਤੋਂ ਹੇਠਾਂ ਤੱਕ ਮਿਲਾਉਣ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ. ਜੇਕਰ ਕੋਈ ਨਿਯਮ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ, ਤਾਂ [final] ਵਰਤੋ';
}

// Path: DnsSettingsScreen
class _Translations$DnsSettingsScreen$pa extends Translations$DnsSettingsScreen$en {
	_Translations$DnsSettingsScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get ispCanNotEmpty => 'ISP ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String get urlCanNotEmpty => 'URL ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String error({required Object p}) => 'ਅਸਮਰਥਿਤ ਕਿਸਮ:${p}';
	@override String get dnsDesc => 'ਦੇਰੀ ਡੇਟਾ ਦਾ ਪਹਿਲਾ ਕਾਲਮ ਸਿੱਧੇ ਕਨੈਕਸ਼ਨ ਦੀ ਪੁੱਛਗਿੱਛ ਦੇਰੀ ਹੈ;\nਦੂਜਾ ਕਾਲਮ: ਜਦੋਂ [[ਪ੍ਰੌਕਸੀ ਟ੍ਰੈਫਿਕ]ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ DNS ਹੱਲ ਕਰੋ] ਸਮਰੱਥ ਹੁੰਦਾ ਹੈ, ਤਾਂ ਦੇਰੀ ਡੇਟਾ ਮੌਜੂਦਾ ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ ਭੇਜੀ ਗਈ ਪੁੱਛਗਿੱਛ ਦੇਰੀ ਹੁੰਦੀ ਹੈ; ਜਦੋਂ [[ਪ੍ਰੌਕਸੀ ਟ੍ਰੈਫਿਕ]ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ DNS ਹੱਲ ਕਰੋ] ਅਸਮਰੱਥ ਹੁੰਦਾ ਹੈ, ਤਾਂ ਦੇਰੀ ਡੇਟਾ ਸਿੱਧੇ ਕਨੈਕਸ਼ਨ ਦੀ ਪੁੱਛਗਿੱਛ ਦੇਰੀ ਹੁੰਦੀ ਹੈ';
}

// Path: FileContentViewerScreen
class _Translations$FileContentViewerScreen$pa extends Translations$FileContentViewerScreen$en {
	_Translations$FileContentViewerScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਫਾਈਲ ਸਮੱਗਰੀ ਦਰਸ਼ਕ';
	@override String get clearFileContent => 'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਫਾਈਲ ਦੀ ਸਮੱਗਰੀ ਸਾਫ਼ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?';
	@override String get clearFileContentTips => 'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਦੀ ਸਮੱਗਰੀ ਸਾਫ਼ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ? ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਨੂੰ ਸਾਫ਼ ਕਰਨ ਨਾਲ ਡੇਟਾ ਦਾ ਨੁਕਸਾਨ ਜਾਂ ਐਪਲੀਕੇਸ਼ਨ ਦੇ ਅਸਧਾਰਨ ਕੰਮ ਹੋ ਸਕਦੇ ਹਨ, ਕਿਰਪਾ ਕਰਕੇ ਸਾਵਧਾਨੀ ਨਾਲ ਕੰਮ ਕਰੋ';
}

// Path: HomeScreen
class _Translations$HomeScreen$pa extends Translations$HomeScreen$en {
	_Translations$HomeScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String invalidServer({required Object p}) => '[${p}] ਹੁਣ ਵੈਧ ਨਹੀਂ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਸਰਵਰ ਮੁੜ ਚੁਣੋ';
	@override String disabledServer({required Object p}) => '[${p}] ਅਯੋਗ ਕੀਤਾ ਗਿਆ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਸਰਵਰ ਮੁੜ ਚੁਣੋ';
	@override String get expiredServer => 'ਕੋਈ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ, ਪ੍ਰੋਫਾਈਲਾਂ ਦੀ ਮਿਆਦ ਪੁੱਗ ਗਈ ਹੋ ਸਕਦੀ ਹੈ ਜਾਂ ਅਸਮਰੱਥ ਹੋ ਸਕਦੀਆਂ ਹਨ';
	@override String systemProxyTips({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}';
	@override String get myLinkEmpty => 'ਕਿਰਪਾ ਕਰਕੇ ਵਰਤਣ ਤੋਂ ਪਹਿਲਾਂ [ਸ਼ਾਰਟਕੱਟ ਲਿੰਕ] ਸੈੱਟ ਕਰੋ';
	@override String tooMuchServers({required Object p, required Object p1}) => 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਪ੍ਰੌਕਸੀ ਸਰਵਰ [${p}>${p1}], ਅਤੇ ਸਿਸਟਮ ਮੈਮੋਰੀ ਸੀਮਾਵਾਂ ਕਾਰਨ ਕਨੈਕਸ਼ਨ ਅਸਫਲ ਹੋ ਸਕਦਾ ਹੈ';
	@override String tooMuchServers2({required Object p, required Object p1}) => 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਪ੍ਰੌਕਸੀ ਸਰਵਰ [${p}>${p1}] ਹੌਲੀ ਜਾਂ ਪਹੁੰਚ ਤੋਂ ਬਾਹਰ ਕਨੈਕਸ਼ਨਾਂ ਦਾ ਕਾਰਨ ਬਣ ਸਕਦੇ ਹਨ';
}

// Path: LaunchFailedScreen
class _Translations$LaunchFailedScreen$pa extends Translations$LaunchFailedScreen$en {
	_Translations$LaunchFailedScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get invalidProcess => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਅਵੈਧ ਪ੍ਰਕਿਰਿਆ ਨਾਮ], ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਨੂੰ ਕਿਸੇ ਵੱਖਰੀ ਡਾਇਰੈਕਟਰੀ ਵਿੱਚ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ';
	@override String get invalidProfile => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਪ੍ਰੋਫਾਈਲ ਤੱਕ ਪਹੁੰਚਣ ਵਿੱਚ ਅਸਫਲ], ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ';
	@override String get invalidVersion => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਅਵੈਧ ਸੰਸਕਰਣ], ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ';
	@override String get systemVersionLow => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਸਿਸਟਮ ਸੰਸਕਰਣ ਬਹੁਤ ਪੁਰਾਣਾ ਹੈ]';
	@override String get invalidInstallPath => 'ਇੰਸਟਾਲੇਸ਼ਨ ਮਾਰਗ ਅਵੈਧ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਇੱਕ ਵੈਧ ਮਾਰਗ \'ਤੇ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ';
}

// Path: MyProfilesMergeScreen
class _Translations$MyProfilesMergeScreen$pa extends Translations$MyProfilesMergeScreen$en {
	_Translations$MyProfilesMergeScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get profilesMerge => 'ਪ੍ਰੋਫਾਈਲਾਂ ਮਿਲਾਓ';
	@override String get profilesMergeTarget => 'ਟੀਚਾ ਪ੍ਰੋਫਾਈਲ';
	@override String get profilesMergeSource => 'ਸਰੋਤ ਪ੍ਰੋਫਾਈਲਾਂ';
	@override String get profilesMergeTips => 'ਸੁਝਾਅ: ਸਰੋਤ ਪ੍ਰੋਫਾਈਲਾਂ ਦਾ ਡਾਇਵਰਸ਼ਨ ਰੱਦ ਕਰ ਦਿੱਤਾ ਜਾਵੇਗਾ';
}

// Path: NetCheckScreen
class _Translations$NetCheckScreen$pa extends Translations$NetCheckScreen$en {
	_Translations$NetCheckScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਨੈੱਟਵਰਕ ਜਾਂਚ';
	@override String get warn => 'ਨੋਟ: ਨੈੱਟਵਰਕ ਵਾਤਾਵਰਣ ਅਤੇ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਦੇ ਪ੍ਰਭਾਵ ਕਾਰਨ, ਜਾਂਚ ਦੇ ਨਤੀਜੇ ਅਸਲ ਨਤੀਜਿਆਂ ਦੇ ਪੂਰੀ ਤਰ੍ਹਾਂ ਬਰਾਬਰ ਨਹੀਂ ਹੁੰਦੇ.';
	@override String get invalidDomain => 'ਅਵੈਧ ਡੋਮੇਨ ਨਾਮ';
	@override String get connectivity => 'ਨੈੱਟਵਰਕ ਕਨੈਕਟੀਵਿਟੀ';
	@override String connectivityTestIpv4AllFailed({required Object p}) => 'Ipv4 ਕਨੈਕਸ਼ਨ ਜਾਂਚ [${p}] ਸਾਰੇ ਅਸਫਲ ਰਹੇ';
	@override String get connectivityTestIpv4Ok => 'Ipv4 ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ';
	@override String connectivityTestIpv6AllFailed({required Object p}) => 'Ipv6 ਕਨੈਕਸ਼ਨ ਜਾਂਚ [${p}] ਸਾਰੇ ਅਸਫਲ ਰਹੇ, ਹੋ ਸਕਦਾ ਹੈ ਕਿ ਤੁਹਾਡਾ ਨੈੱਟਵਰਕ ipv6 ਦਾ ਸਮਰਥਨ ਨਾ ਕਰਦਾ ਹੋਵੇ';
	@override String get connectivityTestIpv6Ok => 'Ipv6 ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ';
	@override String get connectivityTestOk => 'ਨੈੱਟਵਰਕ ਇੰਟਰਨੈੱਟ ਨਾਲ ਜੁੜਿਆ ਹੋਇਆ ਹੈ';
	@override String get connectivityTestFailed => 'ਨੈੱਟਵਰਕ ਅਜੇ ਇੰਟਰਨੈੱਟ ਨਾਲ ਨਹੀਂ ਜੁੜਿਆ ਹੋਇਆ ਹੈ';
	@override String get remoteRulesetsDownloadOk => 'ਸਾਰੇ ਸਫਲਤਾਪੂਰਵਕ ਡਾਊਨਲੋਡ ਹੋ ਗਏ';
	@override String get remoteRulesetsDownloadNotOk => 'ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ ਜਾਂ ਡਾਊਨਲੋਡ ਅਸਫਲ ਰਿਹਾ';
	@override String get outbound => 'ਪ੍ਰੌਕਸੀ ਸਰਵਰ';
	@override String outboundOk({required Object p}) => '[${p}] ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ';
	@override String outboundFailed({required Object p1, required Object p2}) => '[${p1}] ਕਨੈਕਸ਼ਨ ਅਸਫਲ ਰਿਹਾ\nਗਲਤੀ:[${p2}]';
	@override String get dnsServer => 'DNS ਸਰਵਰ';
	@override String dnsOk({required Object p1, required Object p2, required Object p3, required Object p4}) => '[${p1}]DNS ਪੁੱਛਗਿੱਛ ਸਫਲ ਰਹੀ\nDNS ਨਿਯਮ:[${p2}]\nਲੇਟੈਂਸੀ:[${p3} ms]\nਪਤਾ:[${p4}]';
	@override String dnsFailed({required Object p1, required Object p2, required Object p3}) => '[${p1}]DNS ਪੁੱਛਗਿੱਛ ਅਸਫਲ ਰਹੀ\nDNS ਨਿਯਮ:[${p2}]\nਗਲਤੀ:[${p3}]';
	@override String get host => 'HTTP ਕਨੈਕਸ਼ਨ';
	@override String hostConnection({required Object p1, required Object p2, required Object p3}) => '[${p1}]\nਡਾਇਵਰਸ਼ਨ ਨਿਯਮ:[${p2}]\nਪ੍ਰੌਕਸੀ ਸਰਵਰ:[${p3}]';
	@override String get hostConnectionOk => 'ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ';
	@override String hostConnectionFailed({required Object p}) => 'ਕਨੈਕਸ਼ਨ ਅਸਫਲ ਰਿਹਾ:[${p}]';
}

// Path: NetConnectionsFilterScreen
class _Translations$NetConnectionsFilterScreen$pa extends Translations$NetConnectionsFilterScreen$en {
	_Translations$NetConnectionsFilterScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get hostIp => 'ਡੋਮੇਨ/IP';
	@override String get app => 'ਐਪ';
	@override String get rule => 'ਨਿਯਮ';
	@override String get chain => 'ਆਊਟਬਾਊਂਡ';
}

// Path: NetConnectionsScreen
class _Translations$NetConnectionsScreen$pa extends Translations$NetConnectionsScreen$en {
	_Translations$NetConnectionsScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get copyAsCSV => 'CSV ਫਾਰਮੈਟ ਵਿੱਚ ਕਾਪੀ ਕੀਤਾ ਗਿਆ';
	@override String get selectType => 'ਡਾਇਵਰਸ਼ਨ ਕਿਸਮ ਚੁਣੋ';
	@override String get loopbackWarning => 'ਨੈੱਟਵਰਕ ਵਿੱਚ ਲੂਪਬੈਕ ਹੋ ਸਕਦਾ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਨੈੱਟਵਰਕ ਐਡਾਪਟਰ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ';
}

// Path: PerAppAndroidScreen
class _Translations$PerAppAndroidScreen$pa extends Translations$PerAppAndroidScreen$en {
	_Translations$PerAppAndroidScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਪ੍ਰਤੀ-ਐਪ ਪ੍ਰੌਕਸੀ';
	@override String get whiteListMode => 'ਵ੍ਹਾਈਟਲਿਸਟ ਮੋਡ';
	@override String get whiteListModeTip => 'ਜਦੋਂ ਸਮਰੱਥ ਹੋਵੇ: ਸਿਰਫ਼ ਚੁਣੀਆਂ ਗਈਆਂ ਐਪਾਂ ਹੀ ਪ੍ਰੌਕਸੀ ਹੁੰਦੀਆਂ ਹਨ; ਜਦੋਂ ਸਮਰੱਥ ਨਾ ਹੋਵੇ: ਸਿਰਫ਼ ਅਣਚੁਣੀਆਂ ਐਪਾਂ ਹੀ ਪ੍ਰੌਕਸੀ ਹੁੰਦੀਆਂ ਹਨ';
}

// Path: RegionSettingsScreen
class _Translations$RegionSettingsScreen$pa extends Translations$RegionSettingsScreen$en {
	_Translations$RegionSettingsScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਦੇਸ਼ ਜਾਂ ਖੇਤਰ';
	@override String get Regions => 'ਸੁਝਾਅ: ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਮੌਜੂਦਾ ਦੇਸ਼ ਜਾਂ ਖੇਤਰ ਸਹੀ ਢੰਗ ਨਾਲ ਸੈੱਟ ਕਰੋ, ਨਹੀਂ ਤਾਂ ਇਹ ਨੈੱਟਵਰਕ ਡਾਇਵਰਸ਼ਨ ਸਮੱਸਿਆਵਾਂ ਦਾ ਕਾਰਨ ਬਣ ਸਕਦਾ ਹੈ';
}

// Path: ServerSelectScreen
class _Translations$ServerSelectScreen$pa extends Translations$ServerSelectScreen$en {
	_Translations$ServerSelectScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਸਰਵਰ ਚੁਣੋ';
	@override String get autoSelectServer => 'ਸਭ ਤੋਂ ਘੱਟ ਲੇਟੈਂਸੀ ਵਾਲਾ ਸਰਵਰ ਆਪਣੇ ਆਪ ਚੁਣੋ';
	@override String get recentUse => 'ਹਾਲ ਹੀ ਵਿੱਚ ਵਰਤੇ ਗਏ';
	@override String get myFav => 'ਮੇਰੇ ਪਸੰਦੀਦਾ';
	@override String selectLocal({required Object p}) => 'ਚੁਣਿਆ ਗਿਆ ਸਰਵਰ ਇੱਕ ਸਥਾਨਕ ਪਤਾ ਹੈ ਅਤੇ ਸ਼ਾਇਦ ਸਹੀ ਢੰਗ ਨਾਲ ਕੰਮ ਨਾ ਕਰੇ:${p}';
	@override String get selectRequireEnableIPv6 => 'ਚੁਣਿਆ ਗਿਆ ਸਰਵਰ ਇੱਕ IPv6 ਪਤਾ ਹੈ ਅਤੇ ਇਸ ਲਈ [IPv6 ਸਮਰੱਥ ਕਰੋ] ਦੀ ਲੋੜ ਹੈ';
	@override String get selectDisabled => 'ਇਹ ਸਰਵਰ ਅਸਮਰੱਥ ਕਰ ਦਿੱਤਾ ਗਿਆ ਹੈ';
	@override String get error404 => 'ਲੇਟੈਂਸੀ ਪਛਾਣ ਵਿੱਚ ਗਲਤੀ ਆਈ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਜਾਂਚ ਕਰੋ ਕਿ ਕੀ ਉਸੇ ਸਮੱਗਰੀ ਵਾਲੀ ਕੋਈ ਸੰਰਚਨਾ ਮੌਜੂਦ ਹੈ';
}

// Path: SettingsScreen
class _Translations$SettingsScreen$pa extends Translations$SettingsScreen$en {
	_Translations$SettingsScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get getTranffic => 'ਟ੍ਰੈਫਿਕ ਪ੍ਰਾਪਤ ਕਰੋ';
	@override String get tutorial => 'ਟਿਊਟੋਰਿਅਲ';
	@override String get commonlyUsedRulesets => 'ਆਮ ਤੌਰ \'ਤੇ ਵਰਤੇ ਜਾਣ ਵਾਲੇ ਨਿਯਮ ਸੈੱਟ';
	@override String get htmlBoard => 'ਆਨਲਾਈਨ ਪੈਨਲ';
	@override String get dnsLeakDetection => 'DNS ਲੀਕ ਪਛਾਣ';
	@override String get proxyLeakDetection => 'ਪ੍ਰੌਕਸੀ ਲੀਕ ਪਛਾਣ';
	@override String get speedTest => 'ਸਪੀਡ ਟੈਸਟ';
	@override String get rulesetDirectDownlad => 'ਨਿਯਮ ਸੈੱਟ ਸਿੱਧਾ ਡਾਊਨਲੋਡ';
	@override String get hideUnusedDiversionGroup => 'ਅਣਵਰਤੇ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਲੁਕਾਓ';
	@override String get disableISPDiversionGroup => '[${_root.meta.isp}] ${_root.meta.diversionRules} ਅਸਮਰੱਥ ਕਰੋ';
	@override String get portSettingRule => 'ਨਿਯਮ ਅਧਾਰਿਤ';
	@override String get portSettingDirectAll => 'ਸਾਰੇ ਸਿੱਧੇ';
	@override String get portSettingProxyAll => 'ਸਾਰੇ ਪ੍ਰੌਕਸੀ';
	@override String get portSettingControl => 'ਨਿਯੰਤਰਣ ਅਤੇ ਸਿੰਕ';
	@override String get portSettingCluster => 'ਕਲੱਸਟਰ ਸੇਵਾ';
	@override String get modifyPort => 'ਪੋਰਟ ਬਦਲੋ';
	@override String get modifyPortOccupied => 'ਪੋਰਟ ਵਿਅਸਤ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਹੋਰ ਪੋਰਟ ਵਰਤੋ';
	@override String get ipStrategyTips => 'ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ, ਕਿਰਪਾ ਕਰਕੇ ਪੁਸ਼ਟੀ ਕਰੋ ਕਿ ਤੁਹਾਡਾ ਨੈੱਟਵਰਕ IPv6 ਦਾ ਸਮਰਥਨ ਕਰਦਾ ਹੈ, ਨਹੀਂ ਤਾਂ ਕੁਝ ਟ੍ਰੈਫਿਕ ਆਮ ਵਾਂਗ ਪਹੁੰਚਯੋਗ ਨਹੀਂ ਹੋਵੇਗਾ.';
	@override String get tunAppendHttpProxy => 'VPN ਵਿੱਚ HTTP ਪ੍ਰੌਕਸੀ ਸ਼ਾਮਲ ਕਰੋ';
	@override String get tunAppendHttpProxyTips => 'ਕੁਝ ਐਪਾਂ ਵਰਚੁਅਲ NIC ਡਿਵਾਈਸ ਨੂੰ ਬਾਈਪਾਸ ਕਰਨਗੀਆਂ ਅਤੇ ਸਿੱਧੇ HTTP ਪ੍ਰੌਕਸੀ ਨਾਲ ਕਨੈਕਟ ਹੋਣਗੀਆਂ';
	@override String get tunAllowBypassHttpProxy => 'HTTP ਪ੍ਰੌਕਸੀ ਨੂੰ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String get tunAllowBypassHttpProxyDomain => 'ਡੋਮੇਨ ਜਿਨ੍ਹਾਂ ਨੂੰ HTTP ਪ੍ਰੌਕਸੀ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਹੈ';
	@override String get dnsEnableRule => 'DNS ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਸਮਰੱਥ ਕਰੋ';
	@override String get dnsEnableProxyResolveMode => '[${_root.meta.trafficProxy}] ਰੈਜ਼ੋਲੂਸ਼ਨ ਚੈਨਲ';
	@override String get dnsEnableClientSubnet => '[${_root.meta.trafficDirect}] ECS ਸਮਰੱਥ ਕਰੋ';
	@override String get dnsTestDomain => 'ਜਾਂਚ ਡੋਮੇਨ';
	@override String get dnsTestDomainInvalid => 'ਅਵੈਧ ਡੋਮੇਨ';
	@override String get dnsTypeOutbound => 'ਪ੍ਰੌਕਸੀ ਸਰਵਰ';
	@override String get dnsTypeDirect => _root.meta.trafficDirect;
	@override String get dnsTypeProxy => _root.meta.trafficProxy;
	@override String get dnsTypeResolver => 'DNS ਸਰਵਰ';
	@override String get dnsEnableRuleTips => 'ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਡੋਮੇਨ ਨਾਮ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਦੇ ਅਨੁਸਾਰ ਰੈਜ਼ੋਲੂਸ਼ਨ ਲਈ ਸੰਬੰਧਿਤ DNS ਸਰਵਰ ਦੀ ਚੋਣ ਕਰੇਗਾ';
	@override String get dnsEnableFakeIpTips => 'FakeIP ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਜੇਕਰ ਤੁਸੀਂ VPN ਤੋਂ ਡਿਸਕਨੈਕਟ ਕਰਦੇ ਹੋ, ਤਾਂ ਤੁਹਾਡੀ ਐਪ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਹੋ ਸਕਦੀ ਹੈ; ਇਸ ਵਿਸ਼ੇਸ਼ਤਾ ਲਈ [TUN ਮੋਡ] ਸਮਰੱਥ ਹੋਣਾ ਜ਼ਰੂਰੀ ਹੈ';
	@override String get dnsTypeOutboundTips => '[${_root.SettingsScreen.dnsTypeOutbound}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ';
	@override String get dnsTypeDirectTips => '[${_root.meta.trafficDirect}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ';
	@override String get dnsTypeProxyTips => '[${_root.meta.trafficProxy}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ';
	@override String get dnsTypeResolverTips => '[${_root.SettingsScreen.dnsTypeResolver}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ';
	@override String get dnsAutoSetServer => 'ਆਟੋ ਸਰਵਰ ਸੈੱਟਅੱਪ';
	@override String get dnsResetServer => 'ਸਰਵਰ ਰੀਸੈੱਟ ਕਰੋ';
	@override String get dnsEnableStaticIPForResolver => 'ਸਥਿਰ IP ਰੈਜ਼ੋਲੂਸ਼ਨ ਨੂੰ ਤਰਜੀਹ ਦਿਓ';
	@override String get dnsEnableStaticIPForResolverTips => 'ਰੈਜ਼ੋਲੂਸ਼ਨ ਦੌਰਾਨ DNS ਸਰਵਰ ਨੂੰ ਖੁਦ ਪ੍ਰਦੂਸ਼ਿਤ ਹੋਣ ਤੋਂ ਪ੍ਰਭਾਵਸ਼ਾਲੀ ਢੰਗ ਨਾਲ ਰੋਕੋ';
	@override String get inboundDomainResolve => 'ਆਉਣ ਵਾਲੇ ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰੋ';
	@override String get privateDirect => 'ਨਿੱਜੀ ਨੈੱਟਵਰਕ ਸਿੱਧਾ ਕਨੈਕਸ਼ਨ';
	@override String inboundDomainResolveTips({required Object p}) => 'ਕੁਝ ਡੋਮੇਨ ਨਾਮ ਜੋ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਨਾਲ ਸੰਰਚਿਤ ਨਹੀਂ ਹਨ, ਉਹਨਾਂ ਨੂੰ IP-ਅਧਾਰਿਤ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਨਾਲ ਮੇਲ ਖਾਣ ਤੋਂ ਪਹਿਲਾਂ ਹੱਲ ਕਰਨ ਦੀ ਲੋੜ ਹੁੰਦੀ ਹੈ; ਇਹ ਵਿਸ਼ੇਸ਼ਤਾ ਪ੍ਰੌਕਸੀ ਪੋਰਟ [${p}] \'ਤੇ ਆਉਣ ਵਾਲੀਆਂ ਬੇਨਤੀਆਂ ਨੂੰ ਪ੍ਰਭਾਵਿਤ ਕਰਦੀ ਹੈ';
	@override String get useRomoteRes => 'ਰਿਮੋਟ ਸਰੋਤ ਵਰਤੋ';
	@override String get autoAppendRegion => 'ਮੂਲ ਨਿਯਮ ਆਪਣੇ ਆਪ ਜੋੜੋ';
	@override String get autoSelect => 'ਆਟੋ ਚੋਣ';
	@override String get tailscaleCreateConfirm => 'Tailscale ਸੰਰਚਨਾ ਬਣਾਈਏ?\n\nਬਣਾਈ ਗਈ Tailscale ਸੰਰਚਨਾ VPN ਕਨੈਕਸ਼ਨ ਵੇਲੇ ਰੂਟਿੰਗ ਨਿਯਮ ਆਪਣੇ-ਆਪ ਜੋੜ ਦੇਵੇਗੀ\n"ip_cidr": \n[\n"100.64.0.0/10", \n"fd7a:115c:a1e0::/48"\n]';
	@override String get autoSelectServerIgnorePerProxyServer => '[Front/Chain] ਪ੍ਰੌਕਸੀ ਸਰਵਰਾਂ ਨੂੰ ਅਣਡਿੱਠ ਕਰੋ';
	@override String get autoSelectServerInterval => 'ਲੇਟੈਂਸੀ ਜਾਂਚ ਅੰਤਰਾਲ';
	@override String get autoSelectSelectedHealthCheckInterval => 'ਮੌਜੂਦਾ ਸਰਵਰ ਸਿਹਤ ਜਾਂਚ ਅੰਤਰਾਲ';
	@override String get autoSelectServerReTestIfNetworkUpdate => 'ਨੈੱਟਵਰਕ ਬਦਲਣ \'ਤੇ ਲੇਟੈਂਸੀ ਦੀ ਦੁਬਾਰਾ ਜਾਂਚ ਕਰੋ';
	@override String get autoSelectServerUpdateCurrentServerAfterManualUrltest => 'ਮੈਨੂਅਲ ਲੇਟੈਂਸੀ ਜਾਂਚ ਤੋਂ ਬਾਅਦ ਮੌਜੂਦਾ ਸਰਵਰ ਅੱਪਡੇਟ ਕਰੋ';
	@override String get autoSelectServerIntervalTips => 'ਸਮੇਂ ਦਾ ਅੰਤਰਾਲ ਜਿੰਨਾ ਛੋਟਾ ਹੋਵੇਗਾ, ਸਰਵਰ ਲੇਟੈਂਸੀ ਡੇਟਾ ਓਨਾ ਹੀ ਸਮੇਂ ਸਿਰ ਅੱਪਡੇਟ ਹੋਵੇਗਾ, ਜੋ ਵਧੇਰੇ ਸਰੋਤ ਵਰਤੇਗਾ ਅਤੇ ਵਧੇਰੇ ਬੈਟਰੀ ਖਪਤ ਕਰੇਗਾ';
	@override String get autoSelectSelectedHealthCheckIntervalTips => 'ਜੇਕਰ ਜਾਂਚ ਅਸਫਲ ਹੋ ਜਾਂਦੀ ਹੈ, ਤਾਂ ਸਰਵਰ ਬਦਲ ਦਿੱਤਾ ਜਾਂਦਾ ਹੈ; ਜੇਕਰ ਸਰਵਰ ਬਦਲਦੇ ਸਮੇਂ ਕੋਈ ਉਪਲਬਧ ਸਰਵਰ ਨਹੀਂ ਮਿਲਦਾ, ਤਾਂ ਸਮੂਹ ਦੁਬਾਰਾ ਲੇਟੈਂਸੀ ਦੀ ਜਾਂਚ ਕਰੇਗਾ';
	@override String get autoSelectServerFavFirst => '[ਮੇਰੇ ਪਸੰਦੀਦਾ] ਨੂੰ ਤਰਜੀਹ ਦਿਓ';
	@override String get autoSelectServerFavFirstTips => 'ਜੇਕਰ [ਮੇਰੇ ਪਸੰਦੀਦਾ] ਸੂਚੀ ਖਾਲੀ ਨਹੀਂ ਹੈ, ਤਾਂ [ਮੇਰੇ ਪਸੰਦੀਦਾ] ਵਿੱਚ ਮੌਜੂਦ ਸਰਵਰਾਂ ਦੀ ਵਰਤੋਂ ਕਰੋ';
	@override String get autoSelectServerFilter => 'ਅਵੈਧ ਸਰਵਰ ਫਿਲਟਰ ਕਰੋ';
	@override String autoSelectServerFilterTips({required Object p}) => 'ਅਸਫਲ ਹੋਣ ਵਾਲੀਆਂ ਸਰਵਰ ਲੇਟੈਂਸੀ ਜਾਂਚਾਂ ਨੂੰ ਫਿਲਟਰ ਕਰ ਦਿੱਤਾ ਜਾਵੇਗਾ; ਜੇਕਰ ਫਿਲਟਰ ਕਰਨ ਤੋਂ ਬਾਅਦ ਕੋਈ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ, ਤਾਂ ਇਸ ਦੀ ਬਜਾਏ ਪਹਿਲੇ [${p}] ਸਰਵਰ ਵਰਤੇ ਜਾਣਗੇ';
	@override String get autoSelectServerLimitedNum => 'ਸਰਵਰਾਂ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ ਗਿਣਤੀ';
	@override String get autoSelectServerLimitedNumTips => 'ਇਸ ਗਿਣਤੀ ਤੋਂ ਵੱਧ ਸਰਵਰਾਂ ਨੂੰ ਫਿਲਟਰ ਕਰ ਦਿੱਤਾ ਜਾਵੇਗਾ';
	@override String get numInvalid => 'ਅਵੈਧ ਗਿਣਤੀ';
	@override String get hideInvalidServer => 'ਅਵੈਧ ਸਰਵਰ ਲੁਕਾਓ';
	@override String get sortServer => 'ਸਰਵਰਾਂ ਦੀ ਛਾਂਟੀ';
	@override String get sortServerTips => 'ਲੇਟੈਂਸੀ ਦੇ ਅਨੁਸਾਰ ਘੱਟ ਤੋਂ ਵੱਧ ਤੱਕ ਛਾਂਟੀ ਕਰੋ';
	@override String get selectServerHideRecommand => '[ਸਿਫ਼ਾਰਸ਼ ਕੀਤੇ] ਲੁਕਾਓ';
	@override String get selectServerHideRecent => '[ਹਾਲ ਹੀ ਵਿੱਚ ਵਰਤੇ ਗਏ] ਲੁਕਾਓ';
	@override String get selectServerHideFav => '[ਮੇਰੇ ਪਸੰਦੀਦਾ] ਲੁਕਾਓ';
	@override String get homeScreen => 'ਹੋਮ ਸਕ੍ਰੀਨ';
	@override String get theme => 'ਥੀਮ';
	@override String get widgetsAlpha => 'ਵਿਜੇਟਸ ਪਾਰਦਰਸ਼ਤਾ';
	@override String get widgetsEmpty => 'ਕੋਈ ਵਿਜੇਟ ਉਪਲਬਧ ਨਹੀਂ ਹੈ';
	@override String get backgroundImage => 'ਬੈਕਗ੍ਰਾਊਂਡ ਚਿੱਤਰ';
	@override String get myLink => 'ਸ਼ਾਰਟਕੱਟ ਲਿੰਕ';
	@override String get autoConnectAfterLaunch => 'ਲੌਂਚ ਤੋਂ ਬਾਅਦ ਆਟੋ ਕਨੈਕਸ਼ਨ';
	@override String get autoConnectAtBoot => 'ਸਿਸਟਮ ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਆਟੋ ਕਨੈਕਸ਼ਨ';
	@override String get automationWhitelist => 'ਆਟੋਮੇਸ਼ਨ ਵ੍ਹਾਈਟਲਿਸਟ';
	@override String get autoConnectAtBootTips => 'ਸਿਸਟਮ ਸਮਰਥਨ ਲੋੜੀਂਦਾ ਹੈ; ਕੁਝ ਸਿਸਟਮਾਂ ਨੂੰ [ਆਟੋ-ਸਟਾਰਟ] ਸਮਰੱਥ ਕਰਨ ਦੀ ਵੀ ਲੋੜ ਹੋ ਸਕਦੀ ਹੈ.';
	@override String get hideAfterLaunch => 'ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਵਿੰਡੋ ਲੁਕਾਓ';
	@override String get autoSetSystemProxy => 'ਕਨੈਕਟ ਹੋਣ \'ਤੇ ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਆਪਣੇ ਆਪ ਸੈੱਟ ਕਰੋ';
	@override String get bypassSystemProxy => 'ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਨੂੰ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String get bypassSystemProxyDomain => 'ਡੋਮੇਨ ਨਾਮ ਜਿਨ੍ਹਾਂ ਨੂੰ ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਹੈ';
	@override String get disconnectWhenQuit => 'ਐਪ ਬੰਦ ਹੋਣ \'ਤੇ ਡਿਸਕਨੈਕਟ ਕਰੋ';
	@override String get autoAddToFirewall => 'ਫਾਇਰਵਾਲ ਨਿਯਮ ਆਪਣੇ ਆਪ ਜੋੜੋ';
	@override String get excludeFromRecent => '[ਹਾਲ ਹੀ ਦੇ ਕੰਮ] ਤੋਂ ਲੁਕਾਓ';
	@override String get wakeLock => 'ਵੇਕ ਲੌਕ';
	@override String get hideVpn => 'VPN ਆਈਕਨ ਲੁਕਾਓ';
	@override String get hideVpnTips => 'IPv6 ਸਮਰੱਥ ਕਰਨ ਨਾਲ ਇਹ ਵਿਸ਼ੇਸ਼ਤਾ ਅਸਫਲ ਹੋ ਜਾਵੇਗੀ';
	@override String get allowBypass => 'ਐਪਾਂ ਨੂੰ VPN ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String get overrideAndroidVPN => 'Android VPN ਨੂੰ ਓਵਰਰਾਈਡ ਕਰੋ';
	@override String get importSuccess => 'ਆਯਾਤ ਸਫਲ ਰਿਹਾ';
	@override String get rewriteConfirm => 'ਇਹ ਫ਼ਾਈਲ ਮੌਜੂਦਾ ਸਥਾਨਕ ਕੌਂਫਿਗਰੇਸ਼ਨ ਨੂੰ ਓਵਰਰਾਈਟ ਕਰ ਦੇਵੇਗੀ. ਕੀ ਤੁਸੀਂ ਜਾਰੀ ਰੱਖਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
	@override String get mergePerapp => 'ਸਥਾਨਕ [${_root.PerAppAndroidScreen.title}] ਸੂਚੀਆਂ ਨੂੰ ਮਰਜ ਕਰੋ';
	@override String get networkShare => 'ਨੈੱਟਵਰਕ ਸ਼ੇਅਰਿੰਗ';
	@override String get chainProxy => 'ਚੇਨ ਪ੍ਰੌਕਸੀ';
	@override String get frontProxy => 'Front/Chain ਪ੍ਰੌਕਸੀ';
	@override String frontProxyTips({required Object p}) => 'ਡੇਟਾ->Front/Chain ਪ੍ਰੌਕਸੀ ਸਰਵਰ [ਕਈ ਪ੍ਰੌਕਸੀ ਸਰਵਰ: ਉੱਪਰ ਤੋਂ ਹੇਠਾਂ]->ਪ੍ਰੌਕਸੀ ਸਰਵਰ [${p}]->ਟੀਚਾ ਸਰਵਰ';
	@override String postProxyTips({required Object p}) => 'ਡੇਟਾ->ਪ੍ਰੌਕਸੀ ਸਰਵਰ[${p}]->ਚੇਨ ਪ੍ਰੌਕਸੀ ਸਰਵਰ[ਕਈ ਪ੍ਰੌਕਸੀ ਸਰਵਰ: ਉੱਪਰ ਤੋਂ ਹੇਠਾਂ]->ਟਾਰਗੇਟ ਸਰਵਰ';
	@override String get allowOtherHostsConnect => 'ਹੋਰਾਂ ਨੂੰ ਕਨੈਕਟ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String allowOtherHostsConnectTips({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}';
	@override String get allowOtherHostsConnectWarn => 'ਸਿਸਟਮ ਦੀਆਂ ਸੀਮਾਵਾਂ ਕਾਰਨ, ਇਸਨੂੰ ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਉਹ ਐਪਲੀਕੇਸ਼ਨਾਂ ਜੋ ਨੈੱਟਵਰਕ ਤੱਕ ਪਹੁੰਚਣ ਲਈ http ਦੀ ਵਰਤੋਂ ਕਰਦੀਆਂ ਹਨ, ਸ਼ਾਇਦ ਨੈੱਟਵਰਕ ਨਾਲ ਠੀਕ ਤਰ੍ਹਾਂ ਕਨੈਕਟ ਨਾ ਹੋ ਸਕਣ.';
	@override String get tunAutoRoute => 'Auto Route';
	@override String get tunDefaultRoute => 'ਡਿਫਾਲਟ ਰੂਟ';
	@override String get tunAutoRedirect => 'Auto Redirect';
	@override String get tunStrictRoute => 'Strict Route';
	@override String get tunStrictRouteTips => 'ਜੇਕਰ ਸ਼ੇਅਰਿੰਗ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ ਹੋਰ ਲੋਕ ਇਸ ਡਿਵਾਈਸ ਤੱਕ ਨਹੀਂ ਪਹੁੰਚ ਸਕਦੇ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਇਸ ਸਵਿੱਚ ਨੂੰ ਬੰਦ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
	@override String get tunRouteExclude => 'ਰੂਟ ਬਾਹਰ ਕੱਢੋ';
	@override String get tunRouteExcludeTips => 'ਬਾਹਰ ਕੱਢੀਆਂ ਗਈਆਂ ਪਤਾ ਰੇਂਜਾਂ ਦਾ ਟ੍ਰੈਫ਼ਿਕ ਹੁਣ TUN ਵਿੱਚ ਦਾਖਲ ਨਹੀਂ ਹੋਵੇਗਾ';
	@override String get tunRouteExcludeMulticast => 'ਮਲਟੀਕਾਸਟ';
	@override String get tunRouteExcludeTUN => 'TUN';
	@override String get loopbackAddress => 'ਲੂਪਬੈਕ ਪਤਾ';
	@override String get enableCluster => 'Socks/Http ਪ੍ਰੌਕਸੀ ਕਲੱਸਟਰ ਸਮਰੱਥ ਕਰੋ';
	@override String get clusterAllowOtherHostsConnect => 'ਹੋਰਾਂ ਨੂੰ ਕਲੱਸਟਰ ਨਾਲ ਕਨੈਕਟ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String clusterAllowOtherHostsConnectTips({required Object ip, required Object port}) => 'http://${ip}:${port}/get_proxies';
	@override String get clusterAuth => 'ਪ੍ਰੌਕਸੀ ਕਲੱਸਟਰ ਪ੍ਰਮਾਣਿਕਤਾ';
	@override String get tunMode => 'TUN ਮੋਡ';
	@override String get tuni4Address => 'IP ਪਤਾ';
	@override String get tunModeTips => 'TUN ਮੋਡ ਸਿਸਟਮ ਦੇ ਸਾਰੇ ਟ੍ਰੈਫ਼ਿਕ ਨੂੰ ਸੰਭਾਲ ਲਵੇਗਾ [ਇਸ ਮੋਡ ਵਿੱਚ, ਤੁਸੀਂ ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਨੂੰ ਅਸਮਰੱਥ ਛੱਡ ਸਕਦੇ ਹੋ]';
	@override String get needRunAsAdmin => 'ਇਸ ਫੀਚਰ ਲਈ ਸਿਸਟਮ ਪ੍ਰਸ਼ਾਸਕ ਅਨੁਮਤੀ ਦੀ ਲੋੜ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਨੂੰ ਪ੍ਰਸ਼ਾਸਕ ਵਜੋਂ ਮੁੜ ਚਾਲੂ ਕਰੋ';
	@override String get tunStack => 'ਸਟੈਕ';
	@override String get tunHijackTips => 'ਬੰਦ ਕਰਨ ਤੋਂ ਬਾਅਦ, TUN ਤੋਂ DNS ਬੇਨਤੀਆਂ ਸਿੱਧੇ ਸੰਬੰਧਿਤ DNS ਸਰਵਰ \'ਤੇ ਭੇਜੀਆਂ ਜਾਣਗੀਆਂ';
	@override String get launchAtStartup => 'ਸਟਾਰਟਅੱਪ \'ਤੇ ਲਾਂਚ ਕਰੋ';
	@override String get quitWhenSwitchSystemUser => 'ਸਿਸਟਮ ਉਪਭੋਗਤਾ ਬਦਲਣ \'ਤੇ ਐਪ ਬੰਦ ਕਰੋ';
	@override String get handleScheme => 'ਸਿਸਟਮ ਸਕੀਮ ਕਾਲ';
	@override String get portableMode => 'ਪੋਰਟੇਬਲ ਮੋਡ';
	@override String get portableModeDisableTips => 'ਜੇਕਰ ਤੁਹਾਨੂੰ ਪੋਰਟੇਬਲ ਮੋਡ ਤੋਂ ਬਾਹਰ ਨਿਕਲਣ ਦੀ ਲੋੜ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ [karing] ਬੰਦ ਕਰੋ ਅਤੇ [karing.exe] ਵਾਲੀ ਡਾਇਰੈਕਟਰੀ ਵਿੱਚੋਂ [profiles] ਫੋਲਡਰ ਨੂੰ ਹੱਥੀਂ ਮਿਟਾ ਦਿਓ';
	@override String get accessibility => 'ਪਹੁੰਚਯੋਗਤਾ';
	@override String get handleKaringScheme => 'karing:// ਕਾਲ ਨੂੰ ਸੰਭਾਲੋ';
	@override String get handleClashScheme => 'clash:// ਕਾਲ ਨੂੰ ਸੰਭਾਲੋ';
	@override String get handleSingboxScheme => 'sing-box:// ਕਾਲ ਨੂੰ ਸੰਭਾਲੋ';
	@override String get alwayOnVPN => 'ਹਮੇਸ਼ਾ-ਚਾਲੂ ਕਨੈਕਸ਼ਨ';
	@override String get disconnectAfterSleep => 'ਸਿਸਟਮ ਸਲੀਪ ਤੋਂ ਬਾਅਦ ਡਿਸਕਨੈਕਟ ਕਰੋ';
	@override String get removeSystemVPNConfig => 'ਸਿਸਟਮ VPN ਕੌਂਫਿਗਰੇਸ਼ਨ ਮਿਟਾਓ';
	@override String get timeConnectOrDisconnect => 'ਨਿਰਧਾਰਤ ਕਨੈਕਟ/ਡਿਸਕਨੈਕਟ';
	@override String get timeConnectOrDisconnectTips => 'ਪ੍ਰਭਾਵੀ ਹੋਣ ਲਈ VPN ਦਾ ਕਨੈਕਟ ਹੋਣਾ ਲਾਜ਼ਮੀ ਹੈ; ਇਸਨੂੰ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ, [ਆਟੋਮੈਟਿਕ ਸਲੀਪ] ਅਸਮਰੱਥ ਹੋ ਜਾਵੇਗਾ';
	@override String timeConnectAndDisconnectInterval({required Object p}) => 'ਕਨੈਕਸ਼ਨ/ਡਿਸਕਨੈਕਸ਼ਨ ਅੰਤਰਾਲ ${p} ਮਿੰਟ ਤੋਂ ਘੱਟ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String get disableFontScaler => 'ਫ਼ੌਂਟ ਸਕੇਲਿੰਗ ਅਸਮਰੱਥ ਕਰੋ (ਮੁੜ-ਚਾਲੂ ਕਰਨ \'ਤੇ ਲਾਗੂ ਹੋਵੇਗਾ)';
	@override String get autoOrientation => 'ਸਕ੍ਰੀਨ ਦੇ ਨਾਲ ਘੁੰਮਾਓ';
	@override String get restartTakesEffect => 'ਮੁੜ-ਚਾਲੂ ਕਰਨ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ';
	@override String get reconnectTakesEffect => 'ਮੁੜ-ਕਨੈਕਟ ਕਰਨ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ';
	@override String get resetSettings => 'ਸੈਟਿੰਗਾਂ ਰੀਸੈਟ ਕਰੋ';
	@override String get cleanCache => 'ਕੈਸ਼ ਸਾਫ਼ ਕਰੋ';
	@override String get cleanCacheDone => 'ਸਫ਼ਾਈ ਪੂਰੀ ਹੋਈ';
	@override String get appleTestFlight => 'Apple TestFlight';
	@override String get appleAppStore => 'Apple AppStore';
	@override String hasNewVersion({required Object p}) => 'ਸੰਸਕਰਣ ${p} ਅੱਪਡੇਟ ਕਰੋ';
	@override String get follow => 'ਸਾਨੂੰ ਫਾਲੋ ਕਰੋ';
	@override String get contactUs => 'ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ';
	@override String get supportUs => 'ਸਾਡਾ ਸਮਰਥਨ ਕਰੋ';
	@override String get rateInApp => 'ਸਾਨੂੰ ਰੇਟ ਕਰੋ';
	@override String get rateInAppStore => 'AppStore \'ਤੇ ਸਾਨੂੰ ਰੇਟ ਕਰੋ';
}

// Path: UserAgreementScreen
class _Translations$UserAgreementScreen$pa extends Translations$UserAgreementScreen$en {
	_Translations$UserAgreementScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get privacyFirst => 'ਤੁਹਾਡੀ ਗੋਪਨੀਯਤਾ ਸਭ ਤੋਂ ਪਹਿਲਾਂ ਹੈ';
	@override String get agreeAndContinue => 'ਸਵੀਕਾਰ ਕਰੋ ਅਤੇ ਜਾਰੀ ਰੱਖੋ';
}

// Path: VersionUpdateScreen
class _Translations$VersionUpdateScreen$pa extends Translations$VersionUpdateScreen$en {
	_Translations$VersionUpdateScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String versionReady({required Object p}) => 'ਨਵਾਂ ਸੰਸਕਰਣ [${p}] ਤਿਆਰ ਹੈ';
	@override String get update => 'ਅੱਪਡੇਟ ਕਰਨ ਲਈ ਮੁੜ-ਚਾਲੂ ਕਰੋ';
	@override String get cancel => 'ਹੁਣੇ ਨਹੀਂ';
}

// Path: loginScreen
class _Translations$loginScreen$pa extends Translations$loginScreen$en {
	_Translations$loginScreen$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get provider => 'VPN ਸੇਵਾ ਪ੍ਰਦਾਤਾ';
	@override String get providerName => '${_root.loginScreen.provider} ਕੋਡ/ਉਪਨਾਮ/URL';
	@override String get providerNameRequired => 'ਕਿਰਪਾ ਕਰਕੇ ${_root.loginScreen.provider} ਕੋਡ/ਉਪਨਾਮ/URL ਦਰਜ ਕਰੋ';
	@override String get unsupportedProvider => 'ਅਸਮਰਥਿਤ ${_root.loginScreen.provider}';
	@override String get unsupportedProviderType => 'ਅਸਮਰਥਿਤ ${_root.loginScreen.provider} ਕਿਸਮ';
	@override String get unActivedProvider => 'ਪ੍ਰਦਾਤਾ ਬਾਈਂਡਿੰਗ ਫੀਚਰ ਸਰਗਰਮ ਨਹੀਂ ਹੈ';
	@override String providerLoginSupportRequired({required Object p}) => 'ਕੋਡ/ਉਪਨਾਮ ਲਈ ਆਪਣੇ ${_root.loginScreen.provider} ਨਾਲ ਸੰਪਰਕ ਕਰੋ\n${_root.loginScreen.provider} ਇੰਟੀਗ੍ਰੇਸ਼ਨ ਲਈ ਵੇਖੋ: ${p}';
	@override String get providerDisclaimer => 'ਅਸਵੀਕਰਨ: ${_root.loginScreen.provider} ਤੀਜੇ ਪੱਖ ਦੀ ਸੇਵਾ ਹੈ ਅਤੇ ਇਸ ਐਪ ਨਾਲ ਸੰਬੰਧਿਤ ਨਹੀਂ ਹੈ';
}

// Path: CommonWidget
class _Translations$CommonWidget$pa extends Translations$CommonWidget$en {
	_Translations$CommonWidget$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get diableAlwayOnVPN => 'ਜੇਕਰ [ਹਮੇਸ਼ਾ ਚਾਲੂ VPN] ਚਾਲੂ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ [ਹਮੇਸ਼ਾ ਚਾਲੂ VPN] ਬੰਦ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕਨੈਕਟ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
	@override String get resetPort => 'ਕਿਰਪਾ ਕਰਕੇ ਪੋਰਟ ਨੂੰ ਕਿਸੇ ਹੋਰ ਉਪਲਬਧ ਪੋਰਟ ਵਿੱਚ ਬਦਲੋ ਜਾਂ ਪੋਰਟ ਦੀ ਵਰਤੋਂ ਕਰ ਰਹੀ ਐਪਲੀਕੇਸ਼ਨ ਨੂੰ ਬੰਦ ਕਰੋ.';
}

// Path: main
class _Translations$main$pa extends Translations$main$en {
	_Translations$main$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$main$tray$pa tray = _Translations$main$tray$pa._(_root);
}

// Path: meta
class _Translations$meta$pa extends Translations$meta$en {
	_Translations$meta$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get enable => 'ਸਮਰੱਥ ਕਰੋ';
	@override String get disable => 'ਅਸਮਰੱਥ ਕਰੋ';
	@override String get bydefault => 'ਡਿਫਾਲਟ';
	@override String get filter => 'ਫ਼ਿਲਟਰ';
	@override String get filterMethod => 'ਫ਼ਿਲਟਰ ਵਿਧੀ';
	@override String get include => 'ਸ਼ਾਮਲ ਕਰੋ';
	@override String get exclude => 'ਬਾਹਰ ਕੱਢੋ';
	@override String get all => 'ਸਭ';
	@override String get prefer => 'ਤਰਜੀਹ ਦਿਓ';
	@override String get only => 'ਸਿਰਫ਼';
	@override String get open => 'ਖੋਲ੍ਹੋ';
	@override String get close => 'ਬੰਦ ਕਰੋ';
	@override String get quit => 'ਬਾਹਰ ਨਿਕਲੋ';
	@override String get add => 'ਜੋੜੋ';
	@override String get addSuccess => 'ਸਫਲਤਾਪੂਰਵਕ ਜੋੜਿਆ ਗਿਆ';
	@override String addFailed({required Object p}) => 'ਜੋੜਨਾ ਅਸਫਲ ਰਿਹਾ:${p}';
	@override String get remove => 'ਹਟਾਓ';
	@override String get removeConfirm => 'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';
	@override String get removed => 'ਮਿਟਾਇਆ ਗਿਆ';
	@override String get support => 'ਸਹਾਇਤਾ';
	@override String get edit => 'ਸੰਪਾਦਿਤ ਕਰੋ';
	@override String get view => 'ਵੇਖੋ';
	@override String get more => 'ਹੋਰ';
	@override String get tips => 'ਜਾਣਕਾਰੀ';
	@override String get selectAll => 'ਸਭ ਚੁਣੋ';
	@override String get copy => 'ਕਾਪੀ ਕਰੋ';
	@override String get paste => 'ਪੇਸਟ ਕਰੋ';
	@override String get cut => 'ਕੱਟੋ';
	@override String get save => 'ਸੰਭਾਲੋ';
	@override String get ok => 'ਠੀਕ ਹੈ';
	@override String get cancel => 'ਰੱਦ ਕਰੋ';
	@override String get announce => 'ਘੋਸ਼ਣਾ';
	@override String get feedback => 'ਫ਼ੀਡਬੈਕ';
	@override String get feedbackContent => 'ਫ਼ੀਡਬੈਕ ਸਮੱਗਰੀ';
	@override String get feedbackContentHit => 'ਲੋੜੀਂਦਾ, 500 ਅੱਖਰਾਂ ਤੱਕ';
	@override String get feedbackContentCannotEmpty => 'ਫ਼ੀਡਬੈਕ ਸਮੱਗਰੀ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦੀ';
	@override String get faq => 'FAQ';
	@override String get htmlTools => 'HTML ਟੂਲਸੈੱਟ';
	@override String get download => 'ਡਾਊਨਲੋਡ';
	@override String get upload => 'ਅੱਪਲੋਡ';
	@override String get downloadSpeed => 'ਡਾਊਨਲੋਡ ਗਤੀ';
	@override String get uploadSpeed => 'ਅੱਪਲੋਡ ਗਤੀ';
	@override String get loading => 'ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ...';
	@override String get convert => 'ਬਦਲੋ';
	@override String get check => 'ਜਾਂਚੋ';
	@override String get detect => 'ਪਤਾ ਲਗਾਓ';
	@override String get cache => 'ਕੈਸ਼';
	@override String get cacheLimit => 'ਕੈਸ਼ ਦੀ ਸੀਮਾ';
	@override String get days => 'ਦਿਨ';
	@override String get hours => 'ਘੰਟੇ';
	@override String get minutes => 'ਮਿੰਟ';
	@override String get seconds => 'ਸਕਿੰਟ';
	@override String get milliseconds => 'ਮਿਲੀਸਕਿੰਟ';
	@override String get tolerance => 'ਟੌਲਰੈਂਸ';
	@override String get dateTimePeriod => 'ਸਮਾਂ ਅਵਧੀ';
	@override String get protocol => 'ਪ੍ਰੋਟੋਕੋਲ';
	@override String get search => 'ਖੋਜੋ';
	@override String get custom => 'ਕਸਟਮ';
	@override String get inbound => 'ਇਨਬਾਊਂਡ';
	@override String get outbound => 'ਆਊਟਬਾਊਂਡ';
	@override String get destination => 'ਮੰਜ਼ਿਲ';
	@override String get outletIpByCurrentSelected => 'IP';
	@override String get outletIpByDirect => 'IP:${_root.outboundRuleMode.direct}';
	@override String get connect => 'ਕਨੈਕਟ ਕਰੋ';
	@override String get disconnect => 'ਡਿਸਕਨੈਕਟ ਕਰੋ';
	@override String get reconnect => 'ਮੁੜ-ਕਨੈਕਟ ਕਰੋ';
	@override String get connected => 'ਕਨੈਕਟ ਕੀਤਾ ਗਿਆ';
	@override String get disconnected => 'ਡਿਸਕਨੈਕਟ ਕੀਤਾ ਗਿਆ';
	@override String get connecting => 'ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ';
	@override String get connectTimeout => 'ਕਨੈਕਟ ਟਾਈਮਆਊਟ';
	@override String get timeout => 'ਟਾਈਮਆਊਟ';
	@override String get timeoutDuration => 'ਟਾਈਮਆਊਟ ਅਵਧੀ';
	@override String get runDuration => 'ਚੱਲਣ ਦੀ ਅਵਧੀ';
	@override String get latency => 'ਲੇਟੈਂਸੀ';
	@override String get latencyTest => 'ਲੇਟੈਂਸੀ ਜਾਂਚ';
	@override String get language => 'ਭਾਸ਼ਾ';
	@override String get next => 'ਅੱਗੇ';
	@override String get done => 'ਹੋ ਗਿਆ';
	@override String get apply => 'ਲਾਗੂ ਕਰੋ';
	@override String get refresh => 'ਰੀਫ੍ਰੈਸ਼ ਕਰੋ';
	@override String get retry => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ?';
	@override String get update => 'ਅੱਪਡੇਟ ਕਰੋ';
	@override String get updateInterval => 'ਅੱਪਡੇਟ ਅੰਤਰਾਲ';
	@override String get updateInterval5mTips => 'ਘੱਟੋ-ਘੱਟ: 5m';
	@override String updateFailed({required Object p}) => 'ਅੱਪਡੇਟ ਅਸਫਲ ਰਿਹਾ:${p}';
	@override String get samplingUnit => 'ਸੈਂਪਲਿੰਗ ਸਮਾਂ ਇਕਾਈ';
	@override String get queryResultCount => 'ਕੁਐਰੀ ਨਤੀਜਿਆਂ ਦੀ ਗਿਣਤੀ';
	@override String queryLimit({required Object p}) => '${p} ਡੇਟਾ ਤੱਕ ਦਿਖਾਓ';
	@override String get none => 'ਕੋਈ ਨਹੀਂ';
	@override String get start => 'ਸ਼ੁਰੂ ਕਰੋ';
	@override String get pause => 'ਰੋਕੋ';
	@override String get reset => 'ਰੀਸੈਟ ਕਰੋ';
	@override String get submit => 'ਜਮ੍ਹਾਂ ਕਰੋ';
	@override String get user => 'ਉਪਭੋਗਤਾ';
	@override String get account => 'ਖਾਤਾ';
	@override String get password => 'ਪਾਸਵਰਡ';
	@override String get decryptPasswordAES => 'AES ਡਿਕ੍ਰਿਪਸ਼ਨ ਪਾਸਵਰਡ';
	@override String get decryptPasswordAGE => 'AGE ਡਿਕ੍ਰਿਪਸ਼ਨ ਪਾਸਵਰਡ';
	@override String get preferOutboundDNS => 'ਨੋਡ ਡੋਮੇਨ ਨਾਂ ਹੱਲ ਕਰਨ ਲਈ ਕੌਂਫਿਗਰੇਸ਼ਨ ਵਿੱਚ ਦਿੱਤੇ DNS ਨੂੰ ਤਰਜੀਹ ਦਿਓ';
	@override String get required => 'ਲੋੜੀਂਦਾ';
	@override String get type => 'ਕਿਸਮ';
	@override String get path => 'ਮਾਰਗ';
	@override String get local => 'ਸਥਾਨਕ';
	@override String get remote => 'ਰਿਮੋਟ';
	@override String get other => 'ਹੋਰ';
	@override String get dns => 'DNS';
	@override String get url => 'URL';
	@override String get urlInvalid => 'ਅਵੈਧ URL';
	@override String get urlCannotEmpty => 'ਲਿੰਕ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String get urlTooLong => 'URL ਬਹੁਤ ਲੰਮਾ ਹੈ (>8182)';
	@override String get copyUrl => 'ਲਿੰਕ ਕਾਪੀ ਕਰੋ';
	@override String get openUrl => 'ਲਿੰਕ ਖੋਲ੍ਹੋ';
	@override String get shareUrl => 'ਲਿੰਕ ਸਾਂਝਾ ਕਰੋ';
	@override String get speedTestUrl => 'ਸਪੀਡ ਟੈਸਟ URL';
	@override String get tls => 'TLS';
	@override String get userAgent => 'UserAgent';
	@override String get staticIP => 'ਸਥਿਰ IP';
	@override String get staticIPTips => 'ਤੁਹਾਨੂੰ [TUN HijackDNS] ਜਾਂ [${_root.SettingsScreen.inboundDomainResolve}] ਨੂੰ ਸਮਰੱਥ ਕਰਨ ਦੀ ਲੋੜ ਹੈ.';
	@override String get isp => _root.loginScreen.provider;
	@override String get domainSuffix => 'ਡੋਮੇਨ ਪਿਛੇਤਰ';
	@override String get domain => 'ਡੋਮੇਨ';
	@override String get domainKeyword => 'ਡੋਮੇਨ ਕੀਵਰਡ';
	@override String get domainRegex => 'ਡੋਮੇਨ Regex';
	@override String get ip => 'IP';
	@override String get port => 'ਪੋਰਟ';
	@override String get portRange => 'ਪੋਰਟ ਰੇਂਜ';
	@override String get packageName => 'ऐप पैकेज ID';
	@override String get packageNameRegex => 'ਐਪ ਪੈਕੇਜ ID ਰੈਗੂਲਰ ਐਕਸਪ੍ਰੈਸ਼ਨ';
	@override String get processName => 'ਪ੍ਰਕਿਰਿਆ ਦਾ ਨਾਮ';
	@override String get processPath => 'ਪ੍ਰਕਿਰਿਆ ਮਾਰਗ';
	@override String get processDir => 'ਪ੍ਰਕਿਰਿਆ ਡਾਇਰੈਕਟਰੀ';
	@override String get systemProxy => 'ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ';
	@override String get percentage => 'ਪ੍ਰਤੀਸ਼ਤ';
	@override String get statistics => 'ਅੰਕੜੇ';
	@override String get statisticsAndAnalysis => 'ਅੰਕੜੇ ਅਤੇ ਵਿਸ਼ਲੇਸ਼ਣ';
	@override String get statisticsDataDesensitize => 'ਡੇਟਾ ਡੀਸੈਂਸੀਟਾਈਜ਼ੇਸ਼ਨ';
	@override String get statisticsDataDesensitizeTips => 'ਪ੍ਰਕਿਰਿਆ/ਪੈਕੇਜ ID/ਟਾਰਗੇਟ ਡੋਮੇਨ ਨਾਮ/ਟਾਰਗੇਟ IP ਆਦਿ ਨੂੰ * ਨਾਲ ਬਦਲਿਆ ਜਾਵੇਗਾ ਅਤੇ ਡੀਸੈਂਸੀਟਾਈਜ਼ੇਸ਼ਨ ਤੋਂ ਬਾਅਦ ਸੰਭਾਲਿਆ ਜਾਵੇਗਾ';
	@override String get records => 'ਰਿਕਾਰਡ';
	@override String get requestRecords => 'ਬੇਨਤੀ ਰਿਕਾਰਡ';
	@override String get netInterfaces => 'ਨੈੱਟਵਰਕ ਇੰਟਰਫੇਸ';
	@override String get netSpeed => 'ਗਤੀ';
	@override String get memoryTrendChart => 'ਮੈਮੋਰੀ ਟਰੈਂਡ ਚਾਰਟ';
	@override String get goroutinesTrendChart => 'GoRoutines ਟਰੈਂਡ ਚਾਰਟ';
	@override String get trafficTrendChart => 'ਟ੍ਰੈਫਿਕ ਟਰੈਂਡ ਚਾਰਟ';
	@override String get trafficDistributionChart => 'ਟ੍ਰੈਫਿਕ ਵੰਡ ਚਾਰਟ';
	@override String get connectionChart => 'ਕਨੈਕਸ਼ਨ ਟਰੈਂਡ ਚਾਰਟ';
	@override String get memoryChart => 'ਮੈਮੋਰੀ ਟਰੈਂਡ ਚਾਰਟ';
	@override String get trafficStatistics => 'ਟ੍ਰੈਫਿਕ ਅੰਕੜੇ';
	@override String get traffic => 'ਟ੍ਰੈਫਿਕ';
	@override String get trafficTotal => 'ਕੁੱਲ ਟ੍ਰੈਫਿਕ';
	@override String get trafficProxy => 'ਪ੍ਰੌਕਸੀ ਟ੍ਰੈਫਿਕ';
	@override String get trafficDirect => 'ਸਿੱਧਾ ਟ੍ਰੈਫਿਕ';
	@override String get website => 'ਵੈੱਬਸਾਈਟ';
	@override String get memory => 'ਮੈਮੋਰੀ';
	@override String get outboundMode => 'ਆਊਟਬਾਊਂਡ ਮੋਡ';
	@override String get rule => 'ਨਿਯਮ';
	@override String get global => 'ਗਲੋਬਲ';
	@override String get qrcode => 'QR ਕੋਡ';
	@override String get qrcodeTooLong => 'ਟੈਕਸਟ ਦਿਖਾਉਣ ਲਈ ਬਹੁਤ ਲੰਮਾ ਹੈ';
	@override String get qrcodeShare => 'QR ਕੋਡ ਸਾਂਝਾ ਕਰੋ';
	@override String get textToQrcode => 'ਟੈਕਸਟ ਤੋਂ QR ਕੋਡ';
	@override String get qrcodeScan => 'QR ਕੋਡ ਸਕੈਨ ਕਰੋ';
	@override String get qrcodeScanResult => 'ਸਕੈਨ ਨਤੀਜਾ';
	@override String get qrcodeScanFromImage => 'ਤਸਵੀਰ ਤੋਂ ਸਕੈਨ ਕਰੋ';
	@override String get qrcodeScanResultFailed => 'ਤਸਵੀਰ ਨੂੰ ਪਾਰਸ ਕਰਨ ਵਿੱਚ ਅਸਫਲ, ਕਿਰਪਾ ਕਰਕੇ ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਸਕ੍ਰੀਨਸ਼ਾਟ ਇੱਕ ਵੈਧ QR ਕੋਡ ਹੈ';
	@override String get qrcodeScanResultEmpty => 'ਸਕੈਨ ਨਤੀਜਾ ਖਾਲੀ ਹੈ';
	@override String get screenshot => 'ਸਕ੍ਰੀਨਸ਼ਾਟ';
	@override String get backupAndSync => 'ਬੈਕਅੱਪ ਅਤੇ ਸਿੰਕ';
	@override String get autoBackup => 'ਆਟੋ ਬੈਕਅੱਪ';
	@override String get noProfileGotAutoBackup => 'ਜੇਕਰ [${_root.meta.myProfiles}] ਵਰਗਾ ਡੇਟਾ ਗੁੰਮ ਹੋ ਜਾਂਦਾ ਹੈ, ਤਾਂ ਤੁਸੀਂ ਇਸਨੂੰ [${_root.meta.backupAndSync}-${_root.meta.autoBackup}] ਜਾਂ ਹੋਰ ਬੈਕਅੱਪ ਸਰੋਤਾਂ (ਜਿਵੇਂ iCloud ਜਾਂ Webdav ਆਦਿ) ਤੋਂ ਮੁੜ-ਬਹਾਲ ਕਰ ਸਕਦੇ ਹੋ';
	@override String get autoBackupAddProfile => 'ਪ੍ਰੋਫਾਈਲ ਜੋੜਨ ਤੋਂ ਬਾਅਦ';
	@override String get autoBackupRemoveProfile => 'ਪ੍ਰੋਫਾਈਲ ਮਿਟਾਉਣ ਤੋਂ ਬਾਅਦ';
	@override String get profile => 'ਪ੍ਰੋਫਾਈਲ';
	@override String get currentProfile => 'ਮੌਜੂਦਾ ਪ੍ਰੋਫਾਈਲ';
	@override String get importAndExport => 'ਆਯਾਤ ਅਤੇ ਨਿਰਯਾਤ';
	@override String get import => 'ਆਯਾਤ';
	@override String get importFromUrl => 'URL ਤੋਂ ਆਯਾਤ ਕਰੋ';
	@override String get export => 'ਨਿਰਯਾਤ';
	@override String get send => 'ਭੇਜੋ';
	@override String get receive => 'ਪ੍ਰਾਪਤ ਕਰੋ';
	@override String get sendConfirm => 'ਭੇਜਣ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ?';
	@override String get termOfUse => 'ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ';
	@override String get privacyPolicy => 'ਗੋਪਨੀਯਤਾ ਅਤੇ ਨੀਤੀ';
	@override String get about => 'ਬਾਰੇ';
	@override String get name => 'ਨਾਮ';
	@override String get version => 'ਸੰਸਕਰਣ';
	@override String get notice => 'ਸੂਚਨਾ';
	@override String appNotifyWithReason({required Object p, required Object p1}) => 'ਕਾਰਵਾਈ:${p}\nਕਾਰਨ:${p1}';
	@override String get sort => 'ਮੁੜ-ਕ੍ਰਮਬੱਧ ਕਰੋ';
	@override String get novice => 'ਨੌਸਿਖੀਆ ਮੋਡ';
	@override String get willCompleteAfterRebootInstall => 'ਸਿਸਟਮ ਐਕਸਟੈਂਸ਼ਨ ਦੀ ਇੰਸਟਾਲੇਸ਼ਨ ਪੂਰੀ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਡਿਵਾਈਸ ਮੁੜ-ਚਾਲੂ ਕਰੋ';
	@override String get willCompleteAfterRebootUninstall => 'ਸਿਸਟਮ ਐਕਸਟੈਂਸ਼ਨ ਦੀ ਅਨਇੰਸਟਾਲੇਸ਼ਨ ਪੂਰੀ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਡਿਵਾਈਸ ਮੁੜ-ਚਾਲੂ ਕਰੋ';
	@override String get requestNeedsUserApproval => '1. ਕਿਰਪਾ ਕਰਕੇ [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਗੋਪਨੀਯਤਾ ਅਤੇ ਸੁਰੱਖਿਆ] ਵਿੱਚ Karing ਨੂੰ ਸਿਸਟਮ ਐਕਸਟੈਂਸ਼ਨ ਇੰਸਟਾਲ ਕਰਨ ਦੀ [ਇਜਾਜ਼ਤ] ਦਿਓ\n2. [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਆਮ]-[ਲੌਗਇਨ ਆਈਟਮਾਂ ਅਤੇ ਐਕਸਟੈਂਸ਼ਨਾਂ]-[ਨੈੱਟਵਰਕ ਐਕਸਟੈਂਸ਼ਨ] ਵਿੱਚ [karingServiceSE] ਸਮਰੱਥ ਕਰੋ\nਪੂਰਾ ਹੋਣ ਤੋਂ ਬਾਅਦ ਮੁੜ ਕਨੈਕਟ ਕਰੋ\n3. [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਆਮ]-[ਲੌਗਇਨ ਆਈਟਮਾਂ ਅਤੇ ਐਕਸਟੈਂਸ਼ਨਾਂ]-[ਐਕਸਟੈਂਸ਼ਨਾਂ] ਵਿੱਚ [karingServiceSE] ਸਮਰੱਥ ਕਰੋ\nਪੂਰਾ ਹੋਣ ਤੋਂ ਬਾਅਦ ਮੁੜ ਕਨੈਕਟ ਕਰੋ';
	@override String get FullDiskAccessPermissionRequired => 'ਕਿਰਪਾ ਕਰਕੇ [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਗੋਪਨੀਯਤਾ ਅਤੇ ਸੁਰੱਖਿਆ]-[ਪੂਰੀ ਡਿਸਕ ਪਹੁੰਚ ਇਜਾਜ਼ਤ] ਵਿੱਚ [karingServiceSE] ਇਜਾਜ਼ਤ ਸਮਰੱਥ ਕਰੋ ਅਤੇ ਮੁੜ ਕਨੈਕਟ ਕਰੋ';
	@override String get tvMode => 'TV ਮੋਡ';
	@override String get recommended => 'ਸਿਫਾਰਸ਼ੀ';
	@override String innerError({required Object p}) => 'ਅੰਦਰੂਨੀ ਗਲਤੀ:${p}';
	@override String get logicOperation => 'ਲਾਜਿਕ ਕਾਰਵਾਈ';
	@override String get share => 'ਸਾਂਝਾ ਕਰੋ';
	@override String get candidateWord => 'ਸੰਭਾਵੀ ਸ਼ਬਦ';
	@override String get keywordOrRegx => 'ਕੀਵਰਡ/ਰੈਗੂਲਰ ਐਕਸਪ੍ਰੈਸ਼ਨ';
	@override String get matchAttribute => 'ਮੇਲ ਵਿਸ਼ੇਸ਼ਤਾ';
	@override String get importFromClipboard => 'ਕਲਿੱਪਬੋਰਡ ਤੋਂ ਆਯਾਤ ਕਰੋ';
	@override String get exportToClipboard => 'ਕਲਿੱਪਬੋਰਡ \'ਤੇ ਨਿਰਯਾਤ ਕਰੋ';
	@override String get server => 'ਸਰਵਰ';
	@override String get ads => 'ਇਸ਼ਤਿਹਾਰ';
	@override String get adsRemove => 'ਇਸ਼ਤਿਹਾਰ ਹਟਾਓ';
	@override String get donate => 'ਦਾਨ ਕਰੋ';
	@override String get diversion => 'ਡਾਇਵਰਸ਼ਨ';
	@override String get diversionRules => 'ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ';
	@override String get diversionCustomGroup => 'ਕਸਟਮ ਡਾਇਵਰਸ਼ਨ ਗਰੁੱਪ';
	@override String get circularDependency => 'ਚੱਕਰੀ ਨਿਰਭਰਤਾ';
	@override String get urlTestCustomGroup => 'ਕਸਟਮ ਆਟੋ ਚੋਣ';
	@override String get urlTestCustomGroupPreProxyWarn => 'ਧਿਆਨ ਦਿਓ: ਜੇਕਰ ਤੁਸੀਂ \'[${_root.meta.urlTestCustomGroup}]\' ਲਈ \'[${_root.SettingsScreen.frontProxy}]\' ਸੈੱਟ ਕਰਦੇ ਹੋ, ਤਾਂ ਮੂਲ \'[${_root.SettingsScreen.chainProxy}]\' ਵਿਸ਼ੇਸ਼ਤਾ ਉਪਲਬਧ ਨਹੀਂ ਰਹੇਗੀ ਅਤੇ ਆਉਣ ਵਾਲੇ ਸੰਸਕਰਣ ਵਿੱਚ ਹਟਾ ਦਿੱਤੀ ਜਾਵੇਗੀ';
	@override String get urlTestCustomGroupChainProxyDeprecated => 'ਮੂਲ \'[${_root.SettingsScreen.chainProxy}]\' ਵਿਸ਼ੇਸ਼ਤਾ ਆਉਣ ਵਾਲੇ ਸੰਸਕਰਣ ਵਿੱਚ ਹਟਾ ਦਿੱਤੀ ਜਾਵੇਗੀ. ਕਿਰਪਾ ਕਰਕੇ ਇਸ ਦੀ ਥਾਂ \'[${_root.meta.urlTestCustomGroup}]\' ਲਈ \'[${_root.SettingsScreen.frontProxy}]\' ਵਰਤੋ';
	@override String get setting => 'ਸੈਟਿੰਗਾਂ';
	@override String get iCloud => 'iCloud';
	@override String get appleTV => 'Apple TV';
	@override String get webdav => 'WebDAV';
	@override String get lanSync => 'LAN ਸਿੰਕ';
	@override String get lanSyncNotQuitTips => 'ਸਿੰਕ ਪੂਰਾ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਇੰਟਰਫੇਸ ਤੋਂ ਬਾਹਰ ਨਾ ਨਿਕਲੋ';
	@override String get deviceNoSpace => 'ਡਿਸਕ ਵਿੱਚ ਲੋੜੀਂਦੀ ਥਾਂ ਨਹੀਂ ਹੈ';
	@override String get hideSystemApp => 'ਸਿਸਟਮ ਐਪਾਂ ਲੁਕਾਓ';
	@override String get hideAppIcon => 'ਐਪ ਆਈਕਨ ਲੁਕਾਓ';
	@override String get hideDockIcon => 'ਡੌਕ ਆਈਕਨ ਲੁਕਾਓ';
	@override String get remark => 'ਟਿੱਪਣੀ';
	@override String get remarkExist => 'ਟਿੱਪਣੀ ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਹੋਰ ਨਾਮ ਵਰਤੋ';
	@override String get remarkCannotEmpty => 'ਟਿੱਪਣੀ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦੀ';
	@override String get remarkTooLong => 'ਟਿੱਪਣੀ ਵੱਧ ਤੋਂ ਵੱਧ 32 ਅੱਖਰਾਂ ਦੀ ਹੋ ਸਕਦੀ ਹੈ';
	@override String get openDir => 'ਫਾਈਲ ਡਾਇਰੈਕਟਰੀ ਖੋਲ੍ਹੋ';
	@override String get fileChoose => 'ਫਾਈਲ ਚੁਣੋ';
	@override String get filePathCannotEmpty => 'ਫਾਈਲ ਪਾਥ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String fileNotExist({required Object p}) => 'ਫਾਈਲ ਮੌਜੂਦ ਨਹੀਂ ਹੈ:${p}';
	@override String fileTypeInvalid({required Object p}) => 'ਅਵੈਧ ਫਾਈਲ ਕਿਸਮ:${p}';
	@override String get uwpExemption => 'UWP ਨੈੱਟਵਰਕ ਆਈਸੋਲੇਸ਼ਨ ਛੋਟਾਂ';
	@override String get rulesetGeoSite => 'GeoSite';
	@override String get rulesetGeoIp => 'GeoIP';
	@override String get rulesetAcl => 'ACL';
	@override String get getProfile => 'ਪ੍ਰੋਫਾਈਲ ਪ੍ਰਾਪਤ ਕਰੋ';
	@override String get addProfile => 'ਪ੍ਰੋਫਾਈਲ ਜੋੜੋ';
	@override String get myProfiles => 'ਮੇਰੀਆਂ ਪ੍ਰੋਫਾਈਲਾਂ';
	@override String get profileEdit => 'ਪ੍ਰੋਫਾਈਲ ਸੰਪਾਦਿਤ ਕਰੋ';
	@override String get profileEditUrlExist => 'URL ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਹੋਰ URL ਵਰਤੋ';
	@override String get profileEditReloadAfterProfileUpdate => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਤੋਂ ਬਾਅਦ ਮੁੜ-ਲੋਡ ਕਰੋ';
	@override String get profileEditTestLatencyAfterProfileUpdate => 'ਪ੍ਰੋਫਾਈਲ ਦੇ ਆਟੋਮੈਟਿਕ ਅੱਪਡੇਟ ਤੋਂ ਬਾਅਦ ਲੇਟੈਂਸੀ ਟੈਸਟ ਸ਼ੁਰੂ ਕਰੋ';
	@override String get profileEditTestLatencyAfterProfileUpdateTips => 'VPN ਕਨੈਕਟ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ, ਅਤੇ [ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਤੋਂ ਬਾਅਦ ਮੁੜ-ਲੋਡ ਕਰੋ] ਸਮਰੱਥ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ';
	@override String get profileEditTestLatencyAutoRemove => 'ਲੇਟੈਂਸੀ ਟੈਸਟ ਵਿੱਚ ਅਸਫਲ ਹੋਣ ਵਾਲੇ ਸਰਵਰਾਂ ਨੂੰ ਆਟੋਮੈਟਿਕ ਹਟਾਓ';
	@override String get profileEditTestLatencyAutoRemoveTips => 'ਵੱਧ ਤੋਂ ਵੱਧ 3 ਵਾਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
	@override String get profileImport => 'ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਆਯਾਤ ਕਰੋ';
	@override String get profileAddUrlOrContent => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ ਜੋੜੋ';
	@override String get profileExists => 'ਪ੍ਰੋਫਾਈਲ ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਵਾਰ-ਵਾਰ ਨਾ ਜੋੜੋ';
	@override String get profileUrlOrContent => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ/ਸਮੱਗਰੀ';
	@override String get profileUrlOrContentHit => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ/ਸਮੱਗਰੀ [ਲੋੜੀਂਦਾ] (Clash, V2ray (ਬੈਚ ਸਮਰਥਿਤ), Stash, Karing, Sing-box, Shadowsocks, Sub ਪ੍ਰੋਫਾਈਲ ਲਿੰਕਾਂ ਦਾ ਸਮਰਥਨ ਕਰਦਾ ਹੈ)';
	@override String get profileUrlOrContentCannotEmpty => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ';
	@override String profileAddFailedFormatException({required Object p}) => 'ਫਾਰਮੈਟ ਗਲਤ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਠੀਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਜੋੜੋ:${p}';
	@override String profileAddFailedThenDownloadAndImport({required Object p}) => 'ਜੋੜਨਾ ਅਸਫਲ ਰਿਹਾ: ${p}, ਕਿਰਪਾ ਕਰਕੇ [UserAgent] ਬਦਲ ਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਕੌਂਫਿਗਰੇਸ਼ਨ ਲਿੰਕ ਖੋਲ੍ਹਣ ਲਈ ਡਿਵਾਈਸ ਦੇ ਬਿਲਟ-ਇਨ ਬ੍ਰਾਊਜ਼ਰ ਦੀ ਵਰਤੋਂ ਕਰੋ ਅਤੇ ਬ੍ਰਾਊਜ਼ਰ ਦੁਆਰਾ ਡਾਊਨਲੋਡ ਕੀਤੀ ਕੌਂਫਿਗਰੇਸ਼ਨ ਫਾਈਲ ਨੂੰ ਇਸ ਐਪਲੀਕੇਸ਼ਨ ਵਿੱਚ ਆਯਾਤ ਕਰੋ';
	@override String profileAddFailedHandshakeException({required Object p}) => 'ਜੋੜਨਾ ਅਸਫਲ ਰਿਹਾ: ${p}, ਕਿਰਪਾ ਕਰਕੇ ਪ੍ਰੌਕਸੀ ਚਾਲੂ ਕਰੋ ਜਾਂ ਮੌਜੂਦਾ ਪ੍ਰੌਕਸੀ ਨੋਡ ਬਦਲ ਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ';
	@override String get profileAddParseFailed => 'ਪ੍ਰੋਫਾਈਲ ਪਾਰਸ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';
	@override String get profileAddNoServerAvaliable => 'ਕੋਈ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ. ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ ਜਾਂ ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਵੈਧ ਹੈ; ਜੇਕਰ ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ GitHub ਤੋਂ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਪੰਨੇ \'ਤੇ [Raw] ਬਟਨ ਤੋਂ ਲਿੰਕ ਪ੍ਰਾਪਤ ਕਰੋ';
	@override String get profileAddWrapSuccess => 'ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਬਣਾਈ ਗਈ, ਕਿਰਪਾ ਕਰਕੇ ਦੇਖਣ ਲਈ [${_root.meta.myProfiles}] \'ਤੇ ਜਾਓ';
	@override String get latencyErrorHintConnectionRefused => 'ਕੁਨੈਕਸ਼ਨ ਨੂੰ ਅਸਵੀਕਾਰ ਕਰ ਦਿੱਤਾ ਗਿਆ ਸੀ। ਸੰਬੰਧਿਤ ਪਤੇ ਅਤੇ ਪੋਰਟ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
	@override String get latencyErrorHintConnectionReset => 'ਕਨੈਕਸ਼ਨ ਵਿੱਚ ਵਿਘਨ ਪਿਆ ਸੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ; ਜੇ ਇਹ ਜਾਰੀ ਰਹਿੰਦਾ ਹੈ, ਤਾਂ ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ ਅਤੇ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
	@override String get latencyErrorHintConnectionClosed => 'ਟੈਸਟ ਪੂਰਾ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਕੁਨੈਕਸ਼ਨ ਬੰਦ ਹੋ ਗਿਆ। ਜੇ ਸਮੱਸਿਆ ਜਾਰੀ ਰਹਿੰਦੀ ਹੈ, ਤਾਂ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
	@override String get latencyErrorHintNetworkUnreachable => 'ਨੈੱਟਵਰਕ ਮੰਜ਼ਿਲ ਤੱਕ ਨਹੀਂ ਪਹੁੰਚ ਸਕਿਆ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintTimeout => 'ਟੈਸਟ ਵਿੱਚ ਬਹੁਤ ਜ਼ਿਆਦਾ ਸਮਾਂ ਲੱਗਿਆ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintDnsLookupFailed => 'ਕਿਸੇ ਨਾਮ ਨੂੰ ਹੱਲ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਆਪਣੀਆਂ ਇੰਟਰਨੈੱਟ ਅਤੇ DNS ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintDnsNoResponse => 'DNS ਸਰਵਰ ਨੇ ਸਮੇਂ ਸਿਰ ਜਵਾਬ ਨਹੀਂ ਦਿੱਤਾ। DNS ਸਰਵਰ ਅਤੇ ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintDnsServerError => 'DNS ਸਰਵਰ ਲੁੱਕਅੱਪ ਨੂੰ ਪੂਰਾ ਨਹੀਂ ਕਰ ਸਕਿਆ। ਆਪਣੀਆਂ DNS ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ ਜਾਂ ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintTlsHandshake => 'ਇੱਕ ਸੁਰੱਖਿਅਤ ਕਨੈਕਸ਼ਨ ਸਥਾਪਤ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਸੰਬੰਧਿਤ ਕਨੈਕਸ਼ਨ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ ਜਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
	@override String get latencyErrorHintCertExpired => 'ਸਰਟੀਫਿਕੇਟ ਆਪਣੀ ਵੈਧ ਅਵਧੀ ਤੋਂ ਬਾਹਰ ਹੈ। ਆਪਣੇ ਡਿਵਾਈਸ ਦੀ ਮਿਤੀ ਅਤੇ ਸਮਾਂ ਚੈੱਕ ਕਰੋ; ਜੇ ਇਹ ਸਹੀ ਹਨ, ਤਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
	@override String get latencyErrorHintCertNameMismatch => 'ਸਰਟੀਫਿਕੇਟ ਬੇਨਤੀ ਕੀਤੇ ਪਤੇ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ। ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਕੋਲੋਂ ਸੰਬੰਧਿਤ ਸਰਵਰ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ।';
	@override String get latencyErrorHintCertUntrusted => 'ਸਰਟੀਫਿਕੇਟ ਦੀ ਤਸਦੀਕ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ। ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
	@override String get latencyErrorHintHttpStatus => 'ਕਿਸੇ HTTP ਸੇਵਾ ਨੇ ਇੱਕ ਤਰੁੱਟੀ ਵਾਪਸ ਕੀਤੀ ਹੈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਕਿਸੇ ਹੋਰ ਟੈਸਟ URL ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintInvalidHttpResponse => 'ਜਵਾਬ ਵੈਧ HTTP ਨਹੀਂ ਸੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਟੈਸਟ URL ਅਤੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ।';
	@override String get latencyErrorHintTooManyRedirects => 'ਟੈਸਟ URL ਨੇ ਬਹੁਤ ਵਾਰ ਰੀਡਾਇਰੈਕਟ ਕੀਤਾ। ਟੈਸਟ URL ਦੀ ਜਾਂਚ ਕਰੋ ਜਾਂ ਇਸ ਨੂੰ ਬਦਲੋ।';
	@override String get latencyErrorHintCancelled => 'ਟੈਸਟ ਰੱਦ ਕਰ ਦਿੱਤਾ ਗਿਆ ਸੀ। ਜੇ ਲੋੜ ਹੋਵੇ ਤਾਂ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get latencyErrorHintUnknown => 'ਟੈਸਟ ਅਸਫਲ ਰਿਹਾ। ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਅਤੇ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
}

// Path: isp
class _Translations$isp$pa extends Translations$isp$en {
	_Translations$isp$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get bind => '[${_root.meta.isp}] ਨਾਲ ਜੋੜੋ ';
	@override String unbind({required Object p}) => 'ਅਨਬਾਈਂਡ[${p}]';
	@override String faq({required Object p}) => 'FAQ[${p}]';
	@override String customerService({required Object p}) => 'Telegram[${p}]';
	@override String follow({required Object p}) => 'ਫਾਲੋ ਕਰੋ[${p}]';
	@override String get invalidOrExpired => '[${_root.meta.isp}] ਅਵੈਧ ਜਾਂ ਮਿਆਦ ਪੁੱਗ ਗਈ';
}

// Path: permission
class _Translations$permission$pa extends Translations$permission$en {
	_Translations$permission$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get camera => 'ਕੈਮਰਾ';
	@override String get screen => 'ਸਕ੍ਰੀਨ ਰਿਕਾਰਡਿੰਗ';
	@override String get appQuery => 'ਐਪਲੀਕੇਸ਼ਨ ਸੂਚੀ ਪ੍ਰਾਪਤ ਕਰੋ';
	@override String request({required Object p}) => '[${p}] ਇਜਾਜ਼ਤ ਚਾਲੂ ਕਰੋ';
	@override String requestNeed({required Object p}) => 'ਕਿਰਪਾ ਕਰਕੇ [${p}] ਇਜਾਜ਼ਤ ਚਾਲੂ ਕਰੋ';
}

// Path: tls
class _Translations$tls$pa extends Translations$tls$en {
	_Translations$tls$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get insecure => 'ਸਰਟੀਫਿਕੇਟ ਤਸਦੀਕ ਛੱਡੋ';
	@override String get ignoreBadCertificate => 'ਸਰਟੀਫਿਕੇਟ ਦੀਆਂ ਗਲਤੀਆਂ ਨੂੰ ਅਣਡਿੱਠਾ ਕਰੋ';
	@override String get affectProtocolTips => 'vless, vmess, trojan';
	@override String get fragmentEnable => 'TLS ਫ੍ਰੈਗਮੈਂਟ ਸਮਰੱਥ ਕਰੋ';
	@override String get fragmentSize => 'TLS ਫ੍ਰੈਗਮੈਂਟ ਆਕਾਰ';
	@override String get fragmentSleep => 'TLS ਫ੍ਰੈਗਮੈਂਟ ਸਲੀਪ';
	@override String get mixedCaseSNIEnable => 'TLS ਮਿਕਸਡ SNI ਸਮਰੱਥ ਕਰੋ';
	@override String get paddingEnable => 'TLS ਪੈਡਿੰਗ ਸਮਰੱਥ ਕਰੋ';
	@override String get paddingSize => 'TLS ਪੈਡਿੰਗ ਆਕਾਰ';
}

// Path: outboundRuleMode
class _Translations$outboundRuleMode$pa extends Translations$outboundRuleMode$en {
	_Translations$outboundRuleMode$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get currentSelected => 'ਮੌਜੂਦਾ ਚੁਣਿਆ ਗਿਆ';
	@override String get urltest => 'ਆਟੋ ਚੋਣ';
	@override String get direct => 'ਸਿੱਧਾ';
	@override String get block => 'ਬਲਾਕ ਕਰੋ';
}

// Path: dnsProxyResolveMode
class _Translations$dnsProxyResolveMode$pa extends Translations$dnsProxyResolveMode$en {
	_Translations$dnsProxyResolveMode$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get proxy => _root.outboundRuleMode.currentSelected;
	@override String get direct => _root.outboundRuleMode.direct;
	@override String get fakeip => 'FakeIP';
}

// Path: proxyStrategy
class _Translations$proxyStrategy$pa extends Translations$proxyStrategy$en {
	_Translations$proxyStrategy$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get perferProxy => '${_root.meta.prefer} ${_root.outboundRuleMode.currentSelected}';
	@override String get perferDirect => '${_root.meta.prefer} ${_root.outboundRuleMode.direct}';
	@override String get onlyProxy => '${_root.meta.only} ${_root.outboundRuleMode.currentSelected}';
	@override String get onlyDirect => '${_root.meta.only} ${_root.outboundRuleMode.direct}';
}

// Path: reloadReason
class _Translations$reloadReason$pa extends Translations$reloadReason$en {
	_Translations$reloadReason$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get latencyTest => '${_root.meta.latencyTest}-${_root.meta.profileEditTestLatencyAutoRemove}';
	@override String get profileUpdate => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ';
}

// Path: theme
class _Translations$theme$pa extends Translations$theme$en {
	_Translations$theme$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get light => 'ਲਾਈਟ';
	@override String get dark => 'ਡਾਰਕ';
	@override String get auto => 'ਆਟੋ';
}

// Path: main.tray
class _Translations$main$tray$pa extends Translations$main$tray$en {
	_Translations$main$tray$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get menuOpen => 'ਖੋਲ੍ਹੋ';
	@override String get menuExit => 'ਬਾਹਰ ਨਿਕਲੋ';
}

/// The flat map containing all translations for locale <pa>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'AboutScreen.installRefer' => 'ਇੰਸਟਾਲੇਸ਼ਨ ਸਰੋਤ',
			'AboutScreen.installTime' => 'ਇੰਸਟਾਲੇਸ਼ਨ ਦਾ ਸਮਾਂ',
			'AboutScreen.versionChannel' => 'ਆਟੋ ਅੱਪਡੇਟ ਚੈਨਲ',
			'AboutScreen.checkByProxy' => 'ਸਿਰਫ਼ ਮੌਜੂਦਾ ਪ੍ਰੌਕਸੀ ਨੋਡ ਰਾਹੀਂ ਹੀ ਅੱਪਡੇਟਾਂ ਦੀ ਜਾਂਚ ਕਰੋ',
			'AboutScreen.autoDownloadPkg' => 'ਅੱਪਡੇਟ ਪੈਕੇਜ ਆਪਣੇ ਆਪ ਡਾਊਨਲੋਡ ਕਰੋ',
			'AboutScreen.disableAppImproveData' => 'ਐਪਲੀਕੇਸ਼ਨ ਸੁਧਾਰ ਡੇਟਾ',
			'AboutScreen.disableUAReportTip' => '[${_root.AboutScreen.disableAppImproveData}] ਨੂੰ ਸਮਰੱਥ ਕਰਨ ਨਾਲ ਸਾਨੂੰ ਉਤਪਾਦ ਦੀ ਸਥਿਰਤਾ ਅਤੇ ਵਰਤੋਂਯੋਗਤਾ ਨੂੰ ਬਿਹਤਰ ਬਣਾਉਣ ਵਿੱਚ ਮਦਦ ਮਿਲਦੀ ਹੈ; ਅਸੀਂ ਕੋਈ ਵੀ ਨਿੱਜੀ ਗੋਪਨੀਯਤਾ ਡੇਟਾ ਇਕੱਠਾ ਨਹੀਂ ਕਰਦੇ. ਇਸਨੂੰ ਅਸਮਰੱਥ ਕਰਨ ਨਾਲ ਐਪ ਕੋਈ ਵੀ ਡੇਟਾ ਇਕੱਠਾ ਨਹੀਂ ਕਰੇਗੀ.',
			'AboutScreen.devOptions' => 'ਡਿਵੈਲਪਰ ਵਿਕਲਪ',
			'AboutScreen.logLevel' => 'ਲੌਗ ਪੱਧਰ',
			'AboutScreen.viewFilsContent' => 'ਫਾਈਲਾਂ ਦੇਖੋ',
			'AboutScreen.enablePprof' => 'pprof ਸਮਰੱਥ ਕਰੋ',
			'AboutScreen.pprofPanel' => 'pprof ਪੈਨਲ',
			'AboutScreen.allowRemoteAccessPprof' => '${_root.AboutScreen.pprofPanel} ਤੱਕ ਰਿਮੋਟ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'AboutScreen.allowRemoteAccessHtmlBoard' => '${_root.SettingsScreen.htmlBoard} ਤੱਕ ਰਿਮੋਟ ਪਹੁੰਚ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'AboutScreen.useOriginalSBProfile' => 'ਮੂਲ sing-box ਪ੍ਰੋਫਾਈਲ ਵਰਤੋ',
			'BackupAndSyncWebdavScreen.webdavServerUrl' => 'ਸਰਵਰ URL',
			'BackupAndSyncWebdavScreen.webdavRequired' => 'ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'BackupAndSyncWebdavScreen.webdavLoginFailed' => 'ਲੌਗਇਨ ਅਸਫਲ ਰਿਹਾ:',
			'BackupAndSyncWebdavScreen.webdavListFailed' => 'ਫਾਈਲ ਸੂਚੀ ਪ੍ਰਾਪਤ ਕਰਨ ਵਿੱਚ ਅਸਫਲ:',
			'DiversionGroupCustomEditScreen.invalidDomain' => ({required Object p}) => 'ਅਵੈਧ [ਡੋਮੇਨ]:${p}',
			'DiversionGroupCustomEditScreen.invalidIpCidr' => ({required Object p}) => 'ਅਵੈਧ [IP Cidr]:${p}',
			'DiversionGroupCustomEditScreen.invalid' => ({required Object p0, required Object p}) => 'ਅਵੈਧ [${p0}]:${p}',
			'DiversionGroupCustomEditScreen.invalidRuleSet' => ({required Object p}) => 'ਅਵੈਧ [ਨਿਯਮ ਸੈੱਟ]:${p}, URL ਇੱਕ ਵੈਧ https URL ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ ਅਤੇ .srs ਐਕਸਟੈਂਸ਼ਨ ਵਾਲੀ ਬਾਈਨਰੀ ਫਾਈਲ ਹੋਣੀ ਚਾਹੀਦੀ ਹੈ',
			'DiversionGroupCustomEditScreen.invalidRuleSetBuildIn' => ({required Object p}) => 'ਅਵੈਧ [ਨਿਯਮ ਸੈੱਟ (ਬਿਲਟ-ਇਨ)]:${p}, ਫਾਰਮੈਟ geosite:xxx ਜਾਂ geoip:xxx ਜਾਂ acl:xxx ਹੈ, ਅਤੇ xxx ਇੱਕ ਵੈਧ ਨਿਯਮ ਦਾ ਨਾਮ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ',
			'DiversionGroupCustomEditScreen.invalidPackageId' => ({required Object p}) => 'ਅਵੈਧ [${_root.meta.packageName}]:${p}',
			'DiversionGroupCustomEditScreen.setDiversionRule' => 'ਸੁਝਾਅ: ਸੁਰੱਖਿਅਤ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਕਿਰਪਾ ਕਰਕੇ ਸੰਬੰਧਿਤ ਨਿਯਮ ਸੈੱਟ ਕਰਨ ਲਈ [${_root.meta.diversionRules}] \'ਤੇ ਜਾਓ, ਨਹੀਂ ਤਾਂ ਉਹ ਪ੍ਰਭਾਵੀ ਨਹੀਂ ਹੋਣਗੇ',
			'DiversionRuleDetectScreen.title' => 'ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਪਛਾਣ',
			'DiversionRuleDetectScreen.rule' => 'ਨਿਯਮ:',
			'DiversionRuleDetectScreen.outbound' => 'ਪ੍ਰੌਕਸੀ ਸਰਵਰ:',
			'DiversionRulesScreen.diversionRulesMatchTips' => 'ਸੁਝਾਅ: ਨਿਯਮਾਂ ਨੂੰ ਉੱਪਰ ਤੋਂ ਹੇਠਾਂ ਤੱਕ ਮਿਲਾਉਣ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ. ਜੇਕਰ ਕੋਈ ਨਿਯਮ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ, ਤਾਂ [final] ਵਰਤੋ',
			'DnsSettingsScreen.ispCanNotEmpty' => 'ISP ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'DnsSettingsScreen.urlCanNotEmpty' => 'URL ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'DnsSettingsScreen.error' => ({required Object p}) => 'ਅਸਮਰਥਿਤ ਕਿਸਮ:${p}',
			'DnsSettingsScreen.dnsDesc' => 'ਦੇਰੀ ਡੇਟਾ ਦਾ ਪਹਿਲਾ ਕਾਲਮ ਸਿੱਧੇ ਕਨੈਕਸ਼ਨ ਦੀ ਪੁੱਛਗਿੱਛ ਦੇਰੀ ਹੈ;\nਦੂਜਾ ਕਾਲਮ: ਜਦੋਂ [[ਪ੍ਰੌਕਸੀ ਟ੍ਰੈਫਿਕ]ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ DNS ਹੱਲ ਕਰੋ] ਸਮਰੱਥ ਹੁੰਦਾ ਹੈ, ਤਾਂ ਦੇਰੀ ਡੇਟਾ ਮੌਜੂਦਾ ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ ਭੇਜੀ ਗਈ ਪੁੱਛਗਿੱਛ ਦੇਰੀ ਹੁੰਦੀ ਹੈ; ਜਦੋਂ [[ਪ੍ਰੌਕਸੀ ਟ੍ਰੈਫਿਕ]ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ DNS ਹੱਲ ਕਰੋ] ਅਸਮਰੱਥ ਹੁੰਦਾ ਹੈ, ਤਾਂ ਦੇਰੀ ਡੇਟਾ ਸਿੱਧੇ ਕਨੈਕਸ਼ਨ ਦੀ ਪੁੱਛਗਿੱਛ ਦੇਰੀ ਹੁੰਦੀ ਹੈ',
			'FileContentViewerScreen.title' => 'ਫਾਈਲ ਸਮੱਗਰੀ ਦਰਸ਼ਕ',
			'FileContentViewerScreen.clearFileContent' => 'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਫਾਈਲ ਦੀ ਸਮੱਗਰੀ ਸਾਫ਼ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ?',
			'FileContentViewerScreen.clearFileContentTips' => 'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਦੀ ਸਮੱਗਰੀ ਸਾਫ਼ ਕਰਨਾ ਚਾਹੁੰਦੇ ਹੋ? ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਨੂੰ ਸਾਫ਼ ਕਰਨ ਨਾਲ ਡੇਟਾ ਦਾ ਨੁਕਸਾਨ ਜਾਂ ਐਪਲੀਕੇਸ਼ਨ ਦੇ ਅਸਧਾਰਨ ਕੰਮ ਹੋ ਸਕਦੇ ਹਨ, ਕਿਰਪਾ ਕਰਕੇ ਸਾਵਧਾਨੀ ਨਾਲ ਕੰਮ ਕਰੋ',
			'HomeScreen.invalidServer' => ({required Object p}) => '[${p}] ਹੁਣ ਵੈਧ ਨਹੀਂ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਸਰਵਰ ਮੁੜ ਚੁਣੋ',
			'HomeScreen.disabledServer' => ({required Object p}) => '[${p}] ਅਯੋਗ ਕੀਤਾ ਗਿਆ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਸਰਵਰ ਮੁੜ ਚੁਣੋ',
			'HomeScreen.expiredServer' => 'ਕੋਈ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ, ਪ੍ਰੋਫਾਈਲਾਂ ਦੀ ਮਿਆਦ ਪੁੱਗ ਗਈ ਹੋ ਸਕਦੀ ਹੈ ਜਾਂ ਅਸਮਰੱਥ ਹੋ ਸਕਦੀਆਂ ਹਨ',
			'HomeScreen.systemProxyTips' => ({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}',
			'HomeScreen.myLinkEmpty' => 'ਕਿਰਪਾ ਕਰਕੇ ਵਰਤਣ ਤੋਂ ਪਹਿਲਾਂ [ਸ਼ਾਰਟਕੱਟ ਲਿੰਕ] ਸੈੱਟ ਕਰੋ',
			'HomeScreen.tooMuchServers' => ({required Object p, required Object p1}) => 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਪ੍ਰੌਕਸੀ ਸਰਵਰ [${p}>${p1}], ਅਤੇ ਸਿਸਟਮ ਮੈਮੋਰੀ ਸੀਮਾਵਾਂ ਕਾਰਨ ਕਨੈਕਸ਼ਨ ਅਸਫਲ ਹੋ ਸਕਦਾ ਹੈ',
			'HomeScreen.tooMuchServers2' => ({required Object p, required Object p1}) => 'ਬਹੁਤ ਜ਼ਿਆਦਾ ਪ੍ਰੌਕਸੀ ਸਰਵਰ [${p}>${p1}] ਹੌਲੀ ਜਾਂ ਪਹੁੰਚ ਤੋਂ ਬਾਹਰ ਕਨੈਕਸ਼ਨਾਂ ਦਾ ਕਾਰਨ ਬਣ ਸਕਦੇ ਹਨ',
			'LaunchFailedScreen.invalidProcess' => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਅਵੈਧ ਪ੍ਰਕਿਰਿਆ ਨਾਮ], ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਨੂੰ ਕਿਸੇ ਵੱਖਰੀ ਡਾਇਰੈਕਟਰੀ ਵਿੱਚ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ',
			'LaunchFailedScreen.invalidProfile' => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਪ੍ਰੋਫਾਈਲ ਤੱਕ ਪਹੁੰਚਣ ਵਿੱਚ ਅਸਫਲ], ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ',
			'LaunchFailedScreen.invalidVersion' => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਅਵੈਧ ਸੰਸਕਰਣ], ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ',
			'LaunchFailedScreen.systemVersionLow' => 'ਐਪ ਸ਼ੁਰੂ ਹੋਣ ਵਿੱਚ ਅਸਫਲ ਰਹੀ [ਸਿਸਟਮ ਸੰਸਕਰਣ ਬਹੁਤ ਪੁਰਾਣਾ ਹੈ]',
			'LaunchFailedScreen.invalidInstallPath' => 'ਇੰਸਟਾਲੇਸ਼ਨ ਮਾਰਗ ਅਵੈਧ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਇੱਕ ਵੈਧ ਮਾਰਗ \'ਤੇ ਦੁਬਾਰਾ ਇੰਸਟਾਲ ਕਰੋ',
			'MyProfilesMergeScreen.profilesMerge' => 'ਪ੍ਰੋਫਾਈਲਾਂ ਮਿਲਾਓ',
			'MyProfilesMergeScreen.profilesMergeTarget' => 'ਟੀਚਾ ਪ੍ਰੋਫਾਈਲ',
			'MyProfilesMergeScreen.profilesMergeSource' => 'ਸਰੋਤ ਪ੍ਰੋਫਾਈਲਾਂ',
			'MyProfilesMergeScreen.profilesMergeTips' => 'ਸੁਝਾਅ: ਸਰੋਤ ਪ੍ਰੋਫਾਈਲਾਂ ਦਾ ਡਾਇਵਰਸ਼ਨ ਰੱਦ ਕਰ ਦਿੱਤਾ ਜਾਵੇਗਾ',
			'NetCheckScreen.title' => 'ਨੈੱਟਵਰਕ ਜਾਂਚ',
			'NetCheckScreen.warn' => 'ਨੋਟ: ਨੈੱਟਵਰਕ ਵਾਤਾਵਰਣ ਅਤੇ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਦੇ ਪ੍ਰਭਾਵ ਕਾਰਨ, ਜਾਂਚ ਦੇ ਨਤੀਜੇ ਅਸਲ ਨਤੀਜਿਆਂ ਦੇ ਪੂਰੀ ਤਰ੍ਹਾਂ ਬਰਾਬਰ ਨਹੀਂ ਹੁੰਦੇ.',
			'NetCheckScreen.invalidDomain' => 'ਅਵੈਧ ਡੋਮੇਨ ਨਾਮ',
			'NetCheckScreen.connectivity' => 'ਨੈੱਟਵਰਕ ਕਨੈਕਟੀਵਿਟੀ',
			'NetCheckScreen.connectivityTestIpv4AllFailed' => ({required Object p}) => 'Ipv4 ਕਨੈਕਸ਼ਨ ਜਾਂਚ [${p}] ਸਾਰੇ ਅਸਫਲ ਰਹੇ',
			'NetCheckScreen.connectivityTestIpv4Ok' => 'Ipv4 ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ',
			'NetCheckScreen.connectivityTestIpv6AllFailed' => ({required Object p}) => 'Ipv6 ਕਨੈਕਸ਼ਨ ਜਾਂਚ [${p}] ਸਾਰੇ ਅਸਫਲ ਰਹੇ, ਹੋ ਸਕਦਾ ਹੈ ਕਿ ਤੁਹਾਡਾ ਨੈੱਟਵਰਕ ipv6 ਦਾ ਸਮਰਥਨ ਨਾ ਕਰਦਾ ਹੋਵੇ',
			'NetCheckScreen.connectivityTestIpv6Ok' => 'Ipv6 ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ',
			'NetCheckScreen.connectivityTestOk' => 'ਨੈੱਟਵਰਕ ਇੰਟਰਨੈੱਟ ਨਾਲ ਜੁੜਿਆ ਹੋਇਆ ਹੈ',
			'NetCheckScreen.connectivityTestFailed' => 'ਨੈੱਟਵਰਕ ਅਜੇ ਇੰਟਰਨੈੱਟ ਨਾਲ ਨਹੀਂ ਜੁੜਿਆ ਹੋਇਆ ਹੈ',
			'NetCheckScreen.remoteRulesetsDownloadOk' => 'ਸਾਰੇ ਸਫਲਤਾਪੂਰਵਕ ਡਾਊਨਲੋਡ ਹੋ ਗਏ',
			'NetCheckScreen.remoteRulesetsDownloadNotOk' => 'ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ ਜਾਂ ਡਾਊਨਲੋਡ ਅਸਫਲ ਰਿਹਾ',
			'NetCheckScreen.outbound' => 'ਪ੍ਰੌਕਸੀ ਸਰਵਰ',
			'NetCheckScreen.outboundOk' => ({required Object p}) => '[${p}] ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ',
			'NetCheckScreen.outboundFailed' => ({required Object p1, required Object p2}) => '[${p1}] ਕਨੈਕਸ਼ਨ ਅਸਫਲ ਰਿਹਾ\nਗਲਤੀ:[${p2}]',
			'NetCheckScreen.dnsServer' => 'DNS ਸਰਵਰ',
			'NetCheckScreen.dnsOk' => ({required Object p1, required Object p2, required Object p3, required Object p4}) => '[${p1}]DNS ਪੁੱਛਗਿੱਛ ਸਫਲ ਰਹੀ\nDNS ਨਿਯਮ:[${p2}]\nਲੇਟੈਂਸੀ:[${p3} ms]\nਪਤਾ:[${p4}]',
			'NetCheckScreen.dnsFailed' => ({required Object p1, required Object p2, required Object p3}) => '[${p1}]DNS ਪੁੱਛਗਿੱਛ ਅਸਫਲ ਰਹੀ\nDNS ਨਿਯਮ:[${p2}]\nਗਲਤੀ:[${p3}]',
			'NetCheckScreen.host' => 'HTTP ਕਨੈਕਸ਼ਨ',
			'NetCheckScreen.hostConnection' => ({required Object p1, required Object p2, required Object p3}) => '[${p1}]\nਡਾਇਵਰਸ਼ਨ ਨਿਯਮ:[${p2}]\nਪ੍ਰੌਕਸੀ ਸਰਵਰ:[${p3}]',
			'NetCheckScreen.hostConnectionOk' => 'ਕਨੈਕਸ਼ਨ ਸਫਲ ਰਿਹਾ',
			'NetCheckScreen.hostConnectionFailed' => ({required Object p}) => 'ਕਨੈਕਸ਼ਨ ਅਸਫਲ ਰਿਹਾ:[${p}]',
			'NetConnectionsFilterScreen.hostIp' => 'ਡੋਮੇਨ/IP',
			'NetConnectionsFilterScreen.app' => 'ਐਪ',
			'NetConnectionsFilterScreen.rule' => 'ਨਿਯਮ',
			'NetConnectionsFilterScreen.chain' => 'ਆਊਟਬਾਊਂਡ',
			'NetConnectionsScreen.copyAsCSV' => 'CSV ਫਾਰਮੈਟ ਵਿੱਚ ਕਾਪੀ ਕੀਤਾ ਗਿਆ',
			'NetConnectionsScreen.selectType' => 'ਡਾਇਵਰਸ਼ਨ ਕਿਸਮ ਚੁਣੋ',
			'NetConnectionsScreen.loopbackWarning' => 'ਨੈੱਟਵਰਕ ਵਿੱਚ ਲੂਪਬੈਕ ਹੋ ਸਕਦਾ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਨੈੱਟਵਰਕ ਐਡਾਪਟਰ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ',
			'PerAppAndroidScreen.title' => 'ਪ੍ਰਤੀ-ਐਪ ਪ੍ਰੌਕਸੀ',
			'PerAppAndroidScreen.whiteListMode' => 'ਵ੍ਹਾਈਟਲਿਸਟ ਮੋਡ',
			'PerAppAndroidScreen.whiteListModeTip' => 'ਜਦੋਂ ਸਮਰੱਥ ਹੋਵੇ: ਸਿਰਫ਼ ਚੁਣੀਆਂ ਗਈਆਂ ਐਪਾਂ ਹੀ ਪ੍ਰੌਕਸੀ ਹੁੰਦੀਆਂ ਹਨ; ਜਦੋਂ ਸਮਰੱਥ ਨਾ ਹੋਵੇ: ਸਿਰਫ਼ ਅਣਚੁਣੀਆਂ ਐਪਾਂ ਹੀ ਪ੍ਰੌਕਸੀ ਹੁੰਦੀਆਂ ਹਨ',
			'RegionSettingsScreen.title' => 'ਦੇਸ਼ ਜਾਂ ਖੇਤਰ',
			'RegionSettingsScreen.Regions' => 'ਸੁਝਾਅ: ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਮੌਜੂਦਾ ਦੇਸ਼ ਜਾਂ ਖੇਤਰ ਸਹੀ ਢੰਗ ਨਾਲ ਸੈੱਟ ਕਰੋ, ਨਹੀਂ ਤਾਂ ਇਹ ਨੈੱਟਵਰਕ ਡਾਇਵਰਸ਼ਨ ਸਮੱਸਿਆਵਾਂ ਦਾ ਕਾਰਨ ਬਣ ਸਕਦਾ ਹੈ',
			'ServerSelectScreen.title' => 'ਸਰਵਰ ਚੁਣੋ',
			'ServerSelectScreen.autoSelectServer' => 'ਸਭ ਤੋਂ ਘੱਟ ਲੇਟੈਂਸੀ ਵਾਲਾ ਸਰਵਰ ਆਪਣੇ ਆਪ ਚੁਣੋ',
			'ServerSelectScreen.recentUse' => 'ਹਾਲ ਹੀ ਵਿੱਚ ਵਰਤੇ ਗਏ',
			'ServerSelectScreen.myFav' => 'ਮੇਰੇ ਪਸੰਦੀਦਾ',
			'ServerSelectScreen.selectLocal' => ({required Object p}) => 'ਚੁਣਿਆ ਗਿਆ ਸਰਵਰ ਇੱਕ ਸਥਾਨਕ ਪਤਾ ਹੈ ਅਤੇ ਸ਼ਾਇਦ ਸਹੀ ਢੰਗ ਨਾਲ ਕੰਮ ਨਾ ਕਰੇ:${p}',
			'ServerSelectScreen.selectRequireEnableIPv6' => 'ਚੁਣਿਆ ਗਿਆ ਸਰਵਰ ਇੱਕ IPv6 ਪਤਾ ਹੈ ਅਤੇ ਇਸ ਲਈ [IPv6 ਸਮਰੱਥ ਕਰੋ] ਦੀ ਲੋੜ ਹੈ',
			'ServerSelectScreen.selectDisabled' => 'ਇਹ ਸਰਵਰ ਅਸਮਰੱਥ ਕਰ ਦਿੱਤਾ ਗਿਆ ਹੈ',
			'ServerSelectScreen.error404' => 'ਲੇਟੈਂਸੀ ਪਛਾਣ ਵਿੱਚ ਗਲਤੀ ਆਈ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਜਾਂਚ ਕਰੋ ਕਿ ਕੀ ਉਸੇ ਸਮੱਗਰੀ ਵਾਲੀ ਕੋਈ ਸੰਰਚਨਾ ਮੌਜੂਦ ਹੈ',
			'SettingsScreen.getTranffic' => 'ਟ੍ਰੈਫਿਕ ਪ੍ਰਾਪਤ ਕਰੋ',
			'SettingsScreen.tutorial' => 'ਟਿਊਟੋਰਿਅਲ',
			'SettingsScreen.commonlyUsedRulesets' => 'ਆਮ ਤੌਰ \'ਤੇ ਵਰਤੇ ਜਾਣ ਵਾਲੇ ਨਿਯਮ ਸੈੱਟ',
			'SettingsScreen.htmlBoard' => 'ਆਨਲਾਈਨ ਪੈਨਲ',
			'SettingsScreen.dnsLeakDetection' => 'DNS ਲੀਕ ਪਛਾਣ',
			'SettingsScreen.proxyLeakDetection' => 'ਪ੍ਰੌਕਸੀ ਲੀਕ ਪਛਾਣ',
			'SettingsScreen.speedTest' => 'ਸਪੀਡ ਟੈਸਟ',
			'SettingsScreen.rulesetDirectDownlad' => 'ਨਿਯਮ ਸੈੱਟ ਸਿੱਧਾ ਡਾਊਨਲੋਡ',
			'SettingsScreen.hideUnusedDiversionGroup' => 'ਅਣਵਰਤੇ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਲੁਕਾਓ',
			'SettingsScreen.disableISPDiversionGroup' => '[${_root.meta.isp}] ${_root.meta.diversionRules} ਅਸਮਰੱਥ ਕਰੋ',
			'SettingsScreen.portSettingRule' => 'ਨਿਯਮ ਅਧਾਰਿਤ',
			'SettingsScreen.portSettingDirectAll' => 'ਸਾਰੇ ਸਿੱਧੇ',
			'SettingsScreen.portSettingProxyAll' => 'ਸਾਰੇ ਪ੍ਰੌਕਸੀ',
			'SettingsScreen.portSettingControl' => 'ਨਿਯੰਤਰਣ ਅਤੇ ਸਿੰਕ',
			'SettingsScreen.portSettingCluster' => 'ਕਲੱਸਟਰ ਸੇਵਾ',
			'SettingsScreen.modifyPort' => 'ਪੋਰਟ ਬਦਲੋ',
			'SettingsScreen.modifyPortOccupied' => 'ਪੋਰਟ ਵਿਅਸਤ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਹੋਰ ਪੋਰਟ ਵਰਤੋ',
			'SettingsScreen.ipStrategyTips' => 'ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ, ਕਿਰਪਾ ਕਰਕੇ ਪੁਸ਼ਟੀ ਕਰੋ ਕਿ ਤੁਹਾਡਾ ਨੈੱਟਵਰਕ IPv6 ਦਾ ਸਮਰਥਨ ਕਰਦਾ ਹੈ, ਨਹੀਂ ਤਾਂ ਕੁਝ ਟ੍ਰੈਫਿਕ ਆਮ ਵਾਂਗ ਪਹੁੰਚਯੋਗ ਨਹੀਂ ਹੋਵੇਗਾ.',
			'SettingsScreen.tunAppendHttpProxy' => 'VPN ਵਿੱਚ HTTP ਪ੍ਰੌਕਸੀ ਸ਼ਾਮਲ ਕਰੋ',
			'SettingsScreen.tunAppendHttpProxyTips' => 'ਕੁਝ ਐਪਾਂ ਵਰਚੁਅਲ NIC ਡਿਵਾਈਸ ਨੂੰ ਬਾਈਪਾਸ ਕਰਨਗੀਆਂ ਅਤੇ ਸਿੱਧੇ HTTP ਪ੍ਰੌਕਸੀ ਨਾਲ ਕਨੈਕਟ ਹੋਣਗੀਆਂ',
			'SettingsScreen.tunAllowBypassHttpProxy' => 'HTTP ਪ੍ਰੌਕਸੀ ਨੂੰ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'SettingsScreen.tunAllowBypassHttpProxyDomain' => 'ਡੋਮੇਨ ਜਿਨ੍ਹਾਂ ਨੂੰ HTTP ਪ੍ਰੌਕਸੀ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਹੈ',
			'SettingsScreen.dnsEnableRule' => 'DNS ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਸਮਰੱਥ ਕਰੋ',
			'SettingsScreen.dnsEnableProxyResolveMode' => '[${_root.meta.trafficProxy}] ਰੈਜ਼ੋਲੂਸ਼ਨ ਚੈਨਲ',
			'SettingsScreen.dnsEnableClientSubnet' => '[${_root.meta.trafficDirect}] ECS ਸਮਰੱਥ ਕਰੋ',
			'SettingsScreen.dnsTestDomain' => 'ਜਾਂਚ ਡੋਮੇਨ',
			'SettingsScreen.dnsTestDomainInvalid' => 'ਅਵੈਧ ਡੋਮੇਨ',
			'SettingsScreen.dnsTypeOutbound' => 'ਪ੍ਰੌਕਸੀ ਸਰਵਰ',
			'SettingsScreen.dnsTypeDirect' => _root.meta.trafficDirect,
			'SettingsScreen.dnsTypeProxy' => _root.meta.trafficProxy,
			'SettingsScreen.dnsTypeResolver' => 'DNS ਸਰਵਰ',
			'SettingsScreen.dnsEnableRuleTips' => 'ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਡੋਮੇਨ ਨਾਮ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਦੇ ਅਨੁਸਾਰ ਰੈਜ਼ੋਲੂਸ਼ਨ ਲਈ ਸੰਬੰਧਿਤ DNS ਸਰਵਰ ਦੀ ਚੋਣ ਕਰੇਗਾ',
			'SettingsScreen.dnsEnableFakeIpTips' => 'FakeIP ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਜੇਕਰ ਤੁਸੀਂ VPN ਤੋਂ ਡਿਸਕਨੈਕਟ ਕਰਦੇ ਹੋ, ਤਾਂ ਤੁਹਾਡੀ ਐਪ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਹੋ ਸਕਦੀ ਹੈ; ਇਸ ਵਿਸ਼ੇਸ਼ਤਾ ਲਈ [TUN ਮੋਡ] ਸਮਰੱਥ ਹੋਣਾ ਜ਼ਰੂਰੀ ਹੈ',
			'SettingsScreen.dnsTypeOutboundTips' => '[${_root.SettingsScreen.dnsTypeOutbound}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ',
			'SettingsScreen.dnsTypeDirectTips' => '[${_root.meta.trafficDirect}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ',
			'SettingsScreen.dnsTypeProxyTips' => '[${_root.meta.trafficProxy}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ',
			'SettingsScreen.dnsTypeResolverTips' => '[${_root.SettingsScreen.dnsTypeResolver}] ਲਈ ਡੋਮੇਨ ਨਾਮ ਰੈਜ਼ੋਲੂਸ਼ਨ',
			'SettingsScreen.dnsAutoSetServer' => 'ਆਟੋ ਸਰਵਰ ਸੈੱਟਅੱਪ',
			'SettingsScreen.dnsResetServer' => 'ਸਰਵਰ ਰੀਸੈੱਟ ਕਰੋ',
			'SettingsScreen.dnsEnableStaticIPForResolver' => 'ਸਥਿਰ IP ਰੈਜ਼ੋਲੂਸ਼ਨ ਨੂੰ ਤਰਜੀਹ ਦਿਓ',
			'SettingsScreen.dnsEnableStaticIPForResolverTips' => 'ਰੈਜ਼ੋਲੂਸ਼ਨ ਦੌਰਾਨ DNS ਸਰਵਰ ਨੂੰ ਖੁਦ ਪ੍ਰਦੂਸ਼ਿਤ ਹੋਣ ਤੋਂ ਪ੍ਰਭਾਵਸ਼ਾਲੀ ਢੰਗ ਨਾਲ ਰੋਕੋ',
			'SettingsScreen.inboundDomainResolve' => 'ਆਉਣ ਵਾਲੇ ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰੋ',
			'SettingsScreen.privateDirect' => 'ਨਿੱਜੀ ਨੈੱਟਵਰਕ ਸਿੱਧਾ ਕਨੈਕਸ਼ਨ',
			'SettingsScreen.inboundDomainResolveTips' => ({required Object p}) => 'ਕੁਝ ਡੋਮੇਨ ਨਾਮ ਜੋ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਨਾਲ ਸੰਰਚਿਤ ਨਹੀਂ ਹਨ, ਉਹਨਾਂ ਨੂੰ IP-ਅਧਾਰਿਤ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਨਾਲ ਮੇਲ ਖਾਣ ਤੋਂ ਪਹਿਲਾਂ ਹੱਲ ਕਰਨ ਦੀ ਲੋੜ ਹੁੰਦੀ ਹੈ; ਇਹ ਵਿਸ਼ੇਸ਼ਤਾ ਪ੍ਰੌਕਸੀ ਪੋਰਟ [${p}] \'ਤੇ ਆਉਣ ਵਾਲੀਆਂ ਬੇਨਤੀਆਂ ਨੂੰ ਪ੍ਰਭਾਵਿਤ ਕਰਦੀ ਹੈ',
			'SettingsScreen.useRomoteRes' => 'ਰਿਮੋਟ ਸਰੋਤ ਵਰਤੋ',
			'SettingsScreen.autoAppendRegion' => 'ਮੂਲ ਨਿਯਮ ਆਪਣੇ ਆਪ ਜੋੜੋ',
			'SettingsScreen.autoSelect' => 'ਆਟੋ ਚੋਣ',
			'SettingsScreen.tailscaleCreateConfirm' => 'Tailscale ਸੰਰਚਨਾ ਬਣਾਈਏ?\n\nਬਣਾਈ ਗਈ Tailscale ਸੰਰਚਨਾ VPN ਕਨੈਕਸ਼ਨ ਵੇਲੇ ਰੂਟਿੰਗ ਨਿਯਮ ਆਪਣੇ-ਆਪ ਜੋੜ ਦੇਵੇਗੀ\n"ip_cidr": \n[\n"100.64.0.0/10", \n"fd7a:115c:a1e0::/48"\n]',
			'SettingsScreen.autoSelectServerIgnorePerProxyServer' => '[Front/Chain] ਪ੍ਰੌਕਸੀ ਸਰਵਰਾਂ ਨੂੰ ਅਣਡਿੱਠ ਕਰੋ',
			'SettingsScreen.autoSelectServerInterval' => 'ਲੇਟੈਂਸੀ ਜਾਂਚ ਅੰਤਰਾਲ',
			'SettingsScreen.autoSelectSelectedHealthCheckInterval' => 'ਮੌਜੂਦਾ ਸਰਵਰ ਸਿਹਤ ਜਾਂਚ ਅੰਤਰਾਲ',
			'SettingsScreen.autoSelectServerReTestIfNetworkUpdate' => 'ਨੈੱਟਵਰਕ ਬਦਲਣ \'ਤੇ ਲੇਟੈਂਸੀ ਦੀ ਦੁਬਾਰਾ ਜਾਂਚ ਕਰੋ',
			'SettingsScreen.autoSelectServerUpdateCurrentServerAfterManualUrltest' => 'ਮੈਨੂਅਲ ਲੇਟੈਂਸੀ ਜਾਂਚ ਤੋਂ ਬਾਅਦ ਮੌਜੂਦਾ ਸਰਵਰ ਅੱਪਡੇਟ ਕਰੋ',
			'SettingsScreen.autoSelectServerIntervalTips' => 'ਸਮੇਂ ਦਾ ਅੰਤਰਾਲ ਜਿੰਨਾ ਛੋਟਾ ਹੋਵੇਗਾ, ਸਰਵਰ ਲੇਟੈਂਸੀ ਡੇਟਾ ਓਨਾ ਹੀ ਸਮੇਂ ਸਿਰ ਅੱਪਡੇਟ ਹੋਵੇਗਾ, ਜੋ ਵਧੇਰੇ ਸਰੋਤ ਵਰਤੇਗਾ ਅਤੇ ਵਧੇਰੇ ਬੈਟਰੀ ਖਪਤ ਕਰੇਗਾ',
			'SettingsScreen.autoSelectSelectedHealthCheckIntervalTips' => 'ਜੇਕਰ ਜਾਂਚ ਅਸਫਲ ਹੋ ਜਾਂਦੀ ਹੈ, ਤਾਂ ਸਰਵਰ ਬਦਲ ਦਿੱਤਾ ਜਾਂਦਾ ਹੈ; ਜੇਕਰ ਸਰਵਰ ਬਦਲਦੇ ਸਮੇਂ ਕੋਈ ਉਪਲਬਧ ਸਰਵਰ ਨਹੀਂ ਮਿਲਦਾ, ਤਾਂ ਸਮੂਹ ਦੁਬਾਰਾ ਲੇਟੈਂਸੀ ਦੀ ਜਾਂਚ ਕਰੇਗਾ',
			'SettingsScreen.autoSelectServerFavFirst' => '[ਮੇਰੇ ਪਸੰਦੀਦਾ] ਨੂੰ ਤਰਜੀਹ ਦਿਓ',
			'SettingsScreen.autoSelectServerFavFirstTips' => 'ਜੇਕਰ [ਮੇਰੇ ਪਸੰਦੀਦਾ] ਸੂਚੀ ਖਾਲੀ ਨਹੀਂ ਹੈ, ਤਾਂ [ਮੇਰੇ ਪਸੰਦੀਦਾ] ਵਿੱਚ ਮੌਜੂਦ ਸਰਵਰਾਂ ਦੀ ਵਰਤੋਂ ਕਰੋ',
			'SettingsScreen.autoSelectServerFilter' => 'ਅਵੈਧ ਸਰਵਰ ਫਿਲਟਰ ਕਰੋ',
			'SettingsScreen.autoSelectServerFilterTips' => ({required Object p}) => 'ਅਸਫਲ ਹੋਣ ਵਾਲੀਆਂ ਸਰਵਰ ਲੇਟੈਂਸੀ ਜਾਂਚਾਂ ਨੂੰ ਫਿਲਟਰ ਕਰ ਦਿੱਤਾ ਜਾਵੇਗਾ; ਜੇਕਰ ਫਿਲਟਰ ਕਰਨ ਤੋਂ ਬਾਅਦ ਕੋਈ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ, ਤਾਂ ਇਸ ਦੀ ਬਜਾਏ ਪਹਿਲੇ [${p}] ਸਰਵਰ ਵਰਤੇ ਜਾਣਗੇ',
			'SettingsScreen.autoSelectServerLimitedNum' => 'ਸਰਵਰਾਂ ਦੀ ਵੱਧ ਤੋਂ ਵੱਧ ਗਿਣਤੀ',
			'SettingsScreen.autoSelectServerLimitedNumTips' => 'ਇਸ ਗਿਣਤੀ ਤੋਂ ਵੱਧ ਸਰਵਰਾਂ ਨੂੰ ਫਿਲਟਰ ਕਰ ਦਿੱਤਾ ਜਾਵੇਗਾ',
			'SettingsScreen.numInvalid' => 'ਅਵੈਧ ਗਿਣਤੀ',
			'SettingsScreen.hideInvalidServer' => 'ਅਵੈਧ ਸਰਵਰ ਲੁਕਾਓ',
			'SettingsScreen.sortServer' => 'ਸਰਵਰਾਂ ਦੀ ਛਾਂਟੀ',
			'SettingsScreen.sortServerTips' => 'ਲੇਟੈਂਸੀ ਦੇ ਅਨੁਸਾਰ ਘੱਟ ਤੋਂ ਵੱਧ ਤੱਕ ਛਾਂਟੀ ਕਰੋ',
			'SettingsScreen.selectServerHideRecommand' => '[ਸਿਫ਼ਾਰਸ਼ ਕੀਤੇ] ਲੁਕਾਓ',
			'SettingsScreen.selectServerHideRecent' => '[ਹਾਲ ਹੀ ਵਿੱਚ ਵਰਤੇ ਗਏ] ਲੁਕਾਓ',
			'SettingsScreen.selectServerHideFav' => '[ਮੇਰੇ ਪਸੰਦੀਦਾ] ਲੁਕਾਓ',
			'SettingsScreen.homeScreen' => 'ਹੋਮ ਸਕ੍ਰੀਨ',
			'SettingsScreen.theme' => 'ਥੀਮ',
			'SettingsScreen.widgetsAlpha' => 'ਵਿਜੇਟਸ ਪਾਰਦਰਸ਼ਤਾ',
			'SettingsScreen.widgetsEmpty' => 'ਕੋਈ ਵਿਜੇਟ ਉਪਲਬਧ ਨਹੀਂ ਹੈ',
			'SettingsScreen.backgroundImage' => 'ਬੈਕਗ੍ਰਾਊਂਡ ਚਿੱਤਰ',
			'SettingsScreen.myLink' => 'ਸ਼ਾਰਟਕੱਟ ਲਿੰਕ',
			'SettingsScreen.autoConnectAfterLaunch' => 'ਲੌਂਚ ਤੋਂ ਬਾਅਦ ਆਟੋ ਕਨੈਕਸ਼ਨ',
			'SettingsScreen.autoConnectAtBoot' => 'ਸਿਸਟਮ ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਆਟੋ ਕਨੈਕਸ਼ਨ',
			'SettingsScreen.automationWhitelist' => 'ਆਟੋਮੇਸ਼ਨ ਵ੍ਹਾਈਟਲਿਸਟ',
			'SettingsScreen.autoConnectAtBootTips' => 'ਸਿਸਟਮ ਸਮਰਥਨ ਲੋੜੀਂਦਾ ਹੈ; ਕੁਝ ਸਿਸਟਮਾਂ ਨੂੰ [ਆਟੋ-ਸਟਾਰਟ] ਸਮਰੱਥ ਕਰਨ ਦੀ ਵੀ ਲੋੜ ਹੋ ਸਕਦੀ ਹੈ.',
			'SettingsScreen.hideAfterLaunch' => 'ਸ਼ੁਰੂ ਹੋਣ ਤੋਂ ਬਾਅਦ ਵਿੰਡੋ ਲੁਕਾਓ',
			'SettingsScreen.autoSetSystemProxy' => 'ਕਨੈਕਟ ਹੋਣ \'ਤੇ ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਆਪਣੇ ਆਪ ਸੈੱਟ ਕਰੋ',
			'SettingsScreen.bypassSystemProxy' => 'ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਨੂੰ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'SettingsScreen.bypassSystemProxyDomain' => 'ਡੋਮੇਨ ਨਾਮ ਜਿਨ੍ਹਾਂ ਨੂੰ ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਹੈ',
			'SettingsScreen.disconnectWhenQuit' => 'ਐਪ ਬੰਦ ਹੋਣ \'ਤੇ ਡਿਸਕਨੈਕਟ ਕਰੋ',
			'SettingsScreen.autoAddToFirewall' => 'ਫਾਇਰਵਾਲ ਨਿਯਮ ਆਪਣੇ ਆਪ ਜੋੜੋ',
			'SettingsScreen.excludeFromRecent' => '[ਹਾਲ ਹੀ ਦੇ ਕੰਮ] ਤੋਂ ਲੁਕਾਓ',
			'SettingsScreen.wakeLock' => 'ਵੇਕ ਲੌਕ',
			'SettingsScreen.hideVpn' => 'VPN ਆਈਕਨ ਲੁਕਾਓ',
			'SettingsScreen.hideVpnTips' => 'IPv6 ਸਮਰੱਥ ਕਰਨ ਨਾਲ ਇਹ ਵਿਸ਼ੇਸ਼ਤਾ ਅਸਫਲ ਹੋ ਜਾਵੇਗੀ',
			'SettingsScreen.allowBypass' => 'ਐਪਾਂ ਨੂੰ VPN ਬਾਈਪਾਸ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'SettingsScreen.overrideAndroidVPN' => 'Android VPN ਨੂੰ ਓਵਰਰਾਈਡ ਕਰੋ',
			'SettingsScreen.importSuccess' => 'ਆਯਾਤ ਸਫਲ ਰਿਹਾ',
			'SettingsScreen.rewriteConfirm' => 'ਇਹ ਫ਼ਾਈਲ ਮੌਜੂਦਾ ਸਥਾਨਕ ਕੌਂਫਿਗਰੇਸ਼ਨ ਨੂੰ ਓਵਰਰਾਈਟ ਕਰ ਦੇਵੇਗੀ. ਕੀ ਤੁਸੀਂ ਜਾਰੀ ਰੱਖਣਾ ਚਾਹੁੰਦੇ ਹੋ?',
			'SettingsScreen.mergePerapp' => 'ਸਥਾਨਕ [${_root.PerAppAndroidScreen.title}] ਸੂਚੀਆਂ ਨੂੰ ਮਰਜ ਕਰੋ',
			'SettingsScreen.networkShare' => 'ਨੈੱਟਵਰਕ ਸ਼ੇਅਰਿੰਗ',
			'SettingsScreen.chainProxy' => 'ਚੇਨ ਪ੍ਰੌਕਸੀ',
			'SettingsScreen.frontProxy' => 'Front/Chain ਪ੍ਰੌਕਸੀ',
			'SettingsScreen.frontProxyTips' => ({required Object p}) => 'ਡੇਟਾ->Front/Chain ਪ੍ਰੌਕਸੀ ਸਰਵਰ [ਕਈ ਪ੍ਰੌਕਸੀ ਸਰਵਰ: ਉੱਪਰ ਤੋਂ ਹੇਠਾਂ]->ਪ੍ਰੌਕਸੀ ਸਰਵਰ [${p}]->ਟੀਚਾ ਸਰਵਰ',
			'SettingsScreen.postProxyTips' => ({required Object p}) => 'ਡੇਟਾ->ਪ੍ਰੌਕਸੀ ਸਰਵਰ[${p}]->ਚੇਨ ਪ੍ਰੌਕਸੀ ਸਰਵਰ[ਕਈ ਪ੍ਰੌਕਸੀ ਸਰਵਰ: ਉੱਪਰ ਤੋਂ ਹੇਠਾਂ]->ਟਾਰਗੇਟ ਸਰਵਰ',
			'SettingsScreen.allowOtherHostsConnect' => 'ਹੋਰਾਂ ਨੂੰ ਕਨੈਕਟ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'SettingsScreen.allowOtherHostsConnectTips' => ({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}',
			'SettingsScreen.allowOtherHostsConnectWarn' => 'ਸਿਸਟਮ ਦੀਆਂ ਸੀਮਾਵਾਂ ਕਾਰਨ, ਇਸਨੂੰ ਸਮਰੱਥ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਇਸ ਡਿਵਾਈਸ \'ਤੇ ਉਹ ਐਪਲੀਕੇਸ਼ਨਾਂ ਜੋ ਨੈੱਟਵਰਕ ਤੱਕ ਪਹੁੰਚਣ ਲਈ http ਦੀ ਵਰਤੋਂ ਕਰਦੀਆਂ ਹਨ, ਸ਼ਾਇਦ ਨੈੱਟਵਰਕ ਨਾਲ ਠੀਕ ਤਰ੍ਹਾਂ ਕਨੈਕਟ ਨਾ ਹੋ ਸਕਣ.',
			'SettingsScreen.tunAutoRoute' => 'Auto Route',
			'SettingsScreen.tunDefaultRoute' => 'ਡਿਫਾਲਟ ਰੂਟ',
			'SettingsScreen.tunAutoRedirect' => 'Auto Redirect',
			'SettingsScreen.tunStrictRoute' => 'Strict Route',
			'SettingsScreen.tunStrictRouteTips' => 'ਜੇਕਰ ਸ਼ੇਅਰਿੰਗ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ ਹੋਰ ਲੋਕ ਇਸ ਡਿਵਾਈਸ ਤੱਕ ਨਹੀਂ ਪਹੁੰਚ ਸਕਦੇ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਇਸ ਸਵਿੱਚ ਨੂੰ ਬੰਦ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
			'SettingsScreen.tunRouteExclude' => 'ਰੂਟ ਬਾਹਰ ਕੱਢੋ',
			'SettingsScreen.tunRouteExcludeTips' => 'ਬਾਹਰ ਕੱਢੀਆਂ ਗਈਆਂ ਪਤਾ ਰੇਂਜਾਂ ਦਾ ਟ੍ਰੈਫ਼ਿਕ ਹੁਣ TUN ਵਿੱਚ ਦਾਖਲ ਨਹੀਂ ਹੋਵੇਗਾ',
			'SettingsScreen.tunRouteExcludeMulticast' => 'ਮਲਟੀਕਾਸਟ',
			'SettingsScreen.tunRouteExcludeTUN' => 'TUN',
			'SettingsScreen.loopbackAddress' => 'ਲੂਪਬੈਕ ਪਤਾ',
			'SettingsScreen.enableCluster' => 'Socks/Http ਪ੍ਰੌਕਸੀ ਕਲੱਸਟਰ ਸਮਰੱਥ ਕਰੋ',
			'SettingsScreen.clusterAllowOtherHostsConnect' => 'ਹੋਰਾਂ ਨੂੰ ਕਲੱਸਟਰ ਨਾਲ ਕਨੈਕਟ ਕਰਨ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'SettingsScreen.clusterAllowOtherHostsConnectTips' => ({required Object ip, required Object port}) => 'http://${ip}:${port}/get_proxies',
			'SettingsScreen.clusterAuth' => 'ਪ੍ਰੌਕਸੀ ਕਲੱਸਟਰ ਪ੍ਰਮਾਣਿਕਤਾ',
			'SettingsScreen.tunMode' => 'TUN ਮੋਡ',
			'SettingsScreen.tuni4Address' => 'IP ਪਤਾ',
			'SettingsScreen.tunModeTips' => 'TUN ਮੋਡ ਸਿਸਟਮ ਦੇ ਸਾਰੇ ਟ੍ਰੈਫ਼ਿਕ ਨੂੰ ਸੰਭਾਲ ਲਵੇਗਾ [ਇਸ ਮੋਡ ਵਿੱਚ, ਤੁਸੀਂ ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ ਨੂੰ ਅਸਮਰੱਥ ਛੱਡ ਸਕਦੇ ਹੋ]',
			'SettingsScreen.needRunAsAdmin' => 'ਇਸ ਫੀਚਰ ਲਈ ਸਿਸਟਮ ਪ੍ਰਸ਼ਾਸਕ ਅਨੁਮਤੀ ਦੀ ਲੋੜ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਐਪ ਨੂੰ ਪ੍ਰਸ਼ਾਸਕ ਵਜੋਂ ਮੁੜ ਚਾਲੂ ਕਰੋ',
			'SettingsScreen.tunStack' => 'ਸਟੈਕ',
			'SettingsScreen.tunHijackTips' => 'ਬੰਦ ਕਰਨ ਤੋਂ ਬਾਅਦ, TUN ਤੋਂ DNS ਬੇਨਤੀਆਂ ਸਿੱਧੇ ਸੰਬੰਧਿਤ DNS ਸਰਵਰ \'ਤੇ ਭੇਜੀਆਂ ਜਾਣਗੀਆਂ',
			'SettingsScreen.launchAtStartup' => 'ਸਟਾਰਟਅੱਪ \'ਤੇ ਲਾਂਚ ਕਰੋ',
			'SettingsScreen.quitWhenSwitchSystemUser' => 'ਸਿਸਟਮ ਉਪਭੋਗਤਾ ਬਦਲਣ \'ਤੇ ਐਪ ਬੰਦ ਕਰੋ',
			'SettingsScreen.handleScheme' => 'ਸਿਸਟਮ ਸਕੀਮ ਕਾਲ',
			'SettingsScreen.portableMode' => 'ਪੋਰਟੇਬਲ ਮੋਡ',
			'SettingsScreen.portableModeDisableTips' => 'ਜੇਕਰ ਤੁਹਾਨੂੰ ਪੋਰਟੇਬਲ ਮੋਡ ਤੋਂ ਬਾਹਰ ਨਿਕਲਣ ਦੀ ਲੋੜ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ [karing] ਬੰਦ ਕਰੋ ਅਤੇ [karing.exe] ਵਾਲੀ ਡਾਇਰੈਕਟਰੀ ਵਿੱਚੋਂ [profiles] ਫੋਲਡਰ ਨੂੰ ਹੱਥੀਂ ਮਿਟਾ ਦਿਓ',
			'SettingsScreen.accessibility' => 'ਪਹੁੰਚਯੋਗਤਾ',
			'SettingsScreen.handleKaringScheme' => 'karing:// ਕਾਲ ਨੂੰ ਸੰਭਾਲੋ',
			'SettingsScreen.handleClashScheme' => 'clash:// ਕਾਲ ਨੂੰ ਸੰਭਾਲੋ',
			'SettingsScreen.handleSingboxScheme' => 'sing-box:// ਕਾਲ ਨੂੰ ਸੰਭਾਲੋ',
			'SettingsScreen.alwayOnVPN' => 'ਹਮੇਸ਼ਾ-ਚਾਲੂ ਕਨੈਕਸ਼ਨ',
			'SettingsScreen.disconnectAfterSleep' => 'ਸਿਸਟਮ ਸਲੀਪ ਤੋਂ ਬਾਅਦ ਡਿਸਕਨੈਕਟ ਕਰੋ',
			'SettingsScreen.removeSystemVPNConfig' => 'ਸਿਸਟਮ VPN ਕੌਂਫਿਗਰੇਸ਼ਨ ਮਿਟਾਓ',
			'SettingsScreen.timeConnectOrDisconnect' => 'ਨਿਰਧਾਰਤ ਕਨੈਕਟ/ਡਿਸਕਨੈਕਟ',
			'SettingsScreen.timeConnectOrDisconnectTips' => 'ਪ੍ਰਭਾਵੀ ਹੋਣ ਲਈ VPN ਦਾ ਕਨੈਕਟ ਹੋਣਾ ਲਾਜ਼ਮੀ ਹੈ; ਇਸਨੂੰ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ, [ਆਟੋਮੈਟਿਕ ਸਲੀਪ] ਅਸਮਰੱਥ ਹੋ ਜਾਵੇਗਾ',
			'SettingsScreen.timeConnectAndDisconnectInterval' => ({required Object p}) => 'ਕਨੈਕਸ਼ਨ/ਡਿਸਕਨੈਕਸ਼ਨ ਅੰਤਰਾਲ ${p} ਮਿੰਟ ਤੋਂ ਘੱਟ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'SettingsScreen.disableFontScaler' => 'ਫ਼ੌਂਟ ਸਕੇਲਿੰਗ ਅਸਮਰੱਥ ਕਰੋ (ਮੁੜ-ਚਾਲੂ ਕਰਨ \'ਤੇ ਲਾਗੂ ਹੋਵੇਗਾ)',
			'SettingsScreen.autoOrientation' => 'ਸਕ੍ਰੀਨ ਦੇ ਨਾਲ ਘੁੰਮਾਓ',
			'SettingsScreen.restartTakesEffect' => 'ਮੁੜ-ਚਾਲੂ ਕਰਨ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ',
			'SettingsScreen.reconnectTakesEffect' => 'ਮੁੜ-ਕਨੈਕਟ ਕਰਨ \'ਤੇ ਲਾਗੂ ਹੁੰਦਾ ਹੈ',
			'SettingsScreen.resetSettings' => 'ਸੈਟਿੰਗਾਂ ਰੀਸੈਟ ਕਰੋ',
			'SettingsScreen.cleanCache' => 'ਕੈਸ਼ ਸਾਫ਼ ਕਰੋ',
			'SettingsScreen.cleanCacheDone' => 'ਸਫ਼ਾਈ ਪੂਰੀ ਹੋਈ',
			'SettingsScreen.appleTestFlight' => 'Apple TestFlight',
			'SettingsScreen.appleAppStore' => 'Apple AppStore',
			'SettingsScreen.hasNewVersion' => ({required Object p}) => 'ਸੰਸਕਰਣ ${p} ਅੱਪਡੇਟ ਕਰੋ',
			'SettingsScreen.follow' => 'ਸਾਨੂੰ ਫਾਲੋ ਕਰੋ',
			'SettingsScreen.contactUs' => 'ਸਾਡੇ ਨਾਲ ਸੰਪਰਕ ਕਰੋ',
			'SettingsScreen.supportUs' => 'ਸਾਡਾ ਸਮਰਥਨ ਕਰੋ',
			'SettingsScreen.rateInApp' => 'ਸਾਨੂੰ ਰੇਟ ਕਰੋ',
			'SettingsScreen.rateInAppStore' => 'AppStore \'ਤੇ ਸਾਨੂੰ ਰੇਟ ਕਰੋ',
			'UserAgreementScreen.privacyFirst' => 'ਤੁਹਾਡੀ ਗੋਪਨੀਯਤਾ ਸਭ ਤੋਂ ਪਹਿਲਾਂ ਹੈ',
			'UserAgreementScreen.agreeAndContinue' => 'ਸਵੀਕਾਰ ਕਰੋ ਅਤੇ ਜਾਰੀ ਰੱਖੋ',
			'VersionUpdateScreen.versionReady' => ({required Object p}) => 'ਨਵਾਂ ਸੰਸਕਰਣ [${p}] ਤਿਆਰ ਹੈ',
			'VersionUpdateScreen.update' => 'ਅੱਪਡੇਟ ਕਰਨ ਲਈ ਮੁੜ-ਚਾਲੂ ਕਰੋ',
			'VersionUpdateScreen.cancel' => 'ਹੁਣੇ ਨਹੀਂ',
			'loginScreen.provider' => 'VPN ਸੇਵਾ ਪ੍ਰਦਾਤਾ',
			'loginScreen.providerName' => '${_root.loginScreen.provider} ਕੋਡ/ਉਪਨਾਮ/URL',
			'loginScreen.providerNameRequired' => 'ਕਿਰਪਾ ਕਰਕੇ ${_root.loginScreen.provider} ਕੋਡ/ਉਪਨਾਮ/URL ਦਰਜ ਕਰੋ',
			'loginScreen.unsupportedProvider' => 'ਅਸਮਰਥਿਤ ${_root.loginScreen.provider}',
			'loginScreen.unsupportedProviderType' => 'ਅਸਮਰਥਿਤ ${_root.loginScreen.provider} ਕਿਸਮ',
			'loginScreen.unActivedProvider' => 'ਪ੍ਰਦਾਤਾ ਬਾਈਂਡਿੰਗ ਫੀਚਰ ਸਰਗਰਮ ਨਹੀਂ ਹੈ',
			'loginScreen.providerLoginSupportRequired' => ({required Object p}) => 'ਕੋਡ/ਉਪਨਾਮ ਲਈ ਆਪਣੇ ${_root.loginScreen.provider} ਨਾਲ ਸੰਪਰਕ ਕਰੋ\n${_root.loginScreen.provider} ਇੰਟੀਗ੍ਰੇਸ਼ਨ ਲਈ ਵੇਖੋ: ${p}',
			'loginScreen.providerDisclaimer' => 'ਅਸਵੀਕਰਨ: ${_root.loginScreen.provider} ਤੀਜੇ ਪੱਖ ਦੀ ਸੇਵਾ ਹੈ ਅਤੇ ਇਸ ਐਪ ਨਾਲ ਸੰਬੰਧਿਤ ਨਹੀਂ ਹੈ',
			'CommonWidget.diableAlwayOnVPN' => 'ਜੇਕਰ [ਹਮੇਸ਼ਾ ਚਾਲੂ VPN] ਚਾਲੂ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ [ਹਮੇਸ਼ਾ ਚਾਲੂ VPN] ਬੰਦ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕਨੈਕਟ ਕਰਨ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
			'CommonWidget.resetPort' => 'ਕਿਰਪਾ ਕਰਕੇ ਪੋਰਟ ਨੂੰ ਕਿਸੇ ਹੋਰ ਉਪਲਬਧ ਪੋਰਟ ਵਿੱਚ ਬਦਲੋ ਜਾਂ ਪੋਰਟ ਦੀ ਵਰਤੋਂ ਕਰ ਰਹੀ ਐਪਲੀਕੇਸ਼ਨ ਨੂੰ ਬੰਦ ਕਰੋ.',
			'main.tray.menuOpen' => 'ਖੋਲ੍ਹੋ',
			'main.tray.menuExit' => 'ਬਾਹਰ ਨਿਕਲੋ',
			'meta.enable' => 'ਸਮਰੱਥ ਕਰੋ',
			'meta.disable' => 'ਅਸਮਰੱਥ ਕਰੋ',
			'meta.bydefault' => 'ਡਿਫਾਲਟ',
			'meta.filter' => 'ਫ਼ਿਲਟਰ',
			'meta.filterMethod' => 'ਫ਼ਿਲਟਰ ਵਿਧੀ',
			'meta.include' => 'ਸ਼ਾਮਲ ਕਰੋ',
			'meta.exclude' => 'ਬਾਹਰ ਕੱਢੋ',
			'meta.all' => 'ਸਭ',
			'meta.prefer' => 'ਤਰਜੀਹ ਦਿਓ',
			'meta.only' => 'ਸਿਰਫ਼',
			'meta.open' => 'ਖੋਲ੍ਹੋ',
			'meta.close' => 'ਬੰਦ ਕਰੋ',
			'meta.quit' => 'ਬਾਹਰ ਨਿਕਲੋ',
			'meta.add' => 'ਜੋੜੋ',
			'meta.addSuccess' => 'ਸਫਲਤਾਪੂਰਵਕ ਜੋੜਿਆ ਗਿਆ',
			'meta.addFailed' => ({required Object p}) => 'ਜੋੜਨਾ ਅਸਫਲ ਰਿਹਾ:${p}',
			'meta.remove' => 'ਹਟਾਓ',
			'meta.removeConfirm' => 'ਕੀ ਤੁਸੀਂ ਯਕੀਨੀ ਤੌਰ \'ਤੇ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?',
			'meta.removed' => 'ਮਿਟਾਇਆ ਗਿਆ',
			'meta.support' => 'ਸਹਾਇਤਾ',
			'meta.edit' => 'ਸੰਪਾਦਿਤ ਕਰੋ',
			'meta.view' => 'ਵੇਖੋ',
			'meta.more' => 'ਹੋਰ',
			'meta.tips' => 'ਜਾਣਕਾਰੀ',
			'meta.selectAll' => 'ਸਭ ਚੁਣੋ',
			'meta.copy' => 'ਕਾਪੀ ਕਰੋ',
			'meta.paste' => 'ਪੇਸਟ ਕਰੋ',
			'meta.cut' => 'ਕੱਟੋ',
			'meta.save' => 'ਸੰਭਾਲੋ',
			'meta.ok' => 'ਠੀਕ ਹੈ',
			'meta.cancel' => 'ਰੱਦ ਕਰੋ',
			'meta.announce' => 'ਘੋਸ਼ਣਾ',
			'meta.feedback' => 'ਫ਼ੀਡਬੈਕ',
			'meta.feedbackContent' => 'ਫ਼ੀਡਬੈਕ ਸਮੱਗਰੀ',
			'meta.feedbackContentHit' => 'ਲੋੜੀਂਦਾ, 500 ਅੱਖਰਾਂ ਤੱਕ',
			'meta.feedbackContentCannotEmpty' => 'ਫ਼ੀਡਬੈਕ ਸਮੱਗਰੀ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦੀ',
			'meta.faq' => 'FAQ',
			'meta.htmlTools' => 'HTML ਟੂਲਸੈੱਟ',
			'meta.download' => 'ਡਾਊਨਲੋਡ',
			'meta.upload' => 'ਅੱਪਲੋਡ',
			'meta.downloadSpeed' => 'ਡਾਊਨਲੋਡ ਗਤੀ',
			'meta.uploadSpeed' => 'ਅੱਪਲੋਡ ਗਤੀ',
			'meta.loading' => 'ਲੋਡ ਹੋ ਰਿਹਾ ਹੈ...',
			'meta.convert' => 'ਬਦਲੋ',
			'meta.check' => 'ਜਾਂਚੋ',
			'meta.detect' => 'ਪਤਾ ਲਗਾਓ',
			'meta.cache' => 'ਕੈਸ਼',
			'meta.cacheLimit' => 'ਕੈਸ਼ ਦੀ ਸੀਮਾ',
			'meta.days' => 'ਦਿਨ',
			'meta.hours' => 'ਘੰਟੇ',
			'meta.minutes' => 'ਮਿੰਟ',
			'meta.seconds' => 'ਸਕਿੰਟ',
			'meta.milliseconds' => 'ਮਿਲੀਸਕਿੰਟ',
			'meta.tolerance' => 'ਟੌਲਰੈਂਸ',
			'meta.dateTimePeriod' => 'ਸਮਾਂ ਅਵਧੀ',
			'meta.protocol' => 'ਪ੍ਰੋਟੋਕੋਲ',
			'meta.search' => 'ਖੋਜੋ',
			'meta.custom' => 'ਕਸਟਮ',
			'meta.inbound' => 'ਇਨਬਾਊਂਡ',
			'meta.outbound' => 'ਆਊਟਬਾਊਂਡ',
			'meta.destination' => 'ਮੰਜ਼ਿਲ',
			'meta.outletIpByCurrentSelected' => 'IP',
			'meta.outletIpByDirect' => 'IP:${_root.outboundRuleMode.direct}',
			'meta.connect' => 'ਕਨੈਕਟ ਕਰੋ',
			'meta.disconnect' => 'ਡਿਸਕਨੈਕਟ ਕਰੋ',
			'meta.reconnect' => 'ਮੁੜ-ਕਨੈਕਟ ਕਰੋ',
			'meta.connected' => 'ਕਨੈਕਟ ਕੀਤਾ ਗਿਆ',
			'meta.disconnected' => 'ਡਿਸਕਨੈਕਟ ਕੀਤਾ ਗਿਆ',
			'meta.connecting' => 'ਕਨੈਕਟ ਹੋ ਰਿਹਾ ਹੈ',
			'meta.connectTimeout' => 'ਕਨੈਕਟ ਟਾਈਮਆਊਟ',
			'meta.timeout' => 'ਟਾਈਮਆਊਟ',
			'meta.timeoutDuration' => 'ਟਾਈਮਆਊਟ ਅਵਧੀ',
			'meta.runDuration' => 'ਚੱਲਣ ਦੀ ਅਵਧੀ',
			'meta.latency' => 'ਲੇਟੈਂਸੀ',
			'meta.latencyTest' => 'ਲੇਟੈਂਸੀ ਜਾਂਚ',
			'meta.language' => 'ਭਾਸ਼ਾ',
			'meta.next' => 'ਅੱਗੇ',
			'meta.done' => 'ਹੋ ਗਿਆ',
			'meta.apply' => 'ਲਾਗੂ ਕਰੋ',
			'meta.refresh' => 'ਰੀਫ੍ਰੈਸ਼ ਕਰੋ',
			'meta.retry' => 'ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ?',
			'meta.update' => 'ਅੱਪਡੇਟ ਕਰੋ',
			'meta.updateInterval' => 'ਅੱਪਡੇਟ ਅੰਤਰਾਲ',
			'meta.updateInterval5mTips' => 'ਘੱਟੋ-ਘੱਟ: 5m',
			'meta.updateFailed' => ({required Object p}) => 'ਅੱਪਡੇਟ ਅਸਫਲ ਰਿਹਾ:${p}',
			'meta.samplingUnit' => 'ਸੈਂਪਲਿੰਗ ਸਮਾਂ ਇਕਾਈ',
			'meta.queryResultCount' => 'ਕੁਐਰੀ ਨਤੀਜਿਆਂ ਦੀ ਗਿਣਤੀ',
			'meta.queryLimit' => ({required Object p}) => '${p} ਡੇਟਾ ਤੱਕ ਦਿਖਾਓ',
			'meta.none' => 'ਕੋਈ ਨਹੀਂ',
			'meta.start' => 'ਸ਼ੁਰੂ ਕਰੋ',
			'meta.pause' => 'ਰੋਕੋ',
			'meta.reset' => 'ਰੀਸੈਟ ਕਰੋ',
			'meta.submit' => 'ਜਮ੍ਹਾਂ ਕਰੋ',
			'meta.user' => 'ਉਪਭੋਗਤਾ',
			'meta.account' => 'ਖਾਤਾ',
			'meta.password' => 'ਪਾਸਵਰਡ',
			'meta.decryptPasswordAES' => 'AES ਡਿਕ੍ਰਿਪਸ਼ਨ ਪਾਸਵਰਡ',
			'meta.decryptPasswordAGE' => 'AGE ਡਿਕ੍ਰਿਪਸ਼ਨ ਪਾਸਵਰਡ',
			'meta.preferOutboundDNS' => 'ਨੋਡ ਡੋਮੇਨ ਨਾਂ ਹੱਲ ਕਰਨ ਲਈ ਕੌਂਫਿਗਰੇਸ਼ਨ ਵਿੱਚ ਦਿੱਤੇ DNS ਨੂੰ ਤਰਜੀਹ ਦਿਓ',
			'meta.required' => 'ਲੋੜੀਂਦਾ',
			'meta.type' => 'ਕਿਸਮ',
			'meta.path' => 'ਮਾਰਗ',
			'meta.local' => 'ਸਥਾਨਕ',
			'meta.remote' => 'ਰਿਮੋਟ',
			'meta.other' => 'ਹੋਰ',
			'meta.dns' => 'DNS',
			'meta.url' => 'URL',
			'meta.urlInvalid' => 'ਅਵੈਧ URL',
			'meta.urlCannotEmpty' => 'ਲਿੰਕ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'meta.urlTooLong' => 'URL ਬਹੁਤ ਲੰਮਾ ਹੈ (>8182)',
			'meta.copyUrl' => 'ਲਿੰਕ ਕਾਪੀ ਕਰੋ',
			'meta.openUrl' => 'ਲਿੰਕ ਖੋਲ੍ਹੋ',
			'meta.shareUrl' => 'ਲਿੰਕ ਸਾਂਝਾ ਕਰੋ',
			'meta.speedTestUrl' => 'ਸਪੀਡ ਟੈਸਟ URL',
			'meta.tls' => 'TLS',
			'meta.userAgent' => 'UserAgent',
			'meta.staticIP' => 'ਸਥਿਰ IP',
			'meta.staticIPTips' => 'ਤੁਹਾਨੂੰ [TUN HijackDNS] ਜਾਂ [${_root.SettingsScreen.inboundDomainResolve}] ਨੂੰ ਸਮਰੱਥ ਕਰਨ ਦੀ ਲੋੜ ਹੈ.',
			'meta.isp' => _root.loginScreen.provider,
			'meta.domainSuffix' => 'ਡੋਮੇਨ ਪਿਛੇਤਰ',
			'meta.domain' => 'ਡੋਮੇਨ',
			'meta.domainKeyword' => 'ਡੋਮੇਨ ਕੀਵਰਡ',
			'meta.domainRegex' => 'ਡੋਮੇਨ Regex',
			'meta.ip' => 'IP',
			'meta.port' => 'ਪੋਰਟ',
			'meta.portRange' => 'ਪੋਰਟ ਰੇਂਜ',
			'meta.packageName' => 'ऐप पैकेज ID',
			'meta.packageNameRegex' => 'ਐਪ ਪੈਕੇਜ ID ਰੈਗੂਲਰ ਐਕਸਪ੍ਰੈਸ਼ਨ',
			'meta.processName' => 'ਪ੍ਰਕਿਰਿਆ ਦਾ ਨਾਮ',
			'meta.processPath' => 'ਪ੍ਰਕਿਰਿਆ ਮਾਰਗ',
			'meta.processDir' => 'ਪ੍ਰਕਿਰਿਆ ਡਾਇਰੈਕਟਰੀ',
			'meta.systemProxy' => 'ਸਿਸਟਮ ਪ੍ਰੌਕਸੀ',
			'meta.percentage' => 'ਪ੍ਰਤੀਸ਼ਤ',
			'meta.statistics' => 'ਅੰਕੜੇ',
			'meta.statisticsAndAnalysis' => 'ਅੰਕੜੇ ਅਤੇ ਵਿਸ਼ਲੇਸ਼ਣ',
			'meta.statisticsDataDesensitize' => 'ਡੇਟਾ ਡੀਸੈਂਸੀਟਾਈਜ਼ੇਸ਼ਨ',
			'meta.statisticsDataDesensitizeTips' => 'ਪ੍ਰਕਿਰਿਆ/ਪੈਕੇਜ ID/ਟਾਰਗੇਟ ਡੋਮੇਨ ਨਾਮ/ਟਾਰਗੇਟ IP ਆਦਿ ਨੂੰ * ਨਾਲ ਬਦਲਿਆ ਜਾਵੇਗਾ ਅਤੇ ਡੀਸੈਂਸੀਟਾਈਜ਼ੇਸ਼ਨ ਤੋਂ ਬਾਅਦ ਸੰਭਾਲਿਆ ਜਾਵੇਗਾ',
			'meta.records' => 'ਰਿਕਾਰਡ',
			'meta.requestRecords' => 'ਬੇਨਤੀ ਰਿਕਾਰਡ',
			'meta.netInterfaces' => 'ਨੈੱਟਵਰਕ ਇੰਟਰਫੇਸ',
			'meta.netSpeed' => 'ਗਤੀ',
			'meta.memoryTrendChart' => 'ਮੈਮੋਰੀ ਟਰੈਂਡ ਚਾਰਟ',
			'meta.goroutinesTrendChart' => 'GoRoutines ਟਰੈਂਡ ਚਾਰਟ',
			'meta.trafficTrendChart' => 'ਟ੍ਰੈਫਿਕ ਟਰੈਂਡ ਚਾਰਟ',
			'meta.trafficDistributionChart' => 'ਟ੍ਰੈਫਿਕ ਵੰਡ ਚਾਰਟ',
			'meta.connectionChart' => 'ਕਨੈਕਸ਼ਨ ਟਰੈਂਡ ਚਾਰਟ',
			'meta.memoryChart' => 'ਮੈਮੋਰੀ ਟਰੈਂਡ ਚਾਰਟ',
			'meta.trafficStatistics' => 'ਟ੍ਰੈਫਿਕ ਅੰਕੜੇ',
			'meta.traffic' => 'ਟ੍ਰੈਫਿਕ',
			'meta.trafficTotal' => 'ਕੁੱਲ ਟ੍ਰੈਫਿਕ',
			'meta.trafficProxy' => 'ਪ੍ਰੌਕਸੀ ਟ੍ਰੈਫਿਕ',
			'meta.trafficDirect' => 'ਸਿੱਧਾ ਟ੍ਰੈਫਿਕ',
			'meta.website' => 'ਵੈੱਬਸਾਈਟ',
			'meta.memory' => 'ਮੈਮੋਰੀ',
			'meta.outboundMode' => 'ਆਊਟਬਾਊਂਡ ਮੋਡ',
			'meta.rule' => 'ਨਿਯਮ',
			'meta.global' => 'ਗਲੋਬਲ',
			'meta.qrcode' => 'QR ਕੋਡ',
			'meta.qrcodeTooLong' => 'ਟੈਕਸਟ ਦਿਖਾਉਣ ਲਈ ਬਹੁਤ ਲੰਮਾ ਹੈ',
			'meta.qrcodeShare' => 'QR ਕੋਡ ਸਾਂਝਾ ਕਰੋ',
			'meta.textToQrcode' => 'ਟੈਕਸਟ ਤੋਂ QR ਕੋਡ',
			'meta.qrcodeScan' => 'QR ਕੋਡ ਸਕੈਨ ਕਰੋ',
			'meta.qrcodeScanResult' => 'ਸਕੈਨ ਨਤੀਜਾ',
			'meta.qrcodeScanFromImage' => 'ਤਸਵੀਰ ਤੋਂ ਸਕੈਨ ਕਰੋ',
			'meta.qrcodeScanResultFailed' => 'ਤਸਵੀਰ ਨੂੰ ਪਾਰਸ ਕਰਨ ਵਿੱਚ ਅਸਫਲ, ਕਿਰਪਾ ਕਰਕੇ ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਸਕ੍ਰੀਨਸ਼ਾਟ ਇੱਕ ਵੈਧ QR ਕੋਡ ਹੈ',
			'meta.qrcodeScanResultEmpty' => 'ਸਕੈਨ ਨਤੀਜਾ ਖਾਲੀ ਹੈ',
			'meta.screenshot' => 'ਸਕ੍ਰੀਨਸ਼ਾਟ',
			'meta.backupAndSync' => 'ਬੈਕਅੱਪ ਅਤੇ ਸਿੰਕ',
			'meta.autoBackup' => 'ਆਟੋ ਬੈਕਅੱਪ',
			'meta.noProfileGotAutoBackup' => 'ਜੇਕਰ [${_root.meta.myProfiles}] ਵਰਗਾ ਡੇਟਾ ਗੁੰਮ ਹੋ ਜਾਂਦਾ ਹੈ, ਤਾਂ ਤੁਸੀਂ ਇਸਨੂੰ [${_root.meta.backupAndSync}-${_root.meta.autoBackup}] ਜਾਂ ਹੋਰ ਬੈਕਅੱਪ ਸਰੋਤਾਂ (ਜਿਵੇਂ iCloud ਜਾਂ Webdav ਆਦਿ) ਤੋਂ ਮੁੜ-ਬਹਾਲ ਕਰ ਸਕਦੇ ਹੋ',
			'meta.autoBackupAddProfile' => 'ਪ੍ਰੋਫਾਈਲ ਜੋੜਨ ਤੋਂ ਬਾਅਦ',
			'meta.autoBackupRemoveProfile' => 'ਪ੍ਰੋਫਾਈਲ ਮਿਟਾਉਣ ਤੋਂ ਬਾਅਦ',
			'meta.profile' => 'ਪ੍ਰੋਫਾਈਲ',
			'meta.currentProfile' => 'ਮੌਜੂਦਾ ਪ੍ਰੋਫਾਈਲ',
			'meta.importAndExport' => 'ਆਯਾਤ ਅਤੇ ਨਿਰਯਾਤ',
			'meta.import' => 'ਆਯਾਤ',
			'meta.importFromUrl' => 'URL ਤੋਂ ਆਯਾਤ ਕਰੋ',
			'meta.export' => 'ਨਿਰਯਾਤ',
			'meta.send' => 'ਭੇਜੋ',
			'meta.receive' => 'ਪ੍ਰਾਪਤ ਕਰੋ',
			'meta.sendConfirm' => 'ਭੇਜਣ ਦੀ ਪੁਸ਼ਟੀ ਕਰੋ?',
			'meta.termOfUse' => 'ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ',
			'meta.privacyPolicy' => 'ਗੋਪਨੀਯਤਾ ਅਤੇ ਨੀਤੀ',
			'meta.about' => 'ਬਾਰੇ',
			'meta.name' => 'ਨਾਮ',
			'meta.version' => 'ਸੰਸਕਰਣ',
			'meta.notice' => 'ਸੂਚਨਾ',
			'meta.appNotifyWithReason' => ({required Object p, required Object p1}) => 'ਕਾਰਵਾਈ:${p}\nਕਾਰਨ:${p1}',
			'meta.sort' => 'ਮੁੜ-ਕ੍ਰਮਬੱਧ ਕਰੋ',
			'meta.novice' => 'ਨੌਸਿਖੀਆ ਮੋਡ',
			'meta.willCompleteAfterRebootInstall' => 'ਸਿਸਟਮ ਐਕਸਟੈਂਸ਼ਨ ਦੀ ਇੰਸਟਾਲੇਸ਼ਨ ਪੂਰੀ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਡਿਵਾਈਸ ਮੁੜ-ਚਾਲੂ ਕਰੋ',
			'meta.willCompleteAfterRebootUninstall' => 'ਸਿਸਟਮ ਐਕਸਟੈਂਸ਼ਨ ਦੀ ਅਨਇੰਸਟਾਲੇਸ਼ਨ ਪੂਰੀ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ ਆਪਣਾ ਡਿਵਾਈਸ ਮੁੜ-ਚਾਲੂ ਕਰੋ',
			'meta.requestNeedsUserApproval' => '1. ਕਿਰਪਾ ਕਰਕੇ [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਗੋਪਨੀਯਤਾ ਅਤੇ ਸੁਰੱਖਿਆ] ਵਿੱਚ Karing ਨੂੰ ਸਿਸਟਮ ਐਕਸਟੈਂਸ਼ਨ ਇੰਸਟਾਲ ਕਰਨ ਦੀ [ਇਜਾਜ਼ਤ] ਦਿਓ\n2. [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਆਮ]-[ਲੌਗਇਨ ਆਈਟਮਾਂ ਅਤੇ ਐਕਸਟੈਂਸ਼ਨਾਂ]-[ਨੈੱਟਵਰਕ ਐਕਸਟੈਂਸ਼ਨ] ਵਿੱਚ [karingServiceSE] ਸਮਰੱਥ ਕਰੋ\nਪੂਰਾ ਹੋਣ ਤੋਂ ਬਾਅਦ ਮੁੜ ਕਨੈਕਟ ਕਰੋ\n3. [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਆਮ]-[ਲੌਗਇਨ ਆਈਟਮਾਂ ਅਤੇ ਐਕਸਟੈਂਸ਼ਨਾਂ]-[ਐਕਸਟੈਂਸ਼ਨਾਂ] ਵਿੱਚ [karingServiceSE] ਸਮਰੱਥ ਕਰੋ\nਪੂਰਾ ਹੋਣ ਤੋਂ ਬਾਅਦ ਮੁੜ ਕਨੈਕਟ ਕਰੋ',
			'meta.FullDiskAccessPermissionRequired' => 'ਕਿਰਪਾ ਕਰਕੇ [ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ]-[ਗੋਪਨੀਯਤਾ ਅਤੇ ਸੁਰੱਖਿਆ]-[ਪੂਰੀ ਡਿਸਕ ਪਹੁੰਚ ਇਜਾਜ਼ਤ] ਵਿੱਚ [karingServiceSE] ਇਜਾਜ਼ਤ ਸਮਰੱਥ ਕਰੋ ਅਤੇ ਮੁੜ ਕਨੈਕਟ ਕਰੋ',
			'meta.tvMode' => 'TV ਮੋਡ',
			'meta.recommended' => 'ਸਿਫਾਰਸ਼ੀ',
			'meta.innerError' => ({required Object p}) => 'ਅੰਦਰੂਨੀ ਗਲਤੀ:${p}',
			'meta.logicOperation' => 'ਲਾਜਿਕ ਕਾਰਵਾਈ',
			'meta.share' => 'ਸਾਂਝਾ ਕਰੋ',
			'meta.candidateWord' => 'ਸੰਭਾਵੀ ਸ਼ਬਦ',
			'meta.keywordOrRegx' => 'ਕੀਵਰਡ/ਰੈਗੂਲਰ ਐਕਸਪ੍ਰੈਸ਼ਨ',
			'meta.matchAttribute' => 'ਮੇਲ ਵਿਸ਼ੇਸ਼ਤਾ',
			'meta.importFromClipboard' => 'ਕਲਿੱਪਬੋਰਡ ਤੋਂ ਆਯਾਤ ਕਰੋ',
			'meta.exportToClipboard' => 'ਕਲਿੱਪਬੋਰਡ \'ਤੇ ਨਿਰਯਾਤ ਕਰੋ',
			'meta.server' => 'ਸਰਵਰ',
			'meta.ads' => 'ਇਸ਼ਤਿਹਾਰ',
			'meta.adsRemove' => 'ਇਸ਼ਤਿਹਾਰ ਹਟਾਓ',
			'meta.donate' => 'ਦਾਨ ਕਰੋ',
			'meta.diversion' => 'ਡਾਇਵਰਸ਼ਨ',
			'meta.diversionRules' => 'ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ',
			'meta.diversionCustomGroup' => 'ਕਸਟਮ ਡਾਇਵਰਸ਼ਨ ਗਰੁੱਪ',
			'meta.circularDependency' => 'ਚੱਕਰੀ ਨਿਰਭਰਤਾ',
			'meta.urlTestCustomGroup' => 'ਕਸਟਮ ਆਟੋ ਚੋਣ',
			'meta.urlTestCustomGroupPreProxyWarn' => 'ਧਿਆਨ ਦਿਓ: ਜੇਕਰ ਤੁਸੀਂ \'[${_root.meta.urlTestCustomGroup}]\' ਲਈ \'[${_root.SettingsScreen.frontProxy}]\' ਸੈੱਟ ਕਰਦੇ ਹੋ, ਤਾਂ ਮੂਲ \'[${_root.SettingsScreen.chainProxy}]\' ਵਿਸ਼ੇਸ਼ਤਾ ਉਪਲਬਧ ਨਹੀਂ ਰਹੇਗੀ ਅਤੇ ਆਉਣ ਵਾਲੇ ਸੰਸਕਰਣ ਵਿੱਚ ਹਟਾ ਦਿੱਤੀ ਜਾਵੇਗੀ',
			'meta.urlTestCustomGroupChainProxyDeprecated' => 'ਮੂਲ \'[${_root.SettingsScreen.chainProxy}]\' ਵਿਸ਼ੇਸ਼ਤਾ ਆਉਣ ਵਾਲੇ ਸੰਸਕਰਣ ਵਿੱਚ ਹਟਾ ਦਿੱਤੀ ਜਾਵੇਗੀ. ਕਿਰਪਾ ਕਰਕੇ ਇਸ ਦੀ ਥਾਂ \'[${_root.meta.urlTestCustomGroup}]\' ਲਈ \'[${_root.SettingsScreen.frontProxy}]\' ਵਰਤੋ',
			'meta.setting' => 'ਸੈਟਿੰਗਾਂ',
			'meta.iCloud' => 'iCloud',
			'meta.appleTV' => 'Apple TV',
			'meta.webdav' => 'WebDAV',
			'meta.lanSync' => 'LAN ਸਿੰਕ',
			'meta.lanSyncNotQuitTips' => 'ਸਿੰਕ ਪੂਰਾ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਇਸ ਇੰਟਰਫੇਸ ਤੋਂ ਬਾਹਰ ਨਾ ਨਿਕਲੋ',
			'meta.deviceNoSpace' => 'ਡਿਸਕ ਵਿੱਚ ਲੋੜੀਂਦੀ ਥਾਂ ਨਹੀਂ ਹੈ',
			'meta.hideSystemApp' => 'ਸਿਸਟਮ ਐਪਾਂ ਲੁਕਾਓ',
			'meta.hideAppIcon' => 'ਐਪ ਆਈਕਨ ਲੁਕਾਓ',
			'meta.hideDockIcon' => 'ਡੌਕ ਆਈਕਨ ਲੁਕਾਓ',
			'meta.remark' => 'ਟਿੱਪਣੀ',
			'meta.remarkExist' => 'ਟਿੱਪਣੀ ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਹੋਰ ਨਾਮ ਵਰਤੋ',
			'meta.remarkCannotEmpty' => 'ਟਿੱਪਣੀ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦੀ',
			'meta.remarkTooLong' => 'ਟਿੱਪਣੀ ਵੱਧ ਤੋਂ ਵੱਧ 32 ਅੱਖਰਾਂ ਦੀ ਹੋ ਸਕਦੀ ਹੈ',
			'meta.openDir' => 'ਫਾਈਲ ਡਾਇਰੈਕਟਰੀ ਖੋਲ੍ਹੋ',
			'meta.fileChoose' => 'ਫਾਈਲ ਚੁਣੋ',
			'meta.filePathCannotEmpty' => 'ਫਾਈਲ ਪਾਥ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'meta.fileNotExist' => ({required Object p}) => 'ਫਾਈਲ ਮੌਜੂਦ ਨਹੀਂ ਹੈ:${p}',
			'meta.fileTypeInvalid' => ({required Object p}) => 'ਅਵੈਧ ਫਾਈਲ ਕਿਸਮ:${p}',
			'meta.uwpExemption' => 'UWP ਨੈੱਟਵਰਕ ਆਈਸੋਲੇਸ਼ਨ ਛੋਟਾਂ',
			'meta.rulesetGeoSite' => 'GeoSite',
			'meta.rulesetGeoIp' => 'GeoIP',
			'meta.rulesetAcl' => 'ACL',
			'meta.getProfile' => 'ਪ੍ਰੋਫਾਈਲ ਪ੍ਰਾਪਤ ਕਰੋ',
			'meta.addProfile' => 'ਪ੍ਰੋਫਾਈਲ ਜੋੜੋ',
			'meta.myProfiles' => 'ਮੇਰੀਆਂ ਪ੍ਰੋਫਾਈਲਾਂ',
			'meta.profileEdit' => 'ਪ੍ਰੋਫਾਈਲ ਸੰਪਾਦਿਤ ਕਰੋ',
			'meta.profileEditUrlExist' => 'URL ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਕੋਈ ਹੋਰ URL ਵਰਤੋ',
			'meta.profileEditReloadAfterProfileUpdate' => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਤੋਂ ਬਾਅਦ ਮੁੜ-ਲੋਡ ਕਰੋ',
			'meta.profileEditTestLatencyAfterProfileUpdate' => 'ਪ੍ਰੋਫਾਈਲ ਦੇ ਆਟੋਮੈਟਿਕ ਅੱਪਡੇਟ ਤੋਂ ਬਾਅਦ ਲੇਟੈਂਸੀ ਟੈਸਟ ਸ਼ੁਰੂ ਕਰੋ',
			'meta.profileEditTestLatencyAfterProfileUpdateTips' => 'VPN ਕਨੈਕਟ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ, ਅਤੇ [ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਤੋਂ ਬਾਅਦ ਮੁੜ-ਲੋਡ ਕਰੋ] ਸਮਰੱਥ ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ',
			'meta.profileEditTestLatencyAutoRemove' => 'ਲੇਟੈਂਸੀ ਟੈਸਟ ਵਿੱਚ ਅਸਫਲ ਹੋਣ ਵਾਲੇ ਸਰਵਰਾਂ ਨੂੰ ਆਟੋਮੈਟਿਕ ਹਟਾਓ',
			'meta.profileEditTestLatencyAutoRemoveTips' => 'ਵੱਧ ਤੋਂ ਵੱਧ 3 ਵਾਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
			'meta.profileImport' => 'ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਆਯਾਤ ਕਰੋ',
			_ => null,
		} ?? switch (path) {
			'meta.profileAddUrlOrContent' => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ ਜੋੜੋ',
			'meta.profileExists' => 'ਪ੍ਰੋਫਾਈਲ ਪਹਿਲਾਂ ਹੀ ਮੌਜੂਦ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਵਾਰ-ਵਾਰ ਨਾ ਜੋੜੋ',
			'meta.profileUrlOrContent' => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ/ਸਮੱਗਰੀ',
			'meta.profileUrlOrContentHit' => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ/ਸਮੱਗਰੀ [ਲੋੜੀਂਦਾ] (Clash, V2ray (ਬੈਚ ਸਮਰਥਿਤ), Stash, Karing, Sing-box, Shadowsocks, Sub ਪ੍ਰੋਫਾਈਲ ਲਿੰਕਾਂ ਦਾ ਸਮਰਥਨ ਕਰਦਾ ਹੈ)',
			'meta.profileUrlOrContentCannotEmpty' => 'ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ ਖਾਲੀ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'meta.profileAddFailedFormatException' => ({required Object p}) => 'ਫਾਰਮੈਟ ਗਲਤ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇਸਨੂੰ ਠੀਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਜੋੜੋ:${p}',
			'meta.profileAddFailedThenDownloadAndImport' => ({required Object p}) => 'ਜੋੜਨਾ ਅਸਫਲ ਰਿਹਾ: ${p}, ਕਿਰਪਾ ਕਰਕੇ [UserAgent] ਬਦਲ ਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ, ਜਾਂ ਕੌਂਫਿਗਰੇਸ਼ਨ ਲਿੰਕ ਖੋਲ੍ਹਣ ਲਈ ਡਿਵਾਈਸ ਦੇ ਬਿਲਟ-ਇਨ ਬ੍ਰਾਊਜ਼ਰ ਦੀ ਵਰਤੋਂ ਕਰੋ ਅਤੇ ਬ੍ਰਾਊਜ਼ਰ ਦੁਆਰਾ ਡਾਊਨਲੋਡ ਕੀਤੀ ਕੌਂਫਿਗਰੇਸ਼ਨ ਫਾਈਲ ਨੂੰ ਇਸ ਐਪਲੀਕੇਸ਼ਨ ਵਿੱਚ ਆਯਾਤ ਕਰੋ',
			'meta.profileAddFailedHandshakeException' => ({required Object p}) => 'ਜੋੜਨਾ ਅਸਫਲ ਰਿਹਾ: ${p}, ਕਿਰਪਾ ਕਰਕੇ ਪ੍ਰੌਕਸੀ ਚਾਲੂ ਕਰੋ ਜਾਂ ਮੌਜੂਦਾ ਪ੍ਰੌਕਸੀ ਨੋਡ ਬਦਲ ਕੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
			'meta.profileAddParseFailed' => 'ਪ੍ਰੋਫਾਈਲ ਪਾਰਸ ਕਰਨ ਵਿੱਚ ਅਸਫਲ',
			'meta.profileAddNoServerAvaliable' => 'ਕੋਈ ਸਰਵਰ ਉਪਲਬਧ ਨਹੀਂ ਹੈ. ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਪ੍ਰੋਫਾਈਲ ਲਿੰਕ ਜਾਂ ਪ੍ਰੋਫਾਈਲ ਫਾਈਲ ਵੈਧ ਹੈ; ਜੇਕਰ ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ GitHub ਤੋਂ ਹੈ, ਤਾਂ ਕਿਰਪਾ ਕਰਕੇ ਪੰਨੇ \'ਤੇ [Raw] ਬਟਨ ਤੋਂ ਲਿੰਕ ਪ੍ਰਾਪਤ ਕਰੋ',
			'meta.profileAddWrapSuccess' => 'ਪ੍ਰੋਫਾਈਲ ਸਫਲਤਾਪੂਰਵਕ ਬਣਾਈ ਗਈ, ਕਿਰਪਾ ਕਰਕੇ ਦੇਖਣ ਲਈ [${_root.meta.myProfiles}] \'ਤੇ ਜਾਓ',
			'meta.latencyErrorHintConnectionRefused' => 'ਕੁਨੈਕਸ਼ਨ ਨੂੰ ਅਸਵੀਕਾਰ ਕਰ ਦਿੱਤਾ ਗਿਆ ਸੀ। ਸੰਬੰਧਿਤ ਪਤੇ ਅਤੇ ਪੋਰਟ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।',
			'meta.latencyErrorHintConnectionReset' => 'ਕਨੈਕਸ਼ਨ ਵਿੱਚ ਵਿਘਨ ਪਿਆ ਸੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ; ਜੇ ਇਹ ਜਾਰੀ ਰਹਿੰਦਾ ਹੈ, ਤਾਂ ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ ਅਤੇ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।',
			'meta.latencyErrorHintConnectionClosed' => 'ਟੈਸਟ ਪੂਰਾ ਹੋਣ ਤੋਂ ਪਹਿਲਾਂ ਕੁਨੈਕਸ਼ਨ ਬੰਦ ਹੋ ਗਿਆ। ਜੇ ਸਮੱਸਿਆ ਜਾਰੀ ਰਹਿੰਦੀ ਹੈ, ਤਾਂ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।',
			'meta.latencyErrorHintNetworkUnreachable' => 'ਨੈੱਟਵਰਕ ਮੰਜ਼ਿਲ ਤੱਕ ਨਹੀਂ ਪਹੁੰਚ ਸਕਿਆ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintTimeout' => 'ਟੈਸਟ ਵਿੱਚ ਬਹੁਤ ਜ਼ਿਆਦਾ ਸਮਾਂ ਲੱਗਿਆ। ਆਪਣਾ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintDnsLookupFailed' => 'ਕਿਸੇ ਨਾਮ ਨੂੰ ਹੱਲ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਆਪਣੀਆਂ ਇੰਟਰਨੈੱਟ ਅਤੇ DNS ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintDnsNoResponse' => 'DNS ਸਰਵਰ ਨੇ ਸਮੇਂ ਸਿਰ ਜਵਾਬ ਨਹੀਂ ਦਿੱਤਾ। DNS ਸਰਵਰ ਅਤੇ ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintDnsServerError' => 'DNS ਸਰਵਰ ਲੁੱਕਅੱਪ ਨੂੰ ਪੂਰਾ ਨਹੀਂ ਕਰ ਸਕਿਆ। ਆਪਣੀਆਂ DNS ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ ਜਾਂ ਬਾਅਦ ਵਿੱਚ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintTlsHandshake' => 'ਇੱਕ ਸੁਰੱਖਿਅਤ ਕਨੈਕਸ਼ਨ ਸਥਾਪਤ ਨਹੀਂ ਕੀਤਾ ਜਾ ਸਕਿਆ। ਸੰਬੰਧਿਤ ਕਨੈਕਸ਼ਨ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ ਜਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।',
			'meta.latencyErrorHintCertExpired' => 'ਸਰਟੀਫਿਕੇਟ ਆਪਣੀ ਵੈਧ ਅਵਧੀ ਤੋਂ ਬਾਹਰ ਹੈ। ਆਪਣੇ ਡਿਵਾਈਸ ਦੀ ਮਿਤੀ ਅਤੇ ਸਮਾਂ ਚੈੱਕ ਕਰੋ; ਜੇ ਇਹ ਸਹੀ ਹਨ, ਤਾਂ ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।',
			'meta.latencyErrorHintCertNameMismatch' => 'ਸਰਟੀਫਿਕੇਟ ਬੇਨਤੀ ਕੀਤੇ ਪਤੇ ਨਾਲ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ। ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਕੋਲੋਂ ਸੰਬੰਧਿਤ ਸਰਵਰ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ।',
			'meta.latencyErrorHintCertUntrusted' => 'ਸਰਟੀਫਿਕੇਟ ਦੀ ਤਸਦੀਕ ਨਹੀਂ ਕੀਤੀ ਜਾ ਸਕੀ। ਆਪਣੇ VPN ਪ੍ਰਦਾਤਾ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।',
			'meta.latencyErrorHintHttpStatus' => 'ਕਿਸੇ HTTP ਸੇਵਾ ਨੇ ਇੱਕ ਤਰੁੱਟੀ ਵਾਪਸ ਕੀਤੀ ਹੈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਕਿਸੇ ਹੋਰ ਟੈਸਟ URL ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintInvalidHttpResponse' => 'ਜਵਾਬ ਵੈਧ HTTP ਨਹੀਂ ਸੀ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ ਜਾਂ ਟੈਸਟ URL ਅਤੇ ਕਨੈਕਸ਼ਨ ਦੀ ਜਾਂਚ ਕਰੋ।',
			'meta.latencyErrorHintTooManyRedirects' => 'ਟੈਸਟ URL ਨੇ ਬਹੁਤ ਵਾਰ ਰੀਡਾਇਰੈਕਟ ਕੀਤਾ। ਟੈਸਟ URL ਦੀ ਜਾਂਚ ਕਰੋ ਜਾਂ ਇਸ ਨੂੰ ਬਦਲੋ।',
			'meta.latencyErrorHintCancelled' => 'ਟੈਸਟ ਰੱਦ ਕਰ ਦਿੱਤਾ ਗਿਆ ਸੀ। ਜੇ ਲੋੜ ਹੋਵੇ ਤਾਂ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'meta.latencyErrorHintUnknown' => 'ਟੈਸਟ ਅਸਫਲ ਰਿਹਾ। ਆਪਣੇ ਕਨੈਕਸ਼ਨ ਅਤੇ ਸੈਟਿੰਗਾਂ ਦੀ ਜਾਂਚ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'diversionRulesKeep' => '[${_root.meta.isp}] ਦੇ ${_root.meta.diversionRules} ਰੱਖੋ',
			'diversionCustomGroupPreset' => 'ਪ੍ਰੀਸੈੱਟ [${_root.meta.diversionCustomGroup}]',
			'diversionCustomGroupPresetTips' => 'ਨੋਟ: ਸਮਰੱਥ ਕੀਤੀਆਂ ਆਈਟਮਾਂ [${_root.meta.diversionCustomGroup}] ਅਤੇ [${_root.meta.diversionRules}] ਵਿੱਚ ਜੋੜੀਆਂ/ਓਵਰਰਾਈਟ ਕੀਤੀਆਂ ਜਾਣਗੀਆਂ',
			'diversionCustomGroupAddTips' => 'ਨੋਟ: ਜੋੜਨ ਤੋਂ ਬਾਅਦ, ਤੁਹਾਨੂੰ ਕ੍ਰਮ ਨੂੰ ਖੁਦ ਵਿਵਸਥਿਤ ਕਰਨ ਦੀ ਲੋੜ ਪੈ ਸਕਦੀ ਹੈ, ਨਹੀਂ ਤਾਂ ਨਵਾਂ ਜੋੜਿਆ ਗਿਆ ਡਾਇਵਰਸ਼ਨ ਲਾਗੂ ਨਹੀਂ ਹੋ ਸਕਦਾ',
			'rulesetEnableTips' => 'ਸੁਝਾਅ: ਵਿਕਲਪਾਂ ਨੂੰ ਚਾਲੂ ਕਰਨ ਤੋਂ ਬਾਅਦ, ਕਿਰਪਾ ਕਰਕੇ ਸੰਬੰਧਿਤ ਨਿਯਮ ਸੈੱਟ ਕਰਨ ਲਈ [${_root.meta.diversionRules}] \'ਤੇ ਜਾਓ, ਨਹੀਂ ਤਾਂ ਉਹ ਲਾਗੂ ਨਹੀਂ ਹੋਣਗੇ',
			'ispUserAgentTips' => '[${_root.meta.isp}] [HTTP] ਬੇਨਤੀ ਵਿੱਚ [UserAgent] ਦੇ ਆਧਾਰ \'ਤੇ ਵੱਖ-ਵੱਖ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਕਿਸਮਾਂ ਦਾ ਡੇਟਾ ਭੇਜੇਗਾ',
			'ispDiversionTips' => '[${_root.meta.isp}] ਟ੍ਰੈਫਿਕ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮ ਪ੍ਰਦਾਨ ਕਰਦਾ ਹੈ; [V2Ray] ਕਿਸਮ ਦੀਆਂ ਸਬਸਕ੍ਰਿਪਸ਼ਨਾਂ ਟ੍ਰੈਫਿਕ ਡਾਇਵਰਸ਼ਨ ਨਿਯਮਾਂ ਦਾ ਸਮਰਥਨ ਨਹੀਂ ਕਰਦੀਆਂ',
			'isp.bind' => '[${_root.meta.isp}] ਨਾਲ ਜੋੜੋ ',
			'isp.unbind' => ({required Object p}) => 'ਅਨਬਾਈਂਡ[${p}]',
			'isp.faq' => ({required Object p}) => 'FAQ[${p}]',
			'isp.customerService' => ({required Object p}) => 'Telegram[${p}]',
			'isp.follow' => ({required Object p}) => 'ਫਾਲੋ ਕਰੋ[${p}]',
			'isp.invalidOrExpired' => '[${_root.meta.isp}] ਅਵੈਧ ਜਾਂ ਮਿਆਦ ਪੁੱਗ ਗਈ',
			'permission.camera' => 'ਕੈਮਰਾ',
			'permission.screen' => 'ਸਕ੍ਰੀਨ ਰਿਕਾਰਡਿੰਗ',
			'permission.appQuery' => 'ਐਪਲੀਕੇਸ਼ਨ ਸੂਚੀ ਪ੍ਰਾਪਤ ਕਰੋ',
			'permission.request' => ({required Object p}) => '[${p}] ਇਜਾਜ਼ਤ ਚਾਲੂ ਕਰੋ',
			'permission.requestNeed' => ({required Object p}) => 'ਕਿਰਪਾ ਕਰਕੇ [${p}] ਇਜਾਜ਼ਤ ਚਾਲੂ ਕਰੋ',
			'tls.insecure' => 'ਸਰਟੀਫਿਕੇਟ ਤਸਦੀਕ ਛੱਡੋ',
			'tls.ignoreBadCertificate' => 'ਸਰਟੀਫਿਕੇਟ ਦੀਆਂ ਗਲਤੀਆਂ ਨੂੰ ਅਣਡਿੱਠਾ ਕਰੋ',
			'tls.affectProtocolTips' => 'vless, vmess, trojan',
			'tls.fragmentEnable' => 'TLS ਫ੍ਰੈਗਮੈਂਟ ਸਮਰੱਥ ਕਰੋ',
			'tls.fragmentSize' => 'TLS ਫ੍ਰੈਗਮੈਂਟ ਆਕਾਰ',
			'tls.fragmentSleep' => 'TLS ਫ੍ਰੈਗਮੈਂਟ ਸਲੀਪ',
			'tls.mixedCaseSNIEnable' => 'TLS ਮਿਕਸਡ SNI ਸਮਰੱਥ ਕਰੋ',
			'tls.paddingEnable' => 'TLS ਪੈਡਿੰਗ ਸਮਰੱਥ ਕਰੋ',
			'tls.paddingSize' => 'TLS ਪੈਡਿੰਗ ਆਕਾਰ',
			'outboundRuleMode.currentSelected' => 'ਮੌਜੂਦਾ ਚੁਣਿਆ ਗਿਆ',
			'outboundRuleMode.urltest' => 'ਆਟੋ ਚੋਣ',
			'outboundRuleMode.direct' => 'ਸਿੱਧਾ',
			'outboundRuleMode.block' => 'ਬਲਾਕ ਕਰੋ',
			'dnsProxyResolveMode.proxy' => _root.outboundRuleMode.currentSelected,
			'dnsProxyResolveMode.direct' => _root.outboundRuleMode.direct,
			'dnsProxyResolveMode.fakeip' => 'FakeIP',
			'proxyStrategy.perferProxy' => '${_root.meta.prefer} ${_root.outboundRuleMode.currentSelected}',
			'proxyStrategy.perferDirect' => '${_root.meta.prefer} ${_root.outboundRuleMode.direct}',
			'proxyStrategy.onlyProxy' => '${_root.meta.only} ${_root.outboundRuleMode.currentSelected}',
			'proxyStrategy.onlyDirect' => '${_root.meta.only} ${_root.outboundRuleMode.direct}',
			'reloadReason.latencyTest' => '${_root.meta.latencyTest}-${_root.meta.profileEditTestLatencyAutoRemove}',
			'reloadReason.profileUpdate' => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ',
			'theme.light' => 'ਲਾਈਟ',
			'theme.dark' => 'ਡਾਰਕ',
			'theme.auto' => 'ਆਟੋ',
			'downloadProxyStrategy' => 'ਡਾਊਨਲੋਡ ਚੈਨਲ',
			'dnsProxyResolveModeTips' => '[${_root.dnsProxyResolveMode.proxy}]: ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰਨ ਲਈ ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਰਾਹੀਂ DNS ਸਰਵਰ ਨਾਲ ਕਨੈਕਟ ਕਰੋ\n[${_root.dnsProxyResolveMode.direct}]: ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰਨ ਲਈ ਸਿੱਧੇ DNS ਸਰਵਰ ਨਾਲ ਕਨੈਕਟ ਕਰੋ\n[${_root.dnsProxyResolveMode.fakeip}]: ਪ੍ਰੌਕਸੀ ਸਰਵਰ ਤੁਹਾਡੀ ਤਰਫੋਂ ਡੋਮੇਨ ਨਾਮ ਹੱਲ ਕਰਦਾ ਹੈ; ਜੇਕਰ ਤੁਸੀਂ VPN ਕਨੈਕਸ਼ਨ ਡਿਸਕਨੈਕਟ ਕਰਦੇ ਹੋ, ਤਾਂ ਤੁਹਾਡੀ ਐਪਲੀਕੇਸ਼ਨ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰਨ ਦੀ ਲੋੜ ਪੈ ਸਕਦੀ ਹੈ; ਸਿਰਫ਼ [TUN] ਇਨਬਾਊਂਡ ਟ੍ਰੈਫਿਕ ਲਈ ਪ੍ਰਭਾਵੀ',
			'routeFinal' => 'final',
			'protocolSniff' => 'ਪ੍ਰੋਟੋਕੋਲ ਸਨੀਫ',
			'sendOrReceiveNotMatch' => ({required Object p}) => 'ਕਿਰਪਾ ਕਰਕੇ [${p}] ਵਰਤੋ',
			'turnOffPrivateDirect' => 'ਕਿਰਪਾ ਕਰਕੇ ਪਹਿਲਾਂ [ਨਿੱਜੀ ਨੈੱਟਵਰਕ ਸਿੱਧਾ ਕਨੈਕਸ਼ਨ] ਚਾਲੂ ਕਰੋ',
			'targetConnectFailed' => ({required Object p}) => '[${p}] ਨਾਲ ਕਨੈਕਟ ਕਰਨ ਵਿੱਚ ਅਸਫਲ. ਕਿਰਪਾ ਕਰਕੇ ਯਕੀਨੀ ਬਣਾਓ ਕਿ ਡਿਵਾਈਸ ਇੱਕੋ LAN ਵਿੱਚ ਹਨ',
			'appleTVSync' => 'ਮੌਜੂਦਾ ਕੋਰ ਕੌਂਫਿਗਰੇਸ਼ਨ ਨੂੰ Apple TV - Karing ਨਾਲ ਸਿੰਕ ਕਰੋ',
			'appleTVSyncDone' => 'ਸਿੰਕ ਪੂਰਾ ਹੋ ਗਿਆ ਹੈ. ਕਨੈਕਸ਼ਨ ਸ਼ੁਰੂ/ਮੁੜ-ਚਾਲੂ ਕਰਨ ਲਈ ਕਿਰਪਾ ਕਰਕੇ Apple TV - Karing \'ਤੇ ਜਾਓ',
			'appleTVRemoveCoreConfig' => 'Apple TV - Karing ਕੋਰ ਕੌਂਫਿਗਰੇਸ਼ਨ ਮਿਟਾਓ',
			'appleTVRemoveCoreConfigDone' => 'Apple TV - Karing ਦੀ ਕੋਰ ਕੌਂਫਿਗਰੇਸ਼ਨ ਮਿਟਾ ਦਿੱਤੀ ਗਈ; VPN ਸੇਵਾ ਡਿਸਕਨੈਕਟ ਹੋ ਗਈ',
			'appleTVUrlInvalid' => 'ਅਵੈਧ URL, ਕਿਰਪਾ ਕਰਕੇ Apple TV - Karing ਖੋਲ੍ਹੋ ਅਤੇ Karing ਦੁਆਰਾ ਦਿਖਾਇਆ ਗਿਆ QR ਕੋਡ ਸਕੈਨ ਕਰੋ',
			'appleTV404' => ({required Object p}) => 'AppleTV:Karing[${p}] ਵਿੱਚ ਇਹ ਫੰਕਸ਼ਨ ਨਹੀਂ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਅੱਪਗ੍ਰੇਡ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
			'appleCoreVersionNotMatch' => ({required Object p}) => 'ਕੋਰ ਮੁੱਖ ਸੰਸਕਰਣ ਮੇਲ ਨਹੀਂ ਖਾਂਦਾ, ਕਿਰਪਾ ਕਰਕੇ [${p}] ਅੱਪਗ੍ਰੇਡ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ',
			'remoteProfileEditConfirm' => 'ਪ੍ਰੋਫਾਈਲ ਅੱਪਡੇਟ ਹੋਣ ਤੋਂ ਬਾਅਦ, ਨੋਡ ਬਦਲਾਅ ਮੁੜ-ਬਹਾਲ ਹੋ ਜਾਣਗੇ. ਜਾਰੀ ਰੱਖੋ?',
			'continueConnectConfirm' => 'ਕੀ ਤੁਸੀਂ ਕਨੈਕਟ ਕਰਨਾ ਜਾਰੀ ਰੱਖਣਾ ਚਾਹੁੰਦੇ ਹੋ?',
			'mustBeValidHttpsURL' => 'ਵੈਧ https URL ਹੋਣਾ ਚਾਹੀਦਾ ਹੈ',
			'fileNotExistReinstall' => ({required Object p}) => 'ਫਾਈਲ ਗੁੰਮ ਹੈ [${p}], ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਇੰਸਟਾਲ ਕਰੋ',
			'noNetworkConnect' => 'ਕੋਈ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਨਹੀਂ',
			'sudoPassword' => 'sudo ਪਾਸਵਰਡ (TUN ਮੋਡ ਲਈ ਲੋੜੀਂਦਾ)',
			'turnOffNetworkBeforeInstall' => 'ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰਨ ਤੋਂ ਪਹਿਲਾਂ [ਏਅਰਪਲੇਨ ਮੋਡ] \'ਤੇ ਸਵਿੱਚ ਕਰਨ ਦੀ ਸਿਫਾਰਸ਼ ਕੀਤੀ ਜਾਂਦੀ ਹੈ',
			'latencyTestResolveIP' => 'ਮੈਨੁਅਲ ਜਾਂਚ ਕਰਦੇ ਸਮੇਂ, ਆਊਟਲੈੱਟ IP ਹੱਲ ਕਰੋ',
			'latencyTestConcurrency' => 'ਸਮਵਰਤੀਤਾ',
			'edgeRuntimeNotInstalled' => 'ਮੌਜੂਦਾ ਡਿਵਾਈਸ ਵਿੱਚ Edge WebView2 ਰਨਟਾਈਮ ਇੰਸਟਾਲ ਨਹੀਂ ਹੈ, ਇਸ ਲਈ ਪੰਨਾ ਨਹੀਂ ਦਿਖਾਇਆ ਜਾ ਸਕਦਾ. ਕਿਰਪਾ ਕਰਕੇ Edge WebView2 ਰਨਟਾਈਮ (x64) ਡਾਊਨਲੋਡ ਅਤੇ ਇੰਸਟਾਲ ਕਰੋ, ਐਪ ਨੂੰ ਮੁੜ-ਚਾਲੂ ਕਰੋ ਅਤੇ ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ.',
			'locales.en' => 'English',
			'locales.zh-CN' => '简体中文',
			'locales.zh-TW' => '繁體中文',
			'locales.ja' => '日本語',
			'locales.ko' => '한국어',
			'locales.fr' => 'Français',
			'locales.es' => 'Español',
			'locales.ar' => 'عربي',
			'locales.ru' => 'Русский',
			'locales.fa' => 'فارسی',
			'locales.de' => 'Deutsch',
			'locales.pt' => 'Português',
			'locales.it' => 'Italiano',
			'locales.uk' => 'Українська',
			'locales.pl' => 'Polski',
			'locales.nl' => 'Nederlands',
			'locales.sv' => 'Svenska',
			'locales.no' => 'Norsk',
			'locales.da' => 'Dansk',
			'locales.hi' => 'हिन्दी',
			'locales.id' => 'Bahasa Indonesia',
			'locales.ur' => 'اردو',
			'locales.bn' => 'বাংলা',
			'locales.el' => 'Ελληνικά',
			'locales.vi' => 'Tiếng Việt',
			'locales.tr' => 'Türkçe',
			'locales.th' => 'ไทย',
			'locales.pa' => 'ਪੰਜਾਬੀ',
			_ => null,
		};
	}
}
