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
class TranslationsAr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$AboutScreen$ar AboutScreen = _Translations$AboutScreen$ar._(_root);
	@override late final _Translations$BackupAndSyncWebdavScreen$ar BackupAndSyncWebdavScreen = _Translations$BackupAndSyncWebdavScreen$ar._(_root);
	@override late final _Translations$DiversionGroupCustomEditScreen$ar DiversionGroupCustomEditScreen = _Translations$DiversionGroupCustomEditScreen$ar._(_root);
	@override late final _Translations$DiversionRuleDetectScreen$ar DiversionRuleDetectScreen = _Translations$DiversionRuleDetectScreen$ar._(_root);
	@override late final _Translations$DiversionRulesScreen$ar DiversionRulesScreen = _Translations$DiversionRulesScreen$ar._(_root);
	@override late final _Translations$DnsSettingsScreen$ar DnsSettingsScreen = _Translations$DnsSettingsScreen$ar._(_root);
	@override late final _Translations$FileContentViewerScreen$ar FileContentViewerScreen = _Translations$FileContentViewerScreen$ar._(_root);
	@override late final _Translations$HomeScreen$ar HomeScreen = _Translations$HomeScreen$ar._(_root);
	@override late final _Translations$LaunchFailedScreen$ar LaunchFailedScreen = _Translations$LaunchFailedScreen$ar._(_root);
	@override late final _Translations$MyProfilesMergeScreen$ar MyProfilesMergeScreen = _Translations$MyProfilesMergeScreen$ar._(_root);
	@override late final _Translations$NetCheckScreen$ar NetCheckScreen = _Translations$NetCheckScreen$ar._(_root);
	@override late final _Translations$NetConnectionsFilterScreen$ar NetConnectionsFilterScreen = _Translations$NetConnectionsFilterScreen$ar._(_root);
	@override late final _Translations$NetConnectionsScreen$ar NetConnectionsScreen = _Translations$NetConnectionsScreen$ar._(_root);
	@override late final _Translations$PerAppAndroidScreen$ar PerAppAndroidScreen = _Translations$PerAppAndroidScreen$ar._(_root);
	@override late final _Translations$RegionSettingsScreen$ar RegionSettingsScreen = _Translations$RegionSettingsScreen$ar._(_root);
	@override late final _Translations$ServerSelectScreen$ar ServerSelectScreen = _Translations$ServerSelectScreen$ar._(_root);
	@override late final _Translations$SettingsScreen$ar SettingsScreen = _Translations$SettingsScreen$ar._(_root);
	@override late final _Translations$UserAgreementScreen$ar UserAgreementScreen = _Translations$UserAgreementScreen$ar._(_root);
	@override late final _Translations$VersionUpdateScreen$ar VersionUpdateScreen = _Translations$VersionUpdateScreen$ar._(_root);
	@override late final _Translations$loginScreen$ar loginScreen = _Translations$loginScreen$ar._(_root);
	@override late final _Translations$CommonWidget$ar CommonWidget = _Translations$CommonWidget$ar._(_root);
	@override late final _Translations$main$ar main = _Translations$main$ar._(_root);
	@override late final _Translations$meta$ar meta = _Translations$meta$ar._(_root);
	@override String get diversionRulesKeep => 'احتفظ بـ [${_root.meta.isp}] ${_root.meta.diversionRules}';
	@override String get diversionCustomGroupPreset => 'الإعداد المسبق [مجموعة تحويل مخصصة]';
	@override String get diversionCustomGroupPresetTips => 'ملاحظة: ستتم إضافة/استبدال العناصر الممكّنة في [${_root.meta.diversionCustomGroup}] و[${_root.meta.diversionRules}]';
	@override String get diversionCustomGroupAddTips => 'ملاحظة: قد تحتاج إلى ضبط الفرز يدويًا بعد إضافته، وإلا فإن التحويل المضاف حديثًا قد لا يسري مفعوله.';
	@override String get rulesetEnableTips => 'نصيحة: بعد تشغيل الخيارات، يرجى الانتقال إلى [${_root.meta.diversionRules}] لتعيين القواعد ذات الصلة، وإلا فلن تصبح سارية المفعول';
	@override String get ispUserAgentTips => 'سيقدم [${_root.meta.isp}] أنواعًا مختلفة من بيانات الاشتراك بناءً على [UserAgent] في طلب [HTTP].';
	@override String get ispDiversionTips => 'يوفر [${_root.meta.isp}] قواعد تحويل حركة المرور؛ لا تدعم الاشتراكات من النوع [V2Ray] قواعد تحويل حركة المرور';
	@override late final _Translations$isp$ar isp = _Translations$isp$ar._(_root);
	@override late final _Translations$permission$ar permission = _Translations$permission$ar._(_root);
	@override late final _Translations$tls$ar tls = _Translations$tls$ar._(_root);
	@override late final _Translations$outboundRuleMode$ar outboundRuleMode = _Translations$outboundRuleMode$ar._(_root);
	@override late final _Translations$dnsProxyResolveMode$ar dnsProxyResolveMode = _Translations$dnsProxyResolveMode$ar._(_root);
	@override late final _Translations$proxyStrategy$ar proxyStrategy = _Translations$proxyStrategy$ar._(_root);
	@override late final _Translations$reloadReason$ar reloadReason = _Translations$reloadReason$ar._(_root);
	@override late final _Translations$theme$ar theme = _Translations$theme$ar._(_root);
	@override String get downloadProxyStrategy => 'قناة التنزيل';
	@override String get dnsProxyResolveModeTips => '[${_root.dnsProxyResolveMode.proxy}]: الاتصال بخادم DNS من خلال خادم الوكيل لحل اسم المجال\n[${_root.dnsProxyResolveMode.direct}]: الاتصال مباشرة بخادم DNS لحل اسم المجال\n[${_root.dnsProxyResolveMode.fakeip}]: يقوم خادم الوكيل بحل اسم المجال نيابةً عنك؛ إذا انفصلت عن شبكة VPN، فقد يلزم إعادة تشغيل تطبيقك؛ ينطبق فقط على حركة المرور الواردة من [TUN]';
	@override String get routeFinal => 'نهائي';
	@override String get protocolSniff => 'الكشف عن البروتوكول';
	@override String sendOrReceiveNotMatch({required Object p}) => 'الرجاء استخدام [${p}]';
	@override String get turnOffPrivateDirect => 'يرجى تمكين [الاتصال المباشر بالشبكة الخاصة] أولاً';
	@override String targetConnectFailed({required Object p}) => 'فشل الاتصال بـ [${p}]، يرجى التأكد من وجود الجهاز في نفس الشبكة المحلية (LAN)';
	@override String get appleTVSync => 'مزامنة التكوين الأساسي الحالي مع Apple TV - Karing';
	@override String get appleTVSyncDone => 'اكتملت المزامنة، برجاء الانتقال إلى Apple TV - Karing لفتح/إعادة تشغيل الاتصال';
	@override String get appleTVRemoveCoreConfig => 'حذف التكوين الأساسي لـ Apple TV - Karing';
	@override String get appleTVRemoveCoreConfigDone => 'Apple TV - تم حذف الملف التعريفي الأساسي لـ Karing؛ وتم قطع اتصال خدمة VPN';
	@override String get appleTVUrlInvalid => 'عنوان URL غير صالح، يرجى فتح Apple TV - Karing، ومسح رمز QR الذي يعرضه Karing';
	@override String appleTV404({required Object p}) => 'AppleTV:Karing[${p}] لا يحتوي على هذه الوظيفة، يرجى الترقية والمحاولة مرة أخرى';
	@override String appleCoreVersionNotMatch({required Object p}) => 'لا يتطابق الإصدار الرئيسي الأساسي، يرجى ترقية [${p}] والمحاولة مرة أخرى';
	@override String get remoteProfileEditConfirm => 'بعد تحديث التكوين، ستتم استعادة تعديلات العقدة. هل تريد المتابعة؟';
	@override String get continueConnectConfirm => 'هل تريد متابعة الاتصال؟';
	@override String get mustBeValidHttpsURL => 'يجب أن يكون عنوان URL HTTPS صالح';
	@override String fileNotExistReinstall({required Object p}) => 'الملف مفقود [${p}]، يرجى إعادة التثبيت';
	@override String get noNetworkConnect => 'لا يوجد اتصال بالإنترنت';
	@override String get sudoPassword => 'كلمة مرور sudo (مطلوبة لوضع TUN)';
	@override String get turnOffNetworkBeforeInstall => 'يوصى بالتبديل إلى [وضع الطيران] قبل تثبيت التحديث';
	@override String get latencyTestResolveIP => 'أثناء الفحص اليدوي، يتم حل عنوان IP للخروج';
	@override String get latencyTestConcurrency => 'التزامن';
	@override String get edgeRuntimeNotInstalled => 'لم يتم تثبيت وقت تشغيل Edge WebView2 على الجهاز الحالي ولا يمكن عرض الصفحة، يرجى تنزيل وتثبيت وقت تشغيل Edge WebView2 (x64)، وإعادة تشغيل التطبيق والمحاولة مرة أخرى.';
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
class _Translations$AboutScreen$ar extends Translations$AboutScreen$en {
	_Translations$AboutScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get installRefer => 'مصدر التثبيت';
	@override String get installTime => 'وقت التثبيت';
	@override String get versionChannel => 'قناة التحديث التلقائي';
	@override String get checkByProxy => 'تحقق من التحديثات فقط عبر عقدة الوكيل الحالية';
	@override String get autoDownloadPkg => 'تنزيل حزم التحديث تلقائيًا';
	@override String get disableAppImproveData => 'بيانات تحسين التطبيق';
	@override String get disableUAReportTip => 'تفعيل [${_root.AboutScreen.disableAppImproveData}] يساعدنا على تحسين استقرار المنتج وسهولة استخدامه؛ ولا نقوم بجمع أي بيانات شخصية. تعطيله سيمنع التطبيق من جمع أي بيانات.';
	@override String get devOptions => 'خيارات للمطور';
	@override String get logLevel => 'مستوى السجل';
	@override String get viewFilsContent => 'عرض الملفات';
	@override String get enablePprof => 'تمكين pprof';
	@override String get pprofPanel => 'pprof لوحة';
	@override String get allowRemoteAccessPprof => 'السماح بالوصول عن بعد إلى ${_root.AboutScreen.pprofPanel}';
	@override String get allowRemoteAccessHtmlBoard => 'السماح بالوصول عن بعد إلى ${_root.SettingsScreen.htmlBoard}';
	@override String get useOriginalSBProfile => 'استخدم تكوين sing-box الأصلي';
}

// Path: BackupAndSyncWebdavScreen
class _Translations$BackupAndSyncWebdavScreen$ar extends Translations$BackupAndSyncWebdavScreen$en {
	_Translations$BackupAndSyncWebdavScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get webdavServerUrl => 'عنوان URL الخادم';
	@override String get webdavRequired => 'لايمكن ان يكون فارغا';
	@override String get webdavLoginFailed => 'فشل تسجيل الدخول:';
	@override String get webdavListFailed => 'فشل في الحصول على قائمة الملفات:';
}

// Path: DiversionGroupCustomEditScreen
class _Translations$DiversionGroupCustomEditScreen$ar extends Translations$DiversionGroupCustomEditScreen$en {
	_Translations$DiversionGroupCustomEditScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String invalidDomain({required Object p}) => 'غير صالح [Domain]:${p}';
	@override String invalidIpCidr({required Object p}) => 'غير صالح [IP Cidr]:${p}';
	@override String invalid({required Object p0, required Object p}) => 'غير صالح [${p0}]:${p}';
	@override String invalidRuleSet({required Object p}) => 'غير صالح [Rule Set]:${p}، يجب أن يكون عنوان URL عنوان URL HTTPS صالحًا وملفًا ثنائيًا بامتداد .srs';
	@override String invalidRuleSetBuildIn({required Object p}) => 'غير صالح [Rule Set(build-in)]:${p}، التنسيق هو geosite:xxx أو geoip:xxx أو acl:xxx، ويجب أن يكون xxx اسم قاعدة صالحًا';
	@override String invalidPackageId({required Object p}) => 'غير صالح [${_root.meta.packageName}]:${p}';
	@override String get setDiversionRule => 'نصيحة: بعد الحفظ، يرجى الانتقال إلى [قواعد التحويل] لتعيين القواعد ذات الصلة، وإلا فلن تصبح سارية المفعول.';
}

// Path: DiversionRuleDetectScreen
class _Translations$DiversionRuleDetectScreen$ar extends Translations$DiversionRuleDetectScreen$en {
	_Translations$DiversionRuleDetectScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'اكتشاف قاعدة التحويل';
	@override String get rule => 'قاعدة:';
	@override String get outbound => 'مخدم بروكسي:';
}

// Path: DiversionRulesScreen
class _Translations$DiversionRulesScreen$ar extends Translations$DiversionRulesScreen$en {
	_Translations$DiversionRulesScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get diversionRulesMatchTips => 'نصيحة: حاول مطابقة القواعد من الأعلى إلى الأسفل، إذا لم تتم مطابقة أي قاعدة، استخدم [نهائي]';
}

// Path: DnsSettingsScreen
class _Translations$DnsSettingsScreen$ar extends Translations$DnsSettingsScreen$en {
	_Translations$DnsSettingsScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get ispCanNotEmpty => 'لا يمكن أن يكون ISP فارغًا';
	@override String get urlCanNotEmpty => 'لا يمكن أن يكون عنوان URL فارغًا';
	@override String error({required Object p}) => 'نوع غير مدعوم:${p}';
	@override String get dnsDesc => 'العمود الأول من بيانات التأخير هو تأخير استعلام الاتصال المباشر;\nالعمود الثاني: عند تشغيل [[حركة مرور الوكيل]حل DNS من خلال خادم الوكيل]: بيانات التأخير هي تأخير الاستعلام الذي تم إعادة توجيهه من خلال خادم الوكيل الحالي; إذا كان [[حركة مرور الوكيل]حل DNS من خلال خادم الوكيل] غير مفعّل: بيانات التأخير هي تأخير استعلام الاتصال المباشر';
}

// Path: FileContentViewerScreen
class _Translations$FileContentViewerScreen$ar extends Translations$FileContentViewerScreen$en {
	_Translations$FileContentViewerScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'عارض محتوى الملف';
	@override String get clearFileContent => 'هل أنت متأكد من مسح محتوى الملف؟';
	@override String get clearFileContentTips => 'هل أنت متأكد من مسح محتوى ملف الملف الشخصي؟ قد يتسبب مسح ملف الملف الشخصي في فقدان البيانات أو وظائف التطبيق غير الطبيعية، يرجى العمل بحذر';
}

