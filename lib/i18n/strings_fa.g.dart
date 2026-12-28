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
class TranslationsFa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fa,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fa>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsFa _root = this; // ignore: unused_field

	@override 
	TranslationsFa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$AboutScreen$fa AboutScreen = _Translations$AboutScreen$fa._(_root);
	@override late final _Translations$BackupAndSyncWebdavScreen$fa BackupAndSyncWebdavScreen = _Translations$BackupAndSyncWebdavScreen$fa._(_root);
	@override late final _Translations$DiversionGroupCustomEditScreen$fa DiversionGroupCustomEditScreen = _Translations$DiversionGroupCustomEditScreen$fa._(_root);
	@override late final _Translations$DiversionRuleDetectScreen$fa DiversionRuleDetectScreen = _Translations$DiversionRuleDetectScreen$fa._(_root);
	@override late final _Translations$DiversionRulesScreen$fa DiversionRulesScreen = _Translations$DiversionRulesScreen$fa._(_root);
	@override late final _Translations$DnsSettingsScreen$fa DnsSettingsScreen = _Translations$DnsSettingsScreen$fa._(_root);
	@override late final _Translations$FileContentViewerScreen$fa FileContentViewerScreen = _Translations$FileContentViewerScreen$fa._(_root);
	@override late final _Translations$HomeScreen$fa HomeScreen = _Translations$HomeScreen$fa._(_root);
	@override late final _Translations$LaunchFailedScreen$fa LaunchFailedScreen = _Translations$LaunchFailedScreen$fa._(_root);
	@override late final _Translations$MyProfilesMergeScreen$fa MyProfilesMergeScreen = _Translations$MyProfilesMergeScreen$fa._(_root);
	@override late final _Translations$NetCheckScreen$fa NetCheckScreen = _Translations$NetCheckScreen$fa._(_root);
	@override late final _Translations$NetConnectionsFilterScreen$fa NetConnectionsFilterScreen = _Translations$NetConnectionsFilterScreen$fa._(_root);
	@override late final _Translations$NetConnectionsScreen$fa NetConnectionsScreen = _Translations$NetConnectionsScreen$fa._(_root);
	@override late final _Translations$PerAppAndroidScreen$fa PerAppAndroidScreen = _Translations$PerAppAndroidScreen$fa._(_root);
	@override late final _Translations$RegionSettingsScreen$fa RegionSettingsScreen = _Translations$RegionSettingsScreen$fa._(_root);
	@override late final _Translations$ServerSelectScreen$fa ServerSelectScreen = _Translations$ServerSelectScreen$fa._(_root);
	@override late final _Translations$SettingsScreen$fa SettingsScreen = _Translations$SettingsScreen$fa._(_root);
	@override late final _Translations$UserAgreementScreen$fa UserAgreementScreen = _Translations$UserAgreementScreen$fa._(_root);
	@override late final _Translations$VersionUpdateScreen$fa VersionUpdateScreen = _Translations$VersionUpdateScreen$fa._(_root);
	@override late final _Translations$loginScreen$fa loginScreen = _Translations$loginScreen$fa._(_root);
	@override late final _Translations$CommonWidget$fa CommonWidget = _Translations$CommonWidget$fa._(_root);
	@override late final _Translations$main$fa main = _Translations$main$fa._(_root);
	@override late final _Translations$meta$fa meta = _Translations$meta$fa._(_root);
	@override String get diversionRulesKeep => '${_root.meta.diversionRules} [${_root.meta.isp}] را نگه دارید';
	@override String get diversionCustomGroupPreset => 'از پیش تنظیم‌شده [${_root.meta.diversionCustomGroup}]';
	@override String get diversionCustomGroupPresetTips => 'توجه: موارد فعال به [${_root.meta.diversionCustomGroup}] و [${_root.meta.diversionRules}] اضافه/بازنویسی خواهند شد';
	@override String get diversionCustomGroupAddTips => 'توجه: ممکن است لازم باشد پس از افزودن، ترتیب را به‌صورت دستی تنظیم کنید، در غیر این صورت انحراف تازه اضافه‌شده ممکن است اعمال نشود.';
	@override String get rulesetEnableTips => 'راهنمایی: پس از فعال‌کردن گزینه‌ها، به [${_root.meta.diversionRules}] بروید و قوانین مربوط را تنظیم کنید؛ در غیر این صورت اعمال نخواهند شد';
	@override String get ispUserAgentTips => '[${_root.meta.isp}] انواع مختلف داده‌های اشتراک را بر اساس [UserAgent] در درخواست [HTTP] ارائه خواهد کرد.';
	@override String get ispDiversionTips => '[${_root.meta.isp}] قوانین انحراف ترافیک را ارائه می‌دهد؛ اشتراک‌های نوع [V2Ray] از قوانین انحراف ترافیک پشتیبانی نمی‌کنند';
	@override late final _Translations$isp$fa isp = _Translations$isp$fa._(_root);
	@override late final _Translations$permission$fa permission = _Translations$permission$fa._(_root);
	@override late final _Translations$tls$fa tls = _Translations$tls$fa._(_root);
	@override late final _Translations$outboundRuleMode$fa outboundRuleMode = _Translations$outboundRuleMode$fa._(_root);
	@override late final _Translations$dnsProxyResolveMode$fa dnsProxyResolveMode = _Translations$dnsProxyResolveMode$fa._(_root);
	@override late final _Translations$proxyStrategy$fa proxyStrategy = _Translations$proxyStrategy$fa._(_root);
	@override late final _Translations$reloadReason$fa reloadReason = _Translations$reloadReason$fa._(_root);
	@override late final _Translations$theme$fa theme = _Translations$theme$fa._(_root);
	@override String get downloadProxyStrategy => 'کانال دانلود';
	@override String get dnsProxyResolveModeTips => '[${_root.dnsProxyResolveMode.proxy}]: اتصال به سرور DNS از طریق سرور پروکسی برای حل نام دامنه\n[${_root.dnsProxyResolveMode.direct}]: برای حل نام دامنه مستقیماً به سرور DNS متصل شوید\n[${_root.dnsProxyResolveMode.fakeip}]: سرور پروکسی از طرف شما نام دامنه را حل می‌کند؛ در صورت قطع ارتباط VPN، ممکن است برنامه شما نیاز به راه‌اندازی مجدد داشته باشد؛ فقط برای ترافیک ورودی [TUN] اعمال می‌شود.';
	@override String get routeFinal => 'نهایی';
	@override String get protocolSniff => 'تشخیص پروتکل';
	@override String sendOrReceiveNotMatch({required Object p}) => 'لطفاً از [${p}] استفاده کنید';
	@override String get turnOffPrivateDirect => 'لطفاًً ابتدا [اتصال مستقیم شبکه خصوصی] را فعال کنید';
	@override String targetConnectFailed({required Object p}) => 'اتصال به [${p}] ناموفق بود، لطفاًً مطمئن شوید که دستگاه در همان LAN است';
	@override String get appleTVSync => 'همگام‌سازی پیکربندی هسته فعلی با Apple TV - Karing';
	@override String get appleTVSyncDone => 'همگام‌سازی کامل شد، لطفاًً برای باز کردن/راه‌اندازی مجدد اتصال به Apple TV - Karing بروید';
	@override String get appleTVRemoveCoreConfig => 'حذف پیکربندی هسته Apple TV - Karing';
	@override String get appleTVRemoveCoreConfigDone => 'پیکربندی هسته Apple TV - Karing حذف شد؛ سرویس VPN قطع شد';
	@override String get appleTVUrlInvalid => 'URL نامعتبر است، لطفاًً Apple TV - Karing را باز کنید، کد QR نمایش داده شده توسط Karing را اسکن کنید';
	@override String appleTV404({required Object p}) => 'AppleTV:Karing[${p}] این عملکرد را ندارد، لطفاً ارتقا دهید و دوباره امتحان کنید';
	@override String appleCoreVersionNotMatch({required Object p}) => 'نسخه اصلی هسته مطابقت ندارد، لطفاًً [${p}] را ارتقا دهید و دوباره امتحان کنید';
	@override String get remoteProfileEditConfirm => 'پس از به‌روز رسانی تنظیمات، تغییرات گره بازیابی می شوند آیا می خواهید ادامه دهید؟';
	@override String get continueConnectConfirm => 'آیا می‌خواهید اتصال را ادامه دهید؟';
	@override String get mustBeValidHttpsURL => 'باید یک URL معتبر https باشد';
	@override String fileNotExistReinstall({required Object p}) => 'فایل [${p}] وجود ندارد، لطفاً دوباره نصب کنید';
	@override String get noNetworkConnect => 'بدون اتصال به اینترنت';
	@override String get sudoPassword => 'رمز عبور sudo (برای حالت TUN لازم است)';
	@override String get turnOffNetworkBeforeInstall => 'توصیه می‌شود قبل از نصب به‌روزرسانی، به [حالت هواپیما] بروید';
	@override String get latencyTestResolveIP => 'در هنگام بررسی دستی، IP خروجی حل شود';
	@override String get latencyTestConcurrency => 'همزمانی';
	@override String get edgeRuntimeNotInstalled => 'زمان اجرا Edge WebView2 روی دستگاه فعلی نصب نشده است و صفحه قابل نمایش نیست لطفاًً زمان اجرا Edge WebView2 (x64) را بارگیری و نصب کنید، برنامه را مجدداً راه‌اندازی کنید و دوباره امتحان کنید.';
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
class _Translations$AboutScreen$fa extends Translations$AboutScreen$en {
	_Translations$AboutScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get installRefer => 'منبع نصب';
	@override String get installTime => 'زمان نصب';
	@override String get versionChannel => 'کانال به‌روزرسانی خودکار';
	@override String get checkByProxy => 'فقط از طریق گره پروکسی فعلی به‌روزرسانی‌ها را بررسی کنید';
	@override String get autoDownloadPkg => 'دانلود خودکار بسته‌های به‌روزرسانی';
	@override String get disableAppImproveData => 'داده‌های بهبود کیفیت برنامه';
	@override String get disableUAReportTip => 'فعال کردن [${_root.AboutScreen.disableAppImproveData}] به ما کمک می‌کند تا پایداری و قابلیت استفاده از محصول را بهبود بخشیم؛ ما هیچ گونه اطلاعات شخصی مربوط به حریم خصوصی را جمع‌آوری نمی‌کنیم. غیرفعال کردن آن مانع از جمع‌آوری هرگونه داده توسط برنامه می‌شود.';
	@override String get devOptions => 'تنظیمات توسعه‌دهندگان';
	@override String get logLevel => 'سطح گزارش';
	@override String get viewFilsContent => 'مشاهدهٔ محتوای فایل';
	@override String get enablePprof => 'فعال‌سازی pprof';
	@override String get pprofPanel => 'پنل pprof';
	@override String get allowRemoteAccessPprof => 'اجازه دسترسی از راه دور به ${_root.AboutScreen.pprofPanel}';
	@override String get allowRemoteAccessHtmlBoard => 'اجازه دسترسی از راه دور به ${_root.SettingsScreen.htmlBoard}';
	@override String get useOriginalSBProfile => 'استفاده از پروفایل اصلی sing-box';
}

// Path: BackupAndSyncWebdavScreen
class _Translations$BackupAndSyncWebdavScreen$fa extends Translations$BackupAndSyncWebdavScreen$en {
	_Translations$BackupAndSyncWebdavScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get webdavServerUrl => 'آدرس URL سرور';
	@override String get webdavRequired => 'نمی‌تواند خالی باشد';
	@override String get webdavLoginFailed => 'ورود ناموفق بود:';
	@override String get webdavListFailed => 'دریافت لیست فایل ناموفق بود:';
}

// Path: DiversionGroupCustomEditScreen
class _Translations$DiversionGroupCustomEditScreen$fa extends Translations$DiversionGroupCustomEditScreen$en {
	_Translations$DiversionGroupCustomEditScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String invalidDomain({required Object p}) => 'نامعتبر [Domain]:${p}';
	@override String invalidIpCidr({required Object p}) => 'نامعتبر [IP Cidr]:${p}';
	@override String invalid({required Object p0, required Object p}) => 'نامعتبر [${p0}]:${p}';
	@override String invalidRuleSet({required Object p}) => 'نامعتبر [Rule Set]:${p} باید URL یک URL معتبر https باشد و یک فایل دودویی(binary) با پسوند فایل .srs باشد';
	@override String invalidRuleSetBuildIn({required Object p}) => 'نامعتبر [Rule Set(build-in)]:${p}، قالب geosite:xxx یا geoip:xxx یا acl:xxx است و xxx باید یک نام قانون معتبر باشد';
	@override String invalidPackageId({required Object p}) => 'نامعتبر [${_root.meta.packageName}]:${p}';
	@override String get setDiversionRule => 'راهنمایی: پس از ذخیره، به [${_root.meta.diversionRules}] بروید و قوانین مربوط را تنظیم کنید؛ در غیر این صورت اعمال نخواهند شد';
}

// Path: DiversionRuleDetectScreen
class _Translations$DiversionRuleDetectScreen$fa extends Translations$DiversionRuleDetectScreen$en {
	_Translations$DiversionRuleDetectScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'کشف قانون انحراف';
	@override String get rule => 'قانون:';
	@override String get outbound => 'سرور پروکسی:';
}

// Path: DiversionRulesScreen
class _Translations$DiversionRulesScreen$fa extends Translations$DiversionRulesScreen$en {
	_Translations$DiversionRulesScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get diversionRulesMatchTips => 'نکته: سعی کنید قوانین را از بالا به پایین مطابقت دهید؛ اگر هیچ قانونی مطابقت نداشت، از [نهایی] استفاده کنید.';
}

// Path: DnsSettingsScreen
class _Translations$DnsSettingsScreen$fa extends Translations$DnsSettingsScreen$en {
	_Translations$DnsSettingsScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get ispCanNotEmpty => 'ISP نمی‌تواند خالی باشد';
	@override String get urlCanNotEmpty => 'URL نمی‌تواند خالی باشد';
	@override String error({required Object p}) => 'نوع پشتیبانی نشده:${p}';
	@override String get dnsDesc => 'ستون اول داده‌های تأخیر، تأخیر استعلام اتصال مستقیم است؛\nستون دوم: اگر [[ترافیک پروکسی] حل DNS از طریق سرور پروکسی] روشن باشد: داده‌های تأخیر، تأخیر استعلام ارسال‌شده از طریق سرور پروکسی فعلی است؛ اگر [[ترافیک پروکسی] حل DNS از طریق سرور پروکسی] خاموش باشد: داده‌های تأخیر، تأخیر استعلام اتصال مستقیم است';
}

// Path: FileContentViewerScreen
class _Translations$FileContentViewerScreen$fa extends Translations$FileContentViewerScreen$en {
	_Translations$FileContentViewerScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'نمایش‌دهندهٔ محتوای فایل';
	@override String get clearFileContent => 'آیا از پاکسازی محتوای فایل اطمینان دارید؟';
	@override String get clearFileContentTips => 'آیا از پاکسازی محتوای فایل پروفایل اطمینان دارید؟ پاکسازی محتوای فایل پروفایل ممکن است باعث از دست رفتن داده یا عملیات غیرعادی نرم‌افزار شود؛ لطفاً با احتیاط عمل کنید.';
}

