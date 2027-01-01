// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get virtualEuiccTitle => 'vEUICC';

  @override
  String get virtualEuiccSubtitle => 'Software eUICCs for SGP.26 testing';

  @override
  String get virtualEuiccAdd => 'Add a test eUICC';

  @override
  String get virtualEuiccHelp =>
      'Add a test identity here. Select its reader to download and manage test profiles.';

  @override
  String get virtualEuiccPlaintext =>
      'Use test credentials only. The signing key, profiles and applets are unencrypted on disk and in exported ZIPs.';

  @override
  String get virtualEuiccFiles =>
      'Select one ZIP or choose the files together. Include ci.der, eum.der, euicc.der, euicc-key.pem and either dpauth.der plus dppb.der or dp-oid.der.';

  @override
  String get virtualEuiccChoose => 'Choose identity files';

  @override
  String get virtualEuiccSelected => 'Identity files ready';

  @override
  String get virtualEuiccLabel => 'Card name';

  @override
  String get virtualEuiccServer =>
      'Enter the test SM-DP+ host, optionally followed by a port.';

  @override
  String get virtualEuiccInvalid =>
      'Check the identity files, EID, server address and matching key. The card was not added.';

  @override
  String get virtualEuiccError =>
      'Could not access the virtual card. Check its files and available storage.';

  @override
  String get virtualEuiccViewKey => 'View signing key';

  @override
  String get virtualEuiccExport => 'Export card as ZIP';

  @override
  String get virtualEuiccDelete =>
      'Permanently delete the signing key, profiles and applets for this card from this device?';

  @override
  String get virtualEuiccBusy =>
      'A card operation is in progress. Try again when it finishes.';

  @override
  String get virtualEuiccEmpty => 'No virtual cards yet';

  @override
  String get virtualEuiccNameRequired => 'Enter a card name.';

  @override
  String get virtualEuiccCards => 'Test cards';

  @override
  String get virtualEuiccIdentity => 'Test identity';

  @override
  String get virtualEuiccRedb =>
      'This ZIP contains a redb database. To create an empty card, select the identity files only. Existing profiles cannot be imported from redb.';

  @override
  String get addBluetoothReader => 'إضافة قارئ بلوتوث';

  @override
  String get bluetoothSetupFailed =>
      'تعذر إعداد قارئ البلوتوث. تأكد من تفعيل البلوتوث وقرب القارئ منك، ثم حاول مرة أخرى.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get displaySettings => 'إعدادات العرض';

  @override
  String get appearance => 'المظهر';

  @override
  String get appearanceSubtitle => 'تخصيص السمة والتخطيط وتفضيلات العرض';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get themeStyle => 'نمط السمة';

  @override
  String get themeStyleSubtitle => 'الاختيار بين النمط المخصص ونمط MD3';

  @override
  String get customDesign => 'نمط Nekoko';

  @override
  String get stockMD3 => 'نمط MD3 القياسي';

  @override
  String get waterfallLayout => 'تخطيط متدرج (Waterfall)';

  @override
  String get waterfallLayoutSubtitle =>
      'استخدام تخطيط Masonry على الشاشات العريضة';

  @override
  String get system => 'النظام';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get language => 'اللغة';

  @override
  String get systemLanguage => 'لغة النظام';

  @override
  String get general => 'عام';

  @override
  String get ui => 'واجهة المستخدم';

  @override
  String get autoLoadProfiles => 'تحميل الشرائح تلقائيًا';

  @override
  String get autoLoadProfilesSubtitle => 'تحميل الشرائح عند اختيار القارئ';

  @override
  String get loadProfileIcons => 'تحميل أيقونات الشرائح';

  @override
  String get loadProfileIconsSubtitle => 'جلب أيقونات الشرائح من eUICC (أبطأ)';

  @override
  String get useNekokoIcons => 'استخدام أيقونات المشغلين';

  @override
  String get useNekokoIconsSubtitle =>
      'جلب شعارات شركات الاتصالات من operator-icons';

  @override
  String get forceDeviceDropdown => 'فرض القائمة المنسدلة للأجهزة';

  @override
  String get forceDeviceDropdownSubtitle =>
      'استخدام القائمة المنسدلة دائمًا لاختيار الجهاز';

  @override
  String get sizeDisplayUnit => 'وحدة عرض الحجم';

  @override
  String get sizeDisplayUnitSubtitle => 'تنسيق الوحدة لعرض مساحة التخزين';

  @override
  String get phoneFormat => 'تنسيق رقم الهاتف';

  @override
  String get phoneFormatSubtitle => 'تنسيق عرض أرقام الهواتف';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationSettings => 'إعدادات الإشعارات';

  @override
  String get notificationSettingsSubtitle => 'تهيئة المعالجة التلقائية والحذف';

  @override
  String get notificationHistory => 'سجل الإشعارات';

  @override
  String get notificationHistorySubtitle =>
      'البحث عن الإشعارات المرسلة وإدارتها وإعادة إرسالها';

  @override
  String get tagsAndReminders => 'الوسوم والتذكيرات';

  @override
  String get tagManager => 'مدير الوسوم';

  @override
  String get tagManagerSubtitle => 'إنشاء وتعديل وسوم الشرائح';

  @override
  String get tagReminders => 'تذكيرات الوسوم';

  @override
  String get tagRemindersSubtitle => 'إشعارات مجدولة بناءً على وسوم التاريخ';

  @override
  String get manageTagsAndReminders => 'إدارة الوسوم والتذكيرات';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'تهيئة الوسوم والأذونات وتنبيهات الاختبار';

  @override
  String get viewScheduledReminders => 'عرض التذكيرات المجدولة';

  @override
  String get viewScheduledRemindersSubtitle => 'إدارة إشعارات الوسوم القادمة';

  @override
  String get connectivity => 'الاتصال';

  @override
  String get remoteReaders => 'القارئات البعيدة';

  @override
  String get remoteReadersSubtitle => 'تهيئة تطبيقات RemoCard المصاحبة';

  @override
  String get enableBle => 'موصل البلوتوث';

  @override
  String get enableBleSubtitle => 'تمكين البحث عن قارئات البلوتوث والاتصال بها';

  @override
  String get enableCcid => 'موصل USB CCID';

  @override
  String get enableCcidSubtitle =>
      'تمكين قارئات البطاقات الذكية عبر USB (CCID)';

  @override
  String get enableOmapi => 'موصل OMAPI';

  @override
  String get enableOmapiSubtitle =>
      'تمكين وظيفة Open Mobile API لإدارة eUICC عبر OMAPI.';

  @override
  String get enableTmapi => 'موصل Telephony API';

  @override
  String get enableTmapiSubtitle =>
      'تمكين وظيفة Telephony API لإدارة eUICC عبر شريحة SIM.';

  @override
  String get readerTypes => 'أنواع القارئات';

  @override
  String get readerTypesSubtitle =>
      'إدارة أنواع القارئات المفعلة (CCID، بلوتوث، بعيد، إلخ)';

  @override
  String get enabledReaderTypes => 'أنواع القارئات المفعلة';

  @override
  String get enabledReaderTypesSubtitle =>
      'التحكم في أنواع القارئات المتاحة في التطبيق';

  @override
  String get remoteReaderSettings => 'إعدادات القارئ البعيد';

  @override
  String get remoteReaderSettingsSubtitle =>
      'تهيئة خوادم واتصالات القارئات البعيدة';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle => 'قارئات البطاقات الذكية USB وأجهزة PC/SC';

  @override
  String get phoenixReaderTitle => 'قارئ Phoenix التسلسلي';

  @override
  String get phoenixReaderSubtitle =>
      'قارئات RS-232 Phoenix/Smartmouse على منفذ COM (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'بلوتوث';

  @override
  String get bluetoothReaderSubtitle =>
      'قارئات وكاتبات البطاقات الذكية Bluetooth LE';

  @override
  String get remoteReadersTitle => 'القارئات البعيدة';

  @override
  String get remoteReadersConnectorSubtitle =>
      'قارئات البطاقات الذكية البعيدة المتصلة بالشبكة';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'منافذ بطاقات SIM المدمجة عبر Open Mobile API';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle =>
      'منافذ بطاقات SIM المدمجة عبر Telephony API';

  @override
  String get remoteServerConfiguration => 'تهيئة الخادم البعيد';

  @override
  String get remoteServerConfigurationSubtitle =>
      'إدارة خوادم القارئات البعيدة وإعدادات الاتصال';

  @override
  String get enableBrowser => 'تمكين المتصفح';

  @override
  String get enableBrowserSubtitle =>
      'إظهار علامات تبويب إضافية مثل المتجر أو الشراء أو المساعدة';

  @override
  String get transport => 'النقل';

  @override
  String get disableRefreshFlags => 'تعطيل علامات التحديث';

  @override
  String get disableRefreshFlagsSubtitle =>
      'لن ينطبق هذا على القارئات الخارجية';

  @override
  String get apduMaxSegmentSize => 'أقصى حجم لجزء APDU';

  @override
  String get apduMaxSegmentSizeSubtitle =>
      'الحد الأقصى لحجم البيانات لكل حزمة APDU';

  @override
  String get ensureSingleChannel => 'ضمان قناة واحدة';

  @override
  String get ensureSingleChannelSubtitle =>
      'إغلاق القنوات المنطقية الأخرى قبل فتح قناة جديدة';

  @override
  String get analytics => 'التحليلات والخدمات السحابية';

  @override
  String get nekokoCloud => 'سحابة Nekoko';

  @override
  String get nekokoCloudSubtitle => 'تحليل بيانات التثبيت لتحسين التنبؤ';

  @override
  String get developer => 'المطور';

  @override
  String get developerMode => 'وضع المطور';

  @override
  String get developerModeSubtitle => 'تمكين ميزات التصحيح المتقدمة';

  @override
  String get exportDatabase => 'تصدير قاعدة البيانات';

  @override
  String get exportDatabaseSubtitle =>
      'حفظ نسخة من قاعدة بيانات التطبيق في التخزين الخارجي.';

  @override
  String get openDatabaseFolder => 'فتح مجلد قاعدة البيانات';

  @override
  String get openDatabaseFolderSubtitle =>
      'إظهار مجلد التخزين المحلي في مستكشف الملفات';

  @override
  String get decodeAsn1 => 'فك تشفير سجلات ASN.1 (بطيء)';

  @override
  String get decodeAsn1Subtitle => 'يؤثر بشكل كبير على الأداء';

  @override
  String get viewAppLogs => 'عرض سجلات التطبيق';

  @override
  String get viewAppLogsSubtitle => 'عرض سجلات التطبيق المجمعة';

  @override
  String get about => 'حول التطبيق';

  @override
  String get version => 'الإصدار';

  @override
  String get build => 'البناء';

  @override
  String get checkUpdates => 'التحقق من التحديثات';

  @override
  String get checkUpdatesSubtitle =>
      'التحقق تلقائيًا من وجود إصدارات جديدة عند بدء التشغيل';

  @override
  String get licenses => 'تراخيص المصادر المفتوحة';

  @override
  String get licensesSubtitle =>
      'معلومات الترخيص للمكتبات مفتوحة المصدر المستخدمة';

  @override
  String get noUpdatesFound => 'لم يتم العثور على تحديثات';

  @override
  String get profilesTitle => 'الشرائح';

  @override
  String get switchEstkSlot => 'تبديل منفذ eSTK';

  @override
  String get notificationsButton => 'الإشعارات';

  @override
  String get downloadProfile => 'إضافة شريحة eSIM';

  @override
  String get reconnect => 'إعادة الاتصال';

  @override
  String get bluetoothNotConnected => 'البلوتوث غير متصل';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'تأكد من تفعيل البلوتوث وقرب الجهاز منك. اضغط على اتصال لبدء استخدام هذا الجهاز.';

  @override
  String get bluetoothConnectionFailed => 'فشل الاتصال عبر البلوتوث';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'تعذر الاتصال بجهاز البلوتوث.\n\n$error';
  }

  @override
  String get removeDevice => 'إزالة الجهاز';

  @override
  String get retryConnection => 'اتصال';

  @override
  String get remoteConnectionFailed => 'فشل اتصال القارئ البعيد';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'تأكد من أن الخادم البعيد يعمل ويمكن الوصول إليه.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout =>
      'انتهت مهلة عملية البلوتوث. يرجى المحاولة مرة أخرى.';

  @override
  String get errorOmapiSecurity =>
      'تم رفض الوصول إلى البطاقة. قد لا تسمح البطاقة لهذا التطبيق بإدارتها.';

  @override
  String get errorApplicationNotFound =>
      'لا تبدو هذه كبطاقة eSIM. بطاقات SIM العادية لا يمكنها تخزين شرائح eSIM.';

  @override
  String get changeSettings => 'تغيير الإعدادات';

  @override
  String get connectCompatibleReader => 'وصّل بطاقة eSIM الخاصة بك';

  @override
  String get connectReaderMessageBle =>
      'يمكنك أيضًا البحث عن أجهزة بلوتوث متوافقة إذا كانت لديك بطاقة eUICC تدعم البلوتوث.';

  @override
  String get connectReaderMessageNoBle =>
      'تأكد من توصيل قارئ CCID بجهاز الكمبيوتر الخاص بك.';

  @override
  String get downloadSmartCardExtension => 'تنزيل إضافة البطاقة الذكية';

  @override
  String get smartCardExtensionMessage =>
      'هذه الإضافة مطلوبة للوصول إلى قارئات USB CCID في هذا المتصفح.';

  @override
  String get scanForBluetooth => 'البحث عن بلوتوث';

  @override
  String get connectRemote => 'اتصال بعيد';

  @override
  String get noCardDetected => 'لم يتم اكتشاف بطاقة';

  @override
  String get noCardDetectedMessage =>
      'لم يتم العثور على بطاقة eUICC مدعومة أو نشطة في هذا المنفذ.';

  @override
  String get noDataLoaded => 'غير متصل';

  @override
  String get loadProfiles => 'اتصال';

  @override
  String get disconnect => 'قطع الاتصال';

  @override
  String get disconnecting => 'جارٍ قطع الاتصال...';

  @override
  String get profilesEmpty => 'لا توجد شرائح على البطاقة';

  @override
  String get profilesEmptyMessage => 'بطاقة eUICC هذه فارغة.';

  @override
  String get renameProfile => 'إعادة تسمية الشريحة';

  @override
  String get nickname => 'الاسم المستعار';

  @override
  String get enterProfileNickname => 'أدخل الاسم المستعار للشريحة';

  @override
  String get profileNicknameNote =>
      'ملاحظة: تتم إدارة الوسوم بشكل منفصل عبر قائمة \'إدارة الوسوم\'.';

  @override
  String get useProfileIcon => 'استخدام أيقونة الشريحة';

  @override
  String get useProfileIconSubtitle => 'أيقونة من بطاقة eSIM';

  @override
  String get removeCustomIcon => 'إزالة الأيقونة المخصصة';

  @override
  String get noRemoteIcon => 'لا تتوفر أيقونة عن بُعد لهذا المشغل';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'موافق';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get refresh => 'تحديث';

  @override
  String get initializing => 'جارٍ التهيئة...';

  @override
  String get refreshingProfiles => 'جارٍ تحديث الشرائح...';

  @override
  String get retrievingEid => 'جارٍ جلب رقم EID والمعلومات...';

  @override
  String get updatingProfile => 'جارٍ تحديث الشريحة...';

  @override
  String get manageIsdR => 'إدارة معرفات ISD-R AID';

  @override
  String get manageIsdRSubtitle =>
      'تهيئة معرفات التطبيق الافتراضية لبطاقة eUICC';

  @override
  String get transportFailed => 'فشل النقل';

  @override
  String get remoteTransportFailedMessage =>
      'تم الاتصال بالخادم البعيد، ولكن فشل تنفيذ الأمر. يعني هذا عادةً أن الجهاز البعيد مشغول مؤقتًا أو مفصول عن البطاقة. هل ترغب في إعادة المحاولة؟';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get scanningForReaders => 'جارٍ البحث عن قارئات...';

  @override
  String get switchedEstkSlot => 'تم تبديل منفذ eSTK';

  @override
  String get scanningForUnresponsiveDevices =>
      'جارٍ البحث عن الأجهزة غير المستجيبة...';

  @override
  String get resettingConnection => 'جارٍ إعادة تعيين الاتصال...';

  @override
  String get connectingToReader => 'جارٍ الاتصال بالقارئ...';

  @override
  String get waitingForBluetooth => 'في انتظار تشغيل البلوتوث...';

  @override
  String get connectingOverBluetooth => 'جارٍ الاتصال عبر البلوتوث...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'جارٍ الاتصال عبر البلوتوث (المحاولة $attempt من $total)...';
  }

  @override
  String get discoveringReaderServices => 'جارٍ اكتشاف خدمات القارئ...';

  @override
  String get settingUpBluetoothLink => 'جارٍ إعداد رابط البلوتوث...';

  @override
  String get authenticatingWithReader => 'جارٍ المصادقة مع القارئ...';

  @override
  String get initializingReader => 'جارٍ تهيئة القارئ...';

  @override
  String get switchingReaderToEuiccMode => 'جارٍ تحويل القارئ إلى وضع eUICC...';

  @override
  String get waitingForReaderRestart => 'في انتظار إعادة تشغيل القارئ...';

  @override
  String get moreOptions => 'المزيد من الخيارات';

  @override
  String get retrievingProfiles => 'جارٍ جلب الشرائح...';

  @override
  String get savingProfileMetadata => 'جارٍ حفظ البيانات الوصفية للشريحة...';

  @override
  String get enablingProfile => 'جارٍ تفعيل الشريحة...';

  @override
  String get disablingProfile => 'جارٍ تعطيل الشريحة...';

  @override
  String get deleteProfile => 'حذف الشريحة';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'هل أنت متأكد من حذف الشريحة $profileName؟\nلا يمكن التراجع عن هذا الإجراء. معظم رموز QR تعمل مرة واحدة فقط، لذا قد تحتاج إلى رمز جديد من مزود الخدمة.';
  }

  @override
  String get deletingProfile => 'جارٍ حذف الشريحة...';

  @override
  String get deleting => 'جارٍ الحذف...';

  @override
  String get dataUsage => 'استخدام البيانات';

  @override
  String get details => 'التفاصيل';

  @override
  String get rename => 'إعادة التسمية';

  @override
  String get changeIcon => 'تغيير الأيقونة';

  @override
  String get manageTags => 'إدارة الوسوم';

  @override
  String get copyIccid => 'نسخ ICCID';

  @override
  String get notificationProcessingError =>
      'لا يمكن تنفيذ العمليات أثناء معالجة الإشعارات';

  @override
  String get operationInProgressError =>
      'هناك عملية قيد التنفيذ، يرجى الانتظار';

  @override
  String iccidCopied(Object iccid) {
    return 'تم نسخ رقم ICCID: $iccid';
  }

  @override
  String get operationRestricted => 'عملية مقيدة';

  @override
  String get notificationProcessingDownloadError =>
      'لا تزال الإشعارات قيد المعالجة. يرجى الانتظار حتى تكتمل قبل تنزيل شرائح جديدة.';

  @override
  String get operational => 'تشغيلي';

  @override
  String get test => 'تجريبي';

  @override
  String get provisioning => 'قيد التجهيز';

  @override
  String get profileDetails => 'تفاصيل الشريحة';

  @override
  String get profileDownloadHistory => 'Downloads on this device';

  @override
  String get showDownloadCodes => 'Show download codes';

  @override
  String get hideDownloadCodes => 'Hide download codes';

  @override
  String get downloadCodesUnavailable =>
      'Couldn’t read the saved codes on this device.';

  @override
  String get downloadCodeNotUsed => 'Not used';

  @override
  String get profileDetailsSubtitle =>
      'معلومات من بطاقة eUICC لمنفذ الشريحة هذا.';

  @override
  String get enabled => 'مفعّل';

  @override
  String get disabled => 'معطّل';

  @override
  String get tagsManagedSeparately =>
      'ملاحظة: تتم إدارة الوسوم بشكل منفصل عبر قائمة \'إدارة الوسوم\'.';

  @override
  String get changeProfileIcon => 'تغيير أيقونة الشريحة';

  @override
  String get selectFromGallery => 'اختيار من المعرض';

  @override
  String get nekokoOperatorIcon => 'أيقونة المشغل';

  @override
  String get iconFromEsim => 'أيقونة من بطاقة eSIM';

  @override
  String updateIconFailed(Object error) {
    return 'فشل تحديث الأيقونة: $error';
  }

  @override
  String get failedToReadImage => 'فشل قراءة ملف الصورة';

  @override
  String get failedToProcessImage => 'فشل معالجة الصورة';

  @override
  String get customIconSet => 'تم تعيين الأيقونة المخصصة بنجاح';

  @override
  String get noMccMnc => 'لا يتوفر رمز MCC/MNC لهذه الشريحة';

  @override
  String get fetchingRemoteIcon => 'جارٍ جلب الأيقونة عن بُعد...';

  @override
  String get remoteIconSaved => 'تم حفظ الأيقونة البعيدة كأيقونة مخصصة';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'فشل جلب الأيقونة عن بُعد: $error';
  }

  @override
  String get noProfileIcon => 'لا تتوفر أيقونة للشريحة';

  @override
  String get profileIconSaved => 'تم حفظ أيقونة الشريحة كأيقونة مخصصة';

  @override
  String get customIconRemoved => 'تمت إزالة الأيقونة المخصصة';

  @override
  String get failed => 'فشل';

  @override
  String euiccError(Object action) {
    return 'أرجعت بطاقة eUICC خطأ أثناء محاولة $action الشريحة.';
  }

  @override
  String get dismiss => 'تجاهل';

  @override
  String get dataPlan => 'باقة البيانات';

  @override
  String get used => 'مستخدم';

  @override
  String get total => 'الإجمالي';

  @override
  String expires(Object date) {
    return 'تنتهي في: $date';
  }

  @override
  String get close => 'إغلاق';

  @override
  String get server => 'الخادم';

  @override
  String get switchFailed => 'فشل التبديل';

  @override
  String get deviceRefreshFailed => 'فشل تحديث الجهاز';

  @override
  String get euiccOptions => 'خيارات eUICC';

  @override
  String get euiccInfo => 'معلومات eUICC';

  @override
  String get hideEid => 'إخفاء رقم EID';

  @override
  String get showEid => 'إظهار رقم EID';

  @override
  String get copyEid => 'نسخ رقم EID';

  @override
  String get eidCopied => 'تم نسخ رقم EID إلى الحافظة';

  @override
  String get connectRemotes => 'اتصال بالقارئات البعيدة';

  @override
  String get configureRemotes => 'تهيئة القارئات البعيدة';

  @override
  String get connectingToRemoteReaders =>
      'جارٍ الاتصال بالقارئات البعيدة في الخلفية...';

  @override
  String get noRemoteReadersFound => 'لم يتم العثور على قارئات بعيدة';

  @override
  String connectedRemoteReaders(Object count) {
    return 'تم الاتصال بـ $count قارئ (قارئات) بعيدة';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'فشل الاتصال بالقارئات البعيدة: $error';
  }

  @override
  String get remoteReaderPassword => 'كلمة مرور القارئ البعيد';

  @override
  String get remoteReaderPasswordSubtitle =>
      'يتطلب هذا القارئ البعيد كلمة مرور.';

  @override
  String get password => 'كلمة المرور';

  @override
  String get deleteConnection => 'حذف الاتصال';

  @override
  String get connect => 'اتصال';

  @override
  String get remoteReaderConnectionFailed => 'فشل اتصال القارئ البعيد';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'تأكد من أن الخادم البعيد يعمل ويمكن الوصول إليه.\n\n$error';
  }

  @override
  String get connectReader => 'وصّل قارئًا متوافقًا للبدء.';

  @override
  String get connectReaderSubtitleBle =>
      'هل تستخدم قارئ بطاقات بلوتوث؟ قم بتشغيله وأبقه قريبًا وابحث عنه. هل تستخدم قارئ USB؟ ضع البطاقة فيه وقم بتوصيله.';

  @override
  String get connectReaderSubtitleCcid =>
      'ضع بطاقة eSIM في قارئ بطاقات USB، ثم وصّل القارئ.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'تأكد من توصيل قارئ Phoenix (التسلسلي)، وقم بتفعيله من الإعدادات ← أنواع القارئات.';

  @override
  String get connectReaderSubtitleDesktop =>
      'تأكد من توصيل قارئ CCID. هل تستخدم قارئ Phoenix تسلسلي؟ قم بتمكينه من الإعدادات ← أنواع القارئات.';

  @override
  String get downloadExtension => 'تنزيل إضافة البطاقة الذكية';

  @override
  String get downloadExtensionSubtitle =>
      'هذه الإضافة مطلوبة للوصول إلى قارئات USB CCID في هذا المتصفح.';

  @override
  String get cardUnsupported => 'البطاقة غير مدعومة';

  @override
  String get cardUnsupportedSubtitle =>
      'قد تكون هذه بطاقة SIM عادية لا يمكنها تخزين شرائح eSIM، أو بطاقة لا يمكن لهذا القارئ استخدامها. إذا كان هناك تطبيق آخر يستخدم البطاقة، فأغلقه وحاول مرة أخرى.';

  @override
  String get omapiWelcome =>
      'أمر رائع — جهازك يدعم تقنية OMAPI ومن المرجح جدًا أن يكون متوافقًا مع البطاقات القابلة للإزالة!';

  @override
  String get supportedDevices => 'الأجهزة المدعومة';

  @override
  String get buyDevices => 'Buy compatible devices';

  @override
  String get buyDevicesSubtitle => 'eSIM cards and readers, on n.lpa.ee';

  @override
  String get harmonyCardSetup =>
      'Insert a removable eSIM card in an active SIM slot, then tap Refresh. The phone and card must allow OMAPI access.';

  @override
  String get harmonyAramTitle => 'About ARA-M on HarmonyOS NEXT';

  @override
  String get harmonyAramBody =>
      'ARA-M is the access rule applet on a SIM card. When NekokoLPA opens a channel through OMAPI, HarmonyOS NEXT checks the card’s rules to see whether this app may access the eSIM management applet.';

  @override
  String get harmonyAramDenied =>
      'The card denied OMAPI access. Ask your card issuer whether it allows NekokoLPA on HarmonyOS NEXT. An Android signing rule alone does not establish access on HarmonyOS.';

  @override
  String get harmonyAramCheck =>
      'Check that the card is a removable eUICC. An ordinary SIM cannot store eSIM profiles. Close other card managers, select the correct SIM slot and refresh.';

  @override
  String get harmonyAramIssuer =>
      'If access is denied, ask the card issuer to check the rules for the HarmonyOS NEXT release of NekokoLPA (ee.nekoko.nlpa2). Only the issuer can confirm which app signatures the card accepts.';

  @override
  String get harmonyAramSettings =>
      'In Settings → Reader Types, check that OMAPI is enabled. You can also use a compatible remote reader that you configure yourself.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get privacyReadPolicy => 'Read the privacy policy';

  @override
  String get harmonyPrivacyIntro =>
      'Please read the privacy policy before using NekokoLPA. We read the SIM slot and card identifiers to show your profiles. Your preferences and profile details are stored on this device. Downloads contact the eSIM provider you select.';

  @override
  String get harmonyPrivacyCloud =>
      'Send optional installation reports to Nekoko Cloud';

  @override
  String get harmonyPrivacyReports =>
      'Reports include EID, ICCID, card authentication data, IP address and installation results. They are processed in Japan for diagnostics. You can change this in Settings.';

  @override
  String get privacyAccept => 'Agree and continue';

  @override
  String get privacyDecline => 'Decline and exit';

  @override
  String get privacySaveFailed =>
      'Could not save your choice. Please try again.';

  @override
  String get customerSupport => 'Contact support';

  @override
  String get supportHint =>
      'Email us with your phone model and HarmonyOS version. Keep activation codes and full card numbers private.';

  @override
  String get aboutAram => 'حول ARA-M';

  @override
  String get accessDenied => 'تم رفض الوصول';

  @override
  String get accessDeniedSubtitle =>
      'الشركة المصنعة للبطاقة هي التي تحدد التطبيقات المسموح لها بإدارتها، وهذا التطبيق ليس ضمن قائمة البطاقة. قد تظل البطاقة تعمل في قارئ بطاقات خارجي.';

  @override
  String get noCardDetectedSubtitle =>
      'أدخل بطاقة eSIM الخاصة بك، ثم اضغط على تحديث.';

  @override
  String get noProfilesInstalled => 'لا توجد شرائح eSIM على هذه البطاقة بعد';

  @override
  String get noProfilesInstalledSubtitle =>
      'بطاقتك تعمل. أضف شريحة eSIM التي قدمها لك مشغل شبكة الجوال كرمز QR أو رمز تفعيل.';

  @override
  String get cardRefreshingTitle => 'جارٍ تحديث البطاقة';

  @override
  String get cardRefreshingMessage =>
      'تقوم البطاقة حاليًا بتحديث حالتها. لا يمكن جلب قائمة الشرائح في هذه اللحظة. يرجى الانتظار بضع ثوانٍ ثم المحاولة مرة أخرى.';

  @override
  String get useRemoteIcon => 'استخدام الأيقونة البعيدة';

  @override
  String get bleDisconnectedTitle => 'فُقد الاتصال عبر البلوتوث';

  @override
  String get bleDisconnectedMessage =>
      'فُقد الاتصال بقارئ البطاقات فجأة. يرجى التأكد من أنه قريب ومشغّل.';

  @override
  String get cardStuckRefreshingMessage =>
      'جارٍ تغيير حالة الشريحة - حاول إعادة إدخال بطاقة SIM يدويًا إذا توقفت عن الاستجابة.';

  @override
  String get cardNeedsReplugTitle => 'أعد إدخال بطاقة SIM';

  @override
  String get cardNeedsReplugMessage =>
      'لا يمكن إدارة البطاقة الآن. أخرجها، ثم أعد إدخالها وحاول مرة أخرى.';

  @override
  String get activationCodeTitle => 'رمز التفعيل الخاص بك';

  @override
  String get activationCodeSubtitle =>
      'يزودك مشغل شبكة الجوال برمز QR أو رمز تفعيل. استخدم أيهما لديك.';

  @override
  String get fullActivationCodeLabel => 'رمز التفعيل';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'لصق من الحافظة';

  @override
  String get selectFromGalleryTooltip => 'اختيار من المعرض';

  @override
  String get scanQrCodeTooltip => 'مسح رمز QR';

  @override
  String get smdpAddressLabel => 'عنوان SM-DP+';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'معرّف المطابقة (Matching ID)';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'معرّف SM-DP+ OID';

  @override
  String get confirmationCodeLabel => 'رمز التأكيد';

  @override
  String get confirmationCodeHint => 'أدخل الرمز السري';

  @override
  String get continueButton => 'متابعة';

  @override
  String get invalidLpaClipboard =>
      'النص المنسوخ لا يحتوي على رمز تفعيل. تبدأ رموز التفعيل بـ LPA:1\$.';

  @override
  String get invalidFqdnFormat => 'أدخل اسم خادم، مثل smdp.io';

  @override
  String get invalidMatchingIdChars => 'أحرف غير صالحة في معرّف المطابقة';

  @override
  String get invalidOidFormat => 'تنسيق OID غير صالح (مثل 1.2.840...)';

  @override
  String get activationCodeRequired => 'أدخل رمز التفعيل أولاً';

  @override
  String get invalidLpaFormatGeneric =>
      'هذا ليس رمز تفعيل eSIM. تبدأ الرموز بـ LPA:1\$.';

  @override
  String get smdpAddressRequired => 'عنوان SM-DP+ مطلوب';

  @override
  String get loadingNotifications => 'جارٍ تحميل الإشعارات...';

  @override
  String get vowifi => 'مكالمات الواي فاي (VoWiFi)';

  @override
  String get vowifiSubtitle => 'تجريبي؛ يتطلب قارئًا خارجيًا متوافقًا';

  @override
  String get vowifiDisclaimerTitle =>
      'تمكين مكالمات الواي فاي (VoWiFi) التجريبية؟';

  @override
  String get vowifiDisclaimerBody =>
      'ميزة VoWiFi تجريبية. تتواصل مباشرة مع مشغل شبكة الجوال وتعمل فقط مع قارئ SIM/eSIM خارجي متوافق يدعم أوامر APDU الخام. قد يختلف التوافق حسب المشغل والقارئ.';

  @override
  String get vowifiAutoRenewTitle => 'تجديد الجلسات تلقائيًا';

  @override
  String get vowifiAutoRenewSubtitle =>
      'تجديد الجلسات التي يتبقى فيها أقل من 10% من الوقت، مع تبديل الشرائح والمصادقة عند الحاجة.';

  @override
  String get vowifiAutoRenewEnabled => 'التجديد التلقائي مفعّل';

  @override
  String get vowifiAutoRenewDue => 'التجديد مستحق (أقل من 10% متبقية)';

  @override
  String get processing => 'جارٍ المعالجة...';

  @override
  String get analyzingImage => 'جارٍ تحليل الصورة...';

  @override
  String get noQrFoundInImage => 'لم يتم العثور على رمز QR في الصورة';

  @override
  String get invalidAcInImage => 'تم العثور على رمز تفعيل غير صالح في الصورة';

  @override
  String get invalidAcFormatDetailed =>
      'تنسيق رمز التفعيل غير صالح. يجب أن يبدأ بـ LPA:1\$...';

  @override
  String get downloadProfileTitle => 'إضافة شريحة eSIM';

  @override
  String get connectingToEuicc => 'جارٍ الاتصال بالبطاقة...';

  @override
  String get gettingChallenge => 'جارٍ قراءة البطاقة...';

  @override
  String get authenticatingWithSmdp => 'جارٍ التواصل مع مزود الخدمة...';

  @override
  String get verifyingSignatures => 'جارٍ التحقق من هوية مزود الخدمة...';

  @override
  String get retrievingMetadata => 'جارٍ البحث عن شريحة eSIM الخاصة بك...';

  @override
  String get preparingDownload => 'جارٍ التحضير للتنزيل...';

  @override
  String get preparingEuicc => 'جارٍ تحضير البطاقة...';

  @override
  String get fetchingProfilePackage => 'جارٍ تنزيل شريحة eSIM...';

  @override
  String installing(Object sent, Object total) {
    return 'جارٍ التثبيت. أبقِ البطاقة متصلة.\n$sent / $total بايت';
  }

  @override
  String get finalizing => 'جارٍ الإنهاء...';

  @override
  String get profileInstalledSuccessfully => 'تم تثبيت الشريحة بنجاح!';

  @override
  String get provider => 'مزود الخدمة';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'التخزين';

  @override
  String get free => 'متاح';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'تصدير الشهادات';

  @override
  String get euiccCert => 'شهادة eUICC';

  @override
  String get eumCert => 'شهادة EUM';

  @override
  String get enterConfirmationCode =>
      'أدخل الرمز المطلوب من قِبل شركة الاتصالات';

  @override
  String get confirmationCodeRequired => 'رمز التأكيد مطلوب';

  @override
  String get download => 'تنزيل';

  @override
  String get installationSuccessful => 'تمت إضافة شريحة eSIM';

  @override
  String get installationSuccessMessage =>
      'أصبحت الآن على بطاقتك. قم بتفعيلها لبدء استخدامها.';

  @override
  String get consumed => 'مستهلك';

  @override
  String get enableProfileNow => 'تفعيلها الآن';

  @override
  String get done => 'تم';

  @override
  String get profileEnabledSuccessfully => 'تم تفعيل الشريحة بنجاح';

  @override
  String get enterNewProfileName =>
      'أدخل اسمًا جديدًا لهذه الشريحة لمساعدتك في التعرف عليها بسهولة أكبر.';

  @override
  String get profileName => 'اسم الشريحة';

  @override
  String get profileNameHint => 'مثل: سفر عمل';

  @override
  String get profileRenamedSuccessfully => 'تمت إعادة تسمية الشريحة بنجاح';

  @override
  String get downloadFailed => 'لم تتم إضافة شريحة eSIM';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get savedSuccessfully => 'تم الحفظ بنجاح';

  @override
  String get saveCertificate => 'حفظ الشهادة';

  @override
  String get searchingForReaders => 'جارٍ البحث عن قارئات...';

  @override
  String get initializationError => 'خطأ في التهيئة';

  @override
  String get noReadersFound => 'لم يتم العثور على قارئات';

  @override
  String get noReadersFoundMessage =>
      'أدخل قارئًا متوافقًا أو ابحث عن أجهزة BLE لإدارة شرائح eSIM الخاصة بك.';

  @override
  String get scanBle => 'بحث BLE';

  @override
  String get reminderDetails => 'تفاصيل التذكير';

  @override
  String get profileNotFound => 'لم يتم العثور على الشريحة';

  @override
  String get resending => 'جارٍ إعادة الإرسال...';

  @override
  String get noAddressInNotification => 'لا يوجد عنوان في بيانات الإشعار';

  @override
  String get sentSuccessfully => 'تم الإرسال بنجاح';

  @override
  String get sendFailed => 'فشل الإرسال';

  @override
  String get copiedCurl => 'تم نسخ أمر cURL إلى الحافظة';

  @override
  String get noAddressToExport => 'لا يوجد عنوان للتصدير';

  @override
  String get noHistoryAvailable => 'لا يتوفر سجل';

  @override
  String get searchByIccid => 'البحث برقم ICCID...';

  @override
  String get resendNotification => 'إعادة إرسال الإشعار';

  @override
  String get exportAsCurl => 'تصدير كـ cURL';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get deleteEntry => 'حذف الإدخال';

  @override
  String activeReminders(int count) {
    return '$count تذكيرات نشطة';
  }

  @override
  String get noScheduledReminders => 'لا توجد تذكيرات مجدولة';

  @override
  String get remindersAppearWhen =>
      'تظهر التذكيرات عند إضافة وسوم تاريخ إلى الشرائح.';

  @override
  String activeTagsCount(int count) {
    return '$count وسوم نشطة عبر جميع الشرائح';
  }

  @override
  String get searchTagsOrProfiles => 'البحث في الوسوم أو الشرائح...';

  @override
  String get noTagsFound => 'لم يتم العثور على وسوم';

  @override
  String get addTagsFromProfileMenu =>
      'أضف وسومًا إلى شرائحك من قائمة تعديل الشريحة لرؤيتها هنا.';

  @override
  String get expired => 'منتهي الصلاحية';

  @override
  String daysLeft(int count) {
    return 'متبقي $count يوم';
  }

  @override
  String hoursLeft(int count) {
    return 'متبقي $count ساعة';
  }

  @override
  String get expiresSoon => 'تنتهي صلاحيته قريبًا';

  @override
  String get soon => 'قريبًا';

  @override
  String get activeTags => 'الوسوم النشطة';

  @override
  String get addNewTag => 'إضافة وسم جديد';

  @override
  String get noTagsAssigned => 'لا توجد وسوم معينة لهذه الشريحة';

  @override
  String get textTagHint => 'وسم نصي (مثل: عمل، سفر)';

  @override
  String get addDateExpiryTag => 'إضافة وسم تاريخ/انتهاء صلاحية';

  @override
  String get addNoteOptional => 'إضافة ملاحظة (اختياري)';

  @override
  String get add => 'إضافة';

  @override
  String get noteHint => 'مثل: تاريخ الانتهاء، 10 جيجابايت، إلخ.';

  @override
  String get invalidHexString => 'سلسلة سداسية عشرية (Hex) غير صالحة';

  @override
  String get resetToDefaults => 'إعادة التعيين إلى الافتراضي';

  @override
  String get resetToDefaultsSuccess => 'تمت إعادة التعيين إلى الافتراضي';

  @override
  String get addAidHex => 'إضافة AID (Hex)';

  @override
  String get manageAutoNotif => 'إدارة المعالجة التلقائية للإشعارات';

  @override
  String get automaticProcessing => 'المعالجة التلقائية';

  @override
  String get notifProcessingInfo =>
      'تساعد معالجة الإشعارات في المزامنة بين بطاقة eUICC وخادم SM-DP+ (شركة الاتصالات). وتحافظ إزالة الإشعارات المرسلة على نظافة مساحة تخزين البطاقة.';

  @override
  String get enabling => 'التفعيل';

  @override
  String get afterEnabling => 'بعد تفعيل الشريحة';

  @override
  String get disabling => 'التعطيل';

  @override
  String get afterDisabling => 'بعد تعطيل الشريحة';

  @override
  String get installation => 'التثبيت';

  @override
  String get afterDownload => 'بعد تنزيل الشريحة';

  @override
  String get deletion => 'الحذف';

  @override
  String get afterDeletion => 'بعد حذف الشريحة';

  @override
  String get autoSend => 'إرسال تلقائي';

  @override
  String get autoSendSubtitle => 'الإرسال إلى الخادم تلقائيًا';

  @override
  String get autoRemove => 'إزالة تلقائية';

  @override
  String get autoRemoveSubtitle => 'الحذف من البطاقة بعد الإرسال';

  @override
  String get removeWithoutSending => 'إزالة دون إرسال';

  @override
  String get removeWithoutSendingSubtitle => 'استخدم بحذر: لن يتم إخطار الخادم';

  @override
  String get permissionsActive => 'الأذونات نشطة';

  @override
  String get permissionsRequired => 'الأذونات مطلوبة';

  @override
  String get appCanSendNotif => 'يمكن للتطبيق إرسال إشعارات النظام';

  @override
  String get requiredForReminders => 'مطلوب لتنبيهات التذكير';

  @override
  String get unsupportedPlatformCheck =>
      'التحقق من الأذونات غير مدعوم على هذه المنصة. يرجى إجراء اختبار يدوي.';

  @override
  String get couldNotVerifyStatus =>
      'تعذر التحقق من الحالة. يرجى التحقق من الإعدادات يدويًا.';

  @override
  String get testNotificationTitle => 'إشعار تجريبي';

  @override
  String get seconds => 'ثوانٍ';

  @override
  String get startTest => 'بدء الاختبار';

  @override
  String get sendingNotif => 'جارٍ الإرسال...';

  @override
  String get hostIpLabel => 'اسم المضيف / IP';

  @override
  String get portLabel => 'المنفذ';

  @override
  String get passwordOptionalLabel => 'كلمة المرور (اختياري)';

  @override
  String get configuredServers => 'الخوادم المهيأة';

  @override
  String get secureHttps => 'آمن (HTTPS)';

  @override
  String get insecureHttp => 'غير آمن (HTTP)';

  @override
  String get urlCopied => 'تم نسخ الرابط';

  @override
  String get serverAddedSuccessfully => 'تمت إضافة الخادم بنجاح';

  @override
  String get authFailedCheckPassword => 'فشلت المصادقة. تحقق من كلمة المرور.';

  @override
  String get addNewServer => 'إضافة خادم جديد';

  @override
  String get autoLoadRemotes => 'تحميل الأجهزة البعيدة تلقائيًا';

  @override
  String get autoLoadRemotesSubtitle =>
      'الاتصال تلقائيًا بالخوادم المهيأة عند بدء تشغيل التطبيق';

  @override
  String get getRemoCardGitHub => 'الحصول على RemoCard من GitHub';

  @override
  String get instructions => 'التعليمات:';

  @override
  String get instruction1 =>
      '1. ثبّت تطبيق RemoCard على أجهزة أندرويد الخاصة بك.';

  @override
  String get instruction2 => '2. شغّل الخادم في كل تطبيق RemoCard.';

  @override
  String get instruction3 => '3. أدخل عناوين IP هنا.';

  @override
  String get instruction4 =>
      '4. ستظهر جميع منافذ SIM البعيدة في قائمة الأجهزة.';

  @override
  String get appLogsCopied => 'تم نسخ السجلات إلى الحافظة';

  @override
  String get aramInfoTitle => 'معلومات ARA-M';

  @override
  String get aramInfoSubtitle =>
      'تفاصيل تطبيق قواعد الوصول (Access Rule Applet)';

  @override
  String get whatIsAram => 'ما هو ARA-M؟';

  @override
  String get aramDescription =>
      'تطبيق قواعد الوصول (ARA-M) هو آلية في بطاقات eUICC (eSIM) وبطاقات SIM تحدد التطبيقات المسموح لها بإدارة الشرائح أو تنفيذ عمليات منخفضة المستوى. إذا لم يكن تجزئة (Hash) التطبيق موجودًا في قائمة السماح ARA-M الخاصة بالبطاقة، فسيحظر نظام أندرويد الوصول، مما يؤدي إلى ظهور خطأ \'تم رفض الوصول\'.';

  @override
  String get appCertHashes => 'تجزئات شهادة التطبيق';

  @override
  String get aramHashInstruction =>
      'لمنح هذا التطبيق حق الوصول، قد تحتاج إلى إضافة تجزئة شهادة SHA-1 التالية إلى قواعد ARA-M الخاصة ببطاقتك. هذه التجزئة فريدة لشهادة بناء التطبيق الحالي.';

  @override
  String get aramSigningHistoryInstruction =>
      'لضمان التوافق عبر إصدارات أندرويد، أضف جميع تجزئات شهادات SHA-1 أدناه إلى قواعد ARA-M الخاصة ببطاقتك. بعد ترقية مفتاح توقيع التطبيق، قد تتحقق إصدارات أندرويد المختلفة من شهادات مختلفة من سجل التوقيع المعتمد.';

  @override
  String get certSha1Hash => 'تجزئة شهادة SHA-1';

  @override
  String get unavailable => 'غير متوفر';

  @override
  String get troubleshooting => 'استكشاف الأخطاء وإصلاحها';

  @override
  String get troubleStep1 => 'تأكد من استخدام قارئ البطاقات الصحيح.';

  @override
  String get troubleStep2 =>
      'إذا كنت تستخدم بطاقة فعلية، فتحقق مما إذا كانت بطاقة اختبار أم بطاقة إنتاج (غالبًا ما تقفل بطاقات الإنتاج ARA-M).';

  @override
  String get troubleStep3 =>
      'تعتمد التجزئات أعلاه على ما إذا كنت تستخدم إصدار التصحيح (Debug) أو العادي (Regular) أو ذو الصلاحيات (Magisk) من التطبيق.';

  @override
  String get troubleStep4 =>
      'فكر في استخدام الإصدار ذو الصلاحيات (Magisk) الذي يمكنه تجاوز بعض قيود واجهة برمجة تطبيقات أندرويد.';

  @override
  String get hashCopied => 'تم نسخ التجزئة إلى الحافظة';

  @override
  String get aidCopied => 'تم نسخ AID إلى الحافظة';

  @override
  String get lastSeen => 'آخر ظهور';

  @override
  String get unknownProvider => 'مزود خدمة غير معروف';

  @override
  String get unknownProfile => 'شريحة غير معروفة';

  @override
  String get tags => 'الوسوم';

  @override
  String get noTags => 'لا توجد وسوم';

  @override
  String records(int count) {
    return '$count سجلات';
  }

  @override
  String get bytes => 'بايت';

  @override
  String get responseCode => 'رمز الاستجابة';

  @override
  String get responseBody => 'محتوى الاستجابة';

  @override
  String get type => 'النوع';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شريحة',
      few: '$count شرائح',
      two: 'شريحتان',
      one: 'شريحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'معرفات ISD-R AID';

  @override
  String get configureDefaultAids => 'تهيئة معرفات التطبيق الافتراضية';

  @override
  String get addAidHexHint => 'إضافة AID (Hex)';

  @override
  String get notificationProcessing => 'الإشعارات';

  @override
  String get manageAutoNotification => 'إدارة المعالجة التلقائية للإشعارات';

  @override
  String get notificationProcessingHelp =>
      'تساعد معالجة الإشعارات في المزامنة بين بطاقة eUICC وخادم SM-DP+ (شركة الاتصالات). وتحافظ إزالة الإشعارات المرسلة على نظافة مساحة تخزين البطاقة.';

  @override
  String get notificationProcessingTimings => 'أوقات المعالجة';

  @override
  String get notificationProcessingTimingsHelp =>
      'اختر متى يتم تشغيل المعالجة التلقائية للإشعارات. لا يمكن تعطيل بعض الأوقات الحرجة للأمان إلا أثناء تمكين وضع المطور.';

  @override
  String get afterEnablingProfile => 'بعد تفعيل الشريحة';

  @override
  String get afterDisablingProfile => 'بعد تعطيل الشريحة';

  @override
  String get afterProfileDownload => 'بعد تنزيل الشريحة';

  @override
  String get afterProfileDeletion => 'بعد حذف الشريحة';

  @override
  String get initialLoad => 'التحميل الأولي';

  @override
  String get processNotificationsOnInitialLoad =>
      'معالجة الإشعارات بعد انتهاء تحميل الشرائح';

  @override
  String get afterSwitchingProfile => 'بعد تبديل الشريحة';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'معالجة الإشعارات بعد تفعيل أو تعطيل شريحة';

  @override
  String get beforeProfileDownload => 'قبل تنزيل الشريحة';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'معالجة الإشعارات قبل بدء تنزيل شريحة';

  @override
  String get afterProfileInstalled => 'بعد تثبيت الشريحة';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'معالجة الإشعارات بعد تثبيت شريحة';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'معالجة الإشعارات بعد حذف شريحة';

  @override
  String get developerModeRequiredToDisableTiming =>
      'قم بتمكين وضع المطور لتعطيل هذا التوقيت.';

  @override
  String get sendToServerAutomatically => 'الإرسال إلى الخادم تلقائيًا';

  @override
  String get removeFromCardAfterSending => 'الحذف من البطاقة بعد الإرسال';

  @override
  String get removeWithoutSendingCaution => 'استخدم بحذر: لن يتم إخطار الخادم';

  @override
  String get reminderSettings => 'إعدادات التذكير';

  @override
  String get appCanSendNotifications => 'يمكن للتطبيق إرسال إشعارات النظام';

  @override
  String get requiredForReminderAlerts => 'مطلوب لتنبيهات التذكير';

  @override
  String get enable => 'تمكين';

  @override
  String get permissionCheckNotSupported =>
      'التحقق من الأذونات غير مدعوم على هذه المنصة. يرجى إجراء اختبار يدوي.';

  @override
  String get testNotification => 'إشعار تجريبي';

  @override
  String get notificationsDisabledMessage =>
      'الإشعارات معطلة. يرجى تمكينها في إعدادات النظام لتلقي التذكيرات.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get applicationLogs => 'سجلات التطبيق';

  @override
  String get refreshReload => 'تحديث/إعادة تحميل';

  @override
  String get toggleAutoScroll => 'تبديل التمرير التلقائي';

  @override
  String get refreshDevices => 'تحديث الأجهزة';

  @override
  String get scanBluetooth => 'البحث عن بلوتوث';

  @override
  String get lessThan1Kb => '< 1 كيلوبايت';

  @override
  String get connectionFailed => 'فشل الاتصال';

  @override
  String get downloadRemoCard => 'تنزيل RemoCard';

  @override
  String get remoCardAndroidApp => 'تطبيق أندرويد لوحدات التحكم البعيدة';

  @override
  String get resentSuccessfully => 'تمت إعادة الإرسال بنجاح';

  @override
  String get resendFailed => 'فشلت إعادة الإرسال';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'التسلسل';

  @override
  String get date => 'التاريخ';

  @override
  String errorWithDetails(String error) {
    return 'خطأ: $error';
  }

  @override
  String exportFailed(String error) {
    return 'فشل تصدير قاعدة البيانات: $error';
  }

  @override
  String get sasAccreditation => 'اعتماد SAS';

  @override
  String get firmwareVersion => 'إصدار البرنامج الثابت';

  @override
  String get beeSimFirmwareAction => 'تحديث البرنامج الثابت لـ BeeSIM';

  @override
  String get beeSimFirmwareTitle => 'تحديث البرنامج الثابت لـ BeeSIM';

  @override
  String get beeSimFirmwareWarning =>
      'يتوفر تحديث للبرنامج الثابت لبطاقة BeeSIM. أبقِ البطاقة متصلة بالطاقة، والبلوتوث متصلاً، والتطبيق مفتوحًا حتى يكتمل التحديث. قد يؤدي قطع التحديث إلى تعطل البطاقة مؤقتًا.';

  @override
  String get beeSimFirmwareConfirm => 'تحديث البرنامج الثابت';

  @override
  String get platformSupport => 'دعم المنصة';

  @override
  String get rspVersion => 'إصدار RSP';

  @override
  String get bppVersion => 'إصدار BPP';

  @override
  String get gpVersion => 'إصدار GlobalPlatform';

  @override
  String get certInfrastructure => 'البنية التحتية للشهادات';

  @override
  String get configuredAddresses => 'العناوين المهيأة';

  @override
  String get defaultSmdpAddress => 'خادم SM-DP+ الافتراضي';

  @override
  String get rootDsAddress => 'خادم Root SM-DS';

  @override
  String get euiccSignCi => 'شهادة توقيع eUICC CI';

  @override
  String get euiccVerifyCi => 'شهادة تحقق eUICC CI';

  @override
  String get none => 'لا يوجد';

  @override
  String keysCount(int count) {
    return '$count مفتاح (مفاتيح)';
  }

  @override
  String get state => 'الحالة';

  @override
  String get profileClass => 'الفئة';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'مواصفات eUICC';

  @override
  String get sending => 'جارٍ الإرسال...';

  @override
  String get failedToSaveTags => 'فشل حفظ الوسوم';

  @override
  String get note => 'ملاحظة';

  @override
  String get notificationDetails => 'تفاصيل الإشعار';

  @override
  String get unknown => 'غير معروف';

  @override
  String get status => 'الحالة';

  @override
  String get sent => 'مُرسل';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get notifTypeInstall => 'تثبيت';

  @override
  String get notifTypeDelete => 'حذف';

  @override
  String get notifTypeEnable => 'تفعيل';

  @override
  String get notifTypeDisable => 'تعطيل';

  @override
  String get notifTypeRpmEnable => 'تفعيل RPM';

  @override
  String get notifTypeRpmDisable => 'تعطيل RPM';

  @override
  String get notifTypeRpmDelete => 'حذف RPM';

  @override
  String get notifTypeLoadRpm => 'تحميل RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return 'هل أنت متأكد من رغبتك في حذف الإشعار رقم #$seq؟';
  }

  @override
  String get notificationRemoved => 'تمت إزالة الإشعار';

  @override
  String failedToRemove(String error) {
    return 'فشلت الإزالة: $error';
  }

  @override
  String get curlCopied => 'تم استخراج أمر cURL إلى الحافظة';

  @override
  String failedToGenerateCurl(String error) {
    return 'فشل إنشاء أمر cURL: $error';
  }

  @override
  String get noNotificationAddress => 'لا يتوفر عنوان للإشعار';

  @override
  String get sendingNotification => 'جارٍ إرسال الإشعار...';

  @override
  String get notifSentSuccessfully => 'تم إرسال الإشعار بنجاح';

  @override
  String get failedToSendNotification => 'فشل إرسال الإشعار';

  @override
  String errorSendingNotification(String error) {
    return 'خطأ أثناء إرسال الإشعار: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count قيد الانتظار';
  }

  @override
  String get currentReader => 'القارئ الحالي';

  @override
  String get errorLoadingNotifications => 'خطأ في تحميل الإشعارات';

  @override
  String get allCaughtUp => 'تم إنجاز كل شيء';

  @override
  String get sequence => 'التسلسل';

  @override
  String get operation => 'العملية';

  @override
  String get profileNameLabel => 'اسم الشريحة';

  @override
  String get failedToSend => 'فشل الإرسال';

  @override
  String get onCard => 'على البطاقة';

  @override
  String get sendNotification => 'إرسال الإشعار';

  @override
  String get deleteNotification => 'حذف الإشعار';

  @override
  String get noNotifications => 'لا توجد إشعارات';

  @override
  String get batchDownloadTitle => 'التنزيل الجماعي';

  @override
  String get batchDownloadHint =>
      'ألصق رموز LPA متعددة هنا (رمز واحد في كل سطر، بحد أقصى 20)';

  @override
  String foundLpaCodes(int count) {
    return 'تم العثور على $count رموز LPA';
  }

  @override
  String get startBatch => 'بدء التنزيل الجماعي';

  @override
  String get noLpaCodesFound => 'لم يتم العثور على رموز LPA صالحة';

  @override
  String get insufficientSpaceStoppingBatch =>
      'مساحة التخزين غير كافية. جارٍ إيقاف التنزيل الجماعي.';

  @override
  String get exportCsv => 'تصدير إلى CSV';

  @override
  String get exportedSuccessfully => 'تم التصدير بنجاح';

  @override
  String get exportResults => 'تصدير النتائج';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'رمز التأكيد';

  @override
  String get size => 'الحجم';

  @override
  String get message => 'الرسالة';

  @override
  String get remainingSpace => 'المساحة المتبقية';

  @override
  String get stopBatch => 'إيقاف التنزيل الجماعي';

  @override
  String get stopping => 'جارٍ الإيقاف...';

  @override
  String get remove => 'إزالة';

  @override
  String get updateAvailable => 'يتوفر تحديث';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'يتوفر إصدار جديد من $appName (v$version b$build). هل ترغب في التحديث الآن؟';
  }

  @override
  String get updateAction => 'تحديث';

  @override
  String get later => 'لاحقًا';

  @override
  String get changelog => 'سجل التغييرات';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'الدولة';

  @override
  String get sortAscending => 'تصاعدي';

  @override
  String get sortDescending => 'تنازلي';

  @override
  String get searchProfiles => 'البحث في الشرائح...';

  @override
  String get noProfilesMatch => 'لا توجد شرائح تطابق بحثك.';

  @override
  String get sortDefault => 'الافتراضي';

  @override
  String get sortNickname => 'الاسم المستعار';

  @override
  String get showProfileSearch => 'إظهار البحث في الشرائح';

  @override
  String get showProfileSearchSubtitle =>
      'إظهار شريط البحث والترتيب في قائمة الشرائح';

  @override
  String get noReaderFound =>
      'لم يتم العثور على قارئ. يرجى توصيل محول eUICC الخاص بك.';

  @override
  String get readyToInstallProfile => 'جاهز لتثبيت الشريحة.';

  @override
  String get downloadHere => 'التنزيل هنا';

  @override
  String get manage => 'إدارة';

  @override
  String get buyCard => 'البطاقة';

  @override
  String get buyData => 'البيانات';

  @override
  String get selectDevice => 'اختر الجهاز';

  @override
  String get selectReaderTitle => 'اختر البطاقة';

  @override
  String get authorizeSigning => 'تفويض التوقيع';

  @override
  String get signingDescription =>
      'يطلب موقع ويب توقيعًا آمنًا من بطاقة eUICC الخاصة بك.';

  @override
  String get smdpAddress => 'عنوان SM-DP+';

  @override
  String get sign => 'توقيع';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تثبيت $count شريحة',
      few: 'تم تثبيت $count شرائح',
      two: 'تم تثبيت شريحتين',
      one: 'تم تثبيت شريحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'حجم التنزيل المقدر';

  @override
  String get phoneFormatInternationalOnly => 'تنسيق E.164 الدولي فقط';

  @override
  String get phoneFormatInternationalAndMobile => 'الدولي والجوال';

  @override
  String get phoneFormatInternationalAndAll => 'الدولي والمحلي';

  @override
  String get phoneFormatOff => 'إيقاف';

  @override
  String get settings_item_unit_b => 'بايت (Bytes)';

  @override
  String get settings_item_unit_kb => 'كيلوبايت kB (1,000 بايت)';

  @override
  String get settings_item_unit_kib => 'كيبيبايت kiB (1,024 بايت)';

  @override
  String get settings_item_unit_adaptive_si => 'تكيفي B / kB';

  @override
  String get settings_item_unit_adaptive_bi => 'تكيفي B / kiB';

  @override
  String get insufficientStorageWarning =>
      'مساحة التخزين غير كافية للتثبيت. قد يفشل التثبيت.';

  @override
  String get estimateProfileSize => 'تقدير حجم الشريحة';

  @override
  String get estimateProfileSizeSubtitle =>
      'تقدير حجم البيانات الوصفية للشريحة قبل التنزيل';

  @override
  String get customize => 'تخصيص';

  @override
  String get customizeDescription =>
      'حدد اسمًا سداسي عشريًا جديدًا مكونًا من 6 أحرف وكلمة مرور لجهاز الكتابة الخاص بك.';

  @override
  String get customizeSuccess =>
      'تم تخصيص جهاز الكتابة. يرجى إعادة إقران الجهاز.';

  @override
  String customizeFailed(String error) {
    return 'فشل تخصيص جهاز الكتابة: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle => 'ستتغير كلمة المرور الافتراضية';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'هذا الجهاز متصل بكلمة المرور الافتراضية. ستؤدي إعادة تسميته إلى تعيين كلمة المرور إلى $password. احفظ كلمة المرور هذه قبل إعادة الاتصال.';
  }

  @override
  String get savedBleDevices => 'أجهزة BLE المتصلة سابقًا';

  @override
  String get savedBleDevicesSubtitle =>
      'عرض أسماء الأجهزة وكلمات المرور المحفوظة على هذا الجهاز';

  @override
  String get savedBleDevicesDescription =>
      'يمثل كل إدخال كلمة مرور NBLESim محفوظة محليًا، بما في ذلك كلمات المرور الافتراضية.';

  @override
  String get noSavedBleDevices => 'لا توجد أجهزة BLE متصلة سابقًا.';

  @override
  String get deviceName => 'اسم الجهاز';

  @override
  String get success => 'نجاح';

  @override
  String get devicePasswordHint => '6 أحرف سداسية عشرية أو نص كلمة مرور';

  @override
  String get sixHexChars => '6 أحرف سداسية عشرية';

  @override
  String get database => 'قاعدة البيانات';

  @override
  String exportSuccess(String path) {
    return 'تم تصدير قاعدة البيانات إلى $path';
  }

  @override
  String get importDatabase => 'استيراد قاعدة البيانات';

  @override
  String get importDatabaseSubtitle => 'دمج الصفوف من ملف قاعدة بيانات آخر';

  @override
  String get importDatabaseDialogTitle => 'اختر ملف قاعدة البيانات للاستيراد';

  @override
  String get importDatabaseTitle => 'استيراد قاعدة البيانات';

  @override
  String get importDatabaseContent =>
      'سيؤدي هذا إلى دمج الصفوف من قاعدة البيانات المحددة في قاعدة بياناتك الحالية، واستبدال الصفوف الموجودة ذات المفاتيح المتطابقة. هل تريد المتابعة؟';

  @override
  String get import => 'استيراد';

  @override
  String get importSuccess => 'تم استيراد قاعدة البيانات بنجاح';

  @override
  String importFailed(String error) {
    return 'فشل استيراد قاعدة البيانات: $error';
  }

  @override
  String get resetDatabase => 'إعادة تعيين قاعدة البيانات';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle => 'مسح جميع بيانات التطبيق وإعادة التشغيل';

  @override
  String get resetDatabaseTitle => 'إعادة تعيين قاعدة بيانات التطبيق';

  @override
  String get resetDatabaseContent =>
      'سيؤدي هذا إلى حذف جميع البيانات والتكوينات والسجلات المخزنة محليًا نهائيًا، وسيتم إغلاق التطبيق. هل تريد المتابعة؟';

  @override
  String get deleteDatabase => 'حذف قاعدة البيانات';

  @override
  String resetFailed(String error) {
    return 'فشلت إعادة تعيين قاعدة البيانات: $error';
  }

  @override
  String get deviceImei => 'رمز TAC للجهاز';

  @override
  String get deviceImeiSubtitle => 'يُستخدم لتنزيل الشرائح';

  @override
  String get editDeviceImei => 'تعديل رمز TAC للجهاز';

  @override
  String get editDeviceImeiInfo =>
      'أدخل رمز TAC مكونًا من 8 أرقام، أو رقم IMEI مكونًا من 15 رقمًا. رمز TAC الافتراضي: 35383741.';

  @override
  String get imeiDigits => 'أرقام TAC أو IMEI';

  @override
  String get importAction => 'استيراد';

  @override
  String get transferTitle => 'نقل شريحة eSIM';

  @override
  String get transferAction => 'نقل إلى هذا الجهاز';

  @override
  String get transferCheckingEligibility => 'جارٍ التحقق من الأهلية…';

  @override
  String get transferReadingSource => 'جارٍ قراءة الشريحة المصدر…';

  @override
  String get transferContactingCarrier => 'جارٍ التواصل مع شركة الاتصالات…';

  @override
  String get transferIneligibleReader =>
      'لا يمكن نقل هذه الشريحة عبر هذا القارئ. تعذر الوصول إلى مصادقة الشريحة المصدر (EAP-AKA) هنا.';

  @override
  String get transferNoEntitlement =>
      'لم يتم العثور على إعدادات نقل لشركة الاتصالات لهذه الشريحة. يمكنك إدخال خادم التفويض (Entitlement) يدويًا.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'شركة الاتصالات المصدر: $carrier';
  }

  @override
  String get transferConfirmTitle => 'نقل هذا الاشتراك؟';

  @override
  String get transferConfirmBody =>
      'ستعيد شركة الاتصالات إصدار هذا الاشتراك على بطاقة eUICC هذه. قد يتم حذف الشريحة المصدر كجزء من عملية النقل.';

  @override
  String get transferStart => 'بدء النقل';

  @override
  String get transferDownloadingProfile => 'جارٍ تنزيل الشريحة المنقولة…';

  @override
  String get transferDeleteSourceTitle => 'حذف الشريحة المصدر';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'تتطلب شركة الاتصالات حذف الشريحة المصدر $iccid قبل التفعيل. هل تريد حذفها الآن؟';
  }

  @override
  String get transferDeleteSourceConfirm => 'حذف ومتابعة';

  @override
  String get transferUserInputSubmit => 'إرسال';

  @override
  String get transferAccept => 'قبول';

  @override
  String get transferReject => 'رفض';

  @override
  String get transferPendingActivation =>
      'لا تزال شركة الاتصالات تقوم بتفعيل هذا الاشتراك. سيكتمل قريبًا؛ يمكنك إغلاق هذه النافذة والتحقق مرة أخرى لاحقًا.';

  @override
  String get transferDismissed => 'رفضت شركة الاتصالات عملية النقل.';

  @override
  String get transferDelayedDownload =>
      'ستقوم شركة الاتصالات بتسليم الشريحة قريبًا. بمجرد تثبيتها، أدخل رقم ICCID المثبت للإنهاء.';

  @override
  String get transferInstalledIccid => 'رقم ICCID المثبت';

  @override
  String get transferSuccess => 'اكتمل النقل';

  @override
  String transferFailed(String error) {
    return 'فشل النقل: $error';
  }

  @override
  String get transferManualServerTitle => 'خادم التفويض (متقدم)';

  @override
  String get transferManualServerHint => 'https://example.com';

  @override
  String get transferEnablingSource => 'جارٍ تحضير الشريحة المصدر…';

  @override
  String get transferSwitchSourceTitle => 'تفعيل هذه الشريحة أولاً؟';

  @override
  String get transferSwitchSourceBody =>
      'يتطلب النقل تفعيل هذه الشريحة أولاً. في بعض البطاقات، تحظر قواعد الوصول الخاصة بالشريحة هذا التطبيق بمجرد تفعيلها. إذا حدث ذلك، ارجع إلى شريحتك السابقة عبر تطبيق SIM Toolkit لاستعادة الوصول.';

  @override
  String get transferSwitchSourceConfirm => 'تفعيل ومتابعة';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'ربما فقد التطبيق الوصول إلى البطاقة بعد تفعيل هذه الشريحة، لأن قواعد الوصول الخاصة بها قد تحظر هذا التطبيق. ارجع إلى شريحتك السابقة عبر SIM Toolkit، ثم أعد فتح التطبيق.\n\n$error';
  }

  @override
  String get transferClose => 'إغلاق';

  @override
  String get transferContinue => 'متابعة';

  @override
  String get transferSmdsDiscovering => 'جارٍ اكتشاف الشرائح عبر SM-DS…';

  @override
  String get transferSmdsNoProfiles =>
      'لم يتم العثور على شرائح معلقة عبر اكتشاف SM-DS.';

  @override
  String get transferSelectProfile => 'اختر شريحة لتنزيلها';

  @override
  String get discoverProfiles =>
      'البحث عن شرائح eSIM بانتظار هذه البطاقة (SM-DS)';

  @override
  String get discoveringProfiles => 'جارٍ اكتشاف الشرائح…';

  @override
  String get discoveryNoProfiles =>
      'لا توجد شريحة eSIM بانتظار هذه البطاقة. ربما زودك مزود الخدمة برمز QR أو رمز تفعيل بدلاً من ذلك.';

  @override
  String get transferSmdsServerTitle => 'خادم SM-DS';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId على $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'يرجى الانتظار حتى تكتمل العملية الحالية.';

  @override
  String get qrtrReaderTitle => 'مودم كوالكوم (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'بروتوكول مودم كوالكوم منخفض المستوى (يتطلب Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'محظور بموجب سياسة SELinux لهذا النظام: قد لا يتمكن Shizuku الذي تم تشغيله عبر ADB من فتح ناقل المودم. يتطلب QRTR تشغيل Shizuku بصلاحيات الروت على هذا الجهاز.';

  @override
  String get voWifiCallHistory => 'سجل المكالمات';

  @override
  String get voWifiRefreshCallHistory => 'تحديث سجل المكالمات';

  @override
  String get voWifiKeypad => 'لوحة المفاتيح';

  @override
  String get voWifiAllCalls => 'جميع المكالمات';

  @override
  String get voWifiMissed => 'فائتة';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'تعذر تحميل سجل المكالمات. اسحب للأسفل لإعادة المحاولة.';

  @override
  String get voWifiNoCallHistoryYet => 'لا يوجد سجل مكالمات بعد';

  @override
  String get voWifiCompleted => 'مكتملة';

  @override
  String get voWifiInCall => 'في مكالمة';

  @override
  String get voWifiFailed => 'فشلت';

  @override
  String get voWifiDeclinedBusy => 'مرفوضة / مشغول';

  @override
  String get voWifiNotAnswered => 'لم يتم الرد';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'مقطوعة · الحالة النهائية غير معروفة';

  @override
  String get voWifiConnecting => 'جارٍ الاتصال';

  @override
  String get voWifiIncoming => 'واردة';

  @override
  String get voWifiOutgoing => 'صادرة';

  @override
  String get voWifiUnknownCaller => 'متصل غير معروف';

  @override
  String get voWifiDuration => 'المدة';

  @override
  String get voWifiUseNumberInDialer => 'استخدام الرقم في لوحة الاتصال';

  @override
  String get voWifiFilterMessages => 'تصفية الرسائل';

  @override
  String get voWifiAll => 'الكل';

  @override
  String get voWifiInbox => 'الوارد';

  @override
  String get voWifiSent => 'المرسل';

  @override
  String get voWifiUnhideToSearch => 'إلغاء الإخفاء للبحث';

  @override
  String get voWifiSearch => 'بحث';

  @override
  String get voWifiNewMessage => 'رسالة جديدة';

  @override
  String get voWifiMessages => 'الرسائل';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'تعذر تحميل الرسائل. اسحب للأسفل لإعادة المحاولة.';

  @override
  String get voWifiNoConversations => 'لا توجد محادثات';

  @override
  String get voWifiNoReceivedMessagesYet => 'لا توجد رسائل واردة بعد';

  @override
  String get voWifiNoSentMessagesYet => 'لا توجد رسائل مرسلة بعد';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'اتصل بمكالمات الواي فاي وأبقِ التطبيق في المقدمة لاستقبال المكالمات والرسائل النصية.';

  @override
  String get voWifiMessageHidden => 'الرسالة مخفية';

  @override
  String get voWifiYesterday => 'أمس';

  @override
  String get voWifiConversations => 'المحادثات';

  @override
  String get voWifiReply => 'رد';

  @override
  String get voWifiReceived => 'مُستلمة';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'تم الإرسال، التسليم غير مؤكد';

  @override
  String get voWifiSubmitting => 'جارٍ الإرسال';

  @override
  String get voWifiRecents => 'الأخيرة';

  @override
  String get voWifiCall => 'اتصال';

  @override
  String get voWifiDeleteDigit => 'حذف رقم';

  @override
  String get voWifiIdle => 'خامل';

  @override
  String get voWifiCalling => 'جارٍ الاتصال';

  @override
  String get voWifiRinging => 'يرن';

  @override
  String get voWifiIncomingCall => 'مكالمة واردة';

  @override
  String get voWifiEndingCall => 'جارٍ إنهاء المكالمة';

  @override
  String get voWifiCallEnded => 'انتهت المكالمة';

  @override
  String get voWifiDeclined => 'مرفوضة';

  @override
  String get voWifiBusy => 'مشغول';

  @override
  String get voWifiSubmitted => 'تم الإرسال';

  @override
  String get voWifiWiFiCalling => 'مكالمات الواي فاي';

  @override
  String get voWifiDial => 'طلب';

  @override
  String get voWifiBack => 'رجوع';

  @override
  String get voWifiConnectionSettings => 'إعدادات الاتصال';

  @override
  String get voWifiConnectionOverview => 'نظرة عامة على الاتصال';

  @override
  String get voWifiOverview => 'نظرة عامة';

  @override
  String get voWifiRecentCalls => 'المكالمات الأخيرة';

  @override
  String get voWifiIncomingOutgoingAndMissed => 'الواردة والصادرة والفائتة';

  @override
  String get voWifiGroupedBySIMAndNumber => 'مجمعة حسب الشريحة والرقم';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'قارئ البطاقات الذكية USB CCID';

  @override
  String get voWifiBluetoothSIMReader => 'قارئ شرائح SIM عبر البلوتوث';

  @override
  String get voWifiMyNumber => 'رقمي';

  @override
  String get voWifiCopied => 'تم النسخ';

  @override
  String get voWifiCopyMyNumber => 'نسخ رقمي';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'لم تزود شركة الاتصالات برقم هاتف';

  @override
  String get voWifiConnectionDetails => 'تفاصيل الاتصال';

  @override
  String get voWifiStoppingWiFiCalling => 'جارٍ إيقاف مكالمات الواي فاي…';

  @override
  String get voWifiPleaseWait => 'يرجى الانتظار…';

  @override
  String get voWifiStopWiFiCalling => 'إيقاف مكالمات الواي فاي';

  @override
  String get voWifiConnect => 'اتصال';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'يتم اكتشاف إعدادات شركة الاتصالات من الشريحة النشطة';

  @override
  String get voWifiEPDGHostOptional => 'مضيف ePDG (اختياري)';

  @override
  String get voWifiProxyURLOptional => 'رابط الوكيل (اختياري)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      'يشير 127.0.0.1 إلى جهاز iPhone هذا، وليس إلى جهاز Mac الخاص بك. لاستخدام وكيل على جهاز Mac، أدخل عنوانه على الشبكة المحلية (LAN).';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'رقم IMEI (اختياري)';

  @override
  String get voWifiSipBridge => 'جسر SIP';

  @override
  String get voWifiSipBridgeDescription =>
      'إجراء واستقبال مكالمات هذه الشريحة من خادم SIP الخاص بك';

  @override
  String get voWifiSipServer => 'خادم SIP';

  @override
  String get voWifiSipTransport => 'بروتوكول النقل';

  @override
  String get voWifiSipUserName => 'اسم المستخدم';

  @override
  String get voWifiSipAuthUserOptional => 'اسم المصادقة (اختياري)';

  @override
  String get voWifiSipPassword => 'كلمة المرور';

  @override
  String get voWifiSipForwardTo =>
      'التحويلة المطلوب رنينها للمكالمات الواردة (اختياري)';

  @override
  String get voWifiSipAllowOutgoing =>
      'السماح لخادم SIP بإجراء مكالمات صادرة عبر هذه الشريحة';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'سيتمكن أي شخص يمكنه إجراء مكالمات على خادم SIP الخاص بك من الاتصال على نفقة هذه الشريحة. مكالمات الطوارئ غير مدعومة.';

  @override
  String get voWifiSipBridgeNote =>
      'أبقِ التطبيق مفتوحًا مع توصيل القارئ. ستبقى الشاشة قيد التشغيل، ويوقف نظام iOS الجسر عند وضع التطبيق في الخلفية. صوت المكالمات بين جهاز iPhone هذا وخادم SIP غير مشفر.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'جارٍ الاتصال بخادم SIP…';

  @override
  String get voWifiSipRegistered => 'متصل بخادم SIP';

  @override
  String get voWifiSipCallBridged => 'هذه المكالمة على خادم SIP الخاص بك';

  @override
  String get voWifiSipServerInvalid =>
      'يجب أن يكون خادم SIP اسم مضيف أو مضيف:منفذ';

  @override
  String get voWifiSipUserNameInvalid => 'اسم مستخدم SIP مفقود أو غير صالح';

  @override
  String get voWifiSipForwardToInvalid => 'تحويلة SIP المطلوب رنينها غير صالحة';

  @override
  String get voWifiSipCredentialsRefused =>
      'رفض خادم SIP اسم المستخدم أو كلمة المرور';

  @override
  String get voWifiSipServerNotResolved => 'تعذر حل اسم خادم SIP';

  @override
  String get voWifiSipCertificateNotTrusted => 'شهادة خادم SIP غير موثوقة';

  @override
  String get voWifiSipServerDidNotAnswer => 'لم يستجب خادم SIP';

  @override
  String get voWifiSipCouldNotSavePassword => 'تعذر حفظ كلمة مرور SIP';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'أوقف مكالمات الواي فاي قبل إدارة الشرائح أو تغيير القارئات.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'تستخدم المكالمات شاشة اتصال نظام iPhone، وتُخزن رسائل القارئ بشكل منفصل عن رسائل Apple. قد يوقف نظام iOS الاتصال الخامل مؤقتًا بعد الانتقال للخلفية أو قفل الشاشة؛ وتؤدي العودة للتطبيق أو تغيير الشبكة إلى فحص الاتصال وإعادة وصله عند الحاجة، بينما تنتظر المكالمات والرسائل الجديدة التحقق. يؤدي الإغلاق الإجباري للتطبيق إلى إنهاء الجلسة، لذا أعد الاتصال يدويًا بعد إعادة فتحه.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => 'رقم الهاتف';

  @override
  String get voWifiCountryCodeAndNumber => '+ رمز الدولة والرقم';

  @override
  String get voWifiHideKeyboard => 'إخفاء لوحة المفاتيح';

  @override
  String get voWifiCalls => 'المكالمات';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'جاهز للمكالمات الواردة · رد / رفض عبر النظام';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'اتصل بمكالمات الواي فاي لاستقبال المكالمات';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'تعذر حفظ سجل المكالمات على هذا الجهاز';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'المكالمات الواردة والصادرة والفائتة';

  @override
  String get voWifiAllMessages => 'جميع الرسائل';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'ستظهر رسائل القارئ الأخيرة هنا.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'مخزنة على هذا الجهاز. الرسائل المرسلة غير مؤكدة التسليم.';

  @override
  String get voWifiMessage => 'الرسالة';

  @override
  String get voWifiWriteAMessage => 'اكتب رسالة…';

  @override
  String get voWifiSending => 'جارٍ الإرسال…';

  @override
  String get voWifiSendSMS => 'إرسال رسالة نصية (SMS)';

  @override
  String get voWifiTo => 'إلى';

  @override
  String get voWifiFrom => 'من';

  @override
  String get voWifiAudioConnected => 'تم توصيل الصوت';

  @override
  String get voWifiAnswer => 'رد';

  @override
  String get voWifiDecline => 'رفض';

  @override
  String get voWifiHangUp => 'إنهاء المكالمة';

  @override
  String get voWifiReader => 'القارئ';

  @override
  String get voWifiReady => 'جاهز';

  @override
  String get voWifiComplete => 'مكتمل';

  @override
  String get voWifiFailed2 => 'فشل';

  @override
  String get voWifiInProgress => 'قيد التنفيذ';

  @override
  String get voWifiWaiting => 'في الانتظار';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'تقدم اتصال مكالمات الواي فاي';

  @override
  String get voWifiCheckingConnection => 'جارٍ فحص الاتصال…';

  @override
  String get voWifiReadingTheActiveSIM => 'جارٍ قراءة الشريحة النشطة…';

  @override
  String get voWifiPreparingEPDGNetworkPath => 'جارٍ تحضير مسار شبكة ePDG…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'في انتظار استجابة ePDG الأولى…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'في انتظار مصادقة شركة الاتصالات…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'جارٍ الاستجابة لطلب هوية شركة الاتصالات…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'جارٍ معالجة مصادقة SIM AKA…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'في انتظار نتيجة مصادقة شركة الاتصالات…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'جارٍ تأكيد النفق المصادق عليه…';

  @override
  String get voWifiPreparingTheEncryptedTunnel => 'جارٍ تحضير النفق المشفر…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'جارٍ الاتصال بخادم ePDG لشركة الاتصالات…';

  @override
  String get voWifiRegisteringWithIMS => 'جارٍ التسجيل في IMS…';

  @override
  String get voWifiIMSRegistered => 'تم التسجيل في IMS';

  @override
  String get voWifiWaitingForIMSRegistration => 'في انتظار التسجيل في IMS…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'انقطع الاتصال؛ جارٍ إعادة المحاولة…';

  @override
  String get voWifiConnectionFailed => 'فشل الاتصال';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'توقفت الجلسة أثناء وجود التطبيق في الخلفية';

  @override
  String get voWifiDisconnected => 'غير متصل';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'جاهز للاتصال بالشريحة النشطة';

  @override
  String get voWifiShowSensitiveInformation => 'إظهار المعلومات الحساسة';

  @override
  String get voWifiHideSensitiveInformation => 'إخفاء المعلومات الحساسة';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'تعذر إكمال الإجراء. حاول مرة أخرى.';

  @override
  String get voWifiSpeaker => 'مكبر الصوت';

  @override
  String get voWifiMute => 'كتم الصوت';

  @override
  String get voWifiHideKeypad => 'إخفاء لوحة المفاتيح';

  @override
  String get voWifiEndCall => 'إنهاء المكالمة';

  @override
  String get voWifiDeleteRecords => 'حذف السجلات؟';

  @override
  String get voWifiCancel => 'إلغاء';

  @override
  String get voWifiDelete => 'حذف';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'تعذر تحديث السجلات. حاول مرة أخرى.';

  @override
  String get voWifiDone => 'تم';

  @override
  String get voWifiEdit => 'تعديل';

  @override
  String get voWifiDeselectAll => 'إلغاء تحديد الكل';

  @override
  String get voWifiSelectAll => 'تحديد الكل';

  @override
  String get voWifiDeleteSelected => 'حذف المحدد';

  @override
  String get voWifiRead => 'مقروء';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'حذف السجلات الـ $count المحددة من هذا الجهاز؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return 'تم تحديد $count سجل (سجلات)';
  }

  @override
  String get voWifiIMEIMustContain15Digits =>
      'يجب أن يحتوي رقم IMEI على 15 رقمًا';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'يجب أن يتكون رقم IMEI من 15 رقمًا وأن يحتوي على رقم تحقق صالح';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'تعذر حفظ إعدادات مكالمات الواي فاي';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'محرك مكالمات الواي فاي الأصلي غير متوفر في هذا الإصدار';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'رفض CallKit العملية لأن التطبيق يحتاج إلى وضع VoIP في الخلفية.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'توجد جلسة مكالمات واي فاي نشطة بالفعل';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'هذا القارئ لا يدعم مكالمات الواي فاي';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'وصّل هذا القارئ في قسم الإدارة قبل بدء مكالمات الواي فاي';

  @override
  String get voWifiTheSIMReaderDisconnected => 'انقطع اتصال قارئ شريحة SIM';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'لم توفر الشريحة النشطة رقم IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'مكالمات الواي فاي غير جاهزة';

  @override
  String get voWifiIMSMessagingIsNotRegistered => 'رسائل IMS غير مسجلة';

  @override
  String get voWifiSIMSessionChanged => 'تغيرت جلسة شريحة SIM';

  @override
  String get voWifiSIMSessionHasEnded => 'انتهت جلسة شريحة SIM';

  @override
  String get voWifiSIMSessionWasCancelled => 'تم إلغاء جلسة شريحة SIM.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'تعذر حفظ الرسالة النصية الواردة على هذا الجهاز';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'مطلوب إذن الميكروفون لإجراء مكالمة.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'افتح التطبيق للاتصال بمكالمات الواي فاي (VoWiFi).';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'أوقف جلسة VoWiFi الحالية قبل الاتصال.';

  @override
  String get voWifiConnectionCancelled => 'تم إلغاء الاتصال.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'لم يستجب قارئ شريحة SIM خلال 30 ثانية.';

  @override
  String get voWifiNewWiFiSMS => 'رسالة SMS جديدة عبر الواي فاي';

  @override
  String get voWifiOpenToReadYourMessage => 'افتح التطبيق لقراءة رسالتك.';

  @override
  String get voWifiReaderInUse =>
      'مكالمات الواي فاي تستخدم القارئ حاليًا. أوقفها قبل إدارة الشرائح.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'تعذر تأكيد حالة الاتصال الحالية';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'تعذر تصحيح طول أمر شريحة SIM';

  @override
  String get voWifiIncompleteSIMResponse => 'استجابة شريحة SIM غير مكتملة';

  @override
  String get voWifiInvalidSIMCommandBatch => 'مجموعة أوامر شريحة SIM غير صالحة';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'حجم مجموعة أوامر شريحة SIM غير صالح';

  @override
  String get voWifiInvalidSIMCommandEncoding => 'ترميز أمر شريحة SIM غير صالح';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'استجابة مكالمات واي فاي غير صالحة';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'أجزاء الرسائل النصية الواردة غير صالحة';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'تتجاوز استجابة شريحة SIM الحد الأقصى للحجم';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'لم يُعد قارئ شريحة SIM الاتصال. يرجى إعادة المحاولة.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'انقطع اتصال قارئ شريحة SIM. أعد توصيله وحاول تشغيل مكالمات الواي فاي مرة أخرى.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'أبلغ المحرك الأصلي عن وجود خطأ';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'عدد كبير جدًا من استكمالات استجابة شريحة SIM';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'استدعاء مكالمات واي فاي غير معروف';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسة نشطة',
      few: '$count جلسات نشطة',
      two: 'جلستان نشطتان',
      one: 'جلسة واحدة نشطة',
      zero: 'لا توجد جلسات نشطة',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'قطع اتصال الكل';

  @override
  String get voWifiNoActiveSessions => 'لا توجد جلسات VoWiFi نشطة';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'حمّل شريحة SIM إلى VoWiFi من صفحة الجهاز.';

  @override
  String get voWifiLoadCurrentSim => 'تحميل الشريحة الحالية إلى VoWiFi';

  @override
  String get voWifiSessions => 'الجلسات';

  @override
  String get voWifiMessagesSubtitle =>
      'الرسائل الموجودة على هذه الشريحة، مع تحديثات التسليم من الشبكة.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'لا توجد رسائل للرقم $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رقم',
      few: '$count أرقام',
      two: 'رقمان',
      one: 'رقم واحد',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'رسالة خدمة من شركة الاتصالات';

  @override
  String get voWifiBinaryPayloadHidden => 'المحتوى الثنائي مخفي';

  @override
  String get voWifiTapSenderToReply => 'اضغط على المرسل للرد';

  @override
  String get voWifiRecipient => 'المستلم';

  @override
  String voWifiRecipientFormat(String example) {
    return 'استخدم الرقم الكامل مع علامة + ورمز الدولة، مثل $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'أدخل الرقم الكامل مع علامة + ورمز الدولة، مثل $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'اختر الرقم المراد الإرسال منه';

  @override
  String get voWifiSelectSendingNumberHint => 'تُعرض أرقام الهواتف أولاً.';

  @override
  String get voWifiConnected => 'متصل';

  @override
  String get voWifiRegistered => 'مسجل';

  @override
  String get voWifiError => 'خطأ';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'جاهز للرسائل النصية عبر $reader · رقم ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'تم قبول الرسالة من قِبل الشبكة.';

  @override
  String get voWifiSubmissionFailed => 'تعذر إرسال الرسالة.';

  @override
  String get voWifiSubmitReportReceived =>
      'تم استلام تقرير الإرسال من شركة الاتصالات.';

  @override
  String get voWifiUpdate => 'تحديث';

  @override
  String get voWifiDeliveryUpdate => 'تحديث التسليم';

  @override
  String voWifiToRecipient(String number) {
    return 'إلى $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'حالة الشريحة $status';
  }

  @override
  String get adbBridgeTitle => 'الاتصال باستخدام الكمبيوتر';

  @override
  String get adbBridgeSubtitle =>
      'الوصول إلى البطاقة عبر جلسة ADB لمرة واحدة — بدون روت، وبدون Shizuku';

  @override
  String get adbBridgeDescription =>
      'يتطلب فتح قناة للبطاقة جهة اتصال يثق بها النظام، وهو ما لا يتوفر للتطبيق مباشرة. لكن مستخدم shell يملك هذه الثقة، ويمكن للكمبيوتر تشغيل أداة مساعدة بصلاحية shell عبر ADB.\n\nأثناء توصيل الهاتف وتفعيل تصحيح أخطاء USB، افتح الاتصال وانسخ الأمر وشغّله على الكمبيوتر قبل انتهاء المؤقت. أبقِ نافذة الأوامر مفتوحة — فإغلاقها ينهي الجلسة. أعد الاتصال بعد إعادة تشغيل الهاتف أو تحديث التطبيق.';

  @override
  String get adbBridgeStart => 'بدء الاتصال';

  @override
  String get adbBridgeRestart => 'إعادة بدء الاتصال';

  @override
  String get adbBridgeDisconnect => 'قطع الاتصال';

  @override
  String get adbBridgeCopy => 'نسخ أمر ADB';

  @override
  String get adbBridgeCopied => 'تم نسخ الأمر';

  @override
  String get adbBridgeConnected => 'متصل';

  @override
  String get adbBridgeWaiting => 'في انتظار الكمبيوتر…';

  @override
  String get adbBridgeDisconnected => 'غير متصل';

  @override
  String adbBridgeWindow(int seconds) {
    return 'شغّل الأمر خلال $seconds ثانية.';
  }

  @override
  String get seHalReaderTitle => 'واجهة SE HAL (وصول مباشر)';

  @override
  String get seHalReaderSubtitle =>
      'بطاقات SIM وشرائح eSIM المدمجة عبر واجهة Secure Element HAL (يتطلب Shizuku)';

  @override
  String get seHalAdvancedSettings => 'إعدادات SE HAL المتقدمة';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: استعارة القناة 1';
  }

  @override
  String get seHalBorrowHint =>
      'إيقاف التشغيل يفتح قناة جديدة. فعّل هذا الخيار فقط إذا كانت القناة 1 قد اختارت ISD-R بالفعل.';

  @override
  String get seHalBorrowTitle => 'استعارة القناة 1؟';

  @override
  String seHalBorrowWarning(int slot) {
    return 'فعّل هذا الخيار فقط إذا كانت القناة 1 في SIM$slot قد اختارت ISD-R الآن؛ إرسال أوامر إلى تطبيق آخر قد يسبب آثارًا غير متوقعة. أوقف تشغيله مرة أخرى بعد تغيير البطاقة.';
  }

  @override
  String get seHalBorrowConfirm => 'استعارة';

  @override
  String get seHalDownloadTitle => 'SE HAL: تنزيل تجريبي';

  @override
  String get seHalInstallWarning =>
      'سيؤدي هذا إلى تثبيت الشريحة مع الاحتفاظ بالشرائح الحالية. لا تستخدم تطبيق LPA آخر ولا تُخرج شريحة SIM حتى يكتمل التثبيت. إذا فشل، تحقق من قائمة الشرائح قبل استخدام رمز التفعيل مرة أخرى.';

  @override
  String get seHalPreviewWarning =>
      'تتواصل المعاينة مع الخادم والبطاقة دون تثبيت أي شيء؛ وستؤكد مرة أخرى قبل التثبيت. لا تستخدم تطبيق LPA آخر في هذه الأثناء.';

  @override
  String get seHalAcceptInstall => 'تثبيت';

  @override
  String get seHalContinuePreview => 'متابعة إلى المعاينة';

  @override
  String get seHalDownloadUnusedQr => 'تنزيل (لرموز QR غير المستخدمة فقط)';

  @override
  String get seHalReturnToEnable => 'العودة إلى الشرائح للتفعيل';

  @override
  String get seHalSwitchTitle => 'SE HAL: تفعيل الشريحة';

  @override
  String get seHalDisableTitle => 'SE HAL: تعطيل الشريحة';

  @override
  String get seHalEnableWarning =>
      'سيتم تعطيل الشريحة المفعلة حاليًا، وقد ينقطع الاتصال للحظة. إذا كانت النتيجة غير واضحة، أعد تشغيل الجهاز وتحقق قبل المحاولة مرة أخرى.';

  @override
  String get seHalDisableWarning =>
      'ستتوقف المكالمات والبيانات عبر هذه الشريحة. إذا كانت النتيجة غير واضحة، أعد تشغيل الجهاز وتحقق قبل المحاولة مرة أخرى.';

  @override
  String get seHalAcceptSwitch => 'تفعيل';

  @override
  String get seHalAcceptDisable => 'تعطيل';

  @override
  String get seHalStateChanged =>
      'تغيرت حالة الشريحة. أعد تشغيل الجهاز إذا لم يعد الاتصال.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nالنتيجة غير معروفة. حدّث للتحقق من حالة الشريحة قبل المحاولة مرة أخرى.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: تعذر تأكيد التثبيت. تحقق من قائمة الشرائح قبل استخدام رمز التفعيل مرة أخرى.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'تعذر تأكيد الحذف: $error\nحدّث قائمة الشرائح للتحقق.';
  }

  @override
  String get pluginEsimCcRewards => 'مكافآت eSIM.cc';

  @override
  String get pluginEsimCcPortal => 'بوابة eSIM.cc';

  @override
  String get pluginEsimGgProfile => 'شريحة eSIM.gg';

  @override
  String get pluginEsimGgPortal => 'بوابة eSIM.gg';

  @override
  String get pluginEsimGgWelcome => 'مرحبًا بك في بوابة eSIM.gg';

  @override
  String get pluginVisitWebsite => 'زيارة الموقع الإلكتروني';

  @override
  String get omapiEuiccDetectedTitle => 'أبقِ بطاقة eUICC هذه متاحة';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'قد يؤدي تعطيل منفذ SIM/eSIM هذا في إعدادات نظام أندرويد إلى منع OMAPI من اكتشافه. قم بتفعيل الشرائح أو تبديلها في هذا التطبيق بدلاً من ذلك. إذا كان المنفذ معطلاً بالفعل، فأعد تمكينه في إعدادات النظام وحدّث قائمة القارئات.';

  @override
  String get deleteNotificationHistoryEntry => 'حذف إدخال السجل المحلي';

  @override
  String get sendErrorReport => 'إرسال تقرير';

  @override
  String get sendErrorReportTitle => 'إرسال تقرير بالخطأ؟';

  @override
  String get sendErrorReportMessage =>
      'يرسل هذا التقرير الخطأ وطراز جهازك وسجل التطبيق الأخير إلى المطورين للمراجعة. قد يتضمن السجل رقم EID لبطاقة eSIM وأرقام ICCID للشرائح.';

  @override
  String errorReportSent(String reference) {
    return 'تم إرسال التقرير. المرجع: $reference';
  }

  @override
  String get errorReportFailed =>
      'تعذر إرسال التقرير. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get linklanPasswordHint =>
      'كلمة مرور البطاقة المكونة من 6 أرقام (الافتراضية: آخر ستة أرقام من EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'أعادت الشريحة التحميل أثناء تبديل الملف التعريفي وتعذرت قراءة النتيجة. ربما تم التبديل بالفعل؛ حدّث قائمة الشرائح قبل المحاولة مرة أخرى.';

  @override
  String get scanQrCodeButton => 'مسح رمز QR';

  @override
  String get chooseQrPicture => 'اختيار صورة';

  @override
  String get pasteActivationCode => 'لصق الرمز';

  @override
  String get enterServerDetails => 'إدخال التفاصيل يدويًا';

  @override
  String get notAnEsimCode =>
      'رمز QR هذا ليس مخصصًا لشريحة eSIM. ابحث عن الرمز الذي قدمه لك مشغل شبكة الجوال.';

  @override
  String get clearServerOid => 'إزالة معرّف الخادم (OID)';

  @override
  String get usePresetServer => 'أخبرني مزود الخدمة أنه لا حاجة لرمز';

  @override
  String usePresetServerSubtitle(String server) {
    return 'البحث عن شريحة eSIM على $server، الخادم المخزن على هذه البطاقة.';
  }

  @override
  String get restrictionsTitle => 'القيود التي وضعها مزود الخدمة هذا';

  @override
  String get restrictionCannotDisable =>
      'بمجرد تفعيل شريحة eSIM هذه، لا يمكن إيقاف تشغيلها. لن تتمكن من التبديل إلى شريحة eSIM أخرى على هذه البطاقة.';

  @override
  String get restrictionCannotDelete =>
      'لا يمكن حذف شريحة eSIM هذه من البطاقة.';

  @override
  String get restrictionsAccept => 'أفهم ذلك وما زلت أريد شريحة eSIM هذه';

  @override
  String get restrictionsAcceptFirst => 'اقبل قيود مزود الخدمة أولاً';

  @override
  String get restrictionsNotAllowed =>
      'تأتي شريحة eSIM هذه بقيود لا تسمح بطاقتك لمزود الخدمة هذا بفرضها، لذا لا يمكن تثبيتها. اطلب من مزود الخدمة شريحة eSIM بدون هذه القيود.';

  @override
  String get serverIdentityMismatch =>
      'الخادم الذي استجاب ليس الخادم المذكور في رمز التفعيل الخاص بك. لم يتم تنزيل أي شيء. تحقق من الرمز مع مزود الخدمة.';

  @override
  String get downloadDeclined =>
      'لم تقبل قيود مزود الخدمة، لذا لم تتم إضافة شريحة eSIM.';

  @override
  String get technicalDetails => 'التفاصيل التقنية';

  @override
  String get copyDetails => 'نسخ التفاصيل';

  @override
  String get copiedToClipboardShort => 'تم النسخ';

  @override
  String get errorCodeRefused =>
      'لم يقبل مزود الخدمة هذا الرمز. ربما تم استخدامه بالفعل أو انتهت صلاحيته أو أُدخل بشكل خاطئ. اطلب رمزًا جديدًا من مزود الخدمة.';

  @override
  String get errorNothingWaiting =>
      'لا توجد شريحة eSIM بانتظار هذه البطاقة على ذلك الخادم. اطلب من مزود الخدمة رمز QR أو رمز تفعيل.';

  @override
  String get errorWrongCard =>
      'شريحة eSIM هذه محجوزة لبطاقة مختلفة. اطلب من مزود الخدمة إصدارها لهذه البطاقة.';

  @override
  String get errorConfirmationCodeWrong =>
      'رمز التأكيد غير صحيح. تحقق منه مع مزود الخدمة وحاول مرة أخرى.';

  @override
  String get errorTooManyTries =>
      'تمت تجربة هذا الرمز مرات عديدة جدًا ولم يعد يعمل. اطلب رمزًا جديدًا من مزود الخدمة.';

  @override
  String get errorCodeExpired =>
      'انتهت صلاحية هذا الرمز. اطلب رمزًا جديدًا من مزود الخدمة.';

  @override
  String get errorNotReleased =>
      'لم يُصدر مزود الخدمة شريحة eSIM هذه بعد. حاول مرة أخرى لاحقًا، أو تواصل معهم.';

  @override
  String get errorCardNotAccepted =>
      'لا يقبل مزود الخدمة هذا النوع من البطاقات. اسألهم عما إذا كانوا يدعمون بطاقات eSIM القابلة للإزالة.';

  @override
  String get errorProviderRefused =>
      'رفض خادم مزود الخدمة الطلب. حاول مرة أخرى لاحقًا، أو تواصل مع مزود الخدمة.';

  @override
  String get errorProviderUnreachable =>
      'تعذر الوصول إلى خادم مزود الخدمة. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get errorCardFull =>
      'لا توجد مساحة كافية على البطاقة. احذف شريحة eSIM لم تعد بحاجة إليها، ثم حاول مرة أخرى.';

  @override
  String get errorAlreadyInstalled =>
      'شريحة eSIM هذه مثبتة بالفعل على البطاقة.';

  @override
  String get errorInstallInterrupted =>
      'انقطع التثبيت. أبقِ البطاقة متصلة وحاول مرة أخرى.';

  @override
  String get errorSomethingWrong => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get networkCode => 'رمز الشبكة';

  @override
  String get cardInformation => 'معلومات البطاقة';

  @override
  String get noCardReplugHint =>
      'إذا قمت بتغيير البطاقة ولم يتم العثور عليها، فافصل القارئ وأعد توصيله مرة أخرى.';

  @override
  String profileSwitchLabel(String name) {
    return '$name، تشغيل أو إيقاف';
  }

  @override
  String get identifiersShowAll => 'إظهار الكل';

  @override
  String get identifiersMask => 'إخفاء جزئي حسب الإعدادات';

  @override
  String get identifiersHideAll => 'إخفاء الكل';

  @override
  String get redactionTitle => 'التعتيم (إخفاء البيانات)';

  @override
  String get redactionSubtitle => 'التحكم فيما يعرضه التطبيق على الشاشة';

  @override
  String get redactionIdentifiers => 'المعرّفات';

  @override
  String redactionFirst(int count) {
    return 'أول $count';
  }

  @override
  String redactionMiddle(int count) {
    return 'وسط $count';
  }

  @override
  String redactionLast(int count) {
    return 'آخر $count';
  }

  @override
  String get redactionProfileContent => 'محتوى الشريحة';

  @override
  String get redactionFakeProfile => 'شريحة وهمية';

  @override
  String get redactionUseFakeProfile => 'استخدام شريحة محلية وهمية';

  @override
  String get redactionNone => 'بدون تعتيم';

  @override
  String get redactionNickname => 'الاسم المستعار';

  @override
  String get redactionPhoneNumbers => 'إخفاء أرقام الهواتف';

  @override
  String get redactionHideNickname => 'عدم إظهار الاسم المستعار';

  @override
  String get redactionCarrier => 'إخفاء شركة الاتصالات';

  @override
  String get redactionCountryOnly => 'عرض الدولة فقط';

  @override
  String get redactionTags => 'الوسوم';

  @override
  String get redactionHideTags => 'إخفاء الوسوم';

  @override
  String get redactionIcon => 'الأيقونة';

  @override
  String get redactionHideIcon => 'إخفاء الأيقونة';

  @override
  String get redactionRandomIcon => 'استخدام أيقونة عشوائية';

  @override
  String get cloudSubtitle => 'المساعدة في تحسين التوافق وتقدير الحجم';

  @override
  String get cloudStatistics => 'جمع الإحصائيات';

  @override
  String get cloudExplanation =>
      'تجمع سحابة Nekoko إحصائيات تثبيت مجهولة الهوية للتنبؤ بشكل أفضل بأحجام الشرائح ومشكلات التوافق. يتم جمع بيانات التثبيت فقط، دون أي معلومات شخصية. لن يتوفر تقدير الحجم عند إيقاف تشغيل هذا الخيار.';

  @override
  String get cloudEnable => 'تمكين سحابة Nekoko';

  @override
  String get cloudEnableSubtitle => 'المساهمة في تحسين قاعدة البيانات';

  @override
  String get cloudEstimateSize => 'تقدير حجم الشريحة';

  @override
  String get cloudEstimateSizeSubtitle =>
      'التنبؤ باستخدام التخزين للشرائح المثبتة';

  @override
  String get clearIconCache => 'مسح ذاكرة التخزين المؤقت للأيقونات';

  @override
  String get clearIconCacheSubtitle =>
      'إزالة جميع أيقونات المشغلين المخزنة مؤقتًا';

  @override
  String get clearIconCacheConfirmation =>
      'سيؤدي هذا إلى إزالة جميع أيقونات المشغلين المخزنة مؤقتًا، وسيتم تنزيلها مرة أخرى عند الحاجة.';

  @override
  String get clearAction => 'مسح';

  @override
  String get iconCacheCleared => 'تم مسح ذاكرة التخزين المؤقت للأيقونات';

  @override
  String iconCacheClearFailed(String error) {
    return 'تعذر مسح ذاكرة التخزين المؤقت للأيقونات: $error';
  }

  @override
  String get notificationPermission => 'إذن الإشعارات';

  @override
  String get defaultPasswordSaved => 'تم حفظ كلمة المرور الافتراضية';

  @override
  String get databaseFileNotFound => 'ملف قاعدة البيانات غير موجود.';

  @override
  String get databaseFolderNotFound => 'مجلد قاعدة البيانات غير موجود.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'تعذر فتح مجلد قاعدة البيانات: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'تعذر تحميل الوسوم: $error';
  }

  @override
  String get toggleTorch => 'تشغيل أو إيقاف الفلاش';

  @override
  String get resetToDefault => 'إعادة التعيين إلى الافتراضي';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get deleteReminder => 'حذف التذكير';

  @override
  String get readerWebBluetooth => 'عبر متصفحك';

  @override
  String get readerBluetooth => 'قارئ بطاقات لاسلكي';

  @override
  String get readerUsbConnect => 'توصيل قارئ USB';

  @override
  String get readerUsbConnectSubtitle => 'عبر متصفحك (قارئات SCRP)';

  @override
  String get readerExtensionSubtitle => 'لقارئات البطاقات الذكية USB الأخرى';

  @override
  String get readerRemoteSubtitle => 'قارئ بطاقات على جهاز آخر';

  @override
  String get errorBluetoothLost =>
      'قارئ البطاقات عبر البلوتوث لا يستجيب. قم بتشغيله وأبقه قريبًا وحاول مرة أخرى.';

  @override
  String get copyAddress => 'نسخ العنوان';

  @override
  String get showOrHidePassword => 'إظهار أو إخفاء كلمة المرور';

  @override
  String get addAidTooltip => 'إضافة AID';

  @override
  String get carrierPhoneNumber => 'Carrier phone number';

  @override
  String get carrierPhoneNumberDescription =>
      'Sets the number Android shows for this line in SIM settings. Stored in Android only — the profile, EF-MSISDN and IMS registration are not changed. Clear it to remove the number again.';

  @override
  String get carrierPhoneNumberSubscription => 'Android subscription';

  @override
  String get carrierPhoneNumberPrivileges => 'Carrier privileges';

  @override
  String get carrierPhoneNumberGranted => 'Granted';

  @override
  String get carrierPhoneNumberNotGranted => 'Not granted';

  @override
  String get carrierPhoneNumberUicc => 'Number on SIM';

  @override
  String get carrierPhoneNumberCarrier => 'Carrier number';

  @override
  String get carrierPhoneNumberIms => 'IMS number';

  @override
  String get carrierPhoneNumberUnsupported =>
      'Setting a carrier number requires Android 13 or later.';

  @override
  String get carrierPhoneNumberNotFound =>
      'This profile is not an active Android subscription, so there is no line to set a number on. Enable the profile first.';

  @override
  String get carrierPhoneNumberNoPrivileges =>
      'This app does not have carrier privileges for this subscription, so Android would reject the change.';

  @override
  String get carrierPhoneNumberInvalid =>
      'Enter the number in international format, for example +37251234567.';

  @override
  String get carrierPhoneNumberSaved => 'Carrier phone number saved.';

  @override
  String get carrierPhoneNumberCleared => 'Carrier phone number cleared.';

  @override
  String get carrierPhoneNumberClear => 'Clear';

  @override
  String get carrierPhoneNumberFailed =>
      'Could not set the carrier phone number.';
}