// Path: HomeScreen
class _Translations$HomeScreen$ar extends Translations$HomeScreen$en {
	_Translations$HomeScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String invalidServer({required Object p}) => '[${p}] غير صالح، يرجى إعادة اختيار الخادم';
	@override String disabledServer({required Object p}) => '[${p}] تم تعطيله، يرجى إعادة اختيار الخادم';
	@override String get expiredServer => 'لا يوجد خادم متاح: قد يكون التكوين قديمًا أو معطلاً';
	@override String systemProxyTips({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}';
	@override String get myLinkEmpty => 'يرجى إعداد [ارتباط اختصار] قبل استخدامه';
	@override String tooMuchServers({required Object p, required Object p1}) => 'يوجد عدد كبير جدًا من الخوادم الوكيلة [${p}>${p1}]، وقد لا يكون الاتصال ممكنًا بسبب قيود ذاكرة النظام.';
	@override String tooMuchServers2({required Object p, required Object p1}) => 'قد يؤدي وجود عدد كبير جدًا من خوادم الوكيل [${p}>${p1}] إلى حدوث اتصالات بطيئة أو غير قابلة للوصول';
}

// Path: LaunchFailedScreen
class _Translations$LaunchFailedScreen$ar extends Translations$LaunchFailedScreen$en {
	_Translations$LaunchFailedScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get invalidProcess => 'فشل التطبيق في البدء [اسم عملية غير صالح] ، يرجى إعادة تثبيت التطبيق إلى دليل منفصل';
	@override String get invalidProfile => 'فشل التطبيق في البدء [فشل في الوصول إلى الملف الشخصي] ، يرجى إعادة تثبيت التطبيق';
	@override String get invalidVersion => 'فشل التطبيق في بدء [إصدار غير صالح] ، يرجى إعادة تثبيت التطبيق';
	@override String get systemVersionLow => 'فشل بدء تشغيل التطبيق [إصدار النظام منخفض جدًا]';
	@override String get invalidInstallPath => 'مسار التثبيت غير صالح ، يرجى إعادة تثبيته إلى مسار صالح';
}

// Path: MyProfilesMergeScreen
class _Translations$MyProfilesMergeScreen$ar extends Translations$MyProfilesMergeScreen$en {
	_Translations$MyProfilesMergeScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get profilesMerge => 'دمج ملفات التعريف';
	@override String get profilesMergeTarget => 'ملف تعريف الهدف';
	@override String get profilesMergeSource => 'ملفات تعريف المصدر';
	@override String get profilesMergeTips => 'نصيحة: سيتم تجاهل تحويل ملفات تعريف المصدر';
}

// Path: NetCheckScreen
class _Translations$NetCheckScreen$ar extends Translations$NetCheckScreen$en {
	_Translations$NetCheckScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'فحص الشبكة';
	@override String get warn => 'ملاحظة: نظرًا لتأثير بيئة الشبكة وقواعد التحويل ، فإن نتائج الاختبار ليست مكافئة تمامًا للنتائج الفعلية.';
	@override String get invalidDomain => 'اسم النطاق غير صالح';
	@override String get connectivity => 'اتصال الشبكة';
	@override String connectivityTestIpv4AllFailed({required Object p}) => 'اختبار اتصال IPv4[${p}] كل شيء فشل';
	@override String get connectivityTestIpv4Ok => 'Ipv4 نجح الاتصال';
	@override String connectivityTestIpv6AllFailed({required Object p}) => 'Ipv6 اختبار الاتصال [${p}] كل شيء فشل ، قد لا تدعم شبكتك IPv6';
	@override String get connectivityTestIpv6Ok => 'نجح اتصال IPv6';
	@override String get connectivityTestOk => 'الشبكة متصلة بالإنترنت';
	@override String get connectivityTestFailed => 'الشبكة ليست متصلة بعد بالإنترنت';
	@override String get remoteRulesetsDownloadOk => 'تم تنزيل كل شيء بنجاح';
	@override String get remoteRulesetsDownloadNotOk => 'التحميل أو فشل';
	@override String get outbound => 'مخدم بروكسي';
	@override String outboundOk({required Object p}) => '[${p}] نجح الاتصال';
	@override String outboundFailed({required Object p1, required Object p2}) => '[${p1}] فشل الاتصال\nخطأ:[${p2}]';
	@override String get dnsServer => 'DNS الخادم';
	@override String dnsOk({required Object p1, required Object p2, required Object p3, required Object p4}) => '[${p1}]نجح استعلام DNS\nقاعدة DNS:[${p2}]\nوقت الاستجابة:[${p3} ms]\nالعنوان:[${p4}]';
	@override String dnsFailed({required Object p1, required Object p2, required Object p3}) => '[${p1}]فشل استعلام DNS\nقاعدة DNS:[${p2}]\nخطأ:[${p3}]';
	@override String get host => 'اتصال HTTP';
	@override String hostConnection({required Object p1, required Object p2, required Object p3}) => '[${p1}]\nقاعدة التحويل:[${p2}]\nمخدم بروكسي:[${p3}]';
	@override String get hostConnectionOk => 'نجح الاتصال';
	@override String hostConnectionFailed({required Object p}) => 'فشل الاتصال:[${p}]';
}

// Path: NetConnectionsFilterScreen
class _Translations$NetConnectionsFilterScreen$ar extends Translations$NetConnectionsFilterScreen$en {
	_Translations$NetConnectionsFilterScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get hostIp => 'المجال/IP';
	@override String get app => 'برنامج';
	@override String get rule => 'قاعدة';
	@override String get chain => 'خارج';
}

// Path: NetConnectionsScreen
class _Translations$NetConnectionsScreen$ar extends Translations$NetConnectionsScreen$en {
	_Translations$NetConnectionsScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get copyAsCSV => 'نسخ إلى تنسيق CSV';
	@override String get selectType => 'حدد نوع التحويل';
	@override String get loopbackWarning => 'قد تكون هناك حلقة في الشبكة. يرجى التحقق من إعدادات محول الشبكة';
}

// Path: PerAppAndroidScreen
class _Translations$PerAppAndroidScreen$ar extends Translations$PerAppAndroidScreen$en {
	_Translations$PerAppAndroidScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'وكيل لكل تطبيق';
	@override String get whiteListMode => 'وضع القائمة البيضاء';
	@override String get whiteListModeTip => 'عند التمكين: فقط التطبيقات المحددة تمر عبر الوكيل؛ عند عدم التمكين: فقط التطبيقات غير المحددة تمر عبر الوكيل';
}

// Path: RegionSettingsScreen
class _Translations$RegionSettingsScreen$ar extends Translations$RegionSettingsScreen$en {
	_Translations$RegionSettingsScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الدولة او المنطقة';
	@override String get Regions => 'نصيحة: يرجى تعيين بلدك أو منطقتك الحالية بشكل صحيح، وإلا فقد يتسبب في مشاكل في تحويل الشبكة';
}

// Path: ServerSelectScreen
class _Translations$ServerSelectScreen$ar extends Translations$ServerSelectScreen$en {
	_Translations$ServerSelectScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'حدد الخادم';
	@override String get autoSelectServer => 'تلقائي حدد الخادم بأقل زمن انتقال';
	@override String get recentUse => 'مستخدم حديثا';
	@override String get myFav => 'المفضل لدي';
	@override String selectLocal({required Object p}) => 'الخادم المحدد هو عنوان محلي وقد لا يعمل بشكل صحيح:${p}';
	@override String get selectRequireEnableIPv6 => 'الخادم المحدد هو عنوان IPv6 ويتطلب [تمكين IPv6]';
	@override String get selectDisabled => 'تم تعطيل هذا الخادم';
	@override String get error404 => 'واجه اكتشاف الكمون خطأ ، يرجى التحقق مما إذا كان هناك تكوين مع نفس المحتوى';
}

// Path: SettingsScreen
class _Translations$SettingsScreen$ar extends Translations$SettingsScreen$en {
	_Translations$SettingsScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get getTranffic => 'احصل على حركة المرور';
	@override String get tutorial => 'درس تعليمي';
	@override String get commonlyUsedRulesets => 'مجموعات القواعد شائعة الاستخدام';
	@override String get htmlBoard => 'لوحة على الانترنت';
	@override String get dnsLeakDetection => 'كشف تسرب DNS';
	@override String get proxyLeakDetection => 'كشف تسرب الوكيل';
	@override String get speedTest => 'اختبار السرعة';
	@override String get rulesetDirectDownlad => 'مجموعة القواعد تحميل مباشر';
	@override String get hideUnusedDiversionGroup => 'إخفاء قواعد تحويل حركة المرور غير النشطة';
	@override String get disableISPDiversionGroup => 'تعطيل قواعد تحويل [${_root.meta.isp}]';
	@override String get portSettingRule => 'مبني على القواعد';
	@override String get portSettingDirectAll => 'الكل مباشر';
	@override String get portSettingProxyAll => 'وكيل الكل';
	@override String get portSettingControl => 'السيطرة والمزامنة';
	@override String get portSettingCluster => 'خدمة الكتلة';
	@override String get modifyPort => 'تعديل المنفذ';
	@override String get modifyPortOccupied => 'المنفذ مشغول، يرجى استخدام منفذ آخر';
	@override String get ipStrategyTips => 'قبل التمكين ، يرجى تأكيد أن شبكتك تدعم IPv6 ، وإلا لا يمكن الوصول إلى بعض حركة المرور بشكل طبيعي.';
	@override String get tunAppendHttpProxy => 'إلحاق وكيل HTTP إلى VPN';
	@override String get tunAppendHttpProxyTips => 'ستتجاوز بعض التطبيقات جهاز NIC الظاهري وتتصل مباشرة بوكيل HTTP';
	@override String get tunAllowBypassHttpProxy => 'السماح بتجاوز وكيل HTTP';
	@override String get tunAllowBypassHttpProxyDomain => 'المجالات المسموح لها بتجاوز وكيل HTTP';
	@override String get dnsEnableRule => 'تمكين قواعد تحويل DNS';
	@override String get dnsEnableProxyResolveMode => '[${_root.meta.trafficProxy}] قناة الحل';
	@override String get dnsEnableClientSubnet => '[${_root.meta.trafficDirect}] تمكين ECS';
	@override String get dnsTestDomain => 'مجال الاختبار';
	@override String get dnsTestDomainInvalid => 'مجال غير صالح';
	@override String get dnsTypeOutbound => 'مخدم بروكسي';
	@override String get dnsTypeDirect => _root.meta.trafficDirect;
	@override String get dnsTypeProxy => _root.meta.trafficProxy;
	@override String get dnsTypeResolver => 'خادم DNS';
	@override String get dnsEnableRuleTips => 'بعد التمكين، سيختار اسم المجال خادم DNS المقابل للحل وفقًا لقواعد التحويل';
	@override String get dnsEnableFakeIpTips => 'بعد تمكين FakeIP، إذا تم قطع اتصال VPN، فقد يلزم إعادة تشغيل التطبيق الخاص بك؛ يجب تشغيل هذه الوظيفة [وضع TUN]';
	@override String get dnsTypeOutboundTips => 'حل اسم المجال لـ [${_root.SettingsScreen.dnsTypeOutbound}]';
	@override String get dnsTypeDirectTips => 'حل اسم المجال لـ [${_root.meta.trafficDirect}]';
	@override String get dnsTypeProxyTips => 'حل اسم المجال لـ [${_root.meta.trafficProxy}]';
	@override String get dnsTypeResolverTips => 'حل اسم المجال لـ [${_root.SettingsScreen.dnsTypeResolver}]';
	@override String get dnsAutoSetServer => 'إعداد الخادم تلقائيا';
	@override String get dnsResetServer => 'إعادة تعيين الخادم';
	@override String get dnsEnableStaticIPForResolver => 'تفضيل حل IP الثابت';
	@override String get dnsEnableStaticIPForResolverTips => 'منع خادم DNS نفسه من التلوث بشكل فعال أثناء الحل';
	@override String get inboundDomainResolve => 'حل أسماء النطاقات الواردة';
	@override String get privateDirect => 'اتصال مباشر بالشبكة الخاصة';
	@override String inboundDomainResolveTips({required Object p}) => 'تحتاج بعض أسماء النطاقات التي لا تحتوي على قواعد تحويل تم تكوينها إلى حلها قبل أن تتمكن من الوصول إلى قواعد التحويل المستندة إلى IP؛ وتؤثر هذه الميزة على الطلبات الواردة إلى منفذ الوكيل [${p}]';
	@override String get useRomoteRes => 'استخدم الموارد البعيدة';
	@override String get autoAppendRegion => 'إرفاق القواعد الأساسية تلقائيًا';
	@override String get autoSelect => 'اختيار آلي';
	@override String get tailscaleCreateConfirm => 'هل تريد إنشاء تكوين Tailscale؟\n\nسيضيف تكوين Tailscale الذي تم إنشاؤه قواعد توجيه تلقائيًا عند اتصال VPN\n"ip_cidr": \n[\n"100.64.0.0/10", \n"fd7a:115c:a1e0::/48"\n]';
	@override String get autoSelectServerIgnorePerProxyServer => 'تجاهل الخوادم الوكيلة [المواجهة/المتسلسلة].';
	@override String get autoSelectServerInterval => 'فاصل فحص الكمون';
	@override String get autoSelectSelectedHealthCheckInterval => 'فترة فحص صحة الخادم الحالية';
	@override String get autoSelectServerReTestIfNetworkUpdate => 'إعادة فحص الكمون عند تغير الشبكة';
	@override String get autoSelectServerUpdateCurrentServerAfterManualUrltest => 'قم بتحديث الخادم الحالي بعد الكشف اليدوي عن التأخير';
	@override String get autoSelectServerIntervalTips => 'كلما كان الفاصل الزمني لاكتشاف التأخير أقصر، كلما تم تحديث بيانات تأخير الخادم في الوقت المناسب، ولكنها ستشغل المزيد من الموارد وتستهلك الكهرباء بشكل أسرع';
	@override String get autoSelectSelectedHealthCheckIntervalTips => 'إذا فشل الاكتشاف، يتم تبديل العقدة؛ إذا لم يتم العثور على عقدة متاحة عند تبديل العقدة، يتم إعادة اكتشاف المجموعة مع التأخير';
	@override String get autoSelectServerFavFirst => 'أولوية استخدام [المفضل لدي]';
	@override String get autoSelectServerFavFirstTips => 'إذا لم تكن قائمة [المفضل لدي] فارغة، فاستخدم الخوادم في [المفضل لدي]';
	@override String get autoSelectServerFilter => 'تصفية خوادم غير صالحة';
	@override String autoSelectServerFilterTips({required Object p}) => 'سيتم تصفية حالات فشل الكشف عن تأخير الخادم؛ إذا لم يكن هناك خادم متاح بعد التصفية، فسيتم استخدام الخوادم [${p}] الأولى بدلاً من ذلك.';
	@override String get autoSelectServerLimitedNum => 'الحد الأقصى لعدد الخوادم';
	@override String get autoSelectServerLimitedNumTips => 'سيتم تصفية الخوادم التي تتجاوز هذا الرقم';
	@override String get numInvalid => 'رقم غير صالح';
	@override String get hideInvalidServer => 'إخفاء الخوادم غير الصالحة';
	@override String get sortServer => 'فرز الخوادم';
	@override String get sortServerTips => 'فرز حسب الكمون من منخفض إلى مرتفع';
	@override String get selectServerHideRecommand => 'إخفاء [يوصي]';
	@override String get selectServerHideRecent => 'إخفاء [المستخدمة مؤخرًا]';
	@override String get selectServerHideFav => 'إخفاء [المفضلة لدي]';
	@override String get homeScreen => 'الشاشة الرئيسية';
	@override String get theme => 'السمة';
	@override String get widgetsAlpha => 'شفافية الأدوات';
	@override String get widgetsEmpty => 'لا يوجد أداة متاحة';
	@override String get backgroundImage => 'صورة الخلفية';
	@override String get myLink => 'ارتباط اختصار';
	@override String get autoConnectAfterLaunch => 'الاتصال التلقائي بعد التشغيل';
	@override String get autoConnectAtBoot => 'الاتصال التلقائي بعد بدء تشغيل النظام';
	@override String get automationWhitelist => 'القائمة البيضاء للأتمتة';
	@override String get autoConnectAtBootTips => 'يجب دعم النظام؛ وقد تتطلب بعض الأنظمة أيضًا تمكين [البدء التلقائي].';
	@override String get hideAfterLaunch => 'إخفاء النافذة بعد بدء التشغيل';
	@override String get autoSetSystemProxy => 'تعيين وكيل النظام تلقائيًا عند الاتصال';
	@override String get bypassSystemProxy => 'السماح بتجاوز وكيل النظام';
	@override String get bypassSystemProxyDomain => 'أسماء النطاقات المسموح لها بتجاوز وكيل النظام';
	@override String get disconnectWhenQuit => 'افصل عندما يخرج التطبيق';
	@override String get autoAddToFirewall => 'إضافة قواعد جدار الحماية تلقائيًا';
	@override String get excludeFromRecent => 'إخفاء من المهام الأخيرة';
	@override String get wakeLock => 'قفل الاستيقاظ';
	@override String get hideVpn => 'إخفاء أيقونة VPN';
	@override String get hideVpnTips => 'سيؤدي تمكين IPv6 إلى فشل هذه الوظيفة';
	@override String get allowBypass => 'السماح للتطبيقات بتجاوز VPN';
	@override String get overrideAndroidVPN => 'تجاوز Android VPN';
	@override String get importSuccess => 'تم الاستيراد بنجاح';
	@override String get rewriteConfirm => 'سيقوم هذا الملف باستبدال التكوين المحلي الحالي. هل تريد الاستمرار؟';
	@override String get mergePerapp => 'دمج القوائم المحلية [${_root.PerAppAndroidScreen.title}]';
	@override String get networkShare => 'مشاركة الشبكة';
	@override String get chainProxy => 'وكيل متسلسل';
	@override String get frontProxy => 'الوكيل الأمامي/السلسلة';
	@override String frontProxyTips({required Object p}) => 'البيانات->الخادم الوكيل الأمامي/السلسلة [خوادم بروكسي متعددة: من الأعلى إلى الأسفل]->الخادم الوكيل [${p}]->الخادم الهدف';
	@override String postProxyTips({required Object p}) => 'البيانات->خادم الوكيل[${p}]->خادم وكيل متسلسل[عدة خوادم وكيل: من الأعلى إلى الأسفل]->الخادم الهدف';
	@override String get allowOtherHostsConnect => 'اسمح للآخرين بالاتصال';
	@override String allowOtherHostsConnectTips({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}';
	@override String get allowOtherHostsConnectWarn => 'بسبب قيود النظام، بعد تمكين ذلك، قد لا تتمكن التطبيقات الموجودة على هذا الجهاز والتي تستخدم http للوصول إلى الشبكة من الاتصال بالشبكة بشكل صحيح.';
	@override String get tunAutoRoute => 'مسار تلقائي';
	@override String get tunDefaultRoute => 'المسار الافتراضي';
	@override String get tunAutoRedirect => 'إعادة توجيه تلقائية';
	@override String get tunStrictRoute => 'مسار صارم';
	@override String get tunStrictRouteTips => 'إذا لم يتمكن الآخرون من الوصول إلى هذا الجهاز بعد تشغيل المشاركة، فيرجى محاولة إيقاف تشغيل هذا المفتاح.';
	@override String get tunRouteExclude => 'استبعاد المسار';
	@override String get tunRouteExcludeTips => 'لن تدخل حركة المرور ضمن نطاقات العناوين المستبعدة إلى TUN بعد الآن';
	@override String get tunRouteExcludeMulticast => 'متعدد الإرسال';
	@override String get tunRouteExcludeTUN => 'TUN';
	@override String get loopbackAddress => 'عنوان الاسترجاع';
	@override String get enableCluster => 'تمكين مجموعة وكيل Socks/Http';
	@override String get clusterAllowOtherHostsConnect => 'السماح للآخرين بالاتصال بـ CLUSTER';
	@override String clusterAllowOtherHostsConnectTips({required Object ip, required Object port}) => 'http://${ip}:${port}/get_proxies';
	@override String get clusterAuth => 'مصادقة مجموعة الوكيل';
	@override String get tunMode => 'وضع TUN';
	@override String get tuni4Address => 'عنوان IP';
	@override String get tunModeTips => 'سيتولى وضع TUN كل حركة مرور النظام [في هذا الوضع، يمكنك ترك وكيل النظام غير مفعل]';
	@override String get needRunAsAdmin => 'تتطلب هذه الميزة أذونات مسؤول النظام، يرجى إعادة تشغيل التطبيق كمسؤول';
	@override String get tunStack => 'Stack';
	@override String get tunHijackTips => 'بعد الإغلاق، سيتم إعادة توجيه طلبات DNS من TUN مباشرة إلى خادم DNS المقابل';
	@override String get launchAtStartup => 'إطلاق عند بدء التشغيل';
	@override String get quitWhenSwitchSystemUser => 'خروج تطبيق عند تبديل مستخدمي النظام';
	@override String get handleScheme => 'استدعاء مخطط النظام';
	@override String get portableMode => 'الوضع المحمول';
	@override String get portableModeDisableTips => 'إذا كنت بحاجة إلى الخروج من الوضع المحمول، فيرجى الخروج من [karing] وحذف المجلد [profiles] يدويًا في نفس الدليل مثل [karing.exe]';
	@override String get accessibility => 'إمكانية الوصول';
	@override String get handleKaringScheme => 'معالجة استدعاء karing://';
	@override String get handleClashScheme => 'معالجة استدعاء clash://';
	@override String get handleSingboxScheme => 'معالجة استدعاء sing-box://';
	@override String get alwayOnVPN => 'اتصال مفتوح دائمًا';
	@override String get disconnectAfterSleep => 'قطع الاتصال بعد سبات النظام';
	@override String get removeSystemVPNConfig => 'حذف تكوين VPN النظام';
	@override String get timeConnectOrDisconnect => 'اتصال/قطع اتصال مجدول';
	@override String get timeConnectOrDisconnectTips => 'يجب أن يكون VPN متصلاً ليصبح ساري المفعول؛ بعد تشغيله، سيتم تعطيل [النوم التلقائي]';
	@override String timeConnectAndDisconnectInterval({required Object p}) => 'لا يمكن أن يكون فاصل الاتصال/قطع الاتصال أقل من ${p} دقائق';
	@override String get disableFontScaler => 'تعطيل تحجيم الخط (يسري بعد إعادة التشغيل)';
	@override String get autoOrientation => 'اتبع دوران الشاشة';
	@override String get restartTakesEffect => 'يسري بعد إعادة التشغيل';
	@override String get reconnectTakesEffect => 'سيتم تطبيقه بعد إعادة الاتصال.';
	@override String get resetSettings => 'اعادة الضبط';
	@override String get cleanCache => 'مسح ذاكرة التخزين المؤقت';
	@override String get cleanCacheDone => 'اكتملت عملية التنظيف';
	@override String get appleTestFlight => 'Apple Testflight';
	@override String get appleAppStore => 'متجر تطبيقات Apple';
	@override String hasNewVersion({required Object p}) => 'تحديث الإصدار ${p}';
	@override String get follow => 'تابعنا';
	@override String get contactUs => 'اتصل بنا';
	@override String get supportUs => 'ادعمنا';
	@override String get rateInApp => 'قيمنا';
	@override String get rateInAppStore => 'قيمنا في متجر التطبيقات';
}

// Path: UserAgreementScreen
class _Translations$UserAgreementScreen$ar extends Translations$UserAgreementScreen$en {
	_Translations$UserAgreementScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get privacyFirst => 'خصوصيتك تأتي أولا';
	@override String get agreeAndContinue => 'قبول ومتابعة';
}

// Path: VersionUpdateScreen
class _Translations$VersionUpdateScreen$ar extends Translations$VersionUpdateScreen$en {
	_Translations$VersionUpdateScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String versionReady({required Object p}) => 'الإصدار الجديد [${p}] جاهز';
	@override String get update => 'أعد التشغيل للتحديث';
	@override String get cancel => 'ليس الآن';
}

// Path: loginScreen
class _Translations$loginScreen$ar extends Translations$loginScreen$en {
	_Translations$loginScreen$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get provider => 'مزود خدمة VPN';
	@override String get providerName => 'رمز/اسم مستعار/URL لـ ${_root.loginScreen.provider}';
	@override String get providerNameRequired => 'يرجى إدخال رمز/اسم مستعار/URL لـ ${_root.loginScreen.provider}';
	@override String get unsupportedProvider => '${_root.loginScreen.provider} غير مدعوم';
	@override String get unsupportedProviderType => 'نوع ${_root.loginScreen.provider} غير مدعوم';
	@override String get unActivedProvider => 'ميزة ربط المزود غير مفعلة';
	@override String providerLoginSupportRequired({required Object p}) => 'للحصول على الرمز/الاسم المستعار، تواصل مع ${_root.loginScreen.provider}\nلدمج ${_root.loginScreen.provider} راجع: ${p}';
	@override String get providerDisclaimer => 'إخلاء مسؤولية: ${_root.loginScreen.provider} خدمة طرف ثالث ولا علاقة لها بهذا التطبيق';
}

// Path: CommonWidget
class _Translations$CommonWidget$ar extends Translations$CommonWidget$en {
	_Translations$CommonWidget$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get diableAlwayOnVPN => 'إذا تم تشغيل [Always on VPN]، فيرجى إيقاف تشغيل [Always on VPN] ومحاولة الاتصال مرة أخرى.';
	@override String get resetPort => 'الرجاء تغيير المنفذ إلى منفذ آخر متاح أو إغلاق التطبيق الذي يشغل المنفذ.';
}

// Path: main
class _Translations$main$ar extends Translations$main$en {
	_Translations$main$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$main$tray$ar tray = _Translations$main$tray$ar._(_root);
}

// Path: meta
class _Translations$meta$ar extends Translations$meta$en {
	_Translations$meta$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get enable => 'تمكين';
	@override String get disable => 'إبطال';
	@override String get bydefault => 'افتراضي';
	@override String get filter => 'فلتر';
	@override String get filterMethod => 'طريقة التصفية';
	@override String get include => 'يشمل';
	@override String get exclude => 'استبعاد';
	@override String get all => 'الجميع';
	@override String get prefer => 'أولوية';
	@override String get only => 'فقط';
	@override String get open => 'يفتح';
	@override String get close => 'إنهاء';
	@override String get quit => 'خروج';
	@override String get add => 'اضف إليه';
	@override String get addSuccess => 'اضيف بنجاح';
	@override String addFailed({required Object p}) => 'إضافة فشل:${p}';
	@override String get remove => 'يمسح';
	@override String get removeConfirm => 'هل انت متأكد من الحذف؟';
	@override String get removed => 'تم الحذف';
	@override String get support => 'دعم';
	@override String get edit => 'يحرر';
	@override String get view => 'عرض';
	@override String get more => 'أكثر';
	@override String get tips => 'معلومات';
	@override String get selectAll => 'تحديد الكل';
	@override String get copy => 'ينسخ';
	@override String get paste => 'لصق';
	@override String get cut => 'يقطع';
	@override String get save => 'يحفظ';
	@override String get ok => 'نعم';
	@override String get cancel => 'يلغي';
	@override String get announce => 'إعلان';
	@override String get feedback => 'تعليق';
	@override String get feedbackContent => 'محتوى ردود الفعل';
	@override String get feedbackContentHit => 'مطلوب ، ما يصل إلى 500 حرف';
	@override String get feedbackContentCannotEmpty => 'لا يمكن أن يكون محتوى التعليقات فارغًا';
	@override String get faq => 'أسئلة مكررة';
	@override String get htmlTools => 'مجموعة أدوات HTML';
	@override String get download => 'تحميل';
	@override String get upload => 'رفع';
	@override String get downloadSpeed => 'سرعة التنزيل';
	@override String get uploadSpeed => 'سرعة التحميل';
	@override String get loading => 'تحميل...';
	@override String get convert => 'تحويل';
	@override String get check => 'يفحص';
	@override String get detect => 'يكشف';
	@override String get cache => 'ذاكرة التخزين المؤقت';
	@override String get cacheLimit => 'حد الذاكرة المؤقتة';
	@override String get days => 'أيام';
	@override String get hours => 'ساعات';
	@override String get minutes => 'دقائق';
	@override String get seconds => 'ثانية';
	@override String get milliseconds => 'ميلي ثانية';
	@override String get tolerance => 'هامش التفاوت';
	@override String get dateTimePeriod => 'الفترة الزمنية';
	@override String get protocol => 'بروتوكول';
	@override String get search => 'يبحث';
	@override String get custom => 'مخصص';
	@override String get inbound => 'وارد';
	@override String get outbound => 'مخرج';
	@override String get destination => 'هدف';
	@override String get outletIpByCurrentSelected => 'IP الخروج';
	@override String get outletIpByDirect => 'IP الخروج:${_root.outboundRuleMode.direct}';
	@override String get connect => 'يتصل';
	@override String get disconnect => 'قطع الاتصال';
	@override String get reconnect => 'إعادة الاتصال';
	@override String get connected => 'متصل';
	@override String get disconnected => 'انقطع الاتصال';
	@override String get connecting => 'توصيل';
	@override String get connectTimeout => 'مهلة الاتصال';
	@override String get timeout => 'مهلة';
	@override String get timeoutDuration => 'مدة مهلة الانتظار';
	@override String get runDuration => 'وقت التشغيل';
	@override String get latency => 'تأخير';
	@override String get latencyTest => 'كشف التأخير';
	@override String get language => 'لغة';
	@override String get next => 'التالي';
	@override String get done => 'منتهي';
	@override String get apply => 'تطبيق';
	@override String get refresh => 'تحديث';
	@override String get retry => 'إعادة المحاولة?';
	@override String get update => 'تجديد';
	@override String get updateInterval => 'الفاصل الزمني للتحديث';
	@override String get updateInterval5mTips => 'الحد الأدنى: 5 دقائق';
	@override String updateFailed({required Object p}) => 'فشل التحديث:${p}';
	@override String get samplingUnit => 'وحدة زمن أخذ العينات';
	@override String get queryResultCount => 'عدد نتائج الاستعلام';
	@override String queryLimit({required Object p}) => 'عرض ما يصل إلى ${p} من البيانات';
	@override String get none => 'لا شيء';
	@override String get start => 'يبدأ';
	@override String get pause => 'يوقف';
	@override String get reset => 'إعادة ضبط';
	@override String get submit => 'يُقدِّم';
	@override String get user => 'مستخدم';
	@override String get account => 'حساب';
	@override String get password => 'كلمة المرور';
	@override String get decryptPasswordAES => 'كلمة مرور فك تشفير AES';
	@override String get decryptPasswordAGE => 'كلمة مرور فك تشفير AGE';
	@override String get preferOutboundDNS => 'فضّل استخدام DNS المضمّن في الإعدادات لتحليل أسماء نطاقات العقد';
	@override String get required => 'مطلوب';
	@override String get type => 'النوع';
	@override String get path => 'مسار';
	@override String get local => 'محلي';
	@override String get remote => 'بعيد';
	@override String get other => 'آخر';
	@override String get dns => 'DNS';
	@override String get url => 'URL';
	@override String get urlInvalid => 'URL غير صالح';
	@override String get urlCannotEmpty => 'لا يمكن أن يكون الرابط فارغًا';
	@override String get urlTooLong => 'عنوان URL طويل جدًا (>8182)';
	@override String get copyUrl => 'نسخ الرابط';
	@override String get openUrl => 'فتح الرابط';
	@override String get shareUrl => 'شارك الرابط';
	@override String get speedTestUrl => 'URL اختبار السرعة';
	@override String get tls => 'TLS';
	@override String get userAgent => 'UserAgent';
	@override String get staticIP => 'عنوان IP ثابت';
	@override String get staticIPTips => 'يجب عليك تمكين [TUN HijackDNS] أو [${_root.SettingsScreen.inboundDomainResolve}].';
	@override String get isp => _root.loginScreen.provider;
	@override String get domainSuffix => 'لاحقة اسم المجال';
	@override String get domain => 'اسم النطاق';
	@override String get domainKeyword => 'الكلمات الرئيسية لاسم المجال';
	@override String get domainRegex => 'تعبير نمطي لاسم المجال';
	@override String get ip => 'IP';
	@override String get port => 'المنفذ';
	@override String get portRange => 'نطاق المنافذ';
	@override String get packageName => 'معرف حزمة التطبيق';
	@override String get packageNameRegex => 'التعبير النمطي لمعرف حزمة التطبيق';
	@override String get processName => 'اسم العملية';
	@override String get processPath => 'مسار العملية';
	@override String get processDir => 'دليل العمليات';
	@override String get systemProxy => 'وكيل النظام';
	@override String get percentage => 'نسبة مئوية';
	@override String get statistics => 'إحصائيات';
	@override String get statisticsAndAnalysis => 'الإحصاء والتحليل';
	@override String get statisticsDataDesensitize => 'إخفاء هوية البيانات';
	@override String get statisticsDataDesensitizeTips => 'سيتم استبدال معرف العملية/الحزمة/اسم المجال المستهدف/عنوان IP المستهدف وما إلى ذلك بـ * وحفظه بعد إزالة الحساسية';
	@override String get records => 'سِجِلّ';
	@override String get requestRecords => 'سجلات الطلبات';
	@override String get netInterfaces => 'واجهات الشبكة';
	@override String get netSpeed => 'سرعة';
	@override String get memoryTrendChart => 'مخطط اتجاهات الذاكرة';
	@override String get goroutinesTrendChart => 'مخطط اتجاهات GoRoutines';
	@override String get trafficTrendChart => 'مخطط اتجاهات حركة المرور';
	@override String get trafficDistributionChart => 'خريطة توزيع حركة المرور';
	@override String get connectionChart => 'مخطط اتجاهات الاتصال';
	@override String get memoryChart => 'مخطط اتجاهات الذاكرة';
	@override String get trafficStatistics => 'إحصائيات المرور';
	@override String get traffic => 'تدفق';
	@override String get trafficTotal => 'إجمالي حركة المرور';
	@override String get trafficProxy => 'حركة مرور الوكيل';
	@override String get trafficDirect => 'حركة مرور مباشرة';
	@override String get website => 'موقع إلكتروني';
	@override String get memory => 'ذاكرة';
	@override String get outboundMode => 'الوضع الصادر';
	@override String get rule => 'قاعدة';
	@override String get global => 'عالمي';
	@override String get qrcode => 'رمز الاستجابة السريعة';
	@override String get qrcodeTooLong => 'النص طويل جدًا لعرضه';
	@override String get qrcodeShare => 'شارك رمز الاستجابة السريعة';
	@override String get textToQrcode => 'رسالة نصية إلى رمز الاستجابة السريعة';
	@override String get qrcodeScan => 'مسح رمز الاستجابة السريعة';
	@override String get qrcodeScanResult => 'نتيجة المسح';
	@override String get qrcodeScanFromImage => 'مسح من الصورة';
	@override String get qrcodeScanResultFailed => 'فشل في تحليل الصورة ، يرجى التأكد من أن لقطة الشاشة هي رمز QR صالح';
	@override String get qrcodeScanResultEmpty => 'نتيجة الفحص فارغة';
	@override String get screenshot => 'لقطة شاشة';
	@override String get backupAndSync => 'النسخ الاحتياطي والمزامنة';
	@override String get autoBackup => 'النسخ الاحتياطي التلقائي';
	@override String get noProfileGotAutoBackup => 'إذا فقدت بيانات مثل [${_root.meta.myProfiles}]، فيمكنك استعادتها من [${_root.meta.backupAndSync}-${_root.meta.autoBackup}] أو مصادر النسخ الاحتياطي الأخرى (مثل iCloud أو Webdav، وما إلى ذلك).';
	@override String get autoBackupAddProfile => 'بعد إضافة التكوين';
	@override String get autoBackupRemoveProfile => 'بعد حذف التكوين';
	@override String get profile => 'التكوين';
	@override String get currentProfile => 'التكوين الحالي';
	@override String get importAndExport => 'استيراد وتصدير';
	@override String get import => 'يستورد';
	@override String get importFromUrl => 'الاستيراد من عنوان URL';
	@override String get export => 'يصدّر';
	@override String get send => 'يرسل';
	@override String get receive => 'استلام';
	@override String get sendConfirm => 'تأكيد الإرسال؟';
	@override String get termOfUse => 'شرط الخدمة';
	@override String get privacyPolicy => 'سياسة الخصوصية';
	@override String get about => 'عن';
	@override String get name => 'اسم';
	@override String get version => 'إصدار';
	@override String get notice => 'إشعار';
	@override String appNotifyWithReason({required Object p, required Object p1}) => 'الإجراء: ${p}\nالسبب: ${p1}';
	@override String get sort => 'إعادة ترتيب';
	@override String get novice => 'وضع المبتدئ';
	@override String get willCompleteAfterRebootInstall => 'يرجى إعادة تشغيل جهازك لإكمال تثبيت ملحق النظام';
	@override String get willCompleteAfterRebootUninstall => 'يرجى إعادة تشغيل جهازك لإكمال إلغاء تثبيت ملحق النظام';
	@override String get requestNeedsUserApproval => '١. [إعدادات النظام]-[الخصوصية والأمان] - [السماح] لـ Karing بتثبيت ملحقات النظام\n٢. [إعدادات النظام]-[عام]-[عناصر تسجيل الدخول والملحقات]-[ملحقات الشبكة] تمكين [karingServiceSE]\nأعد الاتصال بعد الانتهاء\n٣. [إعدادات النظام]-[عام]-[عناصر تسجيل الدخول والملحقات]-[الملحقات] تمكين [karingServiceSE]\nأعد الاتصال بعد الانتهاء';
	@override String get FullDiskAccessPermissionRequired => 'يرجى تمكين إذن [karingServiceSE] في [إعدادات النظام]-[الخصوصية والأمان]-[الوصول الكامل إلى القرص] وإعادة الاتصال';
	@override String get tvMode => 'وضع التلفزيون';
	@override String get recommended => 'يوصي';
	@override String innerError({required Object p}) => 'خطأ داخلي: ${p}';
	@override String get logicOperation => 'عملية منطقية';
	@override String get share => 'يشارك';
	@override String get candidateWord => 'كلمات مقترحة';
	@override String get keywordOrRegx => 'الكلمات الرئيسية/التعبيرات النمطية';
	@override String get matchAttribute => 'سمة المطابقة';
	@override String get importFromClipboard => 'استيراد من الحافظة';
	@override String get exportToClipboard => 'تصدير إلى الحافظة';
	@override String get server => 'الخادم';
	@override String get ads => 'الإعلانات';
	@override String get adsRemove => 'إزالة الإعلانات';
	@override String get donate => 'يتبرع';
	@override String get diversion => 'تحويل';
	@override String get diversionRules => 'قواعد التحويل';
	@override String get diversionCustomGroup => 'مجموعة تحويل مخصصة';
	@override String get circularDependency => 'اعتماد دائري';
	@override String get urlTestCustomGroup => 'التحديد التلقائي المخصص';
	@override String get urlTestCustomGroupPreProxyWarn => 'ملاحظة: إذا قمت بتعيين \'[${_root.SettingsScreen.frontProxy}]\' لـ \'[${_root.meta.urlTestCustomGroup}]\'، فستصبح وظيفة \'[${_root.SettingsScreen.chainProxy}]\' الأصلية غير متاحة، وسيتم إهمالها في إصدار لاحق';
	@override String get urlTestCustomGroupChainProxyDeprecated => 'سيتم إهمال وظيفة \'[${_root.SettingsScreen.chainProxy}]\' الأصلية في إصدار لاحق. يُرجى استخدام \'[${_root.SettingsScreen.frontProxy}]\' ضمن \'[${_root.meta.urlTestCustomGroup}]\' بدلاً منها';
	@override String get setting => 'إعدادات';
	@override String get iCloud => 'iCloud';
	@override String get appleTV => 'Apple TV';
	@override String get webdav => 'WebDAV';
	@override String get lanSync => 'LAN SYNC';
	@override String get lanSyncNotQuitTips => 'لا تخرج من هذه الواجهة قبل اكتمال التزامن';
	@override String get deviceNoSpace => 'مساحة غير كافيه في القرص';
	@override String get hideSystemApp => 'إخفاء تطبيقات النظام';
	@override String get hideAppIcon => 'إخفاء أيقونة التطبيق';
	@override String get hideDockIcon => 'إخفاء أيقونة Dock';
	@override String get remark => 'ملاحظة';
	@override String get remarkExist => 'ملاحظة موجودة بالفعل ، يرجى استخدام اسم آخر';
	@override String get remarkCannotEmpty => 'لا يمكن أن تكون الملاحظات فارغة';
	@override String get remarkTooLong => 'ملاحظات تصل إلى 32 حرفًا';
	@override String get openDir => 'فتح دليل الملف';
	@override String get fileChoose => 'حدد الملف';
	@override String get filePathCannotEmpty => 'لا يمكن أن يكون مسار الملف فارغًا';
	@override String fileNotExist({required Object p}) => 'الملف غير موجود: ${p}';
	@override String fileTypeInvalid({required Object p}) => 'نوع الملف غير صالح:${p}';
	@override String get uwpExemption => 'إعفاء عزل شبكة UWP';
	@override String get rulesetGeoSite => 'GeoSite';
	@override String get rulesetGeoIp => 'GeoIP';
	@override String get rulesetAcl => 'ACL';
	@override String get getProfile => 'احصل على التكوين';
	@override String get addProfile => 'إضافة ملف تعريف';
	@override String get myProfiles => 'ملفات التعريف الخاصة بي';
	@override String get profileEdit => 'تحرير الملف الشخصي';
	@override String get profileEditUrlExist => 'عنوان URL موجود بالفعل ، يرجى استخدام عنوان URL آخر';
	@override String get profileEditReloadAfterProfileUpdate => 'إعادة التحميل بعد تحديث الملف الشخصي';
	@override String get profileEditTestLatencyAfterProfileUpdate => 'ابدأ اختبارات الكمون بعد التحديث تلقائيًا';
	@override String get profileEditTestLatencyAfterProfileUpdateTips => 'يجب توصيل VPN ، وتمكين [إعادة التحميل بعد تحديث الملف الشخصي]';
	@override String get profileEditTestLatencyAutoRemove => 'إزالة الخوادم التي تفشل تلقائيا اختبارات الكمون';
	@override String get profileEditTestLatencyAutoRemoveTips => 'جرب ما يصل إلى 3 مرات';
	@override String get profileImport => 'استيراد ملف الملف الشخصي';
	@override String get profileAddUrlOrContent => 'إضافة رابط ملف التعريف';
	@override String get profileExists => 'الملف الشخصي موجود بالفعل ، من فضلك لا تضيفه مرارًا وتكرارًا';
	@override String get profileUrlOrContent => 'رابط/محتوى الملف الشخصي';
	@override String get profileUrlOrContentHit => 'رابط/محتوى الملف الشخصي [مطلوب] (يدعم روابط Clash، V2ray (يدعم الدُفعات)، Stash، Karing، Sing-box، Shadowsocks، وملفات Sub)';
	@override String get profileUrlOrContentCannotEmpty => 'لا يمكن أن يكون رابط الملف الشخصي فارغًا';
	@override String profileAddFailedFormatException({required Object p}) => 'التنسيق خاطئ ، يرجى تصحيحه وإضافته مرة أخرى:${p}';
	@override String profileAddFailedThenDownloadAndImport({required Object p}) => 'فشلت إضافة: ${p}، يرجى محاولة تعديل [UserAgent] والمحاولة مرة أخرى، أو استخدم المتصفح الخاص بالجهاز لفتح رابط التكوين واستيراد ملف التكوين الذي تم تنزيله بواسطة المتصفح إلى هذا التطبيق';
	@override String profileAddFailedHandshakeException({required Object p}) => 'فشلت إضافة: ${p}، يرجى فتح الوكيل أو تعديل عقدة الوكيل الحالية والمحاولة مرة أخرى';
	@override String get profileAddParseFailed => 'فشل تحليل الملف الشخصي';
	@override String get profileAddNoServerAvaliable => 'لا يوجد خادم متاح، يرجى التأكد من صلاحية رابط التكوين أو ملف التكوين؛ وإذا كان التكوين الخاص بك يأتي من GitHub، فيرجى الحصول على عنوان الرابط من الزر [Raw] الموجود في الصفحة';
	@override String get profileAddWrapSuccess => 'تم إنشاء التكوين بنجاح، يرجى الانتقال إلى [${_root.meta.myProfiles}] للعرض';
	@override String get latencyErrorHintConnectionRefused => 'تم رفض الاتصال. تحقق من العنوان والمنفذ المعنيين، ثم أعد المحاولة أو اتصل بمزود خدمة VPN الخاص بك.';
	@override String get latencyErrorHintConnectionReset => 'تم قطع الاتصال. أعد المحاولة؛ وإذا استمر الأمر، فتحقق من اتصالك واتصل بمزود خدمة VPN الخاص بك.';
	@override String get latencyErrorHintConnectionClosed => 'تم إغلاق الاتصال قبل انتهاء الاختبار. أعِد المحاولة أو اتصل بمزود خدمة VPN إذا استمرت المشكلة.';
	@override String get latencyErrorHintNetworkUnreachable => 'تعذّر على الشبكة الوصول إلى الوجهة. تحقق من اتصالك وأعد المحاولة.';
	@override String get latencyErrorHintTimeout => 'استغرق الاختبار وقتًا طويلاً جدًا. تحقق من اتصالك وأعد المحاولة.';
	@override String get latencyErrorHintDnsLookupFailed => 'تعذّر تحديد اسم. تحقق من إعدادات الإنترنت ونظام أسماء النطاقات (DNS)، ثم أعد المحاولة.';
	@override String get latencyErrorHintDnsNoResponse => 'لم يستجب خادم DNS في الوقت المناسب. تحقق من خادم DNS واتصالك، ثم أعد المحاولة.';
	@override String get latencyErrorHintDnsServerError => 'تعذّر على خادم نظام أسماء النطاقات (DNS) إكمال عملية البحث. تحقق من إعدادات DNS أو حاول مرة أخرى لاحقًا.';
	@override String get latencyErrorHintTlsHandshake => 'تعذّر إنشاء اتصال آمن. تحقق من إعدادات الاتصال ذات الصلة أو اتصل بمزود خدمة VPN الخاص بك.';
	@override String get latencyErrorHintCertExpired => 'الشهادة خارج فترة صلاحيتها. تحقق من تاريخ ووقت جهازك؛ وإذا كانا صحيحين، فاتصل بمزود خدمة VPN الخاص بك.';
	@override String get latencyErrorHintCertNameMismatch => 'الشهادة لا تتطابق مع العنوان المطلوب. تحقق من إعدادات الخادم ذات الصلة مع مزود خدمة VPN الخاص بك.';
	@override String get latencyErrorHintCertUntrusted => 'تعذّر التحقق من الشهادة. اتصل بمزود خدمة VPN الخاص بك.';
	@override String get latencyErrorHintHttpStatus => 'أرجعت خدمة HTTP خطأً. أعِد المحاولة أو جرّب عنوان URL اختباريًا آخر في الإعدادات.';
	@override String get latencyErrorHintInvalidHttpResponse => 'لم تكن الاستجابة HTTP صالحة. أعد المحاولة أو تحقق من عنوان URL التجريبي والاتصال.';
	@override String get latencyErrorHintTooManyRedirects => 'تمت إعادة توجيه عنوان URL التجريبي عدة مرات. تحقق من عنوان URL للاختبار أو قم بتغييره.';
	@override String get latencyErrorHintCancelled => 'تم إلغاء الاختبار. أعد المحاولة إذا لزم الأمر.';
	@override String get latencyErrorHintUnknown => 'فشل الاختبار. تحقق من اتصالك وإعداداتك، ثم أعد المحاولة.';
}

// Path: isp
class _Translations$isp$ar extends Translations$isp$en {
	_Translations$isp$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get bind => 'الارتباط بـ [${_root.meta.isp}]';
	@override String unbind({required Object p}) => 'فك الارتباط[${p}]';
	@override String faq({required Object p}) => 'الأسئلة الشائعة[${p}]';
	@override String customerService({required Object p}) => 'خدمة العملاء[${p}]';
	@override String follow({required Object p}) => 'متابعة[${p}]';
	@override String get invalidOrExpired => '[${_root.meta.isp}] غير صالح أو منتهي الصلاحية';
}

// Path: permission
class _Translations$permission$ar extends Translations$permission$en {
	_Translations$permission$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get camera => 'الكاميرا';
	@override String get screen => 'تسجيل الشاشة';
	@override String get appQuery => 'الحصول على قائمة التطبيقات';
	@override String request({required Object p}) => 'تمكين أذونات [${p}]';
	@override String requestNeed({required Object p}) => 'الرجاء تفعيل إذن [${p}]';
}

// Path: tls
class _Translations$tls$ar extends Translations$tls$en {
	_Translations$tls$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get insecure => 'تخطي التحقق من الشهادة';
	@override String get ignoreBadCertificate => 'تجاهل أخطاء الشهادة';
	@override String get affectProtocolTips => 'vless, vmess, trojan';
	@override String get fragmentEnable => 'تمكين تجزئة TLS';
	@override String get fragmentSize => 'حجم شريحة TLS';
	@override String get fragmentSleep => 'تأخير تجزئة TLS';
	@override String get mixedCaseSNIEnable => 'تمكين SNI مختلط الأحرف لـ TLS';
	@override String get paddingEnable => 'تمكين الحشو TLS';
	@override String get paddingSize => 'حجم الحشو TLS';
}

// Path: outboundRuleMode
class _Translations$outboundRuleMode$ar extends Translations$outboundRuleMode$en {
	_Translations$outboundRuleMode$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get currentSelected => 'المحدد الحالي';
	@override String get urltest => 'اختيار آلي';
	@override String get direct => 'مباشر';
	@override String get block => 'حظر';
}

// Path: dnsProxyResolveMode
class _Translations$dnsProxyResolveMode$ar extends Translations$dnsProxyResolveMode$en {
	_Translations$dnsProxyResolveMode$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get proxy => _root.outboundRuleMode.currentSelected;
	@override String get direct => _root.outboundRuleMode.direct;
	@override String get fakeip => 'FakeIP';
}

// Path: proxyStrategy
class _Translations$proxyStrategy$ar extends Translations$proxyStrategy$en {
	_Translations$proxyStrategy$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get perferProxy => '${_root.meta.prefer} ${_root.outboundRuleMode.currentSelected}';
	@override String get perferDirect => '${_root.meta.prefer} ${_root.outboundRuleMode.direct}';
	@override String get onlyProxy => '${_root.meta.only} ${_root.outboundRuleMode.currentSelected}';
	@override String get onlyDirect => '${_root.meta.only} ${_root.outboundRuleMode.direct}';
}

// Path: reloadReason
class _Translations$reloadReason$ar extends Translations$reloadReason$en {
	_Translations$reloadReason$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get latencyTest => '${_root.meta.latencyTest}-${_root.meta.profileEditTestLatencyAutoRemove}';
	@override String get profileUpdate => 'تحديثات التكوين';
}

// Path: theme
class _Translations$theme$ar extends Translations$theme$en {
	_Translations$theme$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get light => 'لون فاتح';
	@override String get dark => 'أسود';
	@override String get auto => 'أوتوماتيكي';
}

// Path: main.tray
class _Translations$main$tray$ar extends Translations$main$tray$en {
	_Translations$main$tray$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get menuOpen => 'يفتح';
	@override String get menuExit => 'خروج';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'AboutScreen.installRefer' => 'مصدر التثبيت',
			'AboutScreen.installTime' => 'وقت التثبيت',
			'AboutScreen.versionChannel' => 'قناة التحديث التلقائي',
			'AboutScreen.checkByProxy' => 'تحقق من التحديثات فقط عبر عقدة الوكيل الحالية',
			'AboutScreen.autoDownloadPkg' => 'تنزيل حزم التحديث تلقائيًا',
			'AboutScreen.disableAppImproveData' => 'بيانات تحسين التطبيق',
			'AboutScreen.disableUAReportTip' => 'تفعيل [${_root.AboutScreen.disableAppImproveData}] يساعدنا على تحسين استقرار المنتج وسهولة استخدامه؛ ولا نقوم بجمع أي بيانات شخصية. تعطيله سيمنع التطبيق من جمع أي بيانات.',
			'AboutScreen.devOptions' => 'خيارات للمطور',
			'AboutScreen.logLevel' => 'مستوى السجل',
			'AboutScreen.viewFilsContent' => 'عرض الملفات',
			'AboutScreen.enablePprof' => 'تمكين pprof',
			'AboutScreen.pprofPanel' => 'pprof لوحة',
			'AboutScreen.allowRemoteAccessPprof' => 'السماح بالوصول عن بعد إلى ${_root.AboutScreen.pprofPanel}',
			'AboutScreen.allowRemoteAccessHtmlBoard' => 'السماح بالوصول عن بعد إلى ${_root.SettingsScreen.htmlBoard}',
			'AboutScreen.useOriginalSBProfile' => 'استخدم تكوين sing-box الأصلي',
			'BackupAndSyncWebdavScreen.webdavServerUrl' => 'عنوان URL الخادم',
			'BackupAndSyncWebdavScreen.webdavRequired' => 'لايمكن ان يكون فارغا',
			'BackupAndSyncWebdavScreen.webdavLoginFailed' => 'فشل تسجيل الدخول:',
			'BackupAndSyncWebdavScreen.webdavListFailed' => 'فشل في الحصول على قائمة الملفات:',
			'DiversionGroupCustomEditScreen.invalidDomain' => ({required Object p}) => 'غير صالح [Domain]:${p}',
			'DiversionGroupCustomEditScreen.invalidIpCidr' => ({required Object p}) => 'غير صالح [IP Cidr]:${p}',
			'DiversionGroupCustomEditScreen.invalid' => ({required Object p0, required Object p}) => 'غير صالح [${p0}]:${p}',
			'DiversionGroupCustomEditScreen.invalidRuleSet' => ({required Object p}) => 'غير صالح [Rule Set]:${p}، يجب أن يكون عنوان URL عنوان URL HTTPS صالحًا وملفًا ثنائيًا بامتداد .srs',
			'DiversionGroupCustomEditScreen.invalidRuleSetBuildIn' => ({required Object p}) => 'غير صالح [Rule Set(build-in)]:${p}، التنسيق هو geosite:xxx أو geoip:xxx أو acl:xxx، ويجب أن يكون xxx اسم قاعدة صالحًا',
			'DiversionGroupCustomEditScreen.invalidPackageId' => ({required Object p}) => 'غير صالح [${_root.meta.packageName}]:${p}',
			'DiversionGroupCustomEditScreen.setDiversionRule' => 'نصيحة: بعد الحفظ، يرجى الانتقال إلى [قواعد التحويل] لتعيين القواعد ذات الصلة، وإلا فلن تصبح سارية المفعول.',
			'DiversionRuleDetectScreen.title' => 'اكتشاف قاعدة التحويل',
			'DiversionRuleDetectScreen.rule' => 'قاعدة:',
			'DiversionRuleDetectScreen.outbound' => 'مخدم بروكسي:',
			'DiversionRulesScreen.diversionRulesMatchTips' => 'نصيحة: حاول مطابقة القواعد من الأعلى إلى الأسفل، إذا لم تتم مطابقة أي قاعدة، استخدم [نهائي]',
			'DnsSettingsScreen.ispCanNotEmpty' => 'لا يمكن أن يكون ISP فارغًا',
			'DnsSettingsScreen.urlCanNotEmpty' => 'لا يمكن أن يكون عنوان URL فارغًا',
			'DnsSettingsScreen.error' => ({required Object p}) => 'نوع غير مدعوم:${p}',
			'DnsSettingsScreen.dnsDesc' => 'العمود الأول من بيانات التأخير هو تأخير استعلام الاتصال المباشر;\nالعمود الثاني: عند تشغيل [[حركة مرور الوكيل]حل DNS من خلال خادم الوكيل]: بيانات التأخير هي تأخير الاستعلام الذي تم إعادة توجيهه من خلال خادم الوكيل الحالي; إذا كان [[حركة مرور الوكيل]حل DNS من خلال خادم الوكيل] غير مفعّل: بيانات التأخير هي تأخير استعلام الاتصال المباشر',
			'FileContentViewerScreen.title' => 'عارض محتوى الملف',
			'FileContentViewerScreen.clearFileContent' => 'هل أنت متأكد من مسح محتوى الملف؟',
			'FileContentViewerScreen.clearFileContentTips' => 'هل أنت متأكد من مسح محتوى ملف الملف الشخصي؟ قد يتسبب مسح ملف الملف الشخصي في فقدان البيانات أو وظائف التطبيق غير الطبيعية، يرجى العمل بحذر',
			'HomeScreen.invalidServer' => ({required Object p}) => '[${p}] غير صالح، يرجى إعادة اختيار الخادم',
			'HomeScreen.disabledServer' => ({required Object p}) => '[${p}] تم تعطيله، يرجى إعادة اختيار الخادم',
			'HomeScreen.expiredServer' => 'لا يوجد خادم متاح: قد يكون التكوين قديمًا أو معطلاً',
			'HomeScreen.systemProxyTips' => ({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}',
			'HomeScreen.myLinkEmpty' => 'يرجى إعداد [ارتباط اختصار] قبل استخدامه',
			'HomeScreen.tooMuchServers' => ({required Object p, required Object p1}) => 'يوجد عدد كبير جدًا من الخوادم الوكيلة [${p}>${p1}]، وقد لا يكون الاتصال ممكنًا بسبب قيود ذاكرة النظام.',
			'HomeScreen.tooMuchServers2' => ({required Object p, required Object p1}) => 'قد يؤدي وجود عدد كبير جدًا من خوادم الوكيل [${p}>${p1}] إلى حدوث اتصالات بطيئة أو غير قابلة للوصول',
			'LaunchFailedScreen.invalidProcess' => 'فشل التطبيق في البدء [اسم عملية غير صالح] ، يرجى إعادة تثبيت التطبيق إلى دليل منفصل',
			'LaunchFailedScreen.invalidProfile' => 'فشل التطبيق في البدء [فشل في الوصول إلى الملف الشخصي] ، يرجى إعادة تثبيت التطبيق',
			'LaunchFailedScreen.invalidVersion' => 'فشل التطبيق في بدء [إصدار غير صالح] ، يرجى إعادة تثبيت التطبيق',
			'LaunchFailedScreen.systemVersionLow' => 'فشل بدء تشغيل التطبيق [إصدار النظام منخفض جدًا]',
			'LaunchFailedScreen.invalidInstallPath' => 'مسار التثبيت غير صالح ، يرجى إعادة تثبيته إلى مسار صالح',
			'MyProfilesMergeScreen.profilesMerge' => 'دمج ملفات التعريف',
			'MyProfilesMergeScreen.profilesMergeTarget' => 'ملف تعريف الهدف',
			'MyProfilesMergeScreen.profilesMergeSource' => 'ملفات تعريف المصدر',
			'MyProfilesMergeScreen.profilesMergeTips' => 'نصيحة: سيتم تجاهل تحويل ملفات تعريف المصدر',
			'NetCheckScreen.title' => 'فحص الشبكة',
			'NetCheckScreen.warn' => 'ملاحظة: نظرًا لتأثير بيئة الشبكة وقواعد التحويل ، فإن نتائج الاختبار ليست مكافئة تمامًا للنتائج الفعلية.',
			'NetCheckScreen.invalidDomain' => 'اسم النطاق غير صالح',
			'NetCheckScreen.connectivity' => 'اتصال الشبكة',
			'NetCheckScreen.connectivityTestIpv4AllFailed' => ({required Object p}) => 'اختبار اتصال IPv4[${p}] كل شيء فشل',
			'NetCheckScreen.connectivityTestIpv4Ok' => 'Ipv4 نجح الاتصال',
			'NetCheckScreen.connectivityTestIpv6AllFailed' => ({required Object p}) => 'Ipv6 اختبار الاتصال [${p}] كل شيء فشل ، قد لا تدعم شبكتك IPv6',
			'NetCheckScreen.connectivityTestIpv6Ok' => 'نجح اتصال IPv6',
			'NetCheckScreen.connectivityTestOk' => 'الشبكة متصلة بالإنترنت',
			'NetCheckScreen.connectivityTestFailed' => 'الشبكة ليست متصلة بعد بالإنترنت',
			'NetCheckScreen.remoteRulesetsDownloadOk' => 'تم تنزيل كل شيء بنجاح',
			'NetCheckScreen.remoteRulesetsDownloadNotOk' => 'التحميل أو فشل',
			'NetCheckScreen.outbound' => 'مخدم بروكسي',
			'NetCheckScreen.outboundOk' => ({required Object p}) => '[${p}] نجح الاتصال',
			'NetCheckScreen.outboundFailed' => ({required Object p1, required Object p2}) => '[${p1}] فشل الاتصال\nخطأ:[${p2}]',
			'NetCheckScreen.dnsServer' => 'DNS الخادم',
			'NetCheckScreen.dnsOk' => ({required Object p1, required Object p2, required Object p3, required Object p4}) => '[${p1}]نجح استعلام DNS\nقاعدة DNS:[${p2}]\nوقت الاستجابة:[${p3} ms]\nالعنوان:[${p4}]',
			'NetCheckScreen.dnsFailed' => ({required Object p1, required Object p2, required Object p3}) => '[${p1}]فشل استعلام DNS\nقاعدة DNS:[${p2}]\nخطأ:[${p3}]',
			'NetCheckScreen.host' => 'اتصال HTTP',
			'NetCheckScreen.hostConnection' => ({required Object p1, required Object p2, required Object p3}) => '[${p1}]\nقاعدة التحويل:[${p2}]\nمخدم بروكسي:[${p3}]',
			'NetCheckScreen.hostConnectionOk' => 'نجح الاتصال',
			'NetCheckScreen.hostConnectionFailed' => ({required Object p}) => 'فشل الاتصال:[${p}]',
			'NetConnectionsFilterScreen.hostIp' => 'المجال/IP',
			'NetConnectionsFilterScreen.app' => 'برنامج',
			'NetConnectionsFilterScreen.rule' => 'قاعدة',
			'NetConnectionsFilterScreen.chain' => 'خارج',
			'NetConnectionsScreen.copyAsCSV' => 'نسخ إلى تنسيق CSV',
			'NetConnectionsScreen.selectType' => 'حدد نوع التحويل',
			'NetConnectionsScreen.loopbackWarning' => 'قد تكون هناك حلقة في الشبكة. يرجى التحقق من إعدادات محول الشبكة',
			'PerAppAndroidScreen.title' => 'وكيل لكل تطبيق',
			'PerAppAndroidScreen.whiteListMode' => 'وضع القائمة البيضاء',
			'PerAppAndroidScreen.whiteListModeTip' => 'عند التمكين: فقط التطبيقات المحددة تمر عبر الوكيل؛ عند عدم التمكين: فقط التطبيقات غير المحددة تمر عبر الوكيل',
			'RegionSettingsScreen.title' => 'الدولة او المنطقة',
			'RegionSettingsScreen.Regions' => 'نصيحة: يرجى تعيين بلدك أو منطقتك الحالية بشكل صحيح، وإلا فقد يتسبب في مشاكل في تحويل الشبكة',
			'ServerSelectScreen.title' => 'حدد الخادم',
			'ServerSelectScreen.autoSelectServer' => 'تلقائي حدد الخادم بأقل زمن انتقال',
			'ServerSelectScreen.recentUse' => 'مستخدم حديثا',
			'ServerSelectScreen.myFav' => 'المفضل لدي',
			'ServerSelectScreen.selectLocal' => ({required Object p}) => 'الخادم المحدد هو عنوان محلي وقد لا يعمل بشكل صحيح:${p}',
			'ServerSelectScreen.selectRequireEnableIPv6' => 'الخادم المحدد هو عنوان IPv6 ويتطلب [تمكين IPv6]',
			'ServerSelectScreen.selectDisabled' => 'تم تعطيل هذا الخادم',
			'ServerSelectScreen.error404' => 'واجه اكتشاف الكمون خطأ ، يرجى التحقق مما إذا كان هناك تكوين مع نفس المحتوى',
			'SettingsScreen.getTranffic' => 'احصل على حركة المرور',
			'SettingsScreen.tutorial' => 'درس تعليمي',
			'SettingsScreen.commonlyUsedRulesets' => 'مجموعات القواعد شائعة الاستخدام',
			'SettingsScreen.htmlBoard' => 'لوحة على الانترنت',
			'SettingsScreen.dnsLeakDetection' => 'كشف تسرب DNS',
			'SettingsScreen.proxyLeakDetection' => 'كشف تسرب الوكيل',
			'SettingsScreen.speedTest' => 'اختبار السرعة',
			'SettingsScreen.rulesetDirectDownlad' => 'مجموعة القواعد تحميل مباشر',
			'SettingsScreen.hideUnusedDiversionGroup' => 'إخفاء قواعد تحويل حركة المرور غير النشطة',
			'SettingsScreen.disableISPDiversionGroup' => 'تعطيل قواعد تحويل [${_root.meta.isp}]',
			'SettingsScreen.portSettingRule' => 'مبني على القواعد',
			'SettingsScreen.portSettingDirectAll' => 'الكل مباشر',
			'SettingsScreen.portSettingProxyAll' => 'وكيل الكل',
			'SettingsScreen.portSettingControl' => 'السيطرة والمزامنة',
			'SettingsScreen.portSettingCluster' => 'خدمة الكتلة',
			'SettingsScreen.modifyPort' => 'تعديل المنفذ',
			'SettingsScreen.modifyPortOccupied' => 'المنفذ مشغول، يرجى استخدام منفذ آخر',
			'SettingsScreen.ipStrategyTips' => 'قبل التمكين ، يرجى تأكيد أن شبكتك تدعم IPv6 ، وإلا لا يمكن الوصول إلى بعض حركة المرور بشكل طبيعي.',
			'SettingsScreen.tunAppendHttpProxy' => 'إلحاق وكيل HTTP إلى VPN',
			'SettingsScreen.tunAppendHttpProxyTips' => 'ستتجاوز بعض التطبيقات جهاز NIC الظاهري وتتصل مباشرة بوكيل HTTP',
			'SettingsScreen.tunAllowBypassHttpProxy' => 'السماح بتجاوز وكيل HTTP',
			'SettingsScreen.tunAllowBypassHttpProxyDomain' => 'المجالات المسموح لها بتجاوز وكيل HTTP',
			'SettingsScreen.dnsEnableRule' => 'تمكين قواعد تحويل DNS',
			'SettingsScreen.dnsEnableProxyResolveMode' => '[${_root.meta.trafficProxy}] قناة الحل',
			'SettingsScreen.dnsEnableClientSubnet' => '[${_root.meta.trafficDirect}] تمكين ECS',
			'SettingsScreen.dnsTestDomain' => 'مجال الاختبار',
			'SettingsScreen.dnsTestDomainInvalid' => 'مجال غير صالح',
			'SettingsScreen.dnsTypeOutbound' => 'مخدم بروكسي',
			'SettingsScreen.dnsTypeDirect' => _root.meta.trafficDirect,
			'SettingsScreen.dnsTypeProxy' => _root.meta.trafficProxy,
			'SettingsScreen.dnsTypeResolver' => 'خادم DNS',
			'SettingsScreen.dnsEnableRuleTips' => 'بعد التمكين، سيختار اسم المجال خادم DNS المقابل للحل وفقًا لقواعد التحويل',
			'SettingsScreen.dnsEnableFakeIpTips' => 'بعد تمكين FakeIP، إذا تم قطع اتصال VPN، فقد يلزم إعادة تشغيل التطبيق الخاص بك؛ يجب تشغيل هذه الوظيفة [وضع TUN]',
			'SettingsScreen.dnsTypeOutboundTips' => 'حل اسم المجال لـ [${_root.SettingsScreen.dnsTypeOutbound}]',
			'SettingsScreen.dnsTypeDirectTips' => 'حل اسم المجال لـ [${_root.meta.trafficDirect}]',
			'SettingsScreen.dnsTypeProxyTips' => 'حل اسم المجال لـ [${_root.meta.trafficProxy}]',
			'SettingsScreen.dnsTypeResolverTips' => 'حل اسم المجال لـ [${_root.SettingsScreen.dnsTypeResolver}]',
			'SettingsScreen.dnsAutoSetServer' => 'إعداد الخادم تلقائيا',
			'SettingsScreen.dnsResetServer' => 'إعادة تعيين الخادم',
			'SettingsScreen.dnsEnableStaticIPForResolver' => 'تفضيل حل IP الثابت',
			'SettingsScreen.dnsEnableStaticIPForResolverTips' => 'منع خادم DNS نفسه من التلوث بشكل فعال أثناء الحل',
			'SettingsScreen.inboundDomainResolve' => 'حل أسماء النطاقات الواردة',
			'SettingsScreen.privateDirect' => 'اتصال مباشر بالشبكة الخاصة',
			'SettingsScreen.inboundDomainResolveTips' => ({required Object p}) => 'تحتاج بعض أسماء النطاقات التي لا تحتوي على قواعد تحويل تم تكوينها إلى حلها قبل أن تتمكن من الوصول إلى قواعد التحويل المستندة إلى IP؛ وتؤثر هذه الميزة على الطلبات الواردة إلى منفذ الوكيل [${p}]',
			'SettingsScreen.useRomoteRes' => 'استخدم الموارد البعيدة',
			'SettingsScreen.autoAppendRegion' => 'إرفاق القواعد الأساسية تلقائيًا',
			'SettingsScreen.autoSelect' => 'اختيار آلي',
			'SettingsScreen.tailscaleCreateConfirm' => 'هل تريد إنشاء تكوين Tailscale؟\n\nسيضيف تكوين Tailscale الذي تم إنشاؤه قواعد توجيه تلقائيًا عند اتصال VPN\n"ip_cidr": \n[\n"100.64.0.0/10", \n"fd7a:115c:a1e0::/48"\n]',
			'SettingsScreen.autoSelectServerIgnorePerProxyServer' => 'تجاهل الخوادم الوكيلة [المواجهة/المتسلسلة].',
			'SettingsScreen.autoSelectServerInterval' => 'فاصل فحص الكمون',
			'SettingsScreen.autoSelectSelectedHealthCheckInterval' => 'فترة فحص صحة الخادم الحالية',
			'SettingsScreen.autoSelectServerReTestIfNetworkUpdate' => 'إعادة فحص الكمون عند تغير الشبكة',
			'SettingsScreen.autoSelectServerUpdateCurrentServerAfterManualUrltest' => 'قم بتحديث الخادم الحالي بعد الكشف اليدوي عن التأخير',
			'SettingsScreen.autoSelectServerIntervalTips' => 'كلما كان الفاصل الزمني لاكتشاف التأخير أقصر، كلما تم تحديث بيانات تأخير الخادم في الوقت المناسب، ولكنها ستشغل المزيد من الموارد وتستهلك الكهرباء بشكل أسرع',
			'SettingsScreen.autoSelectSelectedHealthCheckIntervalTips' => 'إذا فشل الاكتشاف، يتم تبديل العقدة؛ إذا لم يتم العثور على عقدة متاحة عند تبديل العقدة، يتم إعادة اكتشاف المجموعة مع التأخير',
			'SettingsScreen.autoSelectServerFavFirst' => 'أولوية استخدام [المفضل لدي]',
			'SettingsScreen.autoSelectServerFavFirstTips' => 'إذا لم تكن قائمة [المفضل لدي] فارغة، فاستخدم الخوادم في [المفضل لدي]',
			'SettingsScreen.autoSelectServerFilter' => 'تصفية خوادم غير صالحة',
			'SettingsScreen.autoSelectServerFilterTips' => ({required Object p}) => 'سيتم تصفية حالات فشل الكشف عن تأخير الخادم؛ إذا لم يكن هناك خادم متاح بعد التصفية، فسيتم استخدام الخوادم [${p}] الأولى بدلاً من ذلك.',
			'SettingsScreen.autoSelectServerLimitedNum' => 'الحد الأقصى لعدد الخوادم',
			'SettingsScreen.autoSelectServerLimitedNumTips' => 'سيتم تصفية الخوادم التي تتجاوز هذا الرقم',
			'SettingsScreen.numInvalid' => 'رقم غير صالح',
			'SettingsScreen.hideInvalidServer' => 'إخفاء الخوادم غير الصالحة',
			'SettingsScreen.sortServer' => 'فرز الخوادم',
			'SettingsScreen.sortServerTips' => 'فرز حسب الكمون من منخفض إلى مرتفع',
			'SettingsScreen.selectServerHideRecommand' => 'إخفاء [يوصي]',
			'SettingsScreen.selectServerHideRecent' => 'إخفاء [المستخدمة مؤخرًا]',
			'SettingsScreen.selectServerHideFav' => 'إخفاء [المفضلة لدي]',
			'SettingsScreen.homeScreen' => 'الشاشة الرئيسية',
			'SettingsScreen.theme' => 'السمة',
			'SettingsScreen.widgetsAlpha' => 'شفافية الأدوات',
			'SettingsScreen.widgetsEmpty' => 'لا يوجد أداة متاحة',
			'SettingsScreen.backgroundImage' => 'صورة الخلفية',
			'SettingsScreen.myLink' => 'ارتباط اختصار',
			'SettingsScreen.autoConnectAfterLaunch' => 'الاتصال التلقائي بعد التشغيل',
			'SettingsScreen.autoConnectAtBoot' => 'الاتصال التلقائي بعد بدء تشغيل النظام',
			'SettingsScreen.automationWhitelist' => 'القائمة البيضاء للأتمتة',
			'SettingsScreen.autoConnectAtBootTips' => 'يجب دعم النظام؛ وقد تتطلب بعض الأنظمة أيضًا تمكين [البدء التلقائي].',
			'SettingsScreen.hideAfterLaunch' => 'إخفاء النافذة بعد بدء التشغيل',
			'SettingsScreen.autoSetSystemProxy' => 'تعيين وكيل النظام تلقائيًا عند الاتصال',
			'SettingsScreen.bypassSystemProxy' => 'السماح بتجاوز وكيل النظام',
			'SettingsScreen.bypassSystemProxyDomain' => 'أسماء النطاقات المسموح لها بتجاوز وكيل النظام',
			'SettingsScreen.disconnectWhenQuit' => 'افصل عندما يخرج التطبيق',
			'SettingsScreen.autoAddToFirewall' => 'إضافة قواعد جدار الحماية تلقائيًا',
			'SettingsScreen.excludeFromRecent' => 'إخفاء من المهام الأخيرة',
			'SettingsScreen.wakeLock' => 'قفل الاستيقاظ',
			'SettingsScreen.hideVpn' => 'إخفاء أيقونة VPN',
			'SettingsScreen.hideVpnTips' => 'سيؤدي تمكين IPv6 إلى فشل هذه الوظيفة',
			'SettingsScreen.allowBypass' => 'السماح للتطبيقات بتجاوز VPN',
			'SettingsScreen.overrideAndroidVPN' => 'تجاوز Android VPN',
			'SettingsScreen.importSuccess' => 'تم الاستيراد بنجاح',
			'SettingsScreen.rewriteConfirm' => 'سيقوم هذا الملف باستبدال التكوين المحلي الحالي. هل تريد الاستمرار؟',
			'SettingsScreen.mergePerapp' => 'دمج القوائم المحلية [${_root.PerAppAndroidScreen.title}]',
			'SettingsScreen.networkShare' => 'مشاركة الشبكة',
			'SettingsScreen.chainProxy' => 'وكيل متسلسل',
			'SettingsScreen.frontProxy' => 'الوكيل الأمامي/السلسلة',
			'SettingsScreen.frontProxyTips' => ({required Object p}) => 'البيانات->الخادم الوكيل الأمامي/السلسلة [خوادم بروكسي متعددة: من الأعلى إلى الأسفل]->الخادم الوكيل [${p}]->الخادم الهدف',
			'SettingsScreen.postProxyTips' => ({required Object p}) => 'البيانات->خادم الوكيل[${p}]->خادم وكيل متسلسل[عدة خوادم وكيل: من الأعلى إلى الأسفل]->الخادم الهدف',
			'SettingsScreen.allowOtherHostsConnect' => 'اسمح للآخرين بالاتصال',
			'SettingsScreen.allowOtherHostsConnectTips' => ({required Object sp, required Object hp}) => 'socks:${sp},http(s):${hp}',
			'SettingsScreen.allowOtherHostsConnectWarn' => 'بسبب قيود النظام، بعد تمكين ذلك، قد لا تتمكن التطبيقات الموجودة على هذا الجهاز والتي تستخدم http للوصول إلى الشبكة من الاتصال بالشبكة بشكل صحيح.',
			'SettingsScreen.tunAutoRoute' => 'مسار تلقائي',
			'SettingsScreen.tunDefaultRoute' => 'المسار الافتراضي',
			'SettingsScreen.tunAutoRedirect' => 'إعادة توجيه تلقائية',
			'SettingsScreen.tunStrictRoute' => 'مسار صارم',
			'SettingsScreen.tunStrictRouteTips' => 'إذا لم يتمكن الآخرون من الوصول إلى هذا الجهاز بعد تشغيل المشاركة، فيرجى محاولة إيقاف تشغيل هذا المفتاح.',
			'SettingsScreen.tunRouteExclude' => 'استبعاد المسار',
			'SettingsScreen.tunRouteExcludeTips' => 'لن تدخل حركة المرور ضمن نطاقات العناوين المستبعدة إلى TUN بعد الآن',
			'SettingsScreen.tunRouteExcludeMulticast' => 'متعدد الإرسال',
			'SettingsScreen.tunRouteExcludeTUN' => 'TUN',
			'SettingsScreen.loopbackAddress' => 'عنوان الاسترجاع',
			'SettingsScreen.enableCluster' => 'تمكين مجموعة وكيل Socks/Http',
			'SettingsScreen.clusterAllowOtherHostsConnect' => 'السماح للآخرين بالاتصال بـ CLUSTER',
			'SettingsScreen.clusterAllowOtherHostsConnectTips' => ({required Object ip, required Object port}) => 'http://${ip}:${port}/get_proxies',
			'SettingsScreen.clusterAuth' => 'مصادقة مجموعة الوكيل',
			'SettingsScreen.tunMode' => 'وضع TUN',
			'SettingsScreen.tuni4Address' => 'عنوان IP',
			'SettingsScreen.tunModeTips' => 'سيتولى وضع TUN كل حركة مرور النظام [في هذا الوضع، يمكنك ترك وكيل النظام غير مفعل]',
			'SettingsScreen.needRunAsAdmin' => 'تتطلب هذه الميزة أذونات مسؤول النظام، يرجى إعادة تشغيل التطبيق كمسؤول',
			'SettingsScreen.tunStack' => 'Stack',
			'SettingsScreen.tunHijackTips' => 'بعد الإغلاق، سيتم إعادة توجيه طلبات DNS من TUN مباشرة إلى خادم DNS المقابل',
			'SettingsScreen.launchAtStartup' => 'إطلاق عند بدء التشغيل',
			'SettingsScreen.quitWhenSwitchSystemUser' => 'خروج تطبيق عند تبديل مستخدمي النظام',
			'SettingsScreen.handleScheme' => 'استدعاء مخطط النظام',
			'SettingsScreen.portableMode' => 'الوضع المحمول',
			'SettingsScreen.portableModeDisableTips' => 'إذا كنت بحاجة إلى الخروج من الوضع المحمول، فيرجى الخروج من [karing] وحذف المجلد [profiles] يدويًا في نفس الدليل مثل [karing.exe]',
			'SettingsScreen.accessibility' => 'إمكانية الوصول',
			'SettingsScreen.handleKaringScheme' => 'معالجة استدعاء karing://',
			'SettingsScreen.handleClashScheme' => 'معالجة استدعاء clash://',
			'SettingsScreen.handleSingboxScheme' => 'معالجة استدعاء sing-box://',
			'SettingsScreen.alwayOnVPN' => 'اتصال مفتوح دائمًا',
			'SettingsScreen.disconnectAfterSleep' => 'قطع الاتصال بعد سبات النظام',
			'SettingsScreen.removeSystemVPNConfig' => 'حذف تكوين VPN النظام',
			'SettingsScreen.timeConnectOrDisconnect' => 'اتصال/قطع اتصال مجدول',
			'SettingsScreen.timeConnectOrDisconnectTips' => 'يجب أن يكون VPN متصلاً ليصبح ساري المفعول؛ بعد تشغيله، سيتم تعطيل [النوم التلقائي]',
			'SettingsScreen.timeConnectAndDisconnectInterval' => ({required Object p}) => 'لا يمكن أن يكون فاصل الاتصال/قطع الاتصال أقل من ${p} دقائق',
			'SettingsScreen.disableFontScaler' => 'تعطيل تحجيم الخط (يسري بعد إعادة التشغيل)',
			'SettingsScreen.autoOrientation' => 'اتبع دوران الشاشة',
			'SettingsScreen.restartTakesEffect' => 'يسري بعد إعادة التشغيل',
			'SettingsScreen.reconnectTakesEffect' => 'سيتم تطبيقه بعد إعادة الاتصال.',
			'SettingsScreen.resetSettings' => 'اعادة الضبط',
			'SettingsScreen.cleanCache' => 'مسح ذاكرة التخزين المؤقت',
			'SettingsScreen.cleanCacheDone' => 'اكتملت عملية التنظيف',
			'SettingsScreen.appleTestFlight' => 'Apple Testflight',
			'SettingsScreen.appleAppStore' => 'متجر تطبيقات Apple',
			'SettingsScreen.hasNewVersion' => ({required Object p}) => 'تحديث الإصدار ${p}',
			'SettingsScreen.follow' => 'تابعنا',
			'SettingsScreen.contactUs' => 'اتصل بنا',
			'SettingsScreen.supportUs' => 'ادعمنا',
			'SettingsScreen.rateInApp' => 'قيمنا',
			'SettingsScreen.rateInAppStore' => 'قيمنا في متجر التطبيقات',
			'UserAgreementScreen.privacyFirst' => 'خصوصيتك تأتي أولا',
			'UserAgreementScreen.agreeAndContinue' => 'قبول ومتابعة',
			'VersionUpdateScreen.versionReady' => ({required Object p}) => 'الإصدار الجديد [${p}] جاهز',
			'VersionUpdateScreen.update' => 'أعد التشغيل للتحديث',
			'VersionUpdateScreen.cancel' => 'ليس الآن',
			'loginScreen.provider' => 'مزود خدمة VPN',
			'loginScreen.providerName' => 'رمز/اسم مستعار/URL لـ ${_root.loginScreen.provider}',
			'loginScreen.providerNameRequired' => 'يرجى إدخال رمز/اسم مستعار/URL لـ ${_root.loginScreen.provider}',
			'loginScreen.unsupportedProvider' => '${_root.loginScreen.provider} غير مدعوم',
			'loginScreen.unsupportedProviderType' => 'نوع ${_root.loginScreen.provider} غير مدعوم',
			'loginScreen.unActivedProvider' => 'ميزة ربط المزود غير مفعلة',
			'loginScreen.providerLoginSupportRequired' => ({required Object p}) => 'للحصول على الرمز/الاسم المستعار، تواصل مع ${_root.loginScreen.provider}\nلدمج ${_root.loginScreen.provider} راجع: ${p}',
			'loginScreen.providerDisclaimer' => 'إخلاء مسؤولية: ${_root.loginScreen.provider} خدمة طرف ثالث ولا علاقة لها بهذا التطبيق',
			'CommonWidget.diableAlwayOnVPN' => 'إذا تم تشغيل [Always on VPN]، فيرجى إيقاف تشغيل [Always on VPN] ومحاولة الاتصال مرة أخرى.',
			'CommonWidget.resetPort' => 'الرجاء تغيير المنفذ إلى منفذ آخر متاح أو إغلاق التطبيق الذي يشغل المنفذ.',
			'main.tray.menuOpen' => 'يفتح',
			'main.tray.menuExit' => 'خروج',
			'meta.enable' => 'تمكين',
			'meta.disable' => 'إبطال',
			'meta.bydefault' => 'افتراضي',
			'meta.filter' => 'فلتر',
			'meta.filterMethod' => 'طريقة التصفية',
			'meta.include' => 'يشمل',
			'meta.exclude' => 'استبعاد',
			'meta.all' => 'الجميع',
			'meta.prefer' => 'أولوية',
			'meta.only' => 'فقط',
			'meta.open' => 'يفتح',
			'meta.close' => 'إنهاء',
			'meta.quit' => 'خروج',
			'meta.add' => 'اضف إليه',
			'meta.addSuccess' => 'اضيف بنجاح',
			'meta.addFailed' => ({required Object p}) => 'إضافة فشل:${p}',
			'meta.remove' => 'يمسح',
			'meta.removeConfirm' => 'هل انت متأكد من الحذف؟',
			'meta.removed' => 'تم الحذف',
			'meta.support' => 'دعم',
			'meta.edit' => 'يحرر',
			'meta.view' => 'عرض',
			'meta.more' => 'أكثر',
			'meta.tips' => 'معلومات',
			'meta.selectAll' => 'تحديد الكل',
			'meta.copy' => 'ينسخ',
			'meta.paste' => 'لصق',
			'meta.cut' => 'يقطع',
			'meta.save' => 'يحفظ',
			'meta.ok' => 'نعم',
			'meta.cancel' => 'يلغي',
			'meta.announce' => 'إعلان',
			'meta.feedback' => 'تعليق',
			'meta.feedbackContent' => 'محتوى ردود الفعل',
			'meta.feedbackContentHit' => 'مطلوب ، ما يصل إلى 500 حرف',
			'meta.feedbackContentCannotEmpty' => 'لا يمكن أن يكون محتوى التعليقات فارغًا',
			'meta.faq' => 'أسئلة مكررة',
			'meta.htmlTools' => 'مجموعة أدوات HTML',
			'meta.download' => 'تحميل',
			'meta.upload' => 'رفع',
			'meta.downloadSpeed' => 'سرعة التنزيل',
			'meta.uploadSpeed' => 'سرعة التحميل',
			'meta.loading' => 'تحميل...',
			'meta.convert' => 'تحويل',
			'meta.check' => 'يفحص',
			'meta.detect' => 'يكشف',
			'meta.cache' => 'ذاكرة التخزين المؤقت',
			'meta.cacheLimit' => 'حد الذاكرة المؤقتة',
			'meta.days' => 'أيام',
			'meta.hours' => 'ساعات',
			'meta.minutes' => 'دقائق',
			'meta.seconds' => 'ثانية',
			'meta.milliseconds' => 'ميلي ثانية',
			'meta.tolerance' => 'هامش التفاوت',
			'meta.dateTimePeriod' => 'الفترة الزمنية',
			'meta.protocol' => 'بروتوكول',
			'meta.search' => 'يبحث',
			'meta.custom' => 'مخصص',
			'meta.inbound' => 'وارد',
			'meta.outbound' => 'مخرج',
			'meta.destination' => 'هدف',
			'meta.outletIpByCurrentSelected' => 'IP الخروج',
			'meta.outletIpByDirect' => 'IP الخروج:${_root.outboundRuleMode.direct}',
			'meta.connect' => 'يتصل',
			'meta.disconnect' => 'قطع الاتصال',
			'meta.reconnect' => 'إعادة الاتصال',
			'meta.connected' => 'متصل',
			'meta.disconnected' => 'انقطع الاتصال',
			'meta.connecting' => 'توصيل',
			'meta.connectTimeout' => 'مهلة الاتصال',
			'meta.timeout' => 'مهلة',
			'meta.timeoutDuration' => 'مدة مهلة الانتظار',
			'meta.runDuration' => 'وقت التشغيل',
			'meta.latency' => 'تأخير',
			'meta.latencyTest' => 'كشف التأخير',
			'meta.language' => 'لغة',
			'meta.next' => 'التالي',
			'meta.done' => 'منتهي',
			'meta.apply' => 'تطبيق',
			'meta.refresh' => 'تحديث',
			'meta.retry' => 'إعادة المحاولة?',
			'meta.update' => 'تجديد',
			'meta.updateInterval' => 'الفاصل الزمني للتحديث',
			'meta.updateInterval5mTips' => 'الحد الأدنى: 5 دقائق',
			'meta.updateFailed' => ({required Object p}) => 'فشل التحديث:${p}',
			'meta.samplingUnit' => 'وحدة زمن أخذ العينات',
			'meta.queryResultCount' => 'عدد نتائج الاستعلام',
			'meta.queryLimit' => ({required Object p}) => 'عرض ما يصل إلى ${p} من البيانات',
			'meta.none' => 'لا شيء',
			'meta.start' => 'يبدأ',
			'meta.pause' => 'يوقف',
			'meta.reset' => 'إعادة ضبط',
			'meta.submit' => 'يُقدِّم',
			'meta.user' => 'مستخدم',
			'meta.account' => 'حساب',
			'meta.password' => 'كلمة المرور',
			'meta.decryptPasswordAES' => 'كلمة مرور فك تشفير AES',
			'meta.decryptPasswordAGE' => 'كلمة مرور فك تشفير AGE',
			'meta.preferOutboundDNS' => 'فضّل استخدام DNS المضمّن في الإعدادات لتحليل أسماء نطاقات العقد',
			'meta.required' => 'مطلوب',
			'meta.type' => 'النوع',
			'meta.path' => 'مسار',
			'meta.local' => 'محلي',
			'meta.remote' => 'بعيد',
			'meta.other' => 'آخر',
			'meta.dns' => 'DNS',
			'meta.url' => 'URL',
			'meta.urlInvalid' => 'URL غير صالح',
			'meta.urlCannotEmpty' => 'لا يمكن أن يكون الرابط فارغًا',
			'meta.urlTooLong' => 'عنوان URL طويل جدًا (>8182)',
			'meta.copyUrl' => 'نسخ الرابط',
			'meta.openUrl' => 'فتح الرابط',
			'meta.shareUrl' => 'شارك الرابط',
			'meta.speedTestUrl' => 'URL اختبار السرعة',
			'meta.tls' => 'TLS',
			'meta.userAgent' => 'UserAgent',
			'meta.staticIP' => 'عنوان IP ثابت',
			'meta.staticIPTips' => 'يجب عليك تمكين [TUN HijackDNS] أو [${_root.SettingsScreen.inboundDomainResolve}].',
			'meta.isp' => _root.loginScreen.provider,
			'meta.domainSuffix' => 'لاحقة اسم المجال',
			'meta.domain' => 'اسم النطاق',
			'meta.domainKeyword' => 'الكلمات الرئيسية لاسم المجال',
			'meta.domainRegex' => 'تعبير نمطي لاسم المجال',
			'meta.ip' => 'IP',
			'meta.port' => 'المنفذ',
			'meta.portRange' => 'نطاق المنافذ',
			'meta.packageName' => 'معرف حزمة التطبيق',
			'meta.packageNameRegex' => 'التعبير النمطي لمعرف حزمة التطبيق',
			'meta.processName' => 'اسم العملية',
			'meta.processPath' => 'مسار العملية',
			'meta.processDir' => 'دليل العمليات',
			'meta.systemProxy' => 'وكيل النظام',
			'meta.percentage' => 'نسبة مئوية',
			'meta.statistics' => 'إحصائيات',
			'meta.statisticsAndAnalysis' => 'الإحصاء والتحليل',
			'meta.statisticsDataDesensitize' => 'إخفاء هوية البيانات',
			'meta.statisticsDataDesensitizeTips' => 'سيتم استبدال معرف العملية/الحزمة/اسم المجال المستهدف/عنوان IP المستهدف وما إلى ذلك بـ * وحفظه بعد إزالة الحساسية',
			'meta.records' => 'سِجِلّ',
			'meta.requestRecords' => 'سجلات الطلبات',
			'meta.netInterfaces' => 'واجهات الشبكة',
			'meta.netSpeed' => 'سرعة',
			'meta.memoryTrendChart' => 'مخطط اتجاهات الذاكرة',
			'meta.goroutinesTrendChart' => 'مخطط اتجاهات GoRoutines',
			'meta.trafficTrendChart' => 'مخطط اتجاهات حركة المرور',
			'meta.trafficDistributionChart' => 'خريطة توزيع حركة المرور',
			'meta.connectionChart' => 'مخطط اتجاهات الاتصال',
			'meta.memoryChart' => 'مخطط اتجاهات الذاكرة',
			'meta.trafficStatistics' => 'إحصائيات المرور',
			'meta.traffic' => 'تدفق',
			'meta.trafficTotal' => 'إجمالي حركة المرور',
			'meta.trafficProxy' => 'حركة مرور الوكيل',
			'meta.trafficDirect' => 'حركة مرور مباشرة',
			'meta.website' => 'موقع إلكتروني',
			'meta.memory' => 'ذاكرة',
			'meta.outboundMode' => 'الوضع الصادر',
			'meta.rule' => 'قاعدة',
			'meta.global' => 'عالمي',
			'meta.qrcode' => 'رمز الاستجابة السريعة',
			'meta.qrcodeTooLong' => 'النص طويل جدًا لعرضه',
			'meta.qrcodeShare' => 'شارك رمز الاستجابة السريعة',
			'meta.textToQrcode' => 'رسالة نصية إلى رمز الاستجابة السريعة',
			'meta.qrcodeScan' => 'مسح رمز الاستجابة السريعة',
			'meta.qrcodeScanResult' => 'نتيجة المسح',
			'meta.qrcodeScanFromImage' => 'مسح من الصورة',
			'meta.qrcodeScanResultFailed' => 'فشل في تحليل الصورة ، يرجى التأكد من أن لقطة الشاشة هي رمز QR صالح',
			'meta.qrcodeScanResultEmpty' => 'نتيجة الفحص فارغة',
			'meta.screenshot' => 'لقطة شاشة',
			'meta.backupAndSync' => 'النسخ الاحتياطي والمزامنة',
			'meta.autoBackup' => 'النسخ الاحتياطي التلقائي',
			'meta.noProfileGotAutoBackup' => 'إذا فقدت بيانات مثل [${_root.meta.myProfiles}]، فيمكنك استعادتها من [${_root.meta.backupAndSync}-${_root.meta.autoBackup}] أو مصادر النسخ الاحتياطي الأخرى (مثل iCloud أو Webdav، وما إلى ذلك).',
			'meta.autoBackupAddProfile' => 'بعد إضافة التكوين',
			'meta.autoBackupRemoveProfile' => 'بعد حذف التكوين',
			'meta.profile' => 'التكوين',
			'meta.currentProfile' => 'التكوين الحالي',
			'meta.importAndExport' => 'استيراد وتصدير',
			'meta.import' => 'يستورد',
			'meta.importFromUrl' => 'الاستيراد من عنوان URL',
			'meta.export' => 'يصدّر',
			'meta.send' => 'يرسل',
			'meta.receive' => 'استلام',
			'meta.sendConfirm' => 'تأكيد الإرسال؟',
			'meta.termOfUse' => 'شرط الخدمة',
			'meta.privacyPolicy' => 'سياسة الخصوصية',
			'meta.about' => 'عن',
			'meta.name' => 'اسم',
			'meta.version' => 'إصدار',
			'meta.notice' => 'إشعار',
			'meta.appNotifyWithReason' => ({required Object p, required Object p1}) => 'الإجراء: ${p}\nالسبب: ${p1}',
			'meta.sort' => 'إعادة ترتيب',
			'meta.novice' => 'وضع المبتدئ',
			'meta.willCompleteAfterRebootInstall' => 'يرجى إعادة تشغيل جهازك لإكمال تثبيت ملحق النظام',
			'meta.willCompleteAfterRebootUninstall' => 'يرجى إعادة تشغيل جهازك لإكمال إلغاء تثبيت ملحق النظام',
			'meta.requestNeedsUserApproval' => '١. [إعدادات النظام]-[الخصوصية والأمان] - [السماح] لـ Karing بتثبيت ملحقات النظام\n٢. [إعدادات النظام]-[عام]-[عناصر تسجيل الدخول والملحقات]-[ملحقات الشبكة] تمكين [karingServiceSE]\nأعد الاتصال بعد الانتهاء\n٣. [إعدادات النظام]-[عام]-[عناصر تسجيل الدخول والملحقات]-[الملحقات] تمكين [karingServiceSE]\nأعد الاتصال بعد الانتهاء',
			'meta.FullDiskAccessPermissionRequired' => 'يرجى تمكين إذن [karingServiceSE] في [إعدادات النظام]-[الخصوصية والأمان]-[الوصول الكامل إلى القرص] وإعادة الاتصال',
			'meta.tvMode' => 'وضع التلفزيون',
			'meta.recommended' => 'يوصي',
			'meta.innerError' => ({required Object p}) => 'خطأ داخلي: ${p}',
			'meta.logicOperation' => 'عملية منطقية',
			'meta.share' => 'يشارك',
			'meta.candidateWord' => 'كلمات مقترحة',
			'meta.keywordOrRegx' => 'الكلمات الرئيسية/التعبيرات النمطية',
			'meta.matchAttribute' => 'سمة المطابقة',
			'meta.importFromClipboard' => 'استيراد من الحافظة',
			'meta.exportToClipboard' => 'تصدير إلى الحافظة',
			'meta.server' => 'الخادم',
			'meta.ads' => 'الإعلانات',
			'meta.adsRemove' => 'إزالة الإعلانات',
			'meta.donate' => 'يتبرع',
			'meta.diversion' => 'تحويل',
			'meta.diversionRules' => 'قواعد التحويل',
			'meta.diversionCustomGroup' => 'مجموعة تحويل مخصصة',
			'meta.circularDependency' => 'اعتماد دائري',
			'meta.urlTestCustomGroup' => 'التحديد التلقائي المخصص',
			'meta.urlTestCustomGroupPreProxyWarn' => 'ملاحظة: إذا قمت بتعيين \'[${_root.SettingsScreen.frontProxy}]\' لـ \'[${_root.meta.urlTestCustomGroup}]\'، فستصبح وظيفة \'[${_root.SettingsScreen.chainProxy}]\' الأصلية غير متاحة، وسيتم إهمالها في إصدار لاحق',
			'meta.urlTestCustomGroupChainProxyDeprecated' => 'سيتم إهمال وظيفة \'[${_root.SettingsScreen.chainProxy}]\' الأصلية في إصدار لاحق. يُرجى استخدام \'[${_root.SettingsScreen.frontProxy}]\' ضمن \'[${_root.meta.urlTestCustomGroup}]\' بدلاً منها',
			'meta.setting' => 'إعدادات',
			'meta.iCloud' => 'iCloud',
			'meta.appleTV' => 'Apple TV',
			'meta.webdav' => 'WebDAV',
			'meta.lanSync' => 'LAN SYNC',
			'meta.lanSyncNotQuitTips' => 'لا تخرج من هذه الواجهة قبل اكتمال التزامن',
			'meta.deviceNoSpace' => 'مساحة غير كافيه في القرص',
			'meta.hideSystemApp' => 'إخفاء تطبيقات النظام',
			'meta.hideAppIcon' => 'إخفاء أيقونة التطبيق',
			'meta.hideDockIcon' => 'إخفاء أيقونة Dock',
			'meta.remark' => 'ملاحظة',
			'meta.remarkExist' => 'ملاحظة موجودة بالفعل ، يرجى استخدام اسم آخر',
			'meta.remarkCannotEmpty' => 'لا يمكن أن تكون الملاحظات فارغة',
			'meta.remarkTooLong' => 'ملاحظات تصل إلى 32 حرفًا',
			'meta.openDir' => 'فتح دليل الملف',
			'meta.fileChoose' => 'حدد الملف',
			'meta.filePathCannotEmpty' => 'لا يمكن أن يكون مسار الملف فارغًا',
			'meta.fileNotExist' => ({required Object p}) => 'الملف غير موجود: ${p}',
			'meta.fileTypeInvalid' => ({required Object p}) => 'نوع الملف غير صالح:${p}',
			'meta.uwpExemption' => 'إعفاء عزل شبكة UWP',
			'meta.rulesetGeoSite' => 'GeoSite',
			'meta.rulesetGeoIp' => 'GeoIP',
			'meta.rulesetAcl' => 'ACL',
			'meta.getProfile' => 'احصل على التكوين',
			'meta.addProfile' => 'إضافة ملف تعريف',
			'meta.myProfiles' => 'ملفات التعريف الخاصة بي',
			'meta.profileEdit' => 'تحرير الملف الشخصي',
			'meta.profileEditUrlExist' => 'عنوان URL موجود بالفعل ، يرجى استخدام عنوان URL آخر',
			'meta.profileEditReloadAfterProfileUpdate' => 'إعادة التحميل بعد تحديث الملف الشخصي',
			'meta.profileEditTestLatencyAfterProfileUpdate' => 'ابدأ اختبارات الكمون بعد التحديث تلقائيًا',
			'meta.profileEditTestLatencyAfterProfileUpdateTips' => 'يجب توصيل VPN ، وتمكين [إعادة التحميل بعد تحديث الملف الشخصي]',
			'meta.profileEditTestLatencyAutoRemove' => 'إزالة الخوادم التي تفشل تلقائيا اختبارات الكمون',
			'meta.profileEditTestLatencyAutoRemoveTips' => 'جرب ما يصل إلى 3 مرات',
			'meta.profileImport' => 'استيراد ملف الملف الشخصي',
			_ => null,
		} ?? switch (path) {
			'meta.profileAddUrlOrContent' => 'إضافة رابط ملف التعريف',
			'meta.profileExists' => 'الملف الشخصي موجود بالفعل ، من فضلك لا تضيفه مرارًا وتكرارًا',
			'meta.profileUrlOrContent' => 'رابط/محتوى الملف الشخصي',
			'meta.profileUrlOrContentHit' => 'رابط/محتوى الملف الشخصي [مطلوب] (يدعم روابط Clash، V2ray (يدعم الدُفعات)، Stash، Karing، Sing-box، Shadowsocks، وملفات Sub)',
			'meta.profileUrlOrContentCannotEmpty' => 'لا يمكن أن يكون رابط الملف الشخصي فارغًا',
			'meta.profileAddFailedFormatException' => ({required Object p}) => 'التنسيق خاطئ ، يرجى تصحيحه وإضافته مرة أخرى:${p}',
			'meta.profileAddFailedThenDownloadAndImport' => ({required Object p}) => 'فشلت إضافة: ${p}، يرجى محاولة تعديل [UserAgent] والمحاولة مرة أخرى، أو استخدم المتصفح الخاص بالجهاز لفتح رابط التكوين واستيراد ملف التكوين الذي تم تنزيله بواسطة المتصفح إلى هذا التطبيق',
			'meta.profileAddFailedHandshakeException' => ({required Object p}) => 'فشلت إضافة: ${p}، يرجى فتح الوكيل أو تعديل عقدة الوكيل الحالية والمحاولة مرة أخرى',
			'meta.profileAddParseFailed' => 'فشل تحليل الملف الشخصي',
			'meta.profileAddNoServerAvaliable' => 'لا يوجد خادم متاح، يرجى التأكد من صلاحية رابط التكوين أو ملف التكوين؛ وإذا كان التكوين الخاص بك يأتي من GitHub، فيرجى الحصول على عنوان الرابط من الزر [Raw] الموجود في الصفحة',
			'meta.profileAddWrapSuccess' => 'تم إنشاء التكوين بنجاح، يرجى الانتقال إلى [${_root.meta.myProfiles}] للعرض',
			'meta.latencyErrorHintConnectionRefused' => 'تم رفض الاتصال. تحقق من العنوان والمنفذ المعنيين، ثم أعد المحاولة أو اتصل بمزود خدمة VPN الخاص بك.',
			'meta.latencyErrorHintConnectionReset' => 'تم قطع الاتصال. أعد المحاولة؛ وإذا استمر الأمر، فتحقق من اتصالك واتصل بمزود خدمة VPN الخاص بك.',
			'meta.latencyErrorHintConnectionClosed' => 'تم إغلاق الاتصال قبل انتهاء الاختبار. أعِد المحاولة أو اتصل بمزود خدمة VPN إذا استمرت المشكلة.',
			'meta.latencyErrorHintNetworkUnreachable' => 'تعذّر على الشبكة الوصول إلى الوجهة. تحقق من اتصالك وأعد المحاولة.',
			'meta.latencyErrorHintTimeout' => 'استغرق الاختبار وقتًا طويلاً جدًا. تحقق من اتصالك وأعد المحاولة.',
			'meta.latencyErrorHintDnsLookupFailed' => 'تعذّر تحديد اسم. تحقق من إعدادات الإنترنت ونظام أسماء النطاقات (DNS)، ثم أعد المحاولة.',
			'meta.latencyErrorHintDnsNoResponse' => 'لم يستجب خادم DNS في الوقت المناسب. تحقق من خادم DNS واتصالك، ثم أعد المحاولة.',
			'meta.latencyErrorHintDnsServerError' => 'تعذّر على خادم نظام أسماء النطاقات (DNS) إكمال عملية البحث. تحقق من إعدادات DNS أو حاول مرة أخرى لاحقًا.',
			'meta.latencyErrorHintTlsHandshake' => 'تعذّر إنشاء اتصال آمن. تحقق من إعدادات الاتصال ذات الصلة أو اتصل بمزود خدمة VPN الخاص بك.',
			'meta.latencyErrorHintCertExpired' => 'الشهادة خارج فترة صلاحيتها. تحقق من تاريخ ووقت جهازك؛ وإذا كانا صحيحين، فاتصل بمزود خدمة VPN الخاص بك.',
			'meta.latencyErrorHintCertNameMismatch' => 'الشهادة لا تتطابق مع العنوان المطلوب. تحقق من إعدادات الخادم ذات الصلة مع مزود خدمة VPN الخاص بك.',
			'meta.latencyErrorHintCertUntrusted' => 'تعذّر التحقق من الشهادة. اتصل بمزود خدمة VPN الخاص بك.',
			'meta.latencyErrorHintHttpStatus' => 'أرجعت خدمة HTTP خطأً. أعِد المحاولة أو جرّب عنوان URL اختباريًا آخر في الإعدادات.',
			'meta.latencyErrorHintInvalidHttpResponse' => 'لم تكن الاستجابة HTTP صالحة. أعد المحاولة أو تحقق من عنوان URL التجريبي والاتصال.',
			'meta.latencyErrorHintTooManyRedirects' => 'تمت إعادة توجيه عنوان URL التجريبي عدة مرات. تحقق من عنوان URL للاختبار أو قم بتغييره.',
			'meta.latencyErrorHintCancelled' => 'تم إلغاء الاختبار. أعد المحاولة إذا لزم الأمر.',
			'meta.latencyErrorHintUnknown' => 'فشل الاختبار. تحقق من اتصالك وإعداداتك، ثم أعد المحاولة.',
			'diversionRulesKeep' => 'احتفظ بـ [${_root.meta.isp}] ${_root.meta.diversionRules}',
			'diversionCustomGroupPreset' => 'الإعداد المسبق [مجموعة تحويل مخصصة]',
			'diversionCustomGroupPresetTips' => 'ملاحظة: ستتم إضافة/استبدال العناصر الممكّنة في [${_root.meta.diversionCustomGroup}] و[${_root.meta.diversionRules}]',
			'diversionCustomGroupAddTips' => 'ملاحظة: قد تحتاج إلى ضبط الفرز يدويًا بعد إضافته، وإلا فإن التحويل المضاف حديثًا قد لا يسري مفعوله.',
			'rulesetEnableTips' => 'نصيحة: بعد تشغيل الخيارات، يرجى الانتقال إلى [${_root.meta.diversionRules}] لتعيين القواعد ذات الصلة، وإلا فلن تصبح سارية المفعول',
			'ispUserAgentTips' => 'سيقدم [${_root.meta.isp}] أنواعًا مختلفة من بيانات الاشتراك بناءً على [UserAgent] في طلب [HTTP].',
			'ispDiversionTips' => 'يوفر [${_root.meta.isp}] قواعد تحويل حركة المرور؛ لا تدعم الاشتراكات من النوع [V2Ray] قواعد تحويل حركة المرور',
			'isp.bind' => 'الارتباط بـ [${_root.meta.isp}]',
			'isp.unbind' => ({required Object p}) => 'فك الارتباط[${p}]',
			'isp.faq' => ({required Object p}) => 'الأسئلة الشائعة[${p}]',
			'isp.customerService' => ({required Object p}) => 'خدمة العملاء[${p}]',
			'isp.follow' => ({required Object p}) => 'متابعة[${p}]',
			'isp.invalidOrExpired' => '[${_root.meta.isp}] غير صالح أو منتهي الصلاحية',
			'permission.camera' => 'الكاميرا',
			'permission.screen' => 'تسجيل الشاشة',
			'permission.appQuery' => 'الحصول على قائمة التطبيقات',
			'permission.request' => ({required Object p}) => 'تمكين أذونات [${p}]',
			'permission.requestNeed' => ({required Object p}) => 'الرجاء تفعيل إذن [${p}]',
			'tls.insecure' => 'تخطي التحقق من الشهادة',
			'tls.ignoreBadCertificate' => 'تجاهل أخطاء الشهادة',
			'tls.affectProtocolTips' => 'vless, vmess, trojan',
			'tls.fragmentEnable' => 'تمكين تجزئة TLS',
			'tls.fragmentSize' => 'حجم شريحة TLS',
			'tls.fragmentSleep' => 'تأخير تجزئة TLS',
			'tls.mixedCaseSNIEnable' => 'تمكين SNI مختلط الأحرف لـ TLS',
			'tls.paddingEnable' => 'تمكين الحشو TLS',
			'tls.paddingSize' => 'حجم الحشو TLS',
			'outboundRuleMode.currentSelected' => 'المحدد الحالي',
			'outboundRuleMode.urltest' => 'اختيار آلي',
			'outboundRuleMode.direct' => 'مباشر',
			'outboundRuleMode.block' => 'حظر',
			'dnsProxyResolveMode.proxy' => _root.outboundRuleMode.currentSelected,
			'dnsProxyResolveMode.direct' => _root.outboundRuleMode.direct,
			'dnsProxyResolveMode.fakeip' => 'FakeIP',
			'proxyStrategy.perferProxy' => '${_root.meta.prefer} ${_root.outboundRuleMode.currentSelected}',
			'proxyStrategy.perferDirect' => '${_root.meta.prefer} ${_root.outboundRuleMode.direct}',
			'proxyStrategy.onlyProxy' => '${_root.meta.only} ${_root.outboundRuleMode.currentSelected}',
			'proxyStrategy.onlyDirect' => '${_root.meta.only} ${_root.outboundRuleMode.direct}',
			'reloadReason.latencyTest' => '${_root.meta.latencyTest}-${_root.meta.profileEditTestLatencyAutoRemove}',
			'reloadReason.profileUpdate' => 'تحديثات التكوين',
			'theme.light' => 'لون فاتح',
			'theme.dark' => 'أسود',
			'theme.auto' => 'أوتوماتيكي',
			'downloadProxyStrategy' => 'قناة التنزيل',
			'dnsProxyResolveModeTips' => '[${_root.dnsProxyResolveMode.proxy}]: الاتصال بخادم DNS من خلال خادم الوكيل لحل اسم المجال\n[${_root.dnsProxyResolveMode.direct}]: الاتصال مباشرة بخادم DNS لحل اسم المجال\n[${_root.dnsProxyResolveMode.fakeip}]: يقوم خادم الوكيل بحل اسم المجال نيابةً عنك؛ إذا انفصلت عن شبكة VPN، فقد يلزم إعادة تشغيل تطبيقك؛ ينطبق فقط على حركة المرور الواردة من [TUN]',
			'routeFinal' => 'نهائي',
			'protocolSniff' => 'الكشف عن البروتوكول',
			'sendOrReceiveNotMatch' => ({required Object p}) => 'الرجاء استخدام [${p}]',
			'turnOffPrivateDirect' => 'يرجى تمكين [الاتصال المباشر بالشبكة الخاصة] أولاً',
			'targetConnectFailed' => ({required Object p}) => 'فشل الاتصال بـ [${p}]، يرجى التأكد من وجود الجهاز في نفس الشبكة المحلية (LAN)',
			'appleTVSync' => 'مزامنة التكوين الأساسي الحالي مع Apple TV - Karing',
			'appleTVSyncDone' => 'اكتملت المزامنة، برجاء الانتقال إلى Apple TV - Karing لفتح/إعادة تشغيل الاتصال',
			'appleTVRemoveCoreConfig' => 'حذف التكوين الأساسي لـ Apple TV - Karing',
			'appleTVRemoveCoreConfigDone' => 'Apple TV - تم حذف الملف التعريفي الأساسي لـ Karing؛ وتم قطع اتصال خدمة VPN',
			'appleTVUrlInvalid' => 'عنوان URL غير صالح، يرجى فتح Apple TV - Karing، ومسح رمز QR الذي يعرضه Karing',
			'appleTV404' => ({required Object p}) => 'AppleTV:Karing[${p}] لا يحتوي على هذه الوظيفة، يرجى الترقية والمحاولة مرة أخرى',
			'appleCoreVersionNotMatch' => ({required Object p}) => 'لا يتطابق الإصدار الرئيسي الأساسي، يرجى ترقية [${p}] والمحاولة مرة أخرى',
			'remoteProfileEditConfirm' => 'بعد تحديث التكوين، ستتم استعادة تعديلات العقدة. هل تريد المتابعة؟',
			'continueConnectConfirm' => 'هل تريد متابعة الاتصال؟',
			'mustBeValidHttpsURL' => 'يجب أن يكون عنوان URL HTTPS صالح',
			'fileNotExistReinstall' => ({required Object p}) => 'الملف مفقود [${p}]، يرجى إعادة التثبيت',
			'noNetworkConnect' => 'لا يوجد اتصال بالإنترنت',
			'sudoPassword' => 'كلمة مرور sudo (مطلوبة لوضع TUN)',
			'turnOffNetworkBeforeInstall' => 'يوصى بالتبديل إلى [وضع الطيران] قبل تثبيت التحديث',
			'latencyTestResolveIP' => 'أثناء الفحص اليدوي، يتم حل عنوان IP للخروج',
			'latencyTestConcurrency' => 'التزامن',
			'edgeRuntimeNotInstalled' => 'لم يتم تثبيت وقت تشغيل Edge WebView2 على الجهاز الحالي ولا يمكن عرض الصفحة، يرجى تنزيل وتثبيت وقت تشغيل Edge WebView2 (x64)، وإعادة تشغيل التطبيق والمحاولة مرة أخرى.',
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