// Path: HomeScreen
class _Translations$HomeScreen$fa extends Translations$HomeScreen$en {
	_Translations$HomeScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String invalidServer({required Object p}) => '[${p}] دیگر معتبر نیست، لطفاً دوباره یک سرور انتخاب کنید';
	@override String disabledServer({required Object p}) => '[${p}] غیرفعال شده است، لطفاً دوباره یک سرور انتخاب کنید';
	@override String get expiredServer => 'هیچ سروری در دسترس نیست: ممکن است پیکربندی قدیمی یا غیرفعال باشد';
	@override String systemProxyTips({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}';
	@override String get myLinkEmpty => 'لطفاًً پیش از استفاده [لینک میان‌بر] را راه‌اندازی کنید';
	@override String tooMuchServers({required Object p, required Object p1}) => 'تعداد زیادی سرور پروکسی [${p}>${p1}] وجود دارد و ممکن است به دلیل محدودیت حافظه سیستم، اتصال امکان‌پذیر نباشد.';
	@override String tooMuchServers2({required Object p, required Object p1}) => 'تعداد زیاد سرورهای پروکسی [${p}>${p1}] ممکن است باعث کندی یا عدم دسترسی به اتصالات شود';
}

// Path: LaunchFailedScreen
class _Translations$LaunchFailedScreen$fa extends Translations$LaunchFailedScreen$en {
	_Translations$LaunchFailedScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get invalidProcess => 'اجرای نرم‌افزار ناموفق بود [نام‌ اجرایی پروسه نامعتبر]، لطفاً مجدد نرم‌افزار را در دایرکتوری دیگری نصب کنید';
	@override String get invalidProfile => 'اجرای نرم‌افزار ناموفق بود [دسترسی به پروفایل ناموفق بود]، لطفاً مجدد نرم‌افزار را نصب کنید';
	@override String get invalidVersion => 'اجرای نرم‌افزار ناموفق بود [ورژن نامعتبر]، لطفاً مجدد نرم‌افزار را نصب کنید';
	@override String get systemVersionLow => 'راه‌اندازی برنامه ناموفق بود [نسخه سیستم خیلی کم است]';
	@override String get invalidInstallPath => 'مسیر نصب نامعتبر است، لطفاً مجدد در مسیر معتبر نصب کنید';
}

// Path: MyProfilesMergeScreen
class _Translations$MyProfilesMergeScreen$fa extends Translations$MyProfilesMergeScreen$en {
	_Translations$MyProfilesMergeScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get profilesMerge => 'ادغام پروفایل‌ها';
	@override String get profilesMergeTarget => 'پروفایل هدف';
	@override String get profilesMergeSource => 'پروفایل مرجع';
	@override String get profilesMergeTips => 'راهنمایی: انحراف پروفایل مرجع حذف می‌شود';
}

// Path: NetCheckScreen
class _Translations$NetCheckScreen$fa extends Translations$NetCheckScreen$en {
	_Translations$NetCheckScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'بررسی شبکه';
	@override String get warn => 'توجه: به دلیل تأثیر محیط شبکه و قوانین انحراف، نتایج آزمون کاملاً معادل نتایج واقعی نیست.';
	@override String get invalidDomain => 'نام دامنه نامعتبر';
	@override String get connectivity => 'اتصال شبکه';
	@override String connectivityTestIpv4AllFailed({required Object p}) => 'تست اتصال Ipv4 همه‌ی [${p}] ناموفق بودند';
	@override String get connectivityTestIpv4Ok => 'اتصال Ipv4 موفق بود';
	@override String connectivityTestIpv6AllFailed({required Object p}) => 'تست اتصال Ipv6 همه‌ی [${p}] ناموفق بودند، شاید شبکه شما از Ipv6 پشتیبانی نکند';
	@override String get connectivityTestIpv6Ok => 'اتصال Ipv6 موفق بود';
	@override String get connectivityTestOk => 'شبکه به اینترنت متصل است';
	@override String get connectivityTestFailed => 'شبکه هنوز به اینترنت متصل نشده';
	@override String get remoteRulesetsDownloadOk => 'همه با موفقیت دانلود شدند';
	@override String get remoteRulesetsDownloadNotOk => 'در حال دانلود یا دانلود ناموفق بود';
	@override String get outbound => 'سرور پروکسی';
	@override String outboundOk({required Object p}) => '[${p}] اتصال موفق بود';
	@override String outboundFailed({required Object p1, required Object p2}) => '[${p1}] اتصال ناموفق \nارور:[${p2}]';
	@override String get dnsServer => 'سرور دی‌ان‌اس';
	@override String dnsOk({required Object p1, required Object p2, required Object p3, required Object p4}) => '[${p1}] درخواست دی‌ان‌اس موفق بود\nقانون دی‌ان‌اس: [${p2}]\nتاخیر: [${p3} ms]\nآدرس: [${p4}]';
	@override String dnsFailed({required Object p1, required Object p2, required Object p3}) => '[${p1}] جستجوی DNS ناموفق بود\nقانون DNS: [${p2}]\nخطا:[${p3}]';
	@override String get host => 'اتصال HTTP';
	@override String hostConnection({required Object p1, required Object p2, required Object p3}) => '[${p1}]\nقانون انحراف: [${p2}]\nسرور پروکسی: [${p3}]';
	@override String get hostConnectionOk => 'اتصال موفق شد';
	@override String hostConnectionFailed({required Object p}) => 'ارتباط ناموفق بود:[${p}]';
}

// Path: NetConnectionsFilterScreen
class _Translations$NetConnectionsFilterScreen$fa extends Translations$NetConnectionsFilterScreen$en {
	_Translations$NetConnectionsFilterScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get hostIp => 'دامنه/آی‌پی';
	@override String get app => 'نرم‌افزار';
	@override String get rule => 'قانون';
	@override String get chain => 'Outbound';
}

// Path: NetConnectionsScreen
class _Translations$NetConnectionsScreen$fa extends Translations$NetConnectionsScreen$en {
	_Translations$NetConnectionsScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get copyAsCSV => 'در فرمت CSV کپی شد';
	@override String get selectType => 'انتخاب نوع انحراف';
	@override String get loopbackWarning => 'ممکن است حلقه شبکه رخ داده باشد. لطفاًً تنظیمات آداپتور شبکه را بررسی کنید';
}

// Path: PerAppAndroidScreen
class _Translations$PerAppAndroidScreen$fa extends Translations$PerAppAndroidScreen$en {
	_Translations$PerAppAndroidScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'پروکسی به‌تفکیک برنامه';
	@override String get whiteListMode => 'حالت لیست سفید';
	@override String get whiteListModeTip => 'وقتی فعال باشد: فقط برنامه‌هایی که انتخاب شده‌اند پروکسی می‌شوند؛ وقتی فعال نباشد: فقط برنامه‌هایی که انتخاب نشده‌اند پروکسی می‌شوند';
}

// Path: RegionSettingsScreen
class _Translations$RegionSettingsScreen$fa extends Translations$RegionSettingsScreen$en {
	_Translations$RegionSettingsScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'کشور یا منطقه';
	@override String get Regions => 'راهنمایی: لطفاً کشور یا منطقه فعلی خود را انتخاب کنید در غیر این صورت ممکن‌است باعث مشکلات انحراف شبکه شود';
}

// Path: ServerSelectScreen
class _Translations$ServerSelectScreen$fa extends Translations$ServerSelectScreen$en {
	_Translations$ServerSelectScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'انتخاب سرور';
	@override String get autoSelectServer => 'انتخاب خودکار سرور با کمترین تأخیر';
	@override String get recentUse => 'اخیراً استفاده‌شده';
	@override String get myFav => 'علاقه‌مندی‌های من';
	@override String selectLocal({required Object p}) => 'سرور انتخاب شده یک آدرس محلی است و شاید به درستی عمل نکند :${p}';
	@override String get selectRequireEnableIPv6 => 'سرور انتخاب شده یک آدرس IPv6 است و نیاز به [فعال‌سازی IPv6] دارد';
	@override String get selectDisabled => 'این سرور غیرفعال شده است';
	@override String get error404 => 'تشخیص تأخیر با یک اخطار مواجه شده‌است، لطفاً بررسی کنید که کانفیگی با محتویات یکسان وجود دارد یا خیر';
}

// Path: SettingsScreen
class _Translations$SettingsScreen$fa extends Translations$SettingsScreen$en {
	_Translations$SettingsScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get getTranffic => 'دریافت ترافیک';
	@override String get tutorial => 'آموزش';
	@override String get commonlyUsedRulesets => 'قوانین رایج';
	@override String get htmlBoard => 'پنل آنلاین';
	@override String get dnsLeakDetection => 'تشخیص نشت DNS';
	@override String get proxyLeakDetection => 'تشخیص نشت پروکسی';
	@override String get speedTest => 'تست سرعت';
	@override String get rulesetDirectDownlad => 'دانلود مستقیم مجموعه قوانین';
	@override String get hideUnusedDiversionGroup => 'قوانین غیرفعال انحراف ترافیک را پنهان کنید';
	@override String get disableISPDiversionGroup => '[${_root.meta.isp}] ${_root.meta.diversionRules} را غیرفعال کنید';
	@override String get portSettingRule => 'قانون محور';
	@override String get portSettingDirectAll => 'مستقیم‌شدن همه';
	@override String get portSettingProxyAll => 'پروکسی‌شدن همه';
	@override String get portSettingControl => 'کنترل و همگام‌سازی';
	@override String get portSettingCluster => 'سرویس کلاستر';
	@override String get modifyPort => 'اصلاح پورت';
	@override String get modifyPortOccupied => 'پورت اشغال شده است لطفاً از پورت دیگری استفاده کنید';
	@override String get ipStrategyTips => 'قبل‌از فعال‌سازی لطفاً مطمئن شوید شبکه شما از IPv6 پشتیبانی می‌کند، وگرنه برخی ترافیک‌ها نمی‌توانند به‌صورت نرمال دردسترس باشند';
	@override String get tunAppendHttpProxy => 'پیوست دادن پروکسی HTTP به وی‌پی‌ان';
	@override String get tunAppendHttpProxyTips => 'برخی نرم‌افزار‌ها از کارت شبکه مجازی رد میشوند و مستقیم به پروکسی HTTP متصل می‌شوند';
	@override String get tunAllowBypassHttpProxy => 'اجازه عبور از پروکسی HTTP';
	@override String get tunAllowBypassHttpProxyDomain => 'دامنه‌ها مجاز به دور زدن پروکسی HTTP هستند';
	@override String get dnsEnableRule => 'فعال‌سازی قوانین انحراف دی‌ان‌اس';
	@override String get dnsEnableProxyResolveMode => '[${_root.meta.trafficProxy}] کانال حل دامنه';
	@override String get dnsEnableClientSubnet => '[${_root.meta.trafficDirect}] ECS را فعال کنید';
	@override String get dnsTestDomain => 'تست دامنه';
	@override String get dnsTestDomainInvalid => 'دامنه نامعتبر';
	@override String get dnsTypeOutbound => 'سرور پروکسی';
	@override String get dnsTypeDirect => _root.meta.trafficDirect;
	@override String get dnsTypeProxy => _root.meta.trafficProxy;
	@override String get dnsTypeResolver => 'سرور دی‌ان‌اس';
	@override String get dnsEnableRuleTips => 'پس از فعال‌سازی، نام دامنه بر اساس قوانین انحراف، سرور DNS مربوطه را برای حل انتخاب می‌کند';
	@override String get dnsEnableFakeIpTips => 'پس از فعال کردن FakeIP، اگر اتصال VPN قطع شود، ممکن است برنامه شما نیاز به راه‌اندازی مجدد داشته باشد؛ این قابلیت نیازمند فعال بودن [حالت TUN] است.';
	@override String get dnsTypeOutboundTips => 'حل نام دامنه برای [${_root.SettingsScreen.dnsTypeOutbound}]';
	@override String get dnsTypeDirectTips => 'حل نام دامنه برای [${_root.meta.trafficDirect}]';
	@override String get dnsTypeProxyTips => 'حل نام دامنه برای [${_root.meta.trafficProxy}]';
	@override String get dnsTypeResolverTips => 'حل نام دامنه برای [${_root.SettingsScreen.dnsTypeResolver}]';
	@override String get dnsAutoSetServer => 'به طور خودکار سرور را راه‌اندازی کنید';
	@override String get dnsResetServer => 'بازنشانی سرور';
	@override String get dnsEnableStaticIPForResolver => 'ترجیح حل IP ثابت';
	@override String get dnsEnableStaticIPForResolverTips => 'به طور موثر از آلوده شدن خود سرور DNS در طول حل و فصل جلوگیری کنید';
	@override String get inboundDomainResolve => 'حل نام دامنه‌های ورودی';
	@override String get privateDirect => 'اتصال مستقیم شبکه خصوصی';
	@override String inboundDomainResolveTips({required Object p}) => 'برخی از نام‌های دامنه که قوانین انحراف برای آن‌ها پیکربندی نشده است، باید ابتدا حل شوند تا با قوانین انحراف مبتنی بر IP مطابقت داشته باشند؛ این قابلیت بر درخواست‌های ورودی به پورت پروکسی [${p}] تأثیر می‌گذارد.';
	@override String get useRomoteRes => 'از منابع راه‌دور استفاده کنید';
	@override String get autoAppendRegion => 'به طور خودکار قوانین اساسی را پیوست کنید';
	@override String get autoSelect => 'انتخاب خودکار';
	@override String get tailscaleCreateConfirm => 'یک پیکربندی Tailscale ایجاد شود؟\n\nپیکربندی Tailscale ایجادشده هنگام اتصال VPN به‌طور خودکار قوانین مسیریابی را اضافه می‌کند\n"ip_cidr": \n[\n"100.64.0.0/10", \n"fd7a:115c:a1e0::/48"\n]';
	@override String get autoSelectServerIgnorePerProxyServer => 'سرورهای پروکسی [جلو/زنجیری] را نادیده بگیرید';
	@override String get autoSelectServerInterval => 'بازه زمانی بررسی تاخیر';
	@override String get autoSelectSelectedHealthCheckInterval => 'فاصله بررسی سلامت سرور فعلی';
	@override String get autoSelectServerReTestIfNetworkUpdate => 'بررسی مجدد تأخیر هنگام تغییر شبکه';
	@override String get autoSelectServerUpdateCurrentServerAfterManualUrltest => 'سرور فعلی را پس از تشخیص تأخیر دستی به‌روز کنید';
	@override String get autoSelectServerIntervalTips => 'هرچه فاصله تشخیص تاخیر کمتر باشد، داده‌های تاخیر سرور به موقع به‌روز می شود، اما منابع بیشتری را اشغال می کند و برق را سریعتر مصرف می کند';
	@override String get autoSelectSelectedHealthCheckIntervalTips => 'اگر تشخیص ناموفق باشد، گره تغییر می کند. اگر هنگام تعویض گره هیچ گره در دسترس پیدا نشد، گروه با تاخیر دوباره شناسایی می شود';
	@override String get autoSelectServerFavFirst => 'اولویت استفاده از [علاقه‌مندی‌های من]';
	@override String get autoSelectServerFavFirstTips => 'اگر لیست [علاقه‌مندی‌های من] خالی نبود از سرور‌های داخل [علاقه‌مندی‌های من] استفاده کن';
	@override String get autoSelectServerFilter => 'فیلترکردن سرور‌های نامعتبر';
	@override String autoSelectServerFilterTips({required Object p}) => 'سرورهایی که بررسی تأخیر آن‌ها ناموفق باشد فیلتر می‌شوند؛ اگر پس از فیلتر کردن هیچ سروری در دسترس نباشد، به‌جای آن از [${p}] سرور اول استفاده خواهد شد.';
	@override String get autoSelectServerLimitedNum => 'حداکثر تعداد سرور';
	@override String get autoSelectServerLimitedNumTips => 'سرورهای بیش از این تعداد فیلتر خواهند شد';
	@override String get numInvalid => 'عدد نامعتبر';
	@override String get hideInvalidServer => 'مخفی‌کردن سرور‌های نامعتبر';
	@override String get sortServer => 'مرتب‌سازی سرور';
	@override String get sortServerTips => 'مرتب‌سازی براساس تاخیر از کم به زیاد';
	@override String get selectServerHideRecommand => 'مخفی‌کردن [پیشنهادی]';
	@override String get selectServerHideRecent => 'مخفی‌کردن [اخیرا استفاده‌شده]';
	@override String get selectServerHideFav => 'مخفی‌کردن [علاقه‌مندی‌های من]';
	@override String get homeScreen => 'صفحه‌ خانه';
	@override String get theme => 'تِم';
	@override String get widgetsAlpha => 'شفافیت ابزارک‌ها';
	@override String get widgetsEmpty => 'هیچ ویجتی موجود نیست';
	@override String get backgroundImage => 'تصویر پس زمینه';
	@override String get myLink => 'لینک میان‌بر';
	@override String get autoConnectAfterLaunch => 'اتصال خودکار پس از راه‌اندازی';
	@override String get autoConnectAtBoot => 'اتصال خودکار پس از روشن شدن سیستم';
	@override String get automationWhitelist => 'فهرست سفید خودکارسازی';
	@override String get autoConnectAtBootTips => 'پشتیبانی سیستم مورد نیاز است؛ برخی سیستم‌ها ممکن است نیاز به فعال بودن [شروع خودکار] نیز داشته باشند.';
	@override String get hideAfterLaunch => 'پنهان کردن پنجره پس از راه‌اندازی';
	@override String get autoSetSystemProxy => 'تنظیم خودکار حالت پروکسی سیستم پس از اتصال';
	@override String get bypassSystemProxy => 'اجازه عبور از پروکسی سیستم';
	@override String get bypassSystemProxyDomain => 'نام های دامنه ای که مجاز به دور زدن پروکسی سیستم هستند';
	@override String get disconnectWhenQuit => 'قطع اتصال هنگام خروج از نرم‌افزار';
	@override String get autoAddToFirewall => 'اضافه کردن خودکار قوانین فایروال';
	@override String get excludeFromRecent => 'پنهان شدن از وظایف اخیر';
	@override String get wakeLock => 'قفل بیدارباش';
	@override String get hideVpn => 'مخفی کردن آیکون VPN';
	@override String get hideVpnTips => 'فعال کردن IPv6 باعث از کار افتادن این عملکرد خواهد شد.';
	@override String get allowBypass => 'به برنامه‌ها اجازه دهید VPN را دور بزنند';
	@override String get overrideAndroidVPN => 'بازنویسی Android VPN';
	@override String get importSuccess => 'افزودن موفق بود';
	@override String get rewriteConfirm => 'این فایل کانفیگ‌های محلی موجود را بازنویسی می‌کند. آیا می‌خواهید ادامه بدین؟';
	@override String get mergePerapp => 'ادغام لیست‌های محلی [${_root.PerAppAndroidScreen.title}]';
	@override String get networkShare => 'اشتراک‌گذاری شبکه';
	@override String get chainProxy => 'پروکسی زنجیره‌ای';
	@override String get frontProxy => 'پروکسی جلو/زنجیره';
	@override String frontProxyTips({required Object p}) => 'داده-> سرور پروکسی جلویی/زنجیری [پروکسی سرورهای چندگانه: از بالا به پایین]-> سرور پروکسی [${p}]-> سرور هدف';
	@override String postProxyTips({required Object p}) => 'داده->سرور پروکسی[${p}]->سرور پروکسی زنجیره‌ای[چند سرور پروکسی: از بالا به پایین]->سرور مقصد';
	@override String get allowOtherHostsConnect => 'اجازه اتصال دیگران';
	@override String allowOtherHostsConnectTips({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}';
	@override String get allowOtherHostsConnectWarn => 'به دلیل محدودیت‌های سیستم، پس از فعال شدن این گزینه، برنامه‌هایی که در این دستگاه از http برای دسترسی به شبکه استفاده می‌کنند، ممکن است نتوانند به درستی به شبکه متصل شوند.';
	@override String get tunAutoRoute => 'مسیر خودکار';
	@override String get tunDefaultRoute => 'مسیر پیش‌فرض';
	@override String get tunAutoRedirect => 'تغییر مسیر خودکار';
	@override String get tunStrictRoute => 'مسیر سخت‌گیرانه';
	@override String get tunStrictRouteTips => 'اگر پس از روشن کردن اشتراک‌گذاری، دیگران نمی‌توانند به این دستگاه دسترسی داشته باشند، لطفاًً این سوئیچ را خاموش کنید.';
	@override String get tunRouteExclude => 'استثنای مسیر';
	@override String get tunRouteExcludeTips => 'ترافیک محدوده‌های آدرس مستثنا دیگر وارد TUN نخواهد شد';
	@override String get tunRouteExcludeMulticast => 'چندپخشی';
	@override String get tunRouteExcludeTUN => 'TUN';
	@override String get loopbackAddress => 'آدرس لوپ‌بک';
	@override String get enableCluster => 'فعال‌سازی پروکسی Socks/Http خوشه‌ای';
	@override String get clusterAllowOtherHostsConnect => 'اجازه اتصال دیگران به خوشه';
	@override String clusterAllowOtherHostsConnectTips({required Object ip, required Object port}) => 'http://${ip}:${port}/get_proxies';
	@override String get clusterAuth => 'احراز هویت خوشه پروکسی';
	@override String get tunMode => 'حالت TUN';
	@override String get tuni4Address => 'آدرس آی‌پی';
	@override String get tunModeTips => 'حالت TUN تمام ترافیک سیستم را تحت کنترل خواهد گرفت [در این حالت می‌توانید پروکسی سیستم را غیرفعال نگه دارید]';
	@override String get needRunAsAdmin => 'این قابلیت نیازمند مجوز مدیر سیستم می‌باشد، لطفاً نرم‌افزار را مجدد با حالت مدیر (administrator) راه‌اندازی کنید';
	@override String get tunStack => 'Stack';
	@override String get tunHijackTips => 'پس از بسته شدن، درخواست های DNS از TUN مستقیماً به سرور DNS مربوطه ارسال می شود';
	@override String get launchAtStartup => 'اجرا در راه‌اندازی';
	@override String get quitWhenSwitchSystemUser => 'خروج از نرم‌افزار هنگام تعویض کاربران سیستم';
	@override String get handleScheme => 'فراخوانی Scheme سیستم';
	@override String get portableMode => 'حالت قابل‌حمل';
	@override String get portableModeDisableTips => 'اگر نیاز دارین از حالت قابل‌حمل خارج شوید لطفاً از [Karing] خارج شده و به‌صورت دستی پوشه [Profiles] هم مسیر با فایل [karing.exe] را حذف کنید';
	@override String get accessibility => 'دسترسی‌پذیری';
	@override String get handleKaringScheme => 'رسیدگی به فراخوانی karing://';
	@override String get handleClashScheme => 'رسیدگی به فراخوانی clash://';
	@override String get handleSingboxScheme => 'رسیدگی به فراخوانی sing-box://';
	@override String get alwayOnVPN => 'اتصال همیشه باز';
	@override String get disconnectAfterSleep => 'قطع اتصال پس از خواب سیستم';
	@override String get removeSystemVPNConfig => 'حذف پیکربندی وی‌پی‌ان سیستم';
	@override String get timeConnectOrDisconnect => 'اتصال/قطع اتصال برنامه‌ریزی شده';
	@override String get timeConnectOrDisconnectTips => 'برای اعمال شدن وی‌پی‌ان باید متصل باشد. پس از روشن‌شدن [خواب خودکار] غیرفعال می‌شود';
	@override String timeConnectAndDisconnectInterval({required Object p}) => 'فاصله اتصال/قطع اتصال نمی تواند کمتر از ${p} دقیقه باشد';
	@override String get disableFontScaler => 'غیرفعال‌سازی مقیاس‌بندی فونت(با راه‌اندازی مجدد اعمال می‌شود)';
	@override String get autoOrientation => 'چرخش صفحه را دنبال کنید';
	@override String get restartTakesEffect => 'با راه‌اندازی مجدد اعمال می‌شود';
	@override String get reconnectTakesEffect => 'پس از اتصال مجدد، اعمال خواهد شد.';
	@override String get resetSettings => 'بازنشانی تنظیمات';
	@override String get cleanCache => 'پاک کردن حافظه پنهان';
	@override String get cleanCacheDone => 'پاکسازی کامل شد';
	@override String get appleTestFlight => 'تست‌فلایت اپل';
	@override String get appleAppStore => 'اپ‌استور اپل';
	@override String hasNewVersion({required Object p}) => 'به‌روزرسانی نسخه ${p}';
	@override String get follow => 'مارو دنبال کنید';
	@override String get contactUs => 'ارتباط باما';
	@override String get supportUs => 'از ما حمایت کنید';
	@override String get rateInApp => 'امتیاز به ما';
	@override String get rateInAppStore => 'به ما در اپ‌استور امتیاز بدین';
}

// Path: UserAgreementScreen
class _Translations$UserAgreementScreen$fa extends Translations$UserAgreementScreen$en {
	_Translations$UserAgreementScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get privacyFirst => 'حریم‌خصوصی شما اولویت دارد';
	@override String get agreeAndContinue => 'پذیرفتن و ادامه';
}

// Path: VersionUpdateScreen
class _Translations$VersionUpdateScreen$fa extends Translations$VersionUpdateScreen$en {
	_Translations$VersionUpdateScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String versionReady({required Object p}) => 'نسخه جدید [${p}] آماده است';
	@override String get update => 'راه‌اندازی مجدد برای به‌روزرسانی';
	@override String get cancel => 'الان‌ نه';
}

// Path: loginScreen
class _Translations$loginScreen$fa extends Translations$loginScreen$en {
	_Translations$loginScreen$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get provider => 'ارائه‌دهنده VPN';
	@override String get providerName => 'کد/نام مستعار/URL برای ${_root.loginScreen.provider}';
	@override String get providerNameRequired => 'لطفاً کد/نام مستعار/URL مربوط به ${_root.loginScreen.provider} را وارد کنید';
	@override String get unsupportedProvider => '${_root.loginScreen.provider} پشتیبانی نمی‌شود';
	@override String get unsupportedProviderType => 'نوع ${_root.loginScreen.provider} پشتیبانی نمی‌شود';
	@override String get unActivedProvider => 'قابلیت اتصال ارائه‌دهنده فعال نشده است';
	@override String providerLoginSupportRequired({required Object p}) => 'برای دریافت کد/نام مستعار با ${_root.loginScreen.provider} تماس بگیرید\nبرای یکپارچه‌سازی ${_root.loginScreen.provider} به اینجا مراجعه کنید: ${p}';
	@override String get providerDisclaimer => 'سلب مسئولیت: ${_root.loginScreen.provider} یک سرویس شخص ثالث است و با این برنامه مرتبط نیست';
}

// Path: CommonWidget
class _Translations$CommonWidget$fa extends Translations$CommonWidget$en {
	_Translations$CommonWidget$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get diableAlwayOnVPN => 'اگر [وی‌پی‌ان همیشه روشن] روشن است لطفاً [وی‌پی‌ان همیشه روشن] را خاموش کنید و مجدد برای اتصال تلاش کنید';
	@override String get resetPort => 'لطفاًً پورت را به پورت موجود دیگری تغییر دهید یا برنامه ای را که پورت را اشغال می کند ببندید.';
}

// Path: main
class _Translations$main$fa extends Translations$main$en {
	_Translations$main$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$main$tray$fa tray = _Translations$main$tray$fa._(_root);
}

// Path: meta
class _Translations$meta$fa extends Translations$meta$en {
	_Translations$meta$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get enable => 'فعال‌سازی';
	@override String get disable => 'غیرفعال';
	@override String get bydefault => 'پیش‌فرض';
	@override String get filter => 'فیلتر';
	@override String get filterMethod => 'روش فیلتر';
	@override String get include => 'شامل شود';
	@override String get exclude => 'حذف کردن';
	@override String get all => 'همه';
	@override String get prefer => 'اولویت';
	@override String get only => 'فقط';
	@override String get open => 'باز کن';
	@override String get close => 'بستن';
	@override String get quit => 'خروج';
	@override String get add => 'افزودن';
	@override String get addSuccess => 'با‌موفقیت اضافه شد';
	@override String addFailed({required Object p}) => 'افزودن ناموفق بود:${p}';
	@override String get remove => 'حذف';
	@override String get removeConfirm => 'آیا از حذف اطمینان دارین؟';
	@override String get removed => 'حذف شد';
	@override String get support => 'پشتیبانی';
	@override String get edit => 'ویرایش کنید';
	@override String get view => 'مشاهده';
	@override String get more => 'بیشتر';
	@override String get tips => 'اطلاعات';
	@override String get selectAll => 'انتخاب همه';
	@override String get copy => 'کپی';
	@override String get paste => 'چسباندن';
	@override String get cut => 'برش';
	@override String get save => 'ذخیره کنید';
	@override String get ok => 'خُب';
	@override String get cancel => 'لغو';
	@override String get announce => 'اعلامیه';
	@override String get feedback => 'بازخورد';
	@override String get feedbackContent => 'محتوای بازخورد';
	@override String get feedbackContentHit => 'الزامی، تا 500 حرف';
	@override String get feedbackContentCannotEmpty => 'محتوای بازخورد نمی‌تواند خالی باشد';
	@override String get faq => 'سوالات متداول';
	@override String get htmlTools => 'مجموعه ابزارهای HTML';
	@override String get download => 'دانلود';
	@override String get upload => 'آپلود';
	@override String get downloadSpeed => 'سرعت دانلود';
	@override String get uploadSpeed => 'سرعت آپلود';
	@override String get loading => 'درحال بارگذاری…';
	@override String get convert => 'تبدیل';
	@override String get check => 'بررسی';
	@override String get detect => 'کشف';
	@override String get cache => 'حافظه نهان';
	@override String get cacheLimit => 'محدودیت حافظه نهان';
	@override String get days => 'روز';
	@override String get hours => 'ساعت';
	@override String get minutes => 'دقیقه';
	@override String get seconds => 'ثانیه';
	@override String get milliseconds => 'میلی‌ثانیه';
	@override String get tolerance => 'تلورانس';
	@override String get dateTimePeriod => 'دوره زمانی';
	@override String get protocol => 'پروتکل';
	@override String get search => 'جستجو';
	@override String get custom => 'سفارشی';
	@override String get inbound => 'ورودی';
	@override String get outbound => 'خروجی';
	@override String get destination => 'هدف';
	@override String get outletIpByCurrentSelected => 'IP خروجی';
	@override String get outletIpByDirect => 'IP خروجی:${_root.outboundRuleMode.direct}';
	@override String get connect => 'اتصال';
	@override String get disconnect => 'قطع‌ اتصال';
	@override String get reconnect => 'دوباره وصل شوید';
	@override String get connected => 'وصل شد';
	@override String get disconnected => 'قطع شد';
	@override String get connecting => 'درحال اتصال';
	@override String get connectTimeout => 'اتمام مهلت اتصال';
	@override String get timeout => 'مهلت زمانی';
	@override String get timeoutDuration => 'مدت زمان وقفه';
	@override String get runDuration => 'زمان اجرا';
	@override String get latency => 'تأخیر';
	@override String get latencyTest => 'بررسی تأخیر';
	@override String get language => 'زبان';
	@override String get next => 'بعدی';
	@override String get done => 'انجام‌شد';
	@override String get apply => 'اعمال';
	@override String get refresh => 'بارگذاری مجدد';
	@override String get retry => 'دوباره امتحان کنید؟';
	@override String get update => 'به‌روزرسانی';
	@override String get updateInterval => 'فاصله‌ی به‌روزرسانی';
	@override String get updateInterval5mTips => 'حداقل: 5 دقیقه';
	@override String updateFailed({required Object p}) => 'به‌روزرسانی ناموفق بود:${p}';
	@override String get samplingUnit => 'واحد زمان نمونه‌برداری';
	@override String get queryResultCount => 'تعداد نتایج پرس‌وجو';
	@override String queryLimit({required Object p}) => 'نمایش داده‌ها تا ${p}';
	@override String get none => 'هیچ‌کدام';
	@override String get start => 'شروع کنید';
	@override String get pause => 'مکث';
	@override String get reset => 'ریست';
	@override String get submit => 'ارسال';
	@override String get user => 'کاربر';
	@override String get account => 'نام‌کاربری';
	@override String get password => 'رمز‌عبور';
	@override String get decryptPasswordAES => 'گذرواژهٔ رمزگشایی AES';
	@override String get decryptPasswordAGE => 'گذرواژهٔ رمزگشایی AGE';
	@override String get preferOutboundDNS => 'برای حل نام دامنه گره‌ها، استفاده از DNS موجود در پیکربندی را ترجیح دهید';
	@override String get required => 'الزامی';
	@override String get type => 'نوع';
	@override String get path => 'مسیر';
	@override String get local => 'محلی';
	@override String get remote => 'از راه دور';
	@override String get other => 'دیگر';
	@override String get dns => 'DNS';
	@override String get url => 'URL';
	@override String get urlInvalid => 'URL نامعتبر';
	@override String get urlCannotEmpty => 'لینک نمی‌تواند خالی باشد';
	@override String get urlTooLong => 'URL خیلی طولانی است (>8182)';
	@override String get copyUrl => 'کپی‌کردن لینک';
	@override String get openUrl => 'بازکردن لینک';
	@override String get shareUrl => 'اشتراک لینک';
	@override String get speedTestUrl => 'URL تست سرعت';
	@override String get tls => 'TLS';
	@override String get userAgent => 'UserAgent';
	@override String get staticIP => 'IP استاتیک';
	@override String get staticIPTips => 'شما باید [TUN HijackDNS] یا [${_root.SettingsScreen.inboundDomainResolve}] را فعال کنید.';
	@override String get isp => _root.loginScreen.provider;
	@override String get domainSuffix => 'پسوند دامنه';
	@override String get domain => 'دامنه';
	@override String get domainKeyword => 'کلید‌واژه دامنه';
	@override String get domainRegex => 'عبارات باقاعده ی دامنه (Regex)';
	@override String get ip => 'IP';
	@override String get port => 'پورت';
	@override String get portRange => 'محدوده پورت';
	@override String get packageName => 'شناسه بسته برنامه';
	@override String get packageNameRegex => 'عبارت منظم شناسه بسته برنامه';
	@override String get processName => 'نام اجرایی پروسه';
	@override String get processPath => 'مسیر پروسه';
	@override String get processDir => 'فهرست فرآیندها';
	@override String get systemProxy => 'پروکسی سیستم';
	@override String get percentage => 'درصد';
	@override String get statistics => 'آمار';
	@override String get statisticsAndAnalysis => 'آمار و تحلیل';
	@override String get statisticsDataDesensitize => 'ناشناس‌سازی داده‌ها';
	@override String get statisticsDataDesensitizeTips => 'شناسه فرآیند/بسته/نام دامنه هدف/IP هدف و غیره با * جایگزین شده و پس از حساسیت‌زدایی ذخیره می‌شوند.';
	@override String get records => 'رکورد';
	@override String get requestRecords => 'سوابق درخواست‌ها';
	@override String get netInterfaces => 'رابط شبکه';
	@override String get netSpeed => 'سرعت';
	@override String get memoryTrendChart => 'نمودار روند حافظه';
	@override String get goroutinesTrendChart => 'نمودار روند GoRoutines';
	@override String get trafficTrendChart => 'نمودار روند ترافیک';
	@override String get trafficDistributionChart => 'نقشه توزیع ترافیک';
	@override String get connectionChart => 'نمودار روند اتصال';
	@override String get memoryChart => 'نمودار روند حافظه';
	@override String get trafficStatistics => 'آمار ترافیک';
	@override String get traffic => 'ترافیک';
	@override String get trafficTotal => 'کل ترافیک';
	@override String get trafficProxy => 'ترافیک پروکسی';
	@override String get trafficDirect => 'ترافیک مستقیم';
	@override String get website => 'وبسایت';
	@override String get memory => 'حافظه';
	@override String get outboundMode => 'حالت خروجی';
	@override String get rule => 'قانون';
	@override String get global => 'عمومی';
	@override String get qrcode => 'کد QR';
	@override String get qrcodeTooLong => 'متن برای نمایش خیلی طولانی است';
	@override String get qrcodeShare => 'اشتراک کدQR';
	@override String get textToQrcode => 'متن به کد QR';
	@override String get qrcodeScan => 'اسکن QRکد';
	@override String get qrcodeScanResult => 'نتایج اسکن';
	@override String get qrcodeScanFromImage => 'اسکن از عکس';
	@override String get qrcodeScanResultFailed => 'تجزیه عکس ناموفق بود، لطفاً مطمئن شوید اسکرین‌شات یک کدQR معتبر است';
	@override String get qrcodeScanResultEmpty => 'نتیجه اسکن خالی است';
	@override String get screenshot => 'اسکرین‌شات';
	@override String get backupAndSync => 'پشتیبان‌گیری و همگام‌سازی';
	@override String get autoBackup => 'پشتیبان‌گیری خودکار';
	@override String get noProfileGotAutoBackup => 'اگر داده‌هایی مانند [${_root.meta.myProfiles}] از بین بروند، می‌توانید آن‌ها را از [${_root.meta.backupAndSync}-${_root.meta.autoBackup}] یا سایر منابع پشتیبان (مانند iCloud یا Webdav و غیره) بازیابی کنید.';
	@override String get autoBackupAddProfile => 'بعد از اضافه کردن تنظیمات';
	@override String get autoBackupRemoveProfile => 'پس از حذف تنظیمات';
	@override String get profile => 'پیکربندی';
	@override String get currentProfile => 'پیکربندی فعلی';
	@override String get importAndExport => 'وارد‌کردن و خروجی‌گرفتن';
	@override String get import => 'وارد‌کردن';
	@override String get importFromUrl => 'وارد کردن از URL';
	@override String get export => 'خروجی‌گرفتن';
	@override String get send => 'ارسال کنید';
	@override String get receive => 'دریافت';
	@override String get sendConfirm => 'ارسال را تأیید می‌کنید؟';
	@override String get termOfUse => 'شرایط استفاده';
	@override String get privacyPolicy => 'سیاست حریم خصوصی';
	@override String get about => 'درباره';
	@override String get name => 'نام';
	@override String get version => 'نسخه';
	@override String get notice => 'اطلاعیه';
	@override String appNotifyWithReason({required Object p, required Object p1}) => 'اقدام: ${p}\nدلیل: ${p1}';
	@override String get sort => 'مرتب‌سازی';
	@override String get novice => 'حالت مبتدی';
	@override String get willCompleteAfterRebootInstall => 'لطفاًً دستگاه خود را مجدداً راه‌اندازی کنید تا نصب افزونه سیستم تکمیل شود.';
	@override String get willCompleteAfterRebootUninstall => 'لطفاًً دستگاه خود را مجدداً راه‌اندازی کنید تا حذف نصب افزونه سیستم تکمیل شود';
	@override String get requestNeedsUserApproval => '۱. [تنظیمات سیستم]-[حریم خصوصی و امنیت] - [مجاز کردن] Karing برای نصب افزونه‌های سیستم\n۲. [تنظیمات سیستم]-[عمومی]-[آیتم‌های ورود و افزونه‌ها]-[افزونه‌های شبکه] فعال‌سازی [karingServiceSE]\nپس از اتمام، دوباره متصل شوید\n۳. [تنظیمات سیستم]-[عمومی]-[آیتم‌های ورود و افزونه‌ها]-[افزونه‌ها] فعال‌سازی [karingServiceSE]\nپس از اتمام، دوباره متصل شوید';
	@override String get FullDiskAccessPermissionRequired => 'لطفاًً مجوز [karingServiceSE] را در [System Settings] - [Privacy and Security] - [Full Disk Access] فعال کنید و دوباره متصل شوید.';
	@override String get tvMode => 'حالت تلویزیون';
	@override String get recommended => 'پیشنهادی';
	@override String innerError({required Object p}) => 'خطای داخلی: ${p}';
	@override String get logicOperation => 'عملیات منطقی';
	@override String get share => 'اشتراک‌گذاری';
	@override String get candidateWord => 'کلمات پیشنهادی';
	@override String get keywordOrRegx => 'کلمات کلیدی / عبارت باقاعده';
	@override String get matchAttribute => 'ویژگی تطبیق';
	@override String get importFromClipboard => 'افزودن از کلیپ‌برد';
	@override String get exportToClipboard => 'خروجی به کلیپ‌بورد';
	@override String get server => 'سرور';
	@override String get ads => 'تبلیغات';
	@override String get adsRemove => 'تبلیغات را حذف کنید';
	@override String get donate => 'اهدا کنید';
	@override String get diversion => 'انحراف';
	@override String get diversionRules => 'قوانین انحراف';
	@override String get diversionCustomGroup => 'گروه انحراف سفارشی';
	@override String get circularDependency => 'وابستگی چرخه‌ای';
	@override String get urlTestCustomGroup => 'انتخاب خودکار سفارشی';
	@override String get urlTestCustomGroupPreProxyWarn => 'توجه: اگر \'[${_root.SettingsScreen.frontProxy}]\' را برای \'[${_root.meta.urlTestCustomGroup}]\' تنظیم کنید، قابلیت اصلی \'[${_root.SettingsScreen.chainProxy}]\' غیرفعال می‌شود و در نسخه‌ای از آینده منسوخ خواهد شد';
	@override String get urlTestCustomGroupChainProxyDeprecated => 'قابلیت اصلی \'[${_root.SettingsScreen.chainProxy}]\' در نسخه‌ای از آینده منسوخ خواهد شد. لطفاًً به‌جای آن از \'[${_root.SettingsScreen.frontProxy}]\' برای \'[${_root.meta.urlTestCustomGroup}]\' استفاده کنید';
	@override String get setting => 'تنظیمات';
	@override String get iCloud => 'iCloud';
	@override String get appleTV => 'Apple TV';
	@override String get webdav => 'WebDAV';
	@override String get lanSync => 'LAN Sync';
	@override String get lanSyncNotQuitTips => 'قبل از تکمیل همگام‌سازی از این قسمت خارج نشوید';
	@override String get deviceNoSpace => 'فضای خالی کافی ندارید';
	@override String get hideSystemApp => 'برنامه های سیستم را مخفی کنید';
	@override String get hideAppIcon => 'پنهان کردن نماد برنامه';
	@override String get hideDockIcon => 'پنهان کردن آیکون داک';
	@override String get remark => 'ملاحظات';
	@override String get remarkExist => 'ملاحظات از‌قبل وجود دارد، لطفاً از نام دیگری استفاده کنید';
	@override String get remarkCannotEmpty => 'ملاحظات نمی‌تواند خالی باشد';
	@override String get remarkTooLong => 'ملاحظات تا ۳۲ حرف';
	@override String get openDir => 'بازکردن دایرکتوری فایل';
	@override String get fileChoose => 'انتخاب فایل';
	@override String get filePathCannotEmpty => 'مسیر فایل نمی‌تواند خالی باشد';
	@override String fileNotExist({required Object p}) => 'فایل وجود ندارد:${p}';
	@override String fileTypeInvalid({required Object p}) => 'نوع فایل نامعتبر:${p}';
	@override String get uwpExemption => 'معافیت جداسازی شبکه UWP';
	@override String get rulesetGeoSite => 'GeoSite';
	@override String get rulesetGeoIp => 'GeoIP';
	@override String get rulesetAcl => 'ACL';
	@override String get getProfile => 'پیکربندی را دریافت کنید';
	@override String get addProfile => 'افزودن پروفایل';
	@override String get myProfiles => 'پروفایل‌ها';
	@override String get profileEdit => 'ویرایش پروفایل';
	@override String get profileEditUrlExist => 'آدرس URL از‌قبل وجود دارد، لطفاً از URL دیگری استفاده کنید';
	@override String get profileEditReloadAfterProfileUpdate => 'بارگذاری مجدد پس از به‌روزرسانی پروفایل';
	@override String get profileEditTestLatencyAfterProfileUpdate => 'شروع تست تاخیر پس از به‌روزرسانی خودکار پروفایل';
	@override String get profileEditTestLatencyAfterProfileUpdateTips => 'وی‌پی‌ان باید روشن و [بارگذاری مجدد پس از به‌روزرسانی پروفایل] فعال باشد';
	@override String get profileEditTestLatencyAutoRemove => 'خودکار سرورهای ناموفق در تست تاخیر را حذف کن';
	@override String get profileEditTestLatencyAutoRemoveTips => 'تا سه بار امتحان کنید';
	@override String get profileImport => 'وارد‌کردن فایل پروفایل';
	@override String get profileAddUrlOrContent => 'افزودن لینک پروفایل';
	@override String get profileExists => 'پروفایل از‌قبل وجود دارد، لطفاً آن را به‌طور مکرر اضافه نکنید';
	@override String get profileUrlOrContent => 'لینک/محتوای پروفایل';
	@override String get profileUrlOrContentHit => 'لینک/محتوای پروفایل [الزامی] (پشتیبانی از Clash، V2ray (پشتیبانی به‌صورت دسته‌ای)، Stash، Karing، Sing-box، Shadowsocks و لینک‌های پروفایل Sub)';
	@override String get profileUrlOrContentCannotEmpty => 'لینک پروفایل نمی‌تواند خالی باشد';
	@override String profileAddFailedFormatException({required Object p}) => 'فرمت اشتباه است، لطفاً آن را اصلاح کرده و مجدد اضافه کنید:${p}';
	@override String profileAddFailedThenDownloadAndImport({required Object p}) => 'افزودن نشد: ${p}، لطفاًً [UserAgent] را تغییر دهید و دوباره امتحان کنید، یا از مرورگر خود دستگاه برای باز کردن پیوند پیکربندی و وارد کردن فایل پیکربندی دانلود شده توسط مرورگر به این برنامه استفاده کنید.';
	@override String profileAddFailedHandshakeException({required Object p}) => 'افزودن ناموفق بود: ${p}، لطفاًً پروکسی را روشن کنید یا گره پروکسی فعلی را تغییر دهید و دوباره امتحان کنید';
	@override String get profileAddParseFailed => 'تجزیه پروفایل انجام نشد';
	@override String get profileAddNoServerAvaliable => 'هیچ سروری در دسترس نیست، لطفاًً مطمئن شوید که پیوند پیکربندی یا فایل پیکربندی معتبر است، اگر پیکربندی شما از GitHub آمده است، لطفاًً آدرس پیوند را از دکمه [Raw] در صفحه دریافت کنید';
	@override String get profileAddWrapSuccess => 'پیکربندی با موفقیت ایجاد شد، لطفاًً برای مشاهده به [${_root.meta.myProfiles}] بروید';
	@override String get latencyErrorHintConnectionRefused => 'اتصال رد شد. آدرس و پورت مربوطه را بررسی کنید، سپس دوباره امتحان کنید یا با ارائه دهنده VPN خود تماس بگیرید.';
	@override String get latencyErrorHintConnectionReset => 'اتصال قطع شد. دوباره امتحان کنید؛ اگر مشکل ادامه داشت، اتصال خود را بررسی کرده و با ارائه دهنده VPN خود تماس بگیرید.';
	@override String get latencyErrorHintConnectionClosed => 'اتصال قبل از پایان تست قطع شد. در صورت تداوم مشکل، دوباره امتحان کنید یا با ارائه دهنده VPN خود تماس بگیرید.';
	@override String get latencyErrorHintNetworkUnreachable => 'شبکه نتوانست به مقصد برسد. اتصال خود را بررسی کرده و دوباره امتحان کنید.';
	@override String get latencyErrorHintTimeout => 'تست خیلی طول کشید. اتصال خود را بررسی کرده و دوباره امتحان کنید.';
	@override String get latencyErrorHintDnsLookupFailed => 'نام قابل شناسایی نبود. تنظیمات اینترنت و DNS خود را بررسی کنید، سپس دوباره امتحان کنید.';
	@override String get latencyErrorHintDnsNoResponse => 'سرور DNS به موقع پاسخ نداد. سرور DNS و اتصال خود را بررسی کنید، سپس دوباره امتحان کنید.';
	@override String get latencyErrorHintDnsServerError => 'سرور DNS نتوانست جستجو را تکمیل کند. تنظیمات DNS خود را بررسی کنید یا بعداً دوباره امتحان کنید.';
	@override String get latencyErrorHintTlsHandshake => 'امکان برقراری اتصال امن وجود نداشت. تنظیمات اتصال مربوطه را بررسی کنید یا با ارائه دهنده VPN خود تماس بگیرید.';
	@override String get latencyErrorHintCertExpired => 'گواهی خارج از دوره اعتبار خود است. تاریخ و ساعت دستگاه خود را بررسی کنید؛ اگر صحیح است، با ارائه دهنده VPN خود تماس بگیرید.';
	@override String get latencyErrorHintCertNameMismatch => 'گواهی با آدرس درخواستی مطابقت ندارد. تنظیمات مربوط به سرور را با ارائه دهنده VPN خود بررسی کنید.';
	@override String get latencyErrorHintCertUntrusted => 'گواهی قابل تأیید نبود. با ارائه دهنده VPN خود تماس بگیرید.';
	@override String get latencyErrorHintHttpStatus => 'یک سرویس HTTP خطایی را برگرداند. دوباره امتحان کنید یا یک URL آزمایشی دیگر را در تنظیمات امتحان کنید.';
	@override String get latencyErrorHintInvalidHttpResponse => 'پاسخ، HTTP معتبری نبود. دوباره امتحان کنید یا آدرس اینترنتی آزمایشی و اتصال را بررسی کنید.';
	@override String get latencyErrorHintTooManyRedirects => 'آدرس اینترنتی آزمایشی بیش از حد تغییر مسیر داده است. URL آزمایشی را بررسی یا تغییر دهید.';
	@override String get latencyErrorHintCancelled => 'تست لغو شد. در صورت نیاز دوباره امتحان کنید.';
	@override String get latencyErrorHintUnknown => 'تست ناموفق بود. اتصال و تنظیمات خود را بررسی کرده و سپس دوباره امتحان کنید.';
}

// Path: isp
class _Translations$isp$fa extends Translations$isp$en {
	_Translations$isp$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get bind => 'اتصال به [${_root.meta.isp}]';
	@override String unbind({required Object p}) => 'لغو پیوند[${p}]';
	@override String faq({required Object p}) => 'سوالات متداول[${p}]';
	@override String customerService({required Object p}) => 'خدمات مشتری[${p}]';
	@override String follow({required Object p}) => 'دنبال کردن[${p}]';
	@override String get invalidOrExpired => '[${_root.meta.isp}] نامعتبر یا منقضی شده است';
}

// Path: permission
class _Translations$permission$fa extends Translations$permission$en {
	_Translations$permission$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get camera => 'دوربین';
	@override String get screen => 'ضبط صفحه';
	@override String get appQuery => 'دریافت فهرست برنامه‌ها';
	@override String request({required Object p}) => 'مجوزهای [${p}] را فعال کنید';
	@override String requestNeed({required Object p}) => 'لطفاًً مجوز [${p}] را فعال کنید';
}

// Path: tls
class _Translations$tls$fa extends Translations$tls$en {
	_Translations$tls$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get insecure => 'رد شدن از تأیید گواهی';
	@override String get ignoreBadCertificate => 'نادیده گرفتن خطاهای گواهی';
	@override String get affectProtocolTips => 'vless, vmess, trojan';
	@override String get fragmentEnable => 'بخش بندی TLS را فعال کنید';
	@override String get fragmentSize => 'اندازه بخش TLS';
	@override String get fragmentSleep => 'تأخیر بخش‌بندی TLS';
	@override String get mixedCaseSNIEnable => 'فعال‌سازی TLS Mixed SNI';
	@override String get paddingEnable => 'فعال کردن TLS Padding';
	@override String get paddingSize => 'اندازه TLS Padding';
}

// Path: outboundRuleMode
class _Translations$outboundRuleMode$fa extends Translations$outboundRuleMode$en {
	_Translations$outboundRuleMode$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get currentSelected => 'فعلی انتخاب شده';
	@override String get urltest => 'انتخاب خودکار';
	@override String get direct => 'مستقیم';
	@override String get block => 'مسدود';
}

// Path: dnsProxyResolveMode
class _Translations$dnsProxyResolveMode$fa extends Translations$dnsProxyResolveMode$en {
	_Translations$dnsProxyResolveMode$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get proxy => _root.outboundRuleMode.currentSelected;
	@override String get direct => _root.outboundRuleMode.direct;
	@override String get fakeip => 'FakeIP';
}

// Path: proxyStrategy
class _Translations$proxyStrategy$fa extends Translations$proxyStrategy$en {
	_Translations$proxyStrategy$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get perferProxy => '${_root.meta.prefer} ${_root.outboundRuleMode.currentSelected}';
	@override String get perferDirect => '${_root.meta.prefer} ${_root.outboundRuleMode.direct}';
	@override String get onlyProxy => '${_root.meta.only} ${_root.outboundRuleMode.currentSelected}';
	@override String get onlyDirect => '${_root.meta.only} ${_root.outboundRuleMode.direct}';
}

// Path: reloadReason
class _Translations$reloadReason$fa extends Translations$reloadReason$en {
	_Translations$reloadReason$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get latencyTest => '${_root.meta.latencyTest}-${_root.meta.profileEditTestLatencyAutoRemove}';
	@override String get profileUpdate => 'به‌روزرسانی‌های پیکربندی';
}

// Path: theme
class _Translations$theme$fa extends Translations$theme$en {
	_Translations$theme$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get light => 'رنگ روشن';
	@override String get dark => 'تیره';
	@override String get auto => 'خودکار';
}

// Path: main.tray
class _Translations$main$tray$fa extends Translations$main$tray$en {
	_Translations$main$tray$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get menuOpen => 'بازکردن';
	@override String get menuExit => 'بستن';
}

/// The flat map containing all translations for locale <fa>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'AboutScreen.installRefer' => 'منبع نصب',
			'AboutScreen.installTime' => 'زمان نصب',
			'AboutScreen.versionChannel' => 'کانال به‌روزرسانی خودکار',
			'AboutScreen.checkByProxy' => 'فقط از طریق گره پروکسی فعلی به‌روزرسانی‌ها را بررسی کنید',
			'AboutScreen.autoDownloadPkg' => 'دانلود خودکار بسته‌های به‌روزرسانی',
			'AboutScreen.disableAppImproveData' => 'داده‌های بهبود کیفیت برنامه',
			'AboutScreen.disableUAReportTip' => 'فعال کردن [${_root.AboutScreen.disableAppImproveData}] به ما کمک می‌کند تا پایداری و قابلیت استفاده از محصول را بهبود بخشیم؛ ما هیچ گونه اطلاعات شخصی مربوط به حریم خصوصی را جمع‌آوری نمی‌کنیم. غیرفعال کردن آن مانع از جمع‌آوری هرگونه داده توسط برنامه می‌شود.',
			'AboutScreen.devOptions' => 'تنظیمات توسعه‌دهندگان',
			'AboutScreen.logLevel' => 'سطح گزارش',
			'AboutScreen.viewFilsContent' => 'مشاهدهٔ محتوای فایل',
			'AboutScreen.enablePprof' => 'فعال‌سازی pprof',
			'AboutScreen.pprofPanel' => 'پنل pprof',
			'AboutScreen.allowRemoteAccessPprof' => 'اجازه دسترسی از راه دور به ${_root.AboutScreen.pprofPanel}',
			'AboutScreen.allowRemoteAccessHtmlBoard' => 'اجازه دسترسی از راه دور به ${_root.SettingsScreen.htmlBoard}',
			'AboutScreen.useOriginalSBProfile' => 'استفاده از پروفایل اصلی sing-box',
			'BackupAndSyncWebdavScreen.webdavServerUrl' => 'آدرس URL سرور',
			'BackupAndSyncWebdavScreen.webdavRequired' => 'نمی‌تواند خالی باشد',
			'BackupAndSyncWebdavScreen.webdavLoginFailed' => 'ورود ناموفق بود:',
			'BackupAndSyncWebdavScreen.webdavListFailed' => 'دریافت لیست فایل ناموفق بود:',
			'DiversionGroupCustomEditScreen.invalidDomain' => ({required Object p}) => 'نامعتبر [Domain]:${p}',
			'DiversionGroupCustomEditScreen.invalidIpCidr' => ({required Object p}) => 'نامعتبر [IP Cidr]:${p}',
			'DiversionGroupCustomEditScreen.invalid' => ({required Object p0, required Object p}) => 'نامعتبر [${p0}]:${p}',
			'DiversionGroupCustomEditScreen.invalidRuleSet' => ({required Object p}) => 'نامعتبر [Rule Set]:${p} باید URL یک URL معتبر https باشد و یک فایل دودویی(binary) با پسوند فایل .srs باشد',
			'DiversionGroupCustomEditScreen.invalidRuleSetBuildIn' => ({required Object p}) => 'نامعتبر [Rule Set(build-in)]:${p}، قالب geosite:xxx یا geoip:xxx یا acl:xxx است و xxx باید یک نام قانون معتبر باشد',
			'DiversionGroupCustomEditScreen.invalidPackageId' => ({required Object p}) => 'نامعتبر [${_root.meta.packageName}]:${p}',
			'DiversionGroupCustomEditScreen.setDiversionRule' => 'راهنمایی: پس از ذخیره، به [${_root.meta.diversionRules}] بروید و قوانین مربوط را تنظیم کنید؛ در غیر این صورت اعمال نخواهند شد',
			'DiversionRuleDetectScreen.title' => 'کشف قانون انحراف',
			'DiversionRuleDetectScreen.rule' => 'قانون:',
			'DiversionRuleDetectScreen.outbound' => 'سرور پروکسی:',
			'DiversionRulesScreen.diversionRulesMatchTips' => 'نکته: سعی کنید قوانین را از بالا به پایین مطابقت دهید؛ اگر هیچ قانونی مطابقت نداشت، از [نهایی] استفاده کنید.',
			'DnsSettingsScreen.ispCanNotEmpty' => 'ISP نمی‌تواند خالی باشد',
			'DnsSettingsScreen.urlCanNotEmpty' => 'URL نمی‌تواند خالی باشد',
			'DnsSettingsScreen.error' => ({required Object p}) => 'نوع پشتیبانی نشده:${p}',
			'DnsSettingsScreen.dnsDesc' => 'ستون اول داده‌های تأخیر، تأخیر استعلام اتصال مستقیم است؛\nستون دوم: اگر [[ترافیک پروکسی] حل DNS از طریق سرور پروکسی] روشن باشد: داده‌های تأخیر، تأخیر استعلام ارسال‌شده از طریق سرور پروکسی فعلی است؛ اگر [[ترافیک پروکسی] حل DNS از طریق سرور پروکسی] خاموش باشد: داده‌های تأخیر، تأخیر استعلام اتصال مستقیم است',
			'FileContentViewerScreen.title' => 'نمایش‌دهندهٔ محتوای فایل',
			'FileContentViewerScreen.clearFileContent' => 'آیا از پاکسازی محتوای فایل اطمینان دارید؟',
			'FileContentViewerScreen.clearFileContentTips' => 'آیا از پاکسازی محتوای فایل پروفایل اطمینان دارید؟ پاکسازی محتوای فایل پروفایل ممکن است باعث از دست رفتن داده یا عملیات غیرعادی نرم‌افزار شود؛ لطفاً با احتیاط عمل کنید.',
			'HomeScreen.invalidServer' => ({required Object p}) => '[${p}] دیگر معتبر نیست، لطفاً دوباره یک سرور انتخاب کنید',
			'HomeScreen.disabledServer' => ({required Object p}) => '[${p}] غیرفعال شده است، لطفاً دوباره یک سرور انتخاب کنید',
			'HomeScreen.expiredServer' => 'هیچ سروری در دسترس نیست: ممکن است پیکربندی قدیمی یا غیرفعال باشد',
			'HomeScreen.systemProxyTips' => ({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}',
			'HomeScreen.myLinkEmpty' => 'لطفاًً پیش از استفاده [لینک میان‌بر] را راه‌اندازی کنید',
			'HomeScreen.tooMuchServers' => ({required Object p, required Object p1}) => 'تعداد زیادی سرور پروکسی [${p}>${p1}] وجود دارد و ممکن است به دلیل محدودیت حافظه سیستم، اتصال امکان‌پذیر نباشد.',
			'HomeScreen.tooMuchServers2' => ({required Object p, required Object p1}) => 'تعداد زیاد سرورهای پروکسی [${p}>${p1}] ممکن است باعث کندی یا عدم دسترسی به اتصالات شود',
			'LaunchFailedScreen.invalidProcess' => 'اجرای نرم‌افزار ناموفق بود [نام‌ اجرایی پروسه نامعتبر]، لطفاً مجدد نرم‌افزار را در دایرکتوری دیگری نصب کنید',
			'LaunchFailedScreen.invalidProfile' => 'اجرای نرم‌افزار ناموفق بود [دسترسی به پروفایل ناموفق بود]، لطفاً مجدد نرم‌افزار را نصب کنید',
			'LaunchFailedScreen.invalidVersion' => 'اجرای نرم‌افزار ناموفق بود [ورژن نامعتبر]، لطفاً مجدد نرم‌افزار را نصب کنید',
			'LaunchFailedScreen.systemVersionLow' => 'راه‌اندازی برنامه ناموفق بود [نسخه سیستم خیلی کم است]',
			'LaunchFailedScreen.invalidInstallPath' => 'مسیر نصب نامعتبر است، لطفاً مجدد در مسیر معتبر نصب کنید',
			'MyProfilesMergeScreen.profilesMerge' => 'ادغام پروفایل‌ها',
			'MyProfilesMergeScreen.profilesMergeTarget' => 'پروفایل هدف',
			'MyProfilesMergeScreen.profilesMergeSource' => 'پروفایل مرجع',
			'MyProfilesMergeScreen.profilesMergeTips' => 'راهنمایی: انحراف پروفایل مرجع حذف می‌شود',
			'NetCheckScreen.title' => 'بررسی شبکه',
			'NetCheckScreen.warn' => 'توجه: به دلیل تأثیر محیط شبکه و قوانین انحراف، نتایج آزمون کاملاً معادل نتایج واقعی نیست.',
			'NetCheckScreen.invalidDomain' => 'نام دامنه نامعتبر',
			'NetCheckScreen.connectivity' => 'اتصال شبکه',
			'NetCheckScreen.connectivityTestIpv4AllFailed' => ({required Object p}) => 'تست اتصال Ipv4 همه‌ی [${p}] ناموفق بودند',
			'NetCheckScreen.connectivityTestIpv4Ok' => 'اتصال Ipv4 موفق بود',
			'NetCheckScreen.connectivityTestIpv6AllFailed' => ({required Object p}) => 'تست اتصال Ipv6 همه‌ی [${p}] ناموفق بودند، شاید شبکه شما از Ipv6 پشتیبانی نکند',
			'NetCheckScreen.connectivityTestIpv6Ok' => 'اتصال Ipv6 موفق بود',
			'NetCheckScreen.connectivityTestOk' => 'شبکه به اینترنت متصل است',
			'NetCheckScreen.connectivityTestFailed' => 'شبکه هنوز به اینترنت متصل نشده',
			'NetCheckScreen.remoteRulesetsDownloadOk' => 'همه با موفقیت دانلود شدند',
			'NetCheckScreen.remoteRulesetsDownloadNotOk' => 'در حال دانلود یا دانلود ناموفق بود',
			'NetCheckScreen.outbound' => 'سرور پروکسی',
			'NetCheckScreen.outboundOk' => ({required Object p}) => '[${p}] اتصال موفق بود',
			'NetCheckScreen.outboundFailed' => ({required Object p1, required Object p2}) => '[${p1}] اتصال ناموفق \nارور:[${p2}]',
			'NetCheckScreen.dnsServer' => 'سرور دی‌ان‌اس',
			'NetCheckScreen.dnsOk' => ({required Object p1, required Object p2, required Object p3, required Object p4}) => '[${p1}] درخواست دی‌ان‌اس موفق بود\nقانون دی‌ان‌اس: [${p2}]\nتاخیر: [${p3} ms]\nآدرس: [${p4}]',
			'NetCheckScreen.dnsFailed' => ({required Object p1, required Object p2, required Object p3}) => '[${p1}] جستجوی DNS ناموفق بود\nقانون DNS: [${p2}]\nخطا:[${p3}]',
			'NetCheckScreen.host' => 'اتصال HTTP',
			'NetCheckScreen.hostConnection' => ({required Object p1, required Object p2, required Object p3}) => '[${p1}]\nقانون انحراف: [${p2}]\nسرور پروکسی: [${p3}]',
			'NetCheckScreen.hostConnectionOk' => 'اتصال موفق شد',
			'NetCheckScreen.hostConnectionFailed' => ({required Object p}) => 'ارتباط ناموفق بود:[${p}]',
			'NetConnectionsFilterScreen.hostIp' => 'دامنه/آی‌پی',
			'NetConnectionsFilterScreen.app' => 'نرم‌افزار',
			'NetConnectionsFilterScreen.rule' => 'قانون',
			'NetConnectionsFilterScreen.chain' => 'Outbound',
			'NetConnectionsScreen.copyAsCSV' => 'در فرمت CSV کپی شد',
			'NetConnectionsScreen.selectType' => 'انتخاب نوع انحراف',
			'NetConnectionsScreen.loopbackWarning' => 'ممکن است حلقه شبکه رخ داده باشد. لطفاًً تنظیمات آداپتور شبکه را بررسی کنید',
			'PerAppAndroidScreen.title' => 'پروکسی به‌تفکیک برنامه',
			'PerAppAndroidScreen.whiteListMode' => 'حالت لیست سفید',
			'PerAppAndroidScreen.whiteListModeTip' => 'وقتی فعال باشد: فقط برنامه‌هایی که انتخاب شده‌اند پروکسی می‌شوند؛ وقتی فعال نباشد: فقط برنامه‌هایی که انتخاب نشده‌اند پروکسی می‌شوند',
			'RegionSettingsScreen.title' => 'کشور یا منطقه',
			'RegionSettingsScreen.Regions' => 'راهنمایی: لطفاً کشور یا منطقه فعلی خود را انتخاب کنید در غیر این صورت ممکن‌است باعث مشکلات انحراف شبکه شود',
			'ServerSelectScreen.title' => 'انتخاب سرور',
			'ServerSelectScreen.autoSelectServer' => 'انتخاب خودکار سرور با کمترین تأخیر',
			'ServerSelectScreen.recentUse' => 'اخیراً استفاده‌شده',
			'ServerSelectScreen.myFav' => 'علاقه‌مندی‌های من',
			'ServerSelectScreen.selectLocal' => ({required Object p}) => 'سرور انتخاب شده یک آدرس محلی است و شاید به درستی عمل نکند :${p}',
			'ServerSelectScreen.selectRequireEnableIPv6' => 'سرور انتخاب شده یک آدرس IPv6 است و نیاز به [فعال‌سازی IPv6] دارد',
			'ServerSelectScreen.selectDisabled' => 'این سرور غیرفعال شده است',
			'ServerSelectScreen.error404' => 'تشخیص تأخیر با یک اخطار مواجه شده‌است، لطفاً بررسی کنید که کانفیگی با محتویات یکسان وجود دارد یا خیر',
			'SettingsScreen.getTranffic' => 'دریافت ترافیک',
			'SettingsScreen.tutorial' => 'آموزش',
			'SettingsScreen.commonlyUsedRulesets' => 'قوانین رایج',
			'SettingsScreen.htmlBoard' => 'پنل آنلاین',
			'SettingsScreen.dnsLeakDetection' => 'تشخیص نشت DNS',
			'SettingsScreen.proxyLeakDetection' => 'تشخیص نشت پروکسی',
			'SettingsScreen.speedTest' => 'تست سرعت',
			'SettingsScreen.rulesetDirectDownlad' => 'دانلود مستقیم مجموعه قوانین',
			'SettingsScreen.hideUnusedDiversionGroup' => 'قوانین غیرفعال انحراف ترافیک را پنهان کنید',
			'SettingsScreen.disableISPDiversionGroup' => '[${_root.meta.isp}] ${_root.meta.diversionRules} را غیرفعال کنید',
			'SettingsScreen.portSettingRule' => 'قانون محور',
			'SettingsScreen.portSettingDirectAll' => 'مستقیم‌شدن همه',
			'SettingsScreen.portSettingProxyAll' => 'پروکسی‌شدن همه',
			'SettingsScreen.portSettingControl' => 'کنترل و همگام‌سازی',
			'SettingsScreen.portSettingCluster' => 'سرویس کلاستر',
			'SettingsScreen.modifyPort' => 'اصلاح پورت',
			'SettingsScreen.modifyPortOccupied' => 'پورت اشغال شده است لطفاً از پورت دیگری استفاده کنید',
			'SettingsScreen.ipStrategyTips' => 'قبل‌از فعال‌سازی لطفاً مطمئن شوید شبکه شما از IPv6 پشتیبانی می‌کند، وگرنه برخی ترافیک‌ها نمی‌توانند به‌صورت نرمال دردسترس باشند',
			'SettingsScreen.tunAppendHttpProxy' => 'پیوست دادن پروکسی HTTP به وی‌پی‌ان',
			'SettingsScreen.tunAppendHttpProxyTips' => 'برخی نرم‌افزار‌ها از کارت شبکه مجازی رد میشوند و مستقیم به پروکسی HTTP متصل می‌شوند',
			'SettingsScreen.tunAllowBypassHttpProxy' => 'اجازه عبور از پروکسی HTTP',
			'SettingsScreen.tunAllowBypassHttpProxyDomain' => 'دامنه‌ها مجاز به دور زدن پروکسی HTTP هستند',
			'SettingsScreen.dnsEnableRule' => 'فعال‌سازی قوانین انحراف دی‌ان‌اس',
			'SettingsScreen.dnsEnableProxyResolveMode' => '[${_root.meta.trafficProxy}] کانال حل دامنه',
			'SettingsScreen.dnsEnableClientSubnet' => '[${_root.meta.trafficDirect}] ECS را فعال کنید',
			'SettingsScreen.dnsTestDomain' => 'تست دامنه',
			'SettingsScreen.dnsTestDomainInvalid' => 'دامنه نامعتبر',
			'SettingsScreen.dnsTypeOutbound' => 'سرور پروکسی',
			'SettingsScreen.dnsTypeDirect' => _root.meta.trafficDirect,
			'SettingsScreen.dnsTypeProxy' => _root.meta.trafficProxy,
			'SettingsScreen.dnsTypeResolver' => 'سرور دی‌ان‌اس',
			'SettingsScreen.dnsEnableRuleTips' => 'پس از فعال‌سازی، نام دامنه بر اساس قوانین انحراف، سرور DNS مربوطه را برای حل انتخاب می‌کند',
			'SettingsScreen.dnsEnableFakeIpTips' => 'پس از فعال کردن FakeIP، اگر اتصال VPN قطع شود، ممکن است برنامه شما نیاز به راه‌اندازی مجدد داشته باشد؛ این قابلیت نیازمند فعال بودن [حالت TUN] است.',
			'SettingsScreen.dnsTypeOutboundTips' => 'حل نام دامنه برای [${_root.SettingsScreen.dnsTypeOutbound}]',
			'SettingsScreen.dnsTypeDirectTips' => 'حل نام دامنه برای [${_root.meta.trafficDirect}]',
			'SettingsScreen.dnsTypeProxyTips' => 'حل نام دامنه برای [${_root.meta.trafficProxy}]',
			'SettingsScreen.dnsTypeResolverTips' => 'حل نام دامنه برای [${_root.SettingsScreen.dnsTypeResolver}]',
			'SettingsScreen.dnsAutoSetServer' => 'به طور خودکار سرور را راه‌اندازی کنید',
			'SettingsScreen.dnsResetServer' => 'بازنشانی سرور',
			'SettingsScreen.dnsEnableStaticIPForResolver' => 'ترجیح حل IP ثابت',
			'SettingsScreen.dnsEnableStaticIPForResolverTips' => 'به طور موثر از آلوده شدن خود سرور DNS در طول حل و فصل جلوگیری کنید',
			'SettingsScreen.inboundDomainResolve' => 'حل نام دامنه‌های ورودی',
			'SettingsScreen.privateDirect' => 'اتصال مستقیم شبکه خصوصی',
			'SettingsScreen.inboundDomainResolveTips' => ({required Object p}) => 'برخی از نام‌های دامنه که قوانین انحراف برای آن‌ها پیکربندی نشده است، باید ابتدا حل شوند تا با قوانین انحراف مبتنی بر IP مطابقت داشته باشند؛ این قابلیت بر درخواست‌های ورودی به پورت پروکسی [${p}] تأثیر می‌گذارد.',
			'SettingsScreen.useRomoteRes' => 'از منابع راه‌دور استفاده کنید',
			'SettingsScreen.autoAppendRegion' => 'به طور خودکار قوانین اساسی را پیوست کنید',
			'SettingsScreen.autoSelect' => 'انتخاب خودکار',
			'SettingsScreen.tailscaleCreateConfirm' => 'یک پیکربندی Tailscale ایجاد شود؟\n\nپیکربندی Tailscale ایجادشده هنگام اتصال VPN به‌طور خودکار قوانین مسیریابی را اضافه می‌کند\n"ip_cidr": \n[\n"100.64.0.0/10", \n"fd7a:115c:a1e0::/48"\n]',
			'SettingsScreen.autoSelectServerIgnorePerProxyServer' => 'سرورهای پروکسی [جلو/زنجیری] را نادیده بگیرید',
			'SettingsScreen.autoSelectServerInterval' => 'بازه زمانی بررسی تاخیر',
			'SettingsScreen.autoSelectSelectedHealthCheckInterval' => 'فاصله بررسی سلامت سرور فعلی',
			'SettingsScreen.autoSelectServerReTestIfNetworkUpdate' => 'بررسی مجدد تأخیر هنگام تغییر شبکه',
			'SettingsScreen.autoSelectServerUpdateCurrentServerAfterManualUrltest' => 'سرور فعلی را پس از تشخیص تأخیر دستی به‌روز کنید',
			'SettingsScreen.autoSelectServerIntervalTips' => 'هرچه فاصله تشخیص تاخیر کمتر باشد، داده‌های تاخیر سرور به موقع به‌روز می شود، اما منابع بیشتری را اشغال می کند و برق را سریعتر مصرف می کند',
			'SettingsScreen.autoSelectSelectedHealthCheckIntervalTips' => 'اگر تشخیص ناموفق باشد، گره تغییر می کند. اگر هنگام تعویض گره هیچ گره در دسترس پیدا نشد، گروه با تاخیر دوباره شناسایی می شود',
			'SettingsScreen.autoSelectServerFavFirst' => 'اولویت استفاده از [علاقه‌مندی‌های من]',
			'SettingsScreen.autoSelectServerFavFirstTips' => 'اگر لیست [علاقه‌مندی‌های من] خالی نبود از سرور‌های داخل [علاقه‌مندی‌های من] استفاده کن',
			'SettingsScreen.autoSelectServerFilter' => 'فیلترکردن سرور‌های نامعتبر',
			'SettingsScreen.autoSelectServerFilterTips' => ({required Object p}) => 'سرورهایی که بررسی تأخیر آن‌ها ناموفق باشد فیلتر می‌شوند؛ اگر پس از فیلتر کردن هیچ سروری در دسترس نباشد، به‌جای آن از [${p}] سرور اول استفاده خواهد شد.',
			'SettingsScreen.autoSelectServerLimitedNum' => 'حداکثر تعداد سرور',
			'SettingsScreen.autoSelectServerLimitedNumTips' => 'سرورهای بیش از این تعداد فیلتر خواهند شد',
			'SettingsScreen.numInvalid' => 'عدد نامعتبر',
			'SettingsScreen.hideInvalidServer' => 'مخفی‌کردن سرور‌های نامعتبر',
			'SettingsScreen.sortServer' => 'مرتب‌سازی سرور',
			'SettingsScreen.sortServerTips' => 'مرتب‌سازی براساس تاخیر از کم به زیاد',
			'SettingsScreen.selectServerHideRecommand' => 'مخفی‌کردن [پیشنهادی]',
			'SettingsScreen.selectServerHideRecent' => 'مخفی‌کردن [اخیرا استفاده‌شده]',
			'SettingsScreen.selectServerHideFav' => 'مخفی‌کردن [علاقه‌مندی‌های من]',
			'SettingsScreen.homeScreen' => 'صفحه‌ خانه',
			'SettingsScreen.theme' => 'تِم',
			'SettingsScreen.widgetsAlpha' => 'شفافیت ابزارک‌ها',
			'SettingsScreen.widgetsEmpty' => 'هیچ ویجتی موجود نیست',
			'SettingsScreen.backgroundImage' => 'تصویر پس زمینه',
			'SettingsScreen.myLink' => 'لینک میان‌بر',
			'SettingsScreen.autoConnectAfterLaunch' => 'اتصال خودکار پس از راه‌اندازی',
			'SettingsScreen.autoConnectAtBoot' => 'اتصال خودکار پس از روشن شدن سیستم',
			'SettingsScreen.automationWhitelist' => 'فهرست سفید خودکارسازی',
			'SettingsScreen.autoConnectAtBootTips' => 'پشتیبانی سیستم مورد نیاز است؛ برخی سیستم‌ها ممکن است نیاز به فعال بودن [شروع خودکار] نیز داشته باشند.',
			'SettingsScreen.hideAfterLaunch' => 'پنهان کردن پنجره پس از راه‌اندازی',
			'SettingsScreen.autoSetSystemProxy' => 'تنظیم خودکار حالت پروکسی سیستم پس از اتصال',
			'SettingsScreen.bypassSystemProxy' => 'اجازه عبور از پروکسی سیستم',
			'SettingsScreen.bypassSystemProxyDomain' => 'نام های دامنه ای که مجاز به دور زدن پروکسی سیستم هستند',
			'SettingsScreen.disconnectWhenQuit' => 'قطع اتصال هنگام خروج از نرم‌افزار',
			'SettingsScreen.autoAddToFirewall' => 'اضافه کردن خودکار قوانین فایروال',
			'SettingsScreen.excludeFromRecent' => 'پنهان شدن از وظایف اخیر',
			'SettingsScreen.wakeLock' => 'قفل بیدارباش',
			'SettingsScreen.hideVpn' => 'مخفی کردن آیکون VPN',
			'SettingsScreen.hideVpnTips' => 'فعال کردن IPv6 باعث از کار افتادن این عملکرد خواهد شد.',
			'SettingsScreen.allowBypass' => 'به برنامه‌ها اجازه دهید VPN را دور بزنند',
			'SettingsScreen.overrideAndroidVPN' => 'بازنویسی Android VPN',
			'SettingsScreen.importSuccess' => 'افزودن موفق بود',
			'SettingsScreen.rewriteConfirm' => 'این فایل کانفیگ‌های محلی موجود را بازنویسی می‌کند. آیا می‌خواهید ادامه بدین؟',
			'SettingsScreen.mergePerapp' => 'ادغام لیست‌های محلی [${_root.PerAppAndroidScreen.title}]',
			'SettingsScreen.networkShare' => 'اشتراک‌گذاری شبکه',
			'SettingsScreen.chainProxy' => 'پروکسی زنجیره‌ای',
			'SettingsScreen.frontProxy' => 'پروکسی جلو/زنجیره',
			'SettingsScreen.frontProxyTips' => ({required Object p}) => 'داده-> سرور پروکسی جلویی/زنجیری [پروکسی سرورهای چندگانه: از بالا به پایین]-> سرور پروکسی [${p}]-> سرور هدف',
			'SettingsScreen.postProxyTips' => ({required Object p}) => 'داده->سرور پروکسی[${p}]->سرور پروکسی زنجیره‌ای[چند سرور پروکسی: از بالا به پایین]->سرور مقصد',
			'SettingsScreen.allowOtherHostsConnect' => 'اجازه اتصال دیگران',
			'SettingsScreen.allowOtherHostsConnectTips' => ({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}',
			'SettingsScreen.allowOtherHostsConnectWarn' => 'به دلیل محدودیت‌های سیستم، پس از فعال شدن این گزینه، برنامه‌هایی که در این دستگاه از http برای دسترسی به شبکه استفاده می‌کنند، ممکن است نتوانند به درستی به شبکه متصل شوند.',
			'SettingsScreen.tunAutoRoute' => 'مسیر خودکار',
			'SettingsScreen.tunDefaultRoute' => 'مسیر پیش‌فرض',
			'SettingsScreen.tunAutoRedirect' => 'تغییر مسیر خودکار',
			'SettingsScreen.tunStrictRoute' => 'مسیر سخت‌گیرانه',
			'SettingsScreen.tunStrictRouteTips' => 'اگر پس از روشن کردن اشتراک‌گذاری، دیگران نمی‌توانند به این دستگاه دسترسی داشته باشند، لطفاًً این سوئیچ را خاموش کنید.',
			'SettingsScreen.tunRouteExclude' => 'استثنای مسیر',
			'SettingsScreen.tunRouteExcludeTips' => 'ترافیک محدوده‌های آدرس مستثنا دیگر وارد TUN نخواهد شد',
			'SettingsScreen.tunRouteExcludeMulticast' => 'چندپخشی',
			'SettingsScreen.tunRouteExcludeTUN' => 'TUN',
			'SettingsScreen.loopbackAddress' => 'آدرس لوپ‌بک',
			'SettingsScreen.enableCluster' => 'فعال‌سازی پروکسی Socks/Http خوشه‌ای',
			'SettingsScreen.clusterAllowOtherHostsConnect' => 'اجازه اتصال دیگران به خوشه',
			'SettingsScreen.clusterAllowOtherHostsConnectTips' => ({required Object ip, required Object port}) => 'http://${ip}:${port}/get_proxies',
			'SettingsScreen.clusterAuth' => 'احراز هویت خوشه پروکسی',
			'SettingsScreen.tunMode' => 'حالت TUN',
			'SettingsScreen.tuni4Address' => 'آدرس آی‌پی',
			'SettingsScreen.tunModeTips' => 'حالت TUN تمام ترافیک سیستم را تحت کنترل خواهد گرفت [در این حالت می‌توانید پروکسی سیستم را غیرفعال نگه دارید]',
			'SettingsScreen.needRunAsAdmin' => 'این قابلیت نیازمند مجوز مدیر سیستم می‌باشد، لطفاً نرم‌افزار را مجدد با حالت مدیر (administrator) راه‌اندازی کنید',
			'SettingsScreen.tunStack' => 'Stack',
			'SettingsScreen.tunHijackTips' => 'پس از بسته شدن، درخواست های DNS از TUN مستقیماً به سرور DNS مربوطه ارسال می شود',
			'SettingsScreen.launchAtStartup' => 'اجرا در راه‌اندازی',
			'SettingsScreen.quitWhenSwitchSystemUser' => 'خروج از نرم‌افزار هنگام تعویض کاربران سیستم',
			'SettingsScreen.handleScheme' => 'فراخوانی Scheme سیستم',
			'SettingsScreen.portableMode' => 'حالت قابل‌حمل',
			'SettingsScreen.portableModeDisableTips' => 'اگر نیاز دارین از حالت قابل‌حمل خارج شوید لطفاً از [Karing] خارج شده و به‌صورت دستی پوشه [Profiles] هم مسیر با فایل [karing.exe] را حذف کنید',
			'SettingsScreen.accessibility' => 'دسترسی‌پذیری',
			'SettingsScreen.handleKaringScheme' => 'رسیدگی به فراخوانی karing://',
			'SettingsScreen.handleClashScheme' => 'رسیدگی به فراخوانی clash://',
			'SettingsScreen.handleSingboxScheme' => 'رسیدگی به فراخوانی sing-box://',
			'SettingsScreen.alwayOnVPN' => 'اتصال همیشه باز',
			'SettingsScreen.disconnectAfterSleep' => 'قطع اتصال پس از خواب سیستم',
			'SettingsScreen.removeSystemVPNConfig' => 'حذف پیکربندی وی‌پی‌ان سیستم',
			'SettingsScreen.timeConnectOrDisconnect' => 'اتصال/قطع اتصال برنامه‌ریزی شده',
			'SettingsScreen.timeConnectOrDisconnectTips' => 'برای اعمال شدن وی‌پی‌ان باید متصل باشد. پس از روشن‌شدن [خواب خودکار] غیرفعال می‌شود',
			'SettingsScreen.timeConnectAndDisconnectInterval' => ({required Object p}) => 'فاصله اتصال/قطع اتصال نمی تواند کمتر از ${p} دقیقه باشد',
			'SettingsScreen.disableFontScaler' => 'غیرفعال‌سازی مقیاس‌بندی فونت(با راه‌اندازی مجدد اعمال می‌شود)',
			'SettingsScreen.autoOrientation' => 'چرخش صفحه را دنبال کنید',
			'SettingsScreen.restartTakesEffect' => 'با راه‌اندازی مجدد اعمال می‌شود',
			'SettingsScreen.reconnectTakesEffect' => 'پس از اتصال مجدد، اعمال خواهد شد.',
			'SettingsScreen.resetSettings' => 'بازنشانی تنظیمات',
			'SettingsScreen.cleanCache' => 'پاک کردن حافظه پنهان',
			'SettingsScreen.cleanCacheDone' => 'پاکسازی کامل شد',
			'SettingsScreen.appleTestFlight' => 'تست‌فلایت اپل',
			'SettingsScreen.appleAppStore' => 'اپ‌استور اپل',
			'SettingsScreen.hasNewVersion' => ({required Object p}) => 'به‌روزرسانی نسخه ${p}',
			'SettingsScreen.follow' => 'مارو دنبال کنید',
			'SettingsScreen.contactUs' => 'ارتباط باما',
			'SettingsScreen.supportUs' => 'از ما حمایت کنید',
			'SettingsScreen.rateInApp' => 'امتیاز به ما',
			'SettingsScreen.rateInAppStore' => 'به ما در اپ‌استور امتیاز بدین',
			'UserAgreementScreen.privacyFirst' => 'حریم‌خصوصی شما اولویت دارد',
			'UserAgreementScreen.agreeAndContinue' => 'پذیرفتن و ادامه',
			'VersionUpdateScreen.versionReady' => ({required Object p}) => 'نسخه جدید [${p}] آماده است',
			'VersionUpdateScreen.update' => 'راه‌اندازی مجدد برای به‌روزرسانی',
			'VersionUpdateScreen.cancel' => 'الان‌ نه',
			'loginScreen.provider' => 'ارائه‌دهنده VPN',
			'loginScreen.providerName' => 'کد/نام مستعار/URL برای ${_root.loginScreen.provider}',
			'loginScreen.providerNameRequired' => 'لطفاً کد/نام مستعار/URL مربوط به ${_root.loginScreen.provider} را وارد کنید',
			'loginScreen.unsupportedProvider' => '${_root.loginScreen.provider} پشتیبانی نمی‌شود',
			'loginScreen.unsupportedProviderType' => 'نوع ${_root.loginScreen.provider} پشتیبانی نمی‌شود',
			'loginScreen.unActivedProvider' => 'قابلیت اتصال ارائه‌دهنده فعال نشده است',
			'loginScreen.providerLoginSupportRequired' => ({required Object p}) => 'برای دریافت کد/نام مستعار با ${_root.loginScreen.provider} تماس بگیرید\nبرای یکپارچه‌سازی ${_root.loginScreen.provider} به اینجا مراجعه کنید: ${p}',
			'loginScreen.providerDisclaimer' => 'سلب مسئولیت: ${_root.loginScreen.provider} یک سرویس شخص ثالث است و با این برنامه مرتبط نیست',
			'CommonWidget.diableAlwayOnVPN' => 'اگر [وی‌پی‌ان همیشه روشن] روشن است لطفاً [وی‌پی‌ان همیشه روشن] را خاموش کنید و مجدد برای اتصال تلاش کنید',
			'CommonWidget.resetPort' => 'لطفاًً پورت را به پورت موجود دیگری تغییر دهید یا برنامه ای را که پورت را اشغال می کند ببندید.',
			'main.tray.menuOpen' => 'بازکردن',
			'main.tray.menuExit' => 'بستن',
			'meta.enable' => 'فعال‌سازی',
			'meta.disable' => 'غیرفعال',
			'meta.bydefault' => 'پیش‌فرض',
			'meta.filter' => 'فیلتر',
			'meta.filterMethod' => 'روش فیلتر',
			'meta.include' => 'شامل شود',
			'meta.exclude' => 'حذف کردن',
			'meta.all' => 'همه',
			'meta.prefer' => 'اولویت',
			'meta.only' => 'فقط',
			'meta.open' => 'باز کن',
			'meta.close' => 'بستن',
			'meta.quit' => 'خروج',
			'meta.add' => 'افزودن',
			'meta.addSuccess' => 'با‌موفقیت اضافه شد',
			'meta.addFailed' => ({required Object p}) => 'افزودن ناموفق بود:${p}',
			'meta.remove' => 'حذف',
			'meta.removeConfirm' => 'آیا از حذف اطمینان دارین؟',
			'meta.removed' => 'حذف شد',
			'meta.support' => 'پشتیبانی',
			'meta.edit' => 'ویرایش کنید',
			'meta.view' => 'مشاهده',
			'meta.more' => 'بیشتر',
			'meta.tips' => 'اطلاعات',
			'meta.selectAll' => 'انتخاب همه',
			'meta.copy' => 'کپی',
			'meta.paste' => 'چسباندن',
			'meta.cut' => 'برش',
			'meta.save' => 'ذخیره کنید',
			'meta.ok' => 'خُب',
			'meta.cancel' => 'لغو',
			'meta.announce' => 'اعلامیه',
			'meta.feedback' => 'بازخورد',
			'meta.feedbackContent' => 'محتوای بازخورد',
			'meta.feedbackContentHit' => 'الزامی، تا 500 حرف',
			'meta.feedbackContentCannotEmpty' => 'محتوای بازخورد نمی‌تواند خالی باشد',
			'meta.faq' => 'سوالات متداول',
			'meta.htmlTools' => 'مجموعه ابزارهای HTML',
			'meta.download' => 'دانلود',
			'meta.upload' => 'آپلود',
			'meta.downloadSpeed' => 'سرعت دانلود',
			'meta.uploadSpeed' => 'سرعت آپلود',
			'meta.loading' => 'درحال بارگذاری…',
			'meta.convert' => 'تبدیل',
			'meta.check' => 'بررسی',
			'meta.detect' => 'کشف',
			'meta.cache' => 'حافظه نهان',
			'meta.cacheLimit' => 'محدودیت حافظه نهان',
			'meta.days' => 'روز',
			'meta.hours' => 'ساعت',
			'meta.minutes' => 'دقیقه',
			'meta.seconds' => 'ثانیه',
			'meta.milliseconds' => 'میلی‌ثانیه',
			'meta.tolerance' => 'تلورانس',
			'meta.dateTimePeriod' => 'دوره زمانی',
			'meta.protocol' => 'پروتکل',
			'meta.search' => 'جستجو',
			'meta.custom' => 'سفارشی',
			'meta.inbound' => 'ورودی',
			'meta.outbound' => 'خروجی',
			'meta.destination' => 'هدف',
			'meta.outletIpByCurrentSelected' => 'IP خروجی',
			'meta.outletIpByDirect' => 'IP خروجی:${_root.outboundRuleMode.direct}',
			'meta.connect' => 'اتصال',
			'meta.disconnect' => 'قطع‌ اتصال',
			'meta.reconnect' => 'دوباره وصل شوید',
			'meta.connected' => 'وصل شد',
			'meta.disconnected' => 'قطع شد',
			'meta.connecting' => 'درحال اتصال',
			'meta.connectTimeout' => 'اتمام مهلت اتصال',
			'meta.timeout' => 'مهلت زمانی',
			'meta.timeoutDuration' => 'مدت زمان وقفه',
			'meta.runDuration' => 'زمان اجرا',
			'meta.latency' => 'تأخیر',
			'meta.latencyTest' => 'بررسی تأخیر',
			'meta.language' => 'زبان',
			'meta.next' => 'بعدی',
			'meta.done' => 'انجام‌شد',
			'meta.apply' => 'اعمال',
			'meta.refresh' => 'بارگذاری مجدد',
			'meta.retry' => 'دوباره امتحان کنید؟',
			'meta.update' => 'به‌روزرسانی',
			'meta.updateInterval' => 'فاصله‌ی به‌روزرسانی',
			'meta.updateInterval5mTips' => 'حداقل: 5 دقیقه',
			'meta.updateFailed' => ({required Object p}) => 'به‌روزرسانی ناموفق بود:${p}',
			'meta.samplingUnit' => 'واحد زمان نمونه‌برداری',
			'meta.queryResultCount' => 'تعداد نتایج پرس‌وجو',
			'meta.queryLimit' => ({required Object p}) => 'نمایش داده‌ها تا ${p}',
			'meta.none' => 'هیچ‌کدام',
			'meta.start' => 'شروع کنید',
			'meta.pause' => 'مکث',
			'meta.reset' => 'ریست',
			'meta.submit' => 'ارسال',
			'meta.user' => 'کاربر',
			'meta.account' => 'نام‌کاربری',
			'meta.password' => 'رمز‌عبور',
			'meta.decryptPasswordAES' => 'گذرواژهٔ رمزگشایی AES',
			'meta.decryptPasswordAGE' => 'گذرواژهٔ رمزگشایی AGE',
			'meta.preferOutboundDNS' => 'برای حل نام دامنه گره‌ها، استفاده از DNS موجود در پیکربندی را ترجیح دهید',
			'meta.required' => 'الزامی',
			'meta.type' => 'نوع',
			'meta.path' => 'مسیر',
			'meta.local' => 'محلی',
			'meta.remote' => 'از راه دور',
			'meta.other' => 'دیگر',
			'meta.dns' => 'DNS',
			'meta.url' => 'URL',
			'meta.urlInvalid' => 'URL نامعتبر',
			'meta.urlCannotEmpty' => 'لینک نمی‌تواند خالی باشد',
			'meta.urlTooLong' => 'URL خیلی طولانی است (>8182)',
			'meta.copyUrl' => 'کپی‌کردن لینک',
			'meta.openUrl' => 'بازکردن لینک',
			'meta.shareUrl' => 'اشتراک لینک',
			'meta.speedTestUrl' => 'URL تست سرعت',
			'meta.tls' => 'TLS',
			'meta.userAgent' => 'UserAgent',
			'meta.staticIP' => 'IP استاتیک',
			'meta.staticIPTips' => 'شما باید [TUN HijackDNS] یا [${_root.SettingsScreen.inboundDomainResolve}] را فعال کنید.',
			'meta.isp' => _root.loginScreen.provider,
			'meta.domainSuffix' => 'پسوند دامنه',
			'meta.domain' => 'دامنه',
			'meta.domainKeyword' => 'کلید‌واژه دامنه',
			'meta.domainRegex' => 'عبارات باقاعده ی دامنه (Regex)',
			'meta.ip' => 'IP',
			'meta.port' => 'پورت',
			'meta.portRange' => 'محدوده پورت',
			'meta.packageName' => 'شناسه بسته برنامه',
			'meta.packageNameRegex' => 'عبارت منظم شناسه بسته برنامه',
			'meta.processName' => 'نام اجرایی پروسه',
			'meta.processPath' => 'مسیر پروسه',
			'meta.processDir' => 'فهرست فرآیندها',
			'meta.systemProxy' => 'پروکسی سیستم',
			'meta.percentage' => 'درصد',
			'meta.statistics' => 'آمار',
			'meta.statisticsAndAnalysis' => 'آمار و تحلیل',
			'meta.statisticsDataDesensitize' => 'ناشناس‌سازی داده‌ها',
			'meta.statisticsDataDesensitizeTips' => 'شناسه فرآیند/بسته/نام دامنه هدف/IP هدف و غیره با * جایگزین شده و پس از حساسیت‌زدایی ذخیره می‌شوند.',
			'meta.records' => 'رکورد',
			'meta.requestRecords' => 'سوابق درخواست‌ها',
			'meta.netInterfaces' => 'رابط شبکه',
			'meta.netSpeed' => 'سرعت',
			'meta.memoryTrendChart' => 'نمودار روند حافظه',
			'meta.goroutinesTrendChart' => 'نمودار روند GoRoutines',
			'meta.trafficTrendChart' => 'نمودار روند ترافیک',
			'meta.trafficDistributionChart' => 'نقشه توزیع ترافیک',
			'meta.connectionChart' => 'نمودار روند اتصال',
			'meta.memoryChart' => 'نمودار روند حافظه',
			'meta.trafficStatistics' => 'آمار ترافیک',
			'meta.traffic' => 'ترافیک',
			'meta.trafficTotal' => 'کل ترافیک',
			'meta.trafficProxy' => 'ترافیک پروکسی',
			'meta.trafficDirect' => 'ترافیک مستقیم',
			'meta.website' => 'وبسایت',
			'meta.memory' => 'حافظه',
			'meta.outboundMode' => 'حالت خروجی',
			'meta.rule' => 'قانون',
			'meta.global' => 'عمومی',
			'meta.qrcode' => 'کد QR',
			'meta.qrcodeTooLong' => 'متن برای نمایش خیلی طولانی است',
			'meta.qrcodeShare' => 'اشتراک کدQR',
			'meta.textToQrcode' => 'متن به کد QR',
			'meta.qrcodeScan' => 'اسکن QRکد',
			'meta.qrcodeScanResult' => 'نتایج اسکن',
			'meta.qrcodeScanFromImage' => 'اسکن از عکس',
			'meta.qrcodeScanResultFailed' => 'تجزیه عکس ناموفق بود، لطفاً مطمئن شوید اسکرین‌شات یک کدQR معتبر است',
			'meta.qrcodeScanResultEmpty' => 'نتیجه اسکن خالی است',
			'meta.screenshot' => 'اسکرین‌شات',
			'meta.backupAndSync' => 'پشتیبان‌گیری و همگام‌سازی',
			'meta.autoBackup' => 'پشتیبان‌گیری خودکار',
			'meta.noProfileGotAutoBackup' => 'اگر داده‌هایی مانند [${_root.meta.myProfiles}] از بین بروند، می‌توانید آن‌ها را از [${_root.meta.backupAndSync}-${_root.meta.autoBackup}] یا سایر منابع پشتیبان (مانند iCloud یا Webdav و غیره) بازیابی کنید.',
			'meta.autoBackupAddProfile' => 'بعد از اضافه کردن تنظیمات',
			'meta.autoBackupRemoveProfile' => 'پس از حذف تنظیمات',
			'meta.profile' => 'پیکربندی',
			'meta.currentProfile' => 'پیکربندی فعلی',
			'meta.importAndExport' => 'وارد‌کردن و خروجی‌گرفتن',
			'meta.import' => 'وارد‌کردن',
			'meta.importFromUrl' => 'وارد کردن از URL',
			'meta.export' => 'خروجی‌گرفتن',
			'meta.send' => 'ارسال کنید',
			'meta.receive' => 'دریافت',
			'meta.sendConfirm' => 'ارسال را تأیید می‌کنید؟',
			'meta.termOfUse' => 'شرایط استفاده',
			'meta.privacyPolicy' => 'سیاست حریم خصوصی',
			'meta.about' => 'درباره',
			'meta.name' => 'نام',
			'meta.version' => 'نسخه',
			'meta.notice' => 'اطلاعیه',
			'meta.appNotifyWithReason' => ({required Object p, required Object p1}) => 'اقدام: ${p}\nدلیل: ${p1}',
			'meta.sort' => 'مرتب‌سازی',
			'meta.novice' => 'حالت مبتدی',
			'meta.willCompleteAfterRebootInstall' => 'لطفاًً دستگاه خود را مجدداً راه‌اندازی کنید تا نصب افزونه سیستم تکمیل شود.',
			'meta.willCompleteAfterRebootUninstall' => 'لطفاًً دستگاه خود را مجدداً راه‌اندازی کنید تا حذف نصب افزونه سیستم تکمیل شود',
			'meta.requestNeedsUserApproval' => '۱. [تنظیمات سیستم]-[حریم خصوصی و امنیت] - [مجاز کردن] Karing برای نصب افزونه‌های سیستم\n۲. [تنظیمات سیستم]-[عمومی]-[آیتم‌های ورود و افزونه‌ها]-[افزونه‌های شبکه] فعال‌سازی [karingServiceSE]\nپس از اتمام، دوباره متصل شوید\n۳. [تنظیمات سیستم]-[عمومی]-[آیتم‌های ورود و افزونه‌ها]-[افزونه‌ها] فعال‌سازی [karingServiceSE]\nپس از اتمام، دوباره متصل شوید',
			'meta.FullDiskAccessPermissionRequired' => 'لطفاًً مجوز [karingServiceSE] را در [System Settings] - [Privacy and Security] - [Full Disk Access] فعال کنید و دوباره متصل شوید.',
			'meta.tvMode' => 'حالت تلویزیون',
			'meta.recommended' => 'پیشنهادی',
			'meta.innerError' => ({required Object p}) => 'خطای داخلی: ${p}',
			'meta.logicOperation' => 'عملیات منطقی',
			'meta.share' => 'اشتراک‌گذاری',
			'meta.candidateWord' => 'کلمات پیشنهادی',
			'meta.keywordOrRegx' => 'کلمات کلیدی / عبارت باقاعده',
			'meta.matchAttribute' => 'ویژگی تطبیق',
			'meta.importFromClipboard' => 'افزودن از کلیپ‌برد',
			'meta.exportToClipboard' => 'خروجی به کلیپ‌بورد',
			'meta.server' => 'سرور',
			'meta.ads' => 'تبلیغات',
			'meta.adsRemove' => 'تبلیغات را حذف کنید',
			'meta.donate' => 'اهدا کنید',
			'meta.diversion' => 'انحراف',
			'meta.diversionRules' => 'قوانین انحراف',
			'meta.diversionCustomGroup' => 'گروه انحراف سفارشی',
			'meta.circularDependency' => 'وابستگی چرخه‌ای',
			'meta.urlTestCustomGroup' => 'انتخاب خودکار سفارشی',
			'meta.urlTestCustomGroupPreProxyWarn' => 'توجه: اگر \'[${_root.SettingsScreen.frontProxy}]\' را برای \'[${_root.meta.urlTestCustomGroup}]\' تنظیم کنید، قابلیت اصلی \'[${_root.SettingsScreen.chainProxy}]\' غیرفعال می‌شود و در نسخه‌ای از آینده منسوخ خواهد شد',
			'meta.urlTestCustomGroupChainProxyDeprecated' => 'قابلیت اصلی \'[${_root.SettingsScreen.chainProxy}]\' در نسخه‌ای از آینده منسوخ خواهد شد. لطفاًً به‌جای آن از \'[${_root.SettingsScreen.frontProxy}]\' برای \'[${_root.meta.urlTestCustomGroup}]\' استفاده کنید',
			'meta.setting' => 'تنظیمات',
			'meta.iCloud' => 'iCloud',
			'meta.appleTV' => 'Apple TV',
			'meta.webdav' => 'WebDAV',
			'meta.lanSync' => 'LAN Sync',
			'meta.lanSyncNotQuitTips' => 'قبل از تکمیل همگام‌سازی از این قسمت خارج نشوید',
			'meta.deviceNoSpace' => 'فضای خالی کافی ندارید',
			'meta.hideSystemApp' => 'برنامه های سیستم را مخفی کنید',
			'meta.hideAppIcon' => 'پنهان کردن نماد برنامه',
			'meta.hideDockIcon' => 'پنهان کردن آیکون داک',
			'meta.remark' => 'ملاحظات',
			'meta.remarkExist' => 'ملاحظات از‌قبل وجود دارد، لطفاً از نام دیگری استفاده کنید',
			'meta.remarkCannotEmpty' => 'ملاحظات نمی‌تواند خالی باشد',
			'meta.remarkTooLong' => 'ملاحظات تا ۳۲ حرف',
			'meta.openDir' => 'بازکردن دایرکتوری فایل',
			'meta.fileChoose' => 'انتخاب فایل',
			'meta.filePathCannotEmpty' => 'مسیر فایل نمی‌تواند خالی باشد',
			'meta.fileNotExist' => ({required Object p}) => 'فایل وجود ندارد:${p}',
			'meta.fileTypeInvalid' => ({required Object p}) => 'نوع فایل نامعتبر:${p}',
			'meta.uwpExemption' => 'معافیت جداسازی شبکه UWP',
			'meta.rulesetGeoSite' => 'GeoSite',
			'meta.rulesetGeoIp' => 'GeoIP',
			'meta.rulesetAcl' => 'ACL',
			'meta.getProfile' => 'پیکربندی را دریافت کنید',
			'meta.addProfile' => 'افزودن پروفایل',
			'meta.myProfiles' => 'پروفایل‌ها',
			'meta.profileEdit' => 'ویرایش پروفایل',
			'meta.profileEditUrlExist' => 'آدرس URL از‌قبل وجود دارد، لطفاً از URL دیگری استفاده کنید',
			'meta.profileEditReloadAfterProfileUpdate' => 'بارگذاری مجدد پس از به‌روزرسانی پروفایل',
			'meta.profileEditTestLatencyAfterProfileUpdate' => 'شروع تست تاخیر پس از به‌روزرسانی خودکار پروفایل',
			'meta.profileEditTestLatencyAfterProfileUpdateTips' => 'وی‌پی‌ان باید روشن و [بارگذاری مجدد پس از به‌روزرسانی پروفایل] فعال باشد',
			'meta.profileEditTestLatencyAutoRemove' => 'خودکار سرورهای ناموفق در تست تاخیر را حذف کن',
			'meta.profileEditTestLatencyAutoRemoveTips' => 'تا سه بار امتحان کنید',
			'meta.profileImport' => 'وارد‌کردن فایل پروفایل',
			_ => null,
		} ?? switch (path) {
			'meta.profileAddUrlOrContent' => 'افزودن لینک پروفایل',
			'meta.profileExists' => 'پروفایل از‌قبل وجود دارد، لطفاً آن را به‌طور مکرر اضافه نکنید',
			'meta.profileUrlOrContent' => 'لینک/محتوای پروفایل',
			'meta.profileUrlOrContentHit' => 'لینک/محتوای پروفایل [الزامی] (پشتیبانی از Clash، V2ray (پشتیبانی به‌صورت دسته‌ای)، Stash، Karing، Sing-box، Shadowsocks و لینک‌های پروفایل Sub)',
			'meta.profileUrlOrContentCannotEmpty' => 'لینک پروفایل نمی‌تواند خالی باشد',
			'meta.profileAddFailedFormatException' => ({required Object p}) => 'فرمت اشتباه است، لطفاً آن را اصلاح کرده و مجدد اضافه کنید:${p}',
			'meta.profileAddFailedThenDownloadAndImport' => ({required Object p}) => 'افزودن نشد: ${p}، لطفاًً [UserAgent] را تغییر دهید و دوباره امتحان کنید، یا از مرورگر خود دستگاه برای باز کردن پیوند پیکربندی و وارد کردن فایل پیکربندی دانلود شده توسط مرورگر به این برنامه استفاده کنید.',
			'meta.profileAddFailedHandshakeException' => ({required Object p}) => 'افزودن ناموفق بود: ${p}، لطفاًً پروکسی را روشن کنید یا گره پروکسی فعلی را تغییر دهید و دوباره امتحان کنید',
			'meta.profileAddParseFailed' => 'تجزیه پروفایل انجام نشد',
			'meta.profileAddNoServerAvaliable' => 'هیچ سروری در دسترس نیست، لطفاًً مطمئن شوید که پیوند پیکربندی یا فایل پیکربندی معتبر است، اگر پیکربندی شما از GitHub آمده است، لطفاًً آدرس پیوند را از دکمه [Raw] در صفحه دریافت کنید',
			'meta.profileAddWrapSuccess' => 'پیکربندی با موفقیت ایجاد شد، لطفاًً برای مشاهده به [${_root.meta.myProfiles}] بروید',
			'meta.latencyErrorHintConnectionRefused' => 'اتصال رد شد. آدرس و پورت مربوطه را بررسی کنید، سپس دوباره امتحان کنید یا با ارائه دهنده VPN خود تماس بگیرید.',
			'meta.latencyErrorHintConnectionReset' => 'اتصال قطع شد. دوباره امتحان کنید؛ اگر مشکل ادامه داشت، اتصال خود را بررسی کرده و با ارائه دهنده VPN خود تماس بگیرید.',
			'meta.latencyErrorHintConnectionClosed' => 'اتصال قبل از پایان تست قطع شد. در صورت تداوم مشکل، دوباره امتحان کنید یا با ارائه دهنده VPN خود تماس بگیرید.',
			'meta.latencyErrorHintNetworkUnreachable' => 'شبکه نتوانست به مقصد برسد. اتصال خود را بررسی کرده و دوباره امتحان کنید.',
			'meta.latencyErrorHintTimeout' => 'تست خیلی طول کشید. اتصال خود را بررسی کرده و دوباره امتحان کنید.',
			'meta.latencyErrorHintDnsLookupFailed' => 'نام قابل شناسایی نبود. تنظیمات اینترنت و DNS خود را بررسی کنید، سپس دوباره امتحان کنید.',
			'meta.latencyErrorHintDnsNoResponse' => 'سرور DNS به موقع پاسخ نداد. سرور DNS و اتصال خود را بررسی کنید، سپس دوباره امتحان کنید.',
			'meta.latencyErrorHintDnsServerError' => 'سرور DNS نتوانست جستجو را تکمیل کند. تنظیمات DNS خود را بررسی کنید یا بعداً دوباره امتحان کنید.',
			'meta.latencyErrorHintTlsHandshake' => 'امکان برقراری اتصال امن وجود نداشت. تنظیمات اتصال مربوطه را بررسی کنید یا با ارائه دهنده VPN خود تماس بگیرید.',
			'meta.latencyErrorHintCertExpired' => 'گواهی خارج از دوره اعتبار خود است. تاریخ و ساعت دستگاه خود را بررسی کنید؛ اگر صحیح است، با ارائه دهنده VPN خود تماس بگیرید.',
			'meta.latencyErrorHintCertNameMismatch' => 'گواهی با آدرس درخواستی مطابقت ندارد. تنظیمات مربوط به سرور را با ارائه دهنده VPN خود بررسی کنید.',
			'meta.latencyErrorHintCertUntrusted' => 'گواهی قابل تأیید نبود. با ارائه دهنده VPN خود تماس بگیرید.',
			'meta.latencyErrorHintHttpStatus' => 'یک سرویس HTTP خطایی را برگرداند. دوباره امتحان کنید یا یک URL آزمایشی دیگر را در تنظیمات امتحان کنید.',
			'meta.latencyErrorHintInvalidHttpResponse' => 'پاسخ، HTTP معتبری نبود. دوباره امتحان کنید یا آدرس اینترنتی آزمایشی و اتصال را بررسی کنید.',
			'meta.latencyErrorHintTooManyRedirects' => 'آدرس اینترنتی آزمایشی بیش از حد تغییر مسیر داده است. URL آزمایشی را بررسی یا تغییر دهید.',
			'meta.latencyErrorHintCancelled' => 'تست لغو شد. در صورت نیاز دوباره امتحان کنید.',
			'meta.latencyErrorHintUnknown' => 'تست ناموفق بود. اتصال و تنظیمات خود را بررسی کرده و سپس دوباره امتحان کنید.',
			'diversionRulesKeep' => '${_root.meta.diversionRules} [${_root.meta.isp}] را نگه دارید',
			'diversionCustomGroupPreset' => 'از پیش تنظیم‌شده [${_root.meta.diversionCustomGroup}]',
			'diversionCustomGroupPresetTips' => 'توجه: موارد فعال به [${_root.meta.diversionCustomGroup}] و [${_root.meta.diversionRules}] اضافه/بازنویسی خواهند شد',
			'diversionCustomGroupAddTips' => 'توجه: ممکن است لازم باشد پس از افزودن، ترتیب را به‌صورت دستی تنظیم کنید، در غیر این صورت انحراف تازه اضافه‌شده ممکن است اعمال نشود.',
			'rulesetEnableTips' => 'راهنمایی: پس از فعال‌کردن گزینه‌ها، به [${_root.meta.diversionRules}] بروید و قوانین مربوط را تنظیم کنید؛ در غیر این صورت اعمال نخواهند شد',
			'ispUserAgentTips' => '[${_root.meta.isp}] انواع مختلف داده‌های اشتراک را بر اساس [UserAgent] در درخواست [HTTP] ارائه خواهد کرد.',
			'ispDiversionTips' => '[${_root.meta.isp}] قوانین انحراف ترافیک را ارائه می‌دهد؛ اشتراک‌های نوع [V2Ray] از قوانین انحراف ترافیک پشتیبانی نمی‌کنند',
			'isp.bind' => 'اتصال به [${_root.meta.isp}]',
			'isp.unbind' => ({required Object p}) => 'لغو پیوند[${p}]',
			'isp.faq' => ({required Object p}) => 'سوالات متداول[${p}]',
			'isp.customerService' => ({required Object p}) => 'خدمات مشتری[${p}]',
			'isp.follow' => ({required Object p}) => 'دنبال کردن[${p}]',
			'isp.invalidOrExpired' => '[${_root.meta.isp}] نامعتبر یا منقضی شده است',
			'permission.camera' => 'دوربین',
			'permission.screen' => 'ضبط صفحه',
			'permission.appQuery' => 'دریافت فهرست برنامه‌ها',
			'permission.request' => ({required Object p}) => 'مجوزهای [${p}] را فعال کنید',
			'permission.requestNeed' => ({required Object p}) => 'لطفاًً مجوز [${p}] را فعال کنید',
			'tls.insecure' => 'رد شدن از تأیید گواهی',
			'tls.ignoreBadCertificate' => 'نادیده گرفتن خطاهای گواهی',
			'tls.affectProtocolTips' => 'vless, vmess, trojan',
			'tls.fragmentEnable' => 'بخش بندی TLS را فعال کنید',
			'tls.fragmentSize' => 'اندازه بخش TLS',
			'tls.fragmentSleep' => 'تأخیر بخش‌بندی TLS',
			'tls.mixedCaseSNIEnable' => 'فعال‌سازی TLS Mixed SNI',
			'tls.paddingEnable' => 'فعال کردن TLS Padding',
			'tls.paddingSize' => 'اندازه TLS Padding',
			'outboundRuleMode.currentSelected' => 'فعلی انتخاب شده',
			'outboundRuleMode.urltest' => 'انتخاب خودکار',
			'outboundRuleMode.direct' => 'مستقیم',
			'outboundRuleMode.block' => 'مسدود',
			'dnsProxyResolveMode.proxy' => _root.outboundRuleMode.currentSelected,
			'dnsProxyResolveMode.direct' => _root.outboundRuleMode.direct,
			'dnsProxyResolveMode.fakeip' => 'FakeIP',
			'proxyStrategy.perferProxy' => '${_root.meta.prefer} ${_root.outboundRuleMode.currentSelected}',
			'proxyStrategy.perferDirect' => '${_root.meta.prefer} ${_root.outboundRuleMode.direct}',
			'proxyStrategy.onlyProxy' => '${_root.meta.only} ${_root.outboundRuleMode.currentSelected}',
			'proxyStrategy.onlyDirect' => '${_root.meta.only} ${_root.outboundRuleMode.direct}',
			'reloadReason.latencyTest' => '${_root.meta.latencyTest}-${_root.meta.profileEditTestLatencyAutoRemove}',
			'reloadReason.profileUpdate' => 'به‌روزرسانی‌های پیکربندی',
			'theme.light' => 'رنگ روشن',
			'theme.dark' => 'تیره',
			'theme.auto' => 'خودکار',
			'downloadProxyStrategy' => 'کانال دانلود',
			'dnsProxyResolveModeTips' => '[${_root.dnsProxyResolveMode.proxy}]: اتصال به سرور DNS از طریق سرور پروکسی برای حل نام دامنه\n[${_root.dnsProxyResolveMode.direct}]: برای حل نام دامنه مستقیماً به سرور DNS متصل شوید\n[${_root.dnsProxyResolveMode.fakeip}]: سرور پروکسی از طرف شما نام دامنه را حل می‌کند؛ در صورت قطع ارتباط VPN، ممکن است برنامه شما نیاز به راه‌اندازی مجدد داشته باشد؛ فقط برای ترافیک ورودی [TUN] اعمال می‌شود.',
			'routeFinal' => 'نهایی',
			'protocolSniff' => 'تشخیص پروتکل',
			'sendOrReceiveNotMatch' => ({required Object p}) => 'لطفاً از [${p}] استفاده کنید',
			'turnOffPrivateDirect' => 'لطفاًً ابتدا [اتصال مستقیم شبکه خصوصی] را فعال کنید',
			'targetConnectFailed' => ({required Object p}) => 'اتصال به [${p}] ناموفق بود، لطفاًً مطمئن شوید که دستگاه در همان LAN است',
			'appleTVSync' => 'همگام‌سازی پیکربندی هسته فعلی با Apple TV - Karing',
			'appleTVSyncDone' => 'همگام‌سازی کامل شد، لطفاًً برای باز کردن/راه‌اندازی مجدد اتصال به Apple TV - Karing بروید',
			'appleTVRemoveCoreConfig' => 'حذف پیکربندی هسته Apple TV - Karing',
			'appleTVRemoveCoreConfigDone' => 'پیکربندی هسته Apple TV - Karing حذف شد؛ سرویس VPN قطع شد',
			'appleTVUrlInvalid' => 'URL نامعتبر است، لطفاًً Apple TV - Karing را باز کنید، کد QR نمایش داده شده توسط Karing را اسکن کنید',
			'appleTV404' => ({required Object p}) => 'AppleTV:Karing[${p}] این عملکرد را ندارد، لطفاً ارتقا دهید و دوباره امتحان کنید',
			'appleCoreVersionNotMatch' => ({required Object p}) => 'نسخه اصلی هسته مطابقت ندارد، لطفاًً [${p}] را ارتقا دهید و دوباره امتحان کنید',
			'remoteProfileEditConfirm' => 'پس از به‌روز رسانی تنظیمات، تغییرات گره بازیابی می شوند آیا می خواهید ادامه دهید؟',
			'continueConnectConfirm' => 'آیا می‌خواهید اتصال را ادامه دهید؟',
			'mustBeValidHttpsURL' => 'باید یک URL معتبر https باشد',
			'fileNotExistReinstall' => ({required Object p}) => 'فایل [${p}] وجود ندارد، لطفاً دوباره نصب کنید',
			'noNetworkConnect' => 'بدون اتصال به اینترنت',
			'sudoPassword' => 'رمز عبور sudo (برای حالت TUN لازم است)',
			'turnOffNetworkBeforeInstall' => 'توصیه می‌شود قبل از نصب به‌روزرسانی، به [حالت هواپیما] بروید',
			'latencyTestResolveIP' => 'در هنگام بررسی دستی، IP خروجی حل شود',
			'latencyTestConcurrency' => 'همزمانی',
			'edgeRuntimeNotInstalled' => 'زمان اجرا Edge WebView2 روی دستگاه فعلی نصب نشده است و صفحه قابل نمایش نیست لطفاًً زمان اجرا Edge WebView2 (x64) را بارگیری و نصب کنید، برنامه را مجدداً راه‌اندازی کنید و دوباره امتحان کنید.',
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
