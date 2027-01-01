// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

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
  String get addBluetoothReader => '添加蓝牙读卡器';

  @override
  String get bluetoothSetupFailed => '无法设置蓝牙读卡器，检查蓝牙是否已开启并确保读卡器在附近，然后重试。';

  @override
  String get settingsTitle => '设置';

  @override
  String get displaySettings => '显示设置';

  @override
  String get appearance => '外观';

  @override
  String get appearanceSubtitle => '自定义主题、布局和显示偏好';

  @override
  String get darkMode => '深色模式';

  @override
  String get themeStyle => '主题风格';

  @override
  String get themeStyleSubtitle => '在自定义和 MD3 样式之间选择';

  @override
  String get customDesign => 'Nekoko 风格';

  @override
  String get stockMD3 => '原生 MD3';

  @override
  String get waterfallLayout => '瀑布流布局';

  @override
  String get waterfallLayoutSubtitle => '在宽屏上使用砖块式布局';

  @override
  String get system => '跟随系统';

  @override
  String get light => '浅色';

  @override
  String get dark => '深色';

  @override
  String get language => '语言';

  @override
  String get systemLanguage => '系统语言';

  @override
  String get general => '通用';

  @override
  String get ui => '用户界面';

  @override
  String get autoLoadProfiles => '自动加载配置';

  @override
  String get autoLoadProfilesSubtitle => '选择读卡器时自动加载卡内配置';

  @override
  String get loadProfileIcons => '加载配置图标';

  @override
  String get loadProfileIconsSubtitle => '从eUICC读取图标（较慢）';

  @override
  String get useNekokoIcons => '使用 Nekoko Cloud 图标';

  @override
  String get useNekokoIconsSubtitle => '从 Nekoko 获取运营商图标';

  @override
  String get forceDeviceDropdown => '强制从下拉菜单选择设备';

  @override
  String get forceDeviceDropdownSubtitle => '始终使用下拉菜单选择设备';

  @override
  String get sizeDisplayUnit => '容量显示单位';

  @override
  String get sizeDisplayUnitSubtitle => '存储容量的显示格式';

  @override
  String get phoneFormat => '电话号码格式';

  @override
  String get phoneFormatSubtitle => '显示电话号码的格式';

  @override
  String get notifications => '通知';

  @override
  String get notificationSettings => '通知设置';

  @override
  String get notificationSettingsSubtitle => '配置自动处理和清理';

  @override
  String get notificationHistory => '通知历史';

  @override
  String get notificationHistorySubtitle => '查找、管理和重发已发送的通知';

  @override
  String get tagsAndReminders => '标签与提醒';

  @override
  String get tagManager => '标签管理';

  @override
  String get tagManagerSubtitle => '创建和编辑配置标签';

  @override
  String get tagReminders => '标签提醒';

  @override
  String get tagRemindersSubtitle => '基于日期标签的定时通知';

  @override
  String get manageTagsAndReminders => '管理标签与提醒';

  @override
  String get manageTagsAndRemindersSubtitle => '配置标签、权限和测试警报';

  @override
  String get viewScheduledReminders => '查看已安排的提醒';

  @override
  String get viewScheduledRemindersSubtitle => '管理即将到来的标签通知';

  @override
  String get connectivity => '连接';

  @override
  String get remoteReaders => '远程读卡器';

  @override
  String get remoteReadersSubtitle => '配置 RemoCard 配件应用';

  @override
  String get enableBle => '蓝牙连接器';

  @override
  String get enableBleSubtitle => '启用扫描和连接蓝牙读卡器';

  @override
  String get enableCcid => 'USB CCID 连接器';

  @override
  String get enableCcidSubtitle => '启用 USB 智能卡读卡器 (CCID)';

  @override
  String get enableOmapi => 'OMAPI 连接器';

  @override
  String get enableOmapiSubtitle => '通过 OMAPI 启用内置 eUICC 访问。';

  @override
  String get enableTmapi => 'Telephony API 连接器\n';

  @override
  String get enableTmapiSubtitle => '通过 Telephony API API 启用特权访问。';

  @override
  String get readerTypes => '读卡器类型';

  @override
  String get readerTypesSubtitle => '管理已启用的读卡器类型（CCID、蓝牙、远程等）';

  @override
  String get enabledReaderTypes => '已启用的读卡器类型';

  @override
  String get enabledReaderTypesSubtitle => '控制应用中可用的读卡器类型';

  @override
  String get remoteReaderSettings => '远程读卡器设置';

  @override
  String get remoteReaderSettingsSubtitle => '配置远程读卡器服务器和连接';

  @override
  String get ccidReaderTitle => 'CCID（USB/PC/SC）';

  @override
  String get ccidReaderSubtitle => 'USB智能卡读卡器和PC/SC设备';

  @override
  String get phoenixReaderTitle => 'Phoenix 串行阅读器';

  @override
  String get phoenixReaderSubtitle =>
      'COM端口上的RS-232 Phoenix/Smartmouse读卡器（PL2303, CH340）';

  @override
  String get bluetoothReaderTitle => '蓝牙';

  @override
  String get bluetoothReaderSubtitle => '蓝牙LE智能卡读卡器和写卡器';

  @override
  String get remoteReadersTitle => '远程读卡器';

  @override
  String get remoteReadersConnectorSubtitle => '网络连接的远程智能卡读卡器';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle => '通过Open Mobile API的内置SIM卡槽';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle => '通过Telephony API的内置eSIM';

  @override
  String get remoteServerConfiguration => '远程服务器配置';

  @override
  String get remoteServerConfigurationSubtitle => '管理远程读卡器服务器和连接设置';

  @override
  String get enableBrowser => '启用浏览器';

  @override
  String get enableBrowserSubtitle => '在主屏幕显示商店、购买或帮助等额外标签';

  @override
  String get transport => '传输';

  @override
  String get disableRefreshFlags => '禁用刷新标志';

  @override
  String get disableRefreshFlagsSubtitle => '不适用于外部读卡器';

  @override
  String get apduMaxSegmentSize => 'APDU 最大分段大小';

  @override
  String get apduMaxSegmentSizeSubtitle => '每个 APDU 数据块的最大大小';

  @override
  String get ensureSingleChannel => '确保单通道';

  @override
  String get ensureSingleChannelSubtitle => '在打开新逻辑通道前关闭其他通道';

  @override
  String get analytics => '分析与云服务';

  @override
  String get nekokoCloud => 'Nekoko 云';

  @override
  String get nekokoCloudSubtitle => '分析安装数据以改进预测';

  @override
  String get developer => '开发者';

  @override
  String get developerMode => '开发者模式';

  @override
  String get developerModeSubtitle => '启用高级调试功能';

  @override
  String get exportDatabase => '导出数据库';

  @override
  String get exportDatabaseSubtitle => '保存本地数据库副本';

  @override
  String get openDatabaseFolder => '打开数据库文件夹';

  @override
  String get openDatabaseFolderSubtitle => '打开包含数据库文件的文件夹';

  @override
  String get decodeAsn1 => '解码 ASN.1 日志 (慢)';

  @override
  String get decodeAsn1Subtitle => '严重影响性能';

  @override
  String get viewAppLogs => '查看应用日志';

  @override
  String get viewAppLogsSubtitle => '查看收集的应用程序日志';

  @override
  String get about => '关于';

  @override
  String get version => '版本';

  @override
  String get build => '构建';

  @override
  String get checkUpdates => '检查更新';

  @override
  String get checkUpdatesSubtitle => '启动时自动检查新版本';

  @override
  String get licenses => '开源许可';

  @override
  String get licensesSubtitle => '所使用的开源库的许可信息';

  @override
  String get noUpdatesFound => '未发现更新';

  @override
  String get profilesTitle => '配置列表';

  @override
  String get switchEstkSlot => '切换 eSTK 插槽';

  @override
  String get notificationsButton => '通知';

  @override
  String get downloadProfile => '添加 eSIM';

  @override
  String get reconnect => '重新连接';

  @override
  String get bluetoothNotConnected => '蓝牙未连接';

  @override
  String get bluetoothNotConnectedSubtitle => '请确保蓝牙已开启且设备在附近。点击连接以开始使用此设备。';

  @override
  String get bluetoothConnectionFailed => '蓝牙连接失败';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return '无法连接到蓝牙设备。\n\n$error';
  }

  @override
  String get removeDevice => '移除设备';

  @override
  String get retryConnection => '连接';

  @override
  String get remoteConnectionFailed => '远程读卡器连接失败';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return '确保远程服务器正在运行且可访问。\n\n$error';
  }

  @override
  String get errorBluetoothTimeout => '蓝牙操作超时。请再试一次。';

  @override
  String get errorOmapiSecurity => '访问卡片被拒绝。该卡片可能不允许此应用管理。';

  @override
  String get errorApplicationNotFound => '这似乎不是 eSIM 卡。普通 SIM 卡无法存放 eSIM。';

  @override
  String get changeSettings => '更改设置';

  @override
  String get connectCompatibleReader => '请连接您的 eSIM 卡';

  @override
  String get connectReaderMessageBle => '如果您有支持蓝牙的 eUICC，也可以扫描蓝牙设备。';

  @override
  String get connectReaderMessageNoBle => '请确保您的 CCID 读卡器已连接到电脑。';

  @override
  String get downloadSmartCardExtension => '下载智能卡扩展';

  @override
  String get smartCardExtensionMessage => '此浏览器需要扩展程序才能访问 USB CCID 读卡器。';

  @override
  String get scanForBluetooth => '扫描蓝牙';

  @override
  String get connectRemote => '连接远程设备';

  @override
  String get noCardDetected => '未检测到卡片';

  @override
  String get noCardDetectedMessage => '在此插槽中未找到可用或活动的 eUICC。';

  @override
  String get noDataLoaded => '未连接';

  @override
  String get loadProfiles => '连接';

  @override
  String get disconnect => '断开连接';

  @override
  String get disconnecting => '正在断开连接...';

  @override
  String get profilesEmpty => '卡内无配置';

  @override
  String get profilesEmptyMessage => '此 eUICC 卡是空的。';

  @override
  String get renameProfile => '重命名配置文件';

  @override
  String get nickname => '昵称';

  @override
  String get enterProfileNickname => '输入配置昵称';

  @override
  String get profileNicknameNote => '注意：标签通过“标签管理”菜单单独管理。';

  @override
  String get useProfileIcon => '使用配置图标';

  @override
  String get useProfileIconSubtitle => 'eSIM 卡自带图标';

  @override
  String get removeCustomIcon => '移除自定义图标';

  @override
  String get noRemoteIcon => '该运营商无远程图标';

  @override
  String get cancel => '取消';

  @override
  String get ok => '确定';

  @override
  String get save => '保存';

  @override
  String get delete => '删除';

  @override
  String get refresh => '刷新';

  @override
  String get initializing => '初始化中...';

  @override
  String get refreshingProfiles => '刷新配置中...';

  @override
  String get retrievingEid => '正在获取 EID 和信息...';

  @override
  String get updatingProfile => '正在更新配置...';

  @override
  String get manageIsdR => '管理 ISD-R AID';

  @override
  String get manageIsdRSubtitle => '配置 eUICC 的默认应用 ID';

  @override
  String get transportFailed => '传输失败';

  @override
  String get remoteTransportFailedMessage =>
      '已连接到远程服务器，但命令执行失败。这通常意味着远程设备暂时正忙或与卡断开连接。是否重试？';

  @override
  String get retry => '重试';

  @override
  String get scanningForReaders => '正在扫描读卡器...';

  @override
  String get switchedEstkSlot => '已切换 eSTK 插槽';

  @override
  String get scanningForUnresponsiveDevices => '正在扫描无响应设备...';

  @override
  String get resettingConnection => '正在重置连接...';

  @override
  String get connectingToReader => '正在连接到读卡器...';

  @override
  String get waitingForBluetooth => '等待蓝牙开启...';

  @override
  String get connectingOverBluetooth => '正在通过蓝牙连接...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return '正在通过蓝牙连接（尝试 $attempt 次，共 $total 次）...';
  }

  @override
  String get discoveringReaderServices => '发现读卡器服务...';

  @override
  String get settingUpBluetoothLink => '正在设置蓝牙链接…';

  @override
  String get authenticatingWithReader => '正在验证读卡器...';

  @override
  String get initializingReader => '正在初始化读卡器...';

  @override
  String get switchingReaderToEuiccMode => '正在切换读卡器到 eUICC 模式...';

  @override
  String get waitingForReaderRestart => '正在等待读卡器重启...';

  @override
  String get moreOptions => '更多选项';

  @override
  String get retrievingProfiles => '正在获取配置列表...';

  @override
  String get savingProfileMetadata => '正在保存配置元数据...';

  @override
  String get enablingProfile => '正在启用配置...';

  @override
  String get disablingProfile => '正在禁用配置...';

  @override
  String get deleteProfile => '删除配置';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return '确定要删除配置 $profileName 吗？\n此操作无法撤销。大多数二维码只能使用一次，您可能需要向运营商索取新的二维码。';
  }

  @override
  String get deletingProfile => '正在删除配置...';

  @override
  String get deleting => '正在删除...';

  @override
  String get dataUsage => '流量消耗';

  @override
  String get details => '详情';

  @override
  String get rename => '重命名';

  @override
  String get changeIcon => '更改图标';

  @override
  String get manageTags => '管理标签';

  @override
  String get copyIccid => '复制 ICCID';

  @override
  String get notificationProcessingError => '通知正在处理中，无法执行操作';

  @override
  String get operationInProgressError => '操作进行中，请稍候';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID 已复制: $iccid';
  }

  @override
  String get operationRestricted => '操作受限';

  @override
  String get notificationProcessingDownloadError => '通知仍在处理中。请在下载新配置前等待处理完成。';

  @override
  String get operational => '运营级';

  @override
  String get test => '测试级';

  @override
  String get provisioning => '预置级';

  @override
  String get profileDetails => '配置详情';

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
  String get profileDetailsSubtitle => '来自 eUICC 该配置插槽的信息。';

  @override
  String get enabled => '已启用';

  @override
  String get disabled => '已禁用';

  @override
  String get tagsManagedSeparately => '注意：标签通过“管理标签”菜单独立管理。';

  @override
  String get changeProfileIcon => '更改配置图标';

  @override
  String get selectFromGallery => '从相册选择';

  @override
  String get nekokoOperatorIcon => 'Nekoko 运营商图标';

  @override
  String get iconFromEsim => '来自 eSIM 卡的图标';

  @override
  String updateIconFailed(Object error) {
    return '更新图标失败: $error';
  }

  @override
  String get failedToReadImage => '无法读取图片文件';

  @override
  String get failedToProcessImage => '无法处理图片';

  @override
  String get customIconSet => '自定义图标设置成功';

  @override
  String get noMccMnc => '此配置没有可用的 MCC/MNC';

  @override
  String get fetchingRemoteIcon => '正在获取远程图标...';

  @override
  String get remoteIconSaved => '远程图标已保存为自定义图标';

  @override
  String fetchRemoteIconFailed(Object error) {
    return '获取远程图标失败: $error';
  }

  @override
  String get noProfileIcon => '没有可用的配置图标';

  @override
  String get profileIconSaved => '配置图标已保存为自定义图标';

  @override
  String get customIconRemoved => '自定义图标已移除';

  @override
  String get failed => '失败';

  @override
  String euiccError(Object action) {
    return 'eUICC 在尝试 $action 配置时返回错误。';
  }

  @override
  String get dismiss => '忽略';

  @override
  String get dataPlan => '流量套餐';

  @override
  String get used => '已用';

  @override
  String get total => '总量';

  @override
  String expires(Object date) {
    return '过期时间: $date';
  }

  @override
  String get close => '关闭';

  @override
  String get server => '服务器';

  @override
  String get switchFailed => '切换失败';

  @override
  String get deviceRefreshFailed => '设备刷新失败';

  @override
  String get euiccOptions => 'eUICC 选项';

  @override
  String get euiccInfo => 'eUICC 信息';

  @override
  String get hideEid => '隐藏 EID';

  @override
  String get showEid => '显示 EID';

  @override
  String get copyEid => '复制 EID';

  @override
  String get eidCopied => 'EID 已复制到剪贴板';

  @override
  String get connectRemotes => '连接远程';

  @override
  String get configureRemotes => '配置远程';

  @override
  String get connectingToRemoteReaders => '正在后台连接远程读卡器...';

  @override
  String get noRemoteReadersFound => '未找到远程读卡器';

  @override
  String connectedRemoteReaders(Object count) {
    return '已连接 $count 个远程读卡器';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return '连接远程读卡器失败: $error';
  }

  @override
  String get remoteReaderPassword => '远程读卡器密码';

  @override
  String get remoteReaderPasswordSubtitle => '此远程读卡器需要密码。';

  @override
  String get password => '密码';

  @override
  String get deleteConnection => '删除连接';

  @override
  String get connect => '连接';

  @override
  String get remoteReaderConnectionFailed => '远程读卡器连接失败';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return '请确保远程服务器正在运行且可访问。\n\n$error';
  }

  @override
  String get connectReader => '连接兼容的读卡器以开始。';

  @override
  String get connectReaderSubtitleBle =>
      '使用蓝牙读卡器？请打开它并放在附近，然后扫描。使用 USB 读卡器？请放入卡片后再插入读卡器。';

  @override
  String get connectReaderSubtitleCcid => '请将 eSIM 卡放入 USB 读卡器，然后插入读卡器。';

  @override
  String get connectReaderSubtitlePhoenix =>
      '请确保您的 Phoenix (串行) 读卡器已插入，并在“设置 -> 阅读器类型”下开启。';

  @override
  String get connectReaderSubtitleDesktop =>
      '请确认您的 CCID 读取器已连接。使用Phoenix 串行读卡器吗？在“设置 -> 读卡器类型”下启用。';

  @override
  String get downloadExtension => '下载智能卡扩展';

  @override
  String get downloadExtensionSubtitle => '在此浏览器中访问 USB CCID 读卡器需要该扩展。';

  @override
  String get cardUnsupported => '不支持该卡';

  @override
  String get cardUnsupportedSubtitle =>
      '这可能是无法存放 eSIM 的普通 SIM 卡，也可能是此读卡器无法使用的卡片。如果其他应用正在使用该卡，请关闭该应用后重试。';

  @override
  String get omapiWelcome => '好消息 — 您的设备支持 OMAPI，极有可能兼容可拆卸 eUICC 卡！';

  @override
  String get supportedDevices => '支持的设备';

  @override
  String get buyDevices => 'Buy compatible devices';

  @override
  String get buyDevicesSubtitle => 'eSIM cards and readers, on n.lpa.ee';

  @override
  String get harmonyCardSetup =>
      '请将可插拔 eSIM 卡插入已启用的 SIM 卡槽，然后点按刷新。手机和卡片都需要允许通过 OMAPI 访问。';

  @override
  String get harmonyAramTitle => '关于 HarmonyOS NEXT 上的 ARA-M';

  @override
  String get harmonyAramBody =>
      'ARA-M 是 SIM 卡上的访问规则小程序。NekokoLPA 通过 OMAPI 打开通道时，HarmonyOS NEXT 会根据卡内规则检查本应用是否可以访问 eSIM 管理小程序。';

  @override
  String get harmonyAramDenied =>
      '卡片拒绝了 OMAPI 访问。请向发卡方确认卡片是否允许 HarmonyOS NEXT 版 NekokoLPA 访问。仅有 Android 签名规则不能保证在鸿蒙上可用。';

  @override
  String get harmonyAramCheck =>
      '请确认使用的是可插拔 eUICC，普通 SIM 卡无法存储 eSIM 配置文件。请关闭其他卡片管理应用，选择正确的 SIM 卡槽并刷新。';

  @override
  String get harmonyAramIssuer =>
      '如访问被拒绝，请联系发卡方核对 HarmonyOS NEXT 正式版 NekokoLPA（ee.nekoko.nlpa2）的访问规则。请以发卡方确认的应用签名支持情况为准。';

  @override
  String get harmonyAramSettings => '请在设置的读卡器类型中确认已启用 OMAPI。也可以使用自己配置的兼容远程读卡器。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyReadPolicy => '阅读隐私政策';

  @override
  String get harmonyPrivacyIntro =>
      '使用 NekokoLPA 前，请先阅读隐私政策。应用会读取 SIM 卡槽和卡片标识以显示配置文件，并将偏好设置和配置文件信息保存在本机。下载时会连接您选择的 eSIM 服务商。';

  @override
  String get harmonyPrivacyCloud => '向 Nekoko Cloud 发送安装报告（可选）';

  @override
  String get harmonyPrivacyReports =>
      '报告包含 EID、ICCID、卡片认证数据、IP 地址和安装结果，在日本处理，用于故障诊断。您可以随时在设置中更改此选项。';

  @override
  String get privacyAccept => '同意并继续';

  @override
  String get privacyDecline => '不同意并退出';

  @override
  String get privacySaveFailed => '未能保存您的选择，请重试。';

  @override
  String get customerSupport => '联系客服';

  @override
  String get supportHint => '请通过电子邮件联系我们，并注明手机型号和 HarmonyOS 版本。请勿发送激活码或完整卡号。';

  @override
  String get aboutAram => '关于 ARA-M';

  @override
  String get accessDenied => '访问被拒绝';

  @override
  String get accessDeniedSubtitle =>
      '哪些应用可以管理卡片由卡片制造商决定，此应用不在该卡的允许列表中。该卡在外部读卡器中可能仍可使用。';

  @override
  String get noCardDetectedSubtitle => '请插入 eSIM 卡，然后点按“刷新”。';

  @override
  String get noProfilesInstalled => '此卡上还没有 eSIM';

  @override
  String get noProfilesInstalledSubtitle =>
      '您的卡片工作正常。请添加运营商以二维码或激活码形式提供的 eSIM。';

  @override
  String get cardRefreshingTitle => '正在刷新卡片';

  @override
  String get cardRefreshingMessage => '卡片正在更新状态。此时无法检索个人资料列表。请等待几秒钟，然后重试。';

  @override
  String get useRemoteIcon => '使用远程图标';

  @override
  String get bleDisconnectedTitle => '蓝牙连接丢失';

  @override
  String get bleDisconnectedMessage => '与卡片阅读器的连接突然丢失。请确保它在附近并已开启。';

  @override
  String get cardStuckRefreshingMessage => '配置文件状态正在更改——如果卡住，请手动将SIM卡重新插入。';

  @override
  String get cardNeedsReplugTitle => '请重新插拔 SIM 卡';

  @override
  String get cardNeedsReplugMessage => '目前无法管理此卡。请取出卡片并重新插入，然后重试。';

  @override
  String get activationCodeTitle => '您的激活码';

  @override
  String get activationCodeSubtitle => '运营商会提供二维码或激活码，使用您手上的那一种即可。';

  @override
  String get fullActivationCodeLabel => '激活码';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => '从剪贴板粘贴';

  @override
  String get selectFromGalleryTooltip => '从相册选择';

  @override
  String get scanQrCodeTooltip => '扫描二维码';

  @override
  String get smdpAddressLabel => 'SM-DP+ 地址';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => '匹配 ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'SM-DP+ OID';

  @override
  String get confirmationCodeLabel => '确认码';

  @override
  String get confirmationCodeHint => '输入确认码';

  @override
  String get continueButton => '继续';

  @override
  String get invalidLpaClipboard => '复制的文本中没有激活码。激活码以 LPA:1\$ 开头。';

  @override
  String get invalidFqdnFormat => '请输入服务器名称，例如 smdp.io';

  @override
  String get invalidMatchingIdChars => '匹配 ID 包含非法字符';

  @override
  String get invalidOidFormat => 'OID 格式无效 (例如 1.2.840...)';

  @override
  String get activationCodeRequired => '请先输入激活码';

  @override
  String get invalidLpaFormatGeneric => '这不是 eSIM 激活码。激活码以 LPA:1\$ 开头。';

  @override
  String get smdpAddressRequired => '必须输入 SM-DP+ 地址';

  @override
  String get loadingNotifications => '正在加载通知...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle => '实验性功能；需要兼容的外置读卡器';

  @override
  String get vowifiDisclaimerTitle => '启用实验性 VoWiFi？';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi 为实验性功能。它会直接与您的移动网络运营商通信，且仅支持兼容原始 APDU 的外置 SIM/eSIM 读卡器。运营商与读卡器的兼容性可能有所不同。';

  @override
  String get vowifiAutoRenewTitle => '自动刷新会话';

  @override
  String get vowifiAutoRenewSubtitle => '在剩余时间少于10%时续订会话，必要时切换配置文件并进行身份验证。';

  @override
  String get vowifiAutoRenewEnabled => '已启用自动续订';

  @override
  String get vowifiAutoRenewDue => '续订到期（剩余<10%）';

  @override
  String get processing => '处理中...';

  @override
  String get analyzingImage => '正在分析图片...';

  @override
  String get noQrFoundInImage => '图片中未找到二维码';

  @override
  String get invalidAcInImage => '图片中包含无效的激活码';

  @override
  String get invalidAcFormatDetailed => '激活码格式无效。必须以 LPA:1\$ 开头...';

  @override
  String get downloadProfileTitle => '添加 eSIM';

  @override
  String get connectingToEuicc => '正在连接卡片...';

  @override
  String get gettingChallenge => '正在读取卡片...';

  @override
  String get authenticatingWithSmdp => '正在联系运营商...';

  @override
  String get verifyingSignatures => '正在验证运营商身份...';

  @override
  String get retrievingMetadata => '正在查找您的 eSIM...';

  @override
  String get preparingDownload => '正在准备下载...';

  @override
  String get preparingEuicc => '正在准备卡片...';

  @override
  String get fetchingProfilePackage => '正在下载 eSIM...';

  @override
  String installing(Object sent, Object total) {
    return '正在安装，请保持卡片连接。\n$sent / $total 字节';
  }

  @override
  String get finalizing => '正在完成...';

  @override
  String get profileInstalledSuccessfully => '配置文件安装成功！';

  @override
  String get provider => '运营商';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => '存储';

  @override
  String get free => '剩余';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => '导出证书';

  @override
  String get euiccCert => 'eUICC 证书';

  @override
  String get eumCert => 'EUM 证书';

  @override
  String get enterConfirmationCode => '请输入运营商要求的确认码';

  @override
  String get confirmationCodeRequired => '确认码是必填项';

  @override
  String get download => '下载';

  @override
  String get installationSuccessful => 'eSIM 已添加';

  @override
  String get installationSuccessMessage => 'eSIM 已在您的卡片上。启用后即可使用。';

  @override
  String get consumed => '已用';

  @override
  String get enableProfileNow => '立即启用';

  @override
  String get done => '完成';

  @override
  String get profileEnabledSuccessfully => '配置文件启用成功';

  @override
  String get enterNewProfileName => '输入该配置文件的新名称，以便您更轻松地识别它。';

  @override
  String get profileName => '配置文件名称';

  @override
  String get profileNameHint => '例如：工作出差';

  @override
  String get profileRenamedSuccessfully => '配置文件重命名成功';

  @override
  String get downloadFailed => 'eSIM 未添加';

  @override
  String get tryAgain => '重试';

  @override
  String get savedSuccessfully => '保存成功';

  @override
  String get saveCertificate => '保存证书';

  @override
  String get searchingForReaders => '正在搜索读卡器...';

  @override
  String get initializationError => '初始化错误';

  @override
  String get noReadersFound => '未找到读取器';

  @override
  String get noReadersFoundMessage => '插入兼容的读取器或扫描蓝牙设备以管理您的 eSIM 配置。';

  @override
  String get scanBle => '扫描蓝牙';

  @override
  String get reminderDetails => '提醒详情';

  @override
  String get profileNotFound => '未找到配置';

  @override
  String get resending => '正在重发...';

  @override
  String get noAddressInNotification => '通知数据中没有地址';

  @override
  String get sentSuccessfully => '发送成功';

  @override
  String get sendFailed => '发送失败';

  @override
  String get copiedCurl => 'cURL 命令已复制到剪贴板';

  @override
  String get noAddressToExport => '没有要导出的地址';

  @override
  String get noHistoryAvailable => '没有历史记录';

  @override
  String get searchByIccid => '搜索 ICCID...';

  @override
  String get resendNotification => '重发通知';

  @override
  String get exportAsCurl => '导出为 cURL';

  @override
  String get viewDetails => '查看详情';

  @override
  String get deleteEntry => '删除条目';

  @override
  String activeReminders(int count) {
    return '$count 个活动的提醒';
  }

  @override
  String get noScheduledReminders => '没有已安排的提醒';

  @override
  String get remindersAppearWhen => '当您为配置添加日期标签时，提醒会出现在这里。';

  @override
  String activeTagsCount(int count) {
    return '所有配置中共 $count 个活动标签';
  }

  @override
  String get searchTagsOrProfiles => '搜索标签或配置...';

  @override
  String get noTagsFound => '未找到标签';

  @override
  String get addTagsFromProfileMenu => '从配置编辑菜单添加标签即可在此处查看。';

  @override
  String get expired => '已过期';

  @override
  String daysLeft(int count) {
    return '剩余 $count 天';
  }

  @override
  String hoursLeft(int count) {
    return '剩余 $count 小时';
  }

  @override
  String get expiresSoon => '即将过期';

  @override
  String get soon => '即将';

  @override
  String get activeTags => '有效标签';

  @override
  String get addNewTag => '添加新标签';

  @override
  String get noTagsAssigned => '此配置未分配标签';

  @override
  String get textTagHint => '文本标签 (如: 工作, 旅行)';

  @override
  String get addDateExpiryTag => '添加日期/到期标签';

  @override
  String get addNoteOptional => '添加备注 (可选)';

  @override
  String get add => '添加';

  @override
  String get noteHint => '如: 到期时间, 10GB 等';

  @override
  String get invalidHexString => '无效的十六进制字符串';

  @override
  String get resetToDefaults => '重置为默认值';

  @override
  String get resetToDefaultsSuccess => '已重置为默认值';

  @override
  String get addAidHex => '添加 AID (十六进制)';

  @override
  String get manageAutoNotif => '管理自动通知处理';

  @override
  String get automaticProcessing => '自动处理';

  @override
  String get notifProcessingInfo =>
      '处理通知有助于同步 eUICC 与 SM-DP+ 服务器（运营商）。删除已发送的通知可保持卡片存储空间整洁。';

  @override
  String get enabling => '启用时';

  @override
  String get afterEnabling => '启用配置后';

  @override
  String get disabling => '禁用时';

  @override
  String get afterDisabling => '禁用配置后';

  @override
  String get installation => '安装时';

  @override
  String get afterDownload => '下载配置后';

  @override
  String get deletion => '删除时';

  @override
  String get afterDeletion => '删除配置后';

  @override
  String get autoSend => '自动发送';

  @override
  String get autoSendSubtitle => '自动发送到服务器';

  @override
  String get autoRemove => '自动删除';

  @override
  String get autoRemoveSubtitle => '发送后从卡片中删除';

  @override
  String get removeWithoutSending => '不发送直接删除';

  @override
  String get removeWithoutSendingSubtitle => '谨慎使用：服务器不会收到通知';

  @override
  String get permissionsActive => '权限已激活';

  @override
  String get permissionsRequired => '需要权限';

  @override
  String get appCanSendNotif => '应用可以发送系统通知';

  @override
  String get requiredForReminders => '提醒警报需要此权限';

  @override
  String get unsupportedPlatformCheck => '此平台不支持权限检查。请进行手动测试。';

  @override
  String get couldNotVerifyStatus => '无法验证状态。请手动检查设置。';

  @override
  String get testNotificationTitle => '测试通知';

  @override
  String get seconds => '秒';

  @override
  String get startTest => '开始测试';

  @override
  String get sendingNotif => '正在发送...';

  @override
  String get hostIpLabel => '主机名 / IP';

  @override
  String get portLabel => '端口';

  @override
  String get passwordOptionalLabel => '密码（可选）';

  @override
  String get configuredServers => '已配置的服务器';

  @override
  String get secureHttps => '安全 (HTTPS)';

  @override
  String get insecureHttp => '不安全 (HTTP)';

  @override
  String get urlCopied => 'URL 已复制';

  @override
  String get serverAddedSuccessfully => '服务器添加成功';

  @override
  String get authFailedCheckPassword => '身份验证失败。请检查密码。';

  @override
  String get addNewServer => '添加新服务器';

  @override
  String get autoLoadRemotes => '自动加载远程设备';

  @override
  String get autoLoadRemotesSubtitle => '应用启动时自动连接到已配置的服务器';

  @override
  String get getRemoCardGitHub => '从 GitHub 获取 RemoCard';

  @override
  String get instructions => '说明：';

  @override
  String get instruction1 => '1. 在您的安卓设备上安装 RemoCard 应用。';

  @override
  String get instruction2 => '2. 在每个 RemoCard 应用中启动服务器。';

  @override
  String get instruction3 => '3. 在此处输入 IP 地址。';

  @override
  String get instruction4 => '4. 所有远程 SIM 插槽将出现在设备列表中。';

  @override
  String get appLogsCopied => '日志已复制到剪贴板';

  @override
  String get aramInfoTitle => 'ARA-M 信息';

  @override
  String get aramInfoSubtitle => '访问规则小应用详情';

  @override
  String get whatIsAram => '什么是 ARA-M？';

  @override
  String get aramDescription =>
      '访问规则小应用 (ARA-M) 是 eUICC (eSIM) 和 SIM 卡上的一种机制，它定义了哪些应用程序被允许管理配置或执行低级操作。如果应用的哈希值不在卡片的 ARA-M 允许列表中，安卓系统将阻止访问，导致“访问被拒绝”错误。';

  @override
  String get appCertHashes => '应用证书哈希';

  @override
  String get aramHashInstruction =>
      '为了向此应用授予访问权限，您可能需要将以下 SHA-1 证书哈希添加到卡片的 ARA-M 规则中。此哈希值对您当前应用构建的证书是唯一的。';

  @override
  String get aramSigningHistoryInstruction =>
      '为兼容不同的 Android 版本，请将下方所有 SHA-1 证书哈希添加到卡片的 ARA-M 规则中。应用签名密钥升级后，不同的 Android 版本可能会校验已验证签名历史中的不同证书。';

  @override
  String get certSha1Hash => '证书 SHA-1 哈希';

  @override
  String get unavailable => '不可用';

  @override
  String get troubleshooting => '故障排除';

  @override
  String get troubleStep1 => '确保您使用了正确的读卡器。';

  @override
  String get troubleStep2 => '如果使用实体卡，请检查它是测试卡还是生产卡（生产卡通常锁定 ARA-M）。';

  @override
  String get troubleStep3 => '上述哈希值取决于您使用的是应用的调试版、正式版还是特权 (Magisk) 版。';

  @override
  String get troubleStep4 => '考虑使用可以绕过某些安卓 API 限制的特权 (Magisk) 构建版。';

  @override
  String get hashCopied => '哈希已复制到剪贴板';

  @override
  String get aidCopied => 'AID 已复制到剪贴板';

  @override
  String get lastSeen => '最后出现';

  @override
  String get unknownProvider => '未知运营商';

  @override
  String get unknownProfile => '未知配置';

  @override
  String get tags => '标签';

  @override
  String get noTags => '无标签';

  @override
  String records(int count) {
    return '$count 条记录';
  }

  @override
  String get bytes => '字节';

  @override
  String get responseCode => '响应代码';

  @override
  String get responseBody => '响应体';

  @override
  String get type => '类型';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个配置',
      one: '1 个配置',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'ISD-R AID';

  @override
  String get configureDefaultAids => '配置默认应用 ID';

  @override
  String get addAidHexHint => '添加 AID (十六进制)';

  @override
  String get notificationProcessing => '通知设置';

  @override
  String get manageAutoNotification => '管理自动通知处理';

  @override
  String get notificationProcessingHelp =>
      '处理通知有助于您的 eUICC 与 SM-DP+ 服务器（运营商）之间的同步。删除已发送的通知可以保持卡存储清洁。';

  @override
  String get notificationProcessingTimings => '处理时机';

  @override
  String get notificationProcessingTimingsHelp =>
      '选择自动处理通知的时机。部分涉及安全的关键时机仅在启用开发者模式后才能关闭。';

  @override
  String get afterEnablingProfile => '启用配置后';

  @override
  String get afterDisablingProfile => '禁用配置后';

  @override
  String get afterProfileDownload => '下载配置后';

  @override
  String get afterProfileDeletion => '删除配置后';

  @override
  String get initialLoad => '初次加载';

  @override
  String get processNotificationsOnInitialLoad => '配置加载完成后处理通知';

  @override
  String get afterSwitchingProfile => '切换配置后';

  @override
  String get processNotificationsAfterSwitchingProfile => '启用或禁用配置后处理通知';

  @override
  String get beforeProfileDownload => '下载配置前';

  @override
  String get processNotificationsBeforeProfileDownload => '开始下载配置前处理通知';

  @override
  String get afterProfileInstalled => '配置安装后';

  @override
  String get processNotificationsAfterProfileInstalled => '配置安装完成后处理通知';

  @override
  String get processNotificationsAfterProfileDeletion => '删除配置后处理通知';

  @override
  String get developerModeRequiredToDisableTiming => '启用开发者模式后才能关闭此时机。';

  @override
  String get sendToServerAutomatically => '自动发送到服务器';

  @override
  String get removeFromCardAfterSending => '发送后从卡中删除';

  @override
  String get removeWithoutSendingCaution => '请谨慎使用：服务器将不会收到通知';

  @override
  String get reminderSettings => '提醒设置';

  @override
  String get appCanSendNotifications => '应用可以发送系统通知';

  @override
  String get requiredForReminderAlerts => '接收提醒通知所需';

  @override
  String get enable => '启用';

  @override
  String get permissionCheckNotSupported => '此平台不支持权限检查。请进行手动测试。';

  @override
  String get testNotification => '测试通知';

  @override
  String get notificationsDisabledMessage => '通知已禁用。请在系统设置中启用它们以接收提醒。';

  @override
  String get openSettings => '打开设置';

  @override
  String get applicationLogs => '应用日志';

  @override
  String get refreshReload => '刷新/重新加载';

  @override
  String get toggleAutoScroll => '切换自动滚动';

  @override
  String get refreshDevices => '刷新设备';

  @override
  String get scanBluetooth => '扫描蓝牙';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => '连接失败';

  @override
  String get downloadRemoCard => '下载 RemoCard';

  @override
  String get remoCardAndroidApp => 'Android 远程控制器应用';

  @override
  String get resentSuccessfully => '重发成功';

  @override
  String get resendFailed => '重发失败';

  @override
  String get eid => 'EID';

  @override
  String get seq => '序列号';

  @override
  String get date => '日期';

  @override
  String errorWithDetails(String error) {
    return '错误: $error';
  }

  @override
  String exportFailed(String error) {
    return '导出失败: $error';
  }

  @override
  String get sasAccreditation => 'SAS 认证';

  @override
  String get firmwareVersion => '固件版本';

  @override
  String get beeSimFirmwareAction => '更新 BeeSIM 固件';

  @override
  String get beeSimFirmwareTitle => 'BeeSIM 固件更新';

  @override
  String get beeSimFirmwareWarning =>
      'BeeSIM 有可用的固件更新。更新完成前请保持卡片供电、蓝牙连接以及应用处于打开状态。中断更新可能导致卡片暂时无法使用。';

  @override
  String get beeSimFirmwareConfirm => '更新固件';

  @override
  String get platformSupport => '平台支持';

  @override
  String get rspVersion => 'RSP 版本';

  @override
  String get bppVersion => 'BPP 版本';

  @override
  String get gpVersion => 'GlobalPlatform 版本';

  @override
  String get certInfrastructure => '证书基础结构';

  @override
  String get configuredAddresses => '已配置的地址';

  @override
  String get defaultSmdpAddress => '默认 SM-DP+';

  @override
  String get rootDsAddress => '根 SM-DS';

  @override
  String get euiccSignCi => 'eUICC 签名 CI';

  @override
  String get euiccVerifyCi => 'eUICC 验证 CI';

  @override
  String get none => '无';

  @override
  String keysCount(int count) {
    return '$count 个密钥';
  }

  @override
  String get state => '状态';

  @override
  String get profileClass => '类别';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'eUICC 规格';

  @override
  String get sending => '正在发送...';

  @override
  String get failedToSaveTags => '保存标签失败';

  @override
  String get note => '备注';

  @override
  String get notificationDetails => '通知详情';

  @override
  String get unknown => '未知';

  @override
  String get status => '状态';

  @override
  String get sent => '已发送';

  @override
  String get pending => '待处理';

  @override
  String get notifTypeInstall => '安装';

  @override
  String get notifTypeDelete => '删除';

  @override
  String get notifTypeEnable => '启用';

  @override
  String get notifTypeDisable => '禁用';

  @override
  String get notifTypeRpmEnable => 'RPM 启用';

  @override
  String get notifTypeRpmDisable => 'RPM 禁用';

  @override
  String get notifTypeRpmDelete => 'RPM 删除';

  @override
  String get notifTypeLoadRpm => '加载 RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return '您确定要删除通知 #$seq 吗？';
  }

  @override
  String get notificationRemoved => '通知已移除';

  @override
  String failedToRemove(String error) {
    return '移除失败: $error';
  }

  @override
  String get curlCopied => 'cURL 命令已提取到剪贴板';

  @override
  String failedToGenerateCurl(String error) {
    return '生成 cURL 失败: $error';
  }

  @override
  String get noNotificationAddress => '无可用通知地址';

  @override
  String get sendingNotification => '正在发送通知...';

  @override
  String get notifSentSuccessfully => '通知发送成功';

  @override
  String get failedToSendNotification => '发送通知失败';

  @override
  String errorSendingNotification(String error) {
    return '发送通知时出错: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count 条待处理';
  }

  @override
  String get currentReader => '当前读取器';

  @override
  String get errorLoadingNotifications => '加载通知时出错';

  @override
  String get allCaughtUp => '您已处理完所有内容';

  @override
  String get sequence => '序列号';

  @override
  String get operation => '操作';

  @override
  String get profileNameLabel => '配置名称';

  @override
  String get failedToSend => '发送失败';

  @override
  String get onCard => '卡内';

  @override
  String get sendNotification => '发送通知';

  @override
  String get deleteNotification => '删除通知';

  @override
  String get noNotifications => '无通知';

  @override
  String get batchDownloadTitle => '批量下载';

  @override
  String get batchDownloadHint => '在此粘贴多个 LPA 代码（每行一个，最多 20 个）';

  @override
  String foundLpaCodes(int count) {
    return '找到 $count 个 LPA 代码';
  }

  @override
  String get startBatch => '开始批量任务';

  @override
  String get noLpaCodesFound => '未找到有效的 LPA 代码';

  @override
  String get insufficientSpaceStoppingBatch => '空间不足。正在停止批量下载。';

  @override
  String get exportCsv => '导出为 CSV';

  @override
  String get exportedSuccessfully => '导出成功';

  @override
  String get exportResults => '导出结果';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => '确认码';

  @override
  String get size => '大小';

  @override
  String get message => '内容';

  @override
  String get remainingSpace => '剩余空间';

  @override
  String get stopBatch => '停止批量';

  @override
  String get stopping => '正在停止...';

  @override
  String get remove => '移除';

  @override
  String get updateAvailable => '发现更新';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return '$appName 的新版本已发布 (v$version b$build)。现在更新吗？';
  }

  @override
  String get updateAction => '更新';

  @override
  String get later => '稍后';

  @override
  String get changelog => '更新日志';

  @override
  String get sortBy => '排序方式';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => '国家/地区';

  @override
  String get sortAscending => '升序';

  @override
  String get sortDescending => '降序';

  @override
  String get searchProfiles => '搜索配置...';

  @override
  String get noProfilesMatch => '没有符合搜索条件的配置。';

  @override
  String get sortDefault => '默认';

  @override
  String get sortNickname => '昵称';

  @override
  String get showProfileSearch => '显示配置搜索';

  @override
  String get showProfileSearchSubtitle => '在配置列表中显示搜索和排序栏';

  @override
  String get noReaderFound => '未找到读取器。请连接您的 eUICC 适配器。';

  @override
  String get readyToInstallProfile => '准备安装配置。';

  @override
  String get downloadHere => '在此下载';

  @override
  String get manage => '管理';

  @override
  String get buyCard => '卡片';

  @override
  String get buyData => '数据';

  @override
  String get selectDevice => '选择设备';

  @override
  String get selectReaderTitle => '选择卡片';

  @override
  String get authorizeSigning => '授权签名';

  @override
  String get signingDescription => '网站正在请求您的 eUICC 进行安全签名。';

  @override
  String get smdpAddress => 'SM-DP+ 地址';

  @override
  String get sign => '签名';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 配置文件已安装',
      one: '已安装1个配置文件',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => '预估下载大小';

  @override
  String get phoneFormatInternationalOnly => '仅 E.164 国际格式';

  @override
  String get phoneFormatInternationalAndMobile => '国际与移动格式';

  @override
  String get phoneFormatInternationalAndAll => '国际与国内格式';

  @override
  String get phoneFormatOff => '关闭';

  @override
  String get settings_item_unit_b => '字节';

  @override
  String get settings_item_unit_kb => 'kB（1,000 字节）';

  @override
  String get settings_item_unit_kib => 'kiB（1,024 字节）';

  @override
  String get settings_item_unit_adaptive_si => 'B / kB 自适应';

  @override
  String get settings_item_unit_adaptive_bi => 'B / kiB 自适应';

  @override
  String get insufficientStorageWarning => '可用空间不足，安装可能会失败。';

  @override
  String get estimateProfileSize => '估计配置文件大小';

  @override
  String get estimateProfileSizeSubtitle => '在下载前估计配置文件元数据的大小';

  @override
  String get customize => '自定义';

  @override
  String get customizeDescription => '为您的写卡器指定新的 6 位十六进制名称和密码。';

  @override
  String get customizeSuccess => '写卡器已自定义。请重新配对设备。';

  @override
  String customizeFailed(String error) {
    return '自定义写卡器失败：$error';
  }

  @override
  String get defaultPasswordWillChangeTitle => '默认密码将被更改';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return '此设备正使用默认密码连接。重命名后密码将变为 $password。请在重新连接前保存该密码。';
  }

  @override
  String get savedBleDevices => '曾连接的 BLE 设备';

  @override
  String get savedBleDevicesSubtitle => '查看保存在本设备上的设备名称和密码';

  @override
  String get savedBleDevicesDescription => '每条记录都是本地保存的 NBLESim 密码，默认密码也会被保存。';

  @override
  String get noSavedBleDevices => '没有曾连接的 BLE 设备。';

  @override
  String get deviceName => '设备名称';

  @override
  String get success => '成功';

  @override
  String get devicePasswordHint => '6 个十六进制字符或密码字符串';

  @override
  String get sixHexChars => '6 个十六进制字符';

  @override
  String get database => '数据库';

  @override
  String exportSuccess(String path) {
    return '数据库已导出到: $path';
  }

  @override
  String get importDatabase => '导入数据库';

  @override
  String get importDatabaseSubtitle => '从另一个数据库文件合并行';

  @override
  String get importDatabaseDialogTitle => '选择要导入的数据库文件';

  @override
  String get importDatabaseTitle => '导入数据库';

  @override
  String get importDatabaseContent =>
      '这将把所选数据库中的行合并到您当前的数据库。使用相同键的现有行将被覆盖。是否继续？';

  @override
  String get import => '导入';

  @override
  String get importSuccess => '数据库导入成功';

  @override
  String importFailed(String error) {
    return '导出数据库失败: $error';
  }

  @override
  String get resetDatabase => '重置数据库';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle => '清除所有应用数据并重启';

  @override
  String get resetDatabaseTitle => '重置应用数据库';

  @override
  String get resetDatabaseContent => '这将完全删除所有本地存储的数据、配置和日志。应用程序将关闭。您确定要继续吗？';

  @override
  String get deleteDatabase => '删除数据库';

  @override
  String resetFailed(String error) {
    return '重置数据库失败: $error';
  }

  @override
  String get deviceImei => '设备 IMEI (TAC)';

  @override
  String get deviceImeiSubtitle => '用于配置下载';

  @override
  String get editDeviceImei => '编辑设备 IMEI';

  @override
  String get editDeviceImeiInfo => '请输入一个8位TAC, 或者一个15位IMEI。默认TAC： 35383741。';

  @override
  String get imeiDigits => 'IMEI (Digits)';

  @override
  String get importAction => '导入';

  @override
  String get transferTitle => '转移 eSIM';

  @override
  String get transferAction => '转移到此设备';

  @override
  String get transferCheckingEligibility => '正在检查资格…';

  @override
  String get transferReadingSource => '正在读取源 SIM 卡…';

  @override
  String get transferContactingCarrier => '正在联系运营商…';

  @override
  String get transferIneligibleReader =>
      '此配置无法在该读卡器上转移。此处无法访问源 SIM 卡的认证（EAP-AKA）。';

  @override
  String get transferNoEntitlement => '未找到该配置的运营商转移配置。您可以手动输入 entitlement 服务器。';

  @override
  String transferSourceCarrier(String carrier) {
    return '源运营商：$carrier';
  }

  @override
  String get transferConfirmTitle => '要转移此订阅吗？';

  @override
  String get transferConfirmBody =>
      '运营商会将此订阅重新签发到此 eUICC 上。作为转移的一部分，源配置可能会被删除。';

  @override
  String get transferStart => '开始转移';

  @override
  String get transferDownloadingProfile => '正在下载已转移的配置…';

  @override
  String get transferDeleteSourceTitle => '删除源配置';

  @override
  String transferDeleteSourceBody(String iccid) {
    return '运营商要求在激活前删除源配置 $iccid。现在删除吗？';
  }

  @override
  String get transferDeleteSourceConfirm => '删除并继续';

  @override
  String get transferUserInputSubmit => '提交';

  @override
  String get transferAccept => '接受';

  @override
  String get transferReject => '拒绝';

  @override
  String get transferPendingActivation => '运营商仍在激活此订阅，稍后即可完成；您可以关闭此页面，稍后再查看。';

  @override
  String get transferDismissed => '运营商已拒绝此次转移。';

  @override
  String get transferDelayedDownload =>
      '运营商将稍后下发该配置。安装完成后，请输入已安装的 ICCID 以结束流程。';

  @override
  String get transferInstalledIccid => '已安装的 ICCID';

  @override
  String get transferSuccess => '转移完成';

  @override
  String transferFailed(String error) {
    return '转移失败：$error';
  }

  @override
  String get transferManualServerTitle => 'Entitlement 服务器（高级）';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => '正在准备源配置…';

  @override
  String get transferSwitchSourceTitle => '先启用此配置？';

  @override
  String get transferSwitchSourceBody =>
      '转移前必须先启用此配置。在某些卡片上，配置启用后其访问规则会阻止此应用。如果发生这种情况，请通过 SIM 工具包切换回之前的配置以恢复访问。';

  @override
  String get transferSwitchSourceConfirm => '启用并继续';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return '启用此配置后，应用可能已失去对卡片的访问权限，因为其访问规则可能会阻止此应用。请通过 SIM 工具包切换回之前的配置，然后重新打开应用。\n\n$error';
  }

  @override
  String get transferClose => '关闭';

  @override
  String get transferContinue => '继续';

  @override
  String get transferSmdsDiscovering => '正在通过 SM-DS 发现配置…';

  @override
  String get transferSmdsNoProfiles => '未通过 SM-DS 发现待处理的配置。';

  @override
  String get transferSelectProfile => '选择要下载的配置';

  @override
  String get discoverProfiles => '查找等待此卡下载的 eSIM (SM-DS)';

  @override
  String get discoveringProfiles => '正在发现配置…';

  @override
  String get discoveryNoProfiles => '没有等待此卡下载的 eSIM。运营商可能向您提供了二维码或激活码。';

  @override
  String get transferSmdsServerTitle => 'SM-DS 服务器';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$address 上的 $eventId';
  }

  @override
  String get downloadBusyCannotLeave => '请等待当前操作完成。';

  @override
  String get qrtrReaderTitle => '高通调制解调器（QRTR）';

  @override
  String get qrtrReaderSubtitle => '高通的低级调制解调器协议 (需要 Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      '被此固件的 SELinux 策略阻止：通过 ADB 启动的 Shizuku 无法打开调制解调器总线。在此设备上使用 QRTR 需要以 root 启动 Shizuku。';

  @override
  String get voWifiCallHistory => '通话记录';

  @override
  String get voWifiRefreshCallHistory => '刷新通话记录';

  @override
  String get voWifiKeypad => '数字键盘';

  @override
  String get voWifiAllCalls => '所有通话';

  @override
  String get voWifiMissed => '未接';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry => '无法加载通话历史，下拉重试。';

  @override
  String get voWifiNoCallHistoryYet => '尚无通话记录';

  @override
  String get voWifiCompleted => '已完成';

  @override
  String get voWifiInCall => '通话中';

  @override
  String get voWifiFailed => '出问题了';

  @override
  String get voWifiDeclinedBusy => '已拒绝/正在忙线中';

  @override
  String get voWifiNotAnswered => '无解答';

  @override
  String get voWifiInterruptedFinalStateUnknown => '已中断 · 最终状态未知';

  @override
  String get voWifiConnecting => '正在连接';

  @override
  String get voWifiIncoming => '来电';

  @override
  String get voWifiOutgoing => '去电';

  @override
  String get voWifiUnknownCaller => '未知来电';

  @override
  String get voWifiDuration => '时长';

  @override
  String get voWifiUseNumberInDialer => '在拨号器中使用号码';

  @override
  String get voWifiFilterMessages => '筛选消息';

  @override
  String get voWifiAll => '全部';

  @override
  String get voWifiInbox => '收件箱';

  @override
  String get voWifiSent => '已发送';

  @override
  String get voWifiUnhideToSearch => '取消隐藏搜索';

  @override
  String get voWifiSearch => '搜索';

  @override
  String get voWifiNewMessage => '新消息';

  @override
  String get voWifiMessages => '消息';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry => '无法加载消息，下拉重试。';

  @override
  String get voWifiNoConversations => '没有对话';

  @override
  String get voWifiNoReceivedMessagesYet => '还没有收到消息';

  @override
  String get voWifiNoSentMessagesYet => '还没有发送消息';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      '请连接 Wi-Fi 通话并让应用保持在前台，以接收来电和短信。';

  @override
  String get voWifiMessageHidden => '消息已隐藏';

  @override
  String get voWifiYesterday => '昨天';

  @override
  String get voWifiConversations => '对话';

  @override
  String get voWifiReply => '回复';

  @override
  String get voWifiReceived => '已接收';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed => '已提交，未确认';

  @override
  String get voWifiSubmitting => '正在提交';

  @override
  String get voWifiRecents => '最近';

  @override
  String get voWifiCall => '呼叫';

  @override
  String get voWifiDeleteDigit => '删除一位';

  @override
  String get voWifiIdle => '空闲';

  @override
  String get voWifiCalling => '正在呼叫';

  @override
  String get voWifiRinging => '正在响铃';

  @override
  String get voWifiIncomingCall => '来电';

  @override
  String get voWifiEndingCall => '正在结束通话';

  @override
  String get voWifiCallEnded => '通话已结束';

  @override
  String get voWifiDeclined => '已拒绝';

  @override
  String get voWifiBusy => '忙线';

  @override
  String get voWifiSubmitted => '已提交';

  @override
  String get voWifiWiFiCalling => 'Wi-Fi 通话';

  @override
  String get voWifiDial => '拨号';

  @override
  String get voWifiBack => '返回';

  @override
  String get voWifiConnectionSettings => '连接设置';

  @override
  String get voWifiConnectionOverview => '连接总览';

  @override
  String get voWifiOverview => '总览';

  @override
  String get voWifiRecentCalls => '最近通话';

  @override
  String get voWifiIncomingOutgoingAndMissed => '来电、去电和未接';

  @override
  String get voWifiGroupedBySIMAndNumber => '按 SIM 和号码分组';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB CCID 智能卡读卡器';

  @override
  String get voWifiBluetoothSIMReader => '蓝牙 SIM 读卡器';

  @override
  String get voWifiMyNumber => '我的号码';

  @override
  String get voWifiCopied => '已复制';

  @override
  String get voWifiCopyMyNumber => '复制我的号码';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber => '运营商未提供电话号码';

  @override
  String get voWifiConnectionDetails => '连接详情';

  @override
  String get voWifiStoppingWiFiCalling => '正在停止 Wi-Fi 通话…';

  @override
  String get voWifiPleaseWait => '请稍候…';

  @override
  String get voWifiStopWiFiCalling => '停止 Wi-Fi 通话';

  @override
  String get voWifiConnect => '连接';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      '运营商设置将根据当前启用的 SIM 自动检测';

  @override
  String get voWifiEPDGHostOptional => 'ePDG 主机 (可选)';

  @override
  String get voWifiProxyURLOptional => '代理 URL (可选)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 是指此 iPhone 而不是您的 Mac。要在您的 Mac 上使用代理，请输入其局域网地址。';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (可选)';

  @override
  String get voWifiSipBridge => 'SIP 桥接';

  @override
  String get voWifiSipBridgeDescription => '通过您自己的 SIP 服务器拨打和接听此 SIM 的电话';

  @override
  String get voWifiSipServer => 'SIP 服务器';

  @override
  String get voWifiSipTransport => '传输方式';

  @override
  String get voWifiSipUserName => '用户名';

  @override
  String get voWifiSipAuthUserOptional => '认证名称 (可选)';

  @override
  String get voWifiSipPassword => '密码';

  @override
  String get voWifiSipForwardTo => '来电时振铃的分机 (可选)';

  @override
  String get voWifiSipAllowOutgoing => '允许 SIP 服务器使用此 SIM 拨出';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      '开启后，任何能在您的 SIP 服务器上拨打电话的人都可以使用此 SIM 拨打，费用由此 SIM 承担。不支持紧急呼叫。';

  @override
  String get voWifiSipBridgeNote =>
      '请保持应用打开并连接读卡器。屏幕将保持常亮；应用进入后台后，iOS 会停止桥接。此 iPhone 与 SIP 服务器之间的通话音频未加密。';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => '正在连接 SIP 服务器…';

  @override
  String get voWifiSipRegistered => '已连接到 SIP 服务器';

  @override
  String get voWifiSipCallBridged => '此通话正在您的 SIP 服务器上进行';

  @override
  String get voWifiSipServerInvalid => 'SIP 服务器必须是主机名或“主机:端口”';

  @override
  String get voWifiSipUserNameInvalid => 'SIP 用户名缺失或无效';

  @override
  String get voWifiSipForwardToInvalid => '要振铃的 SIP 分机无效';

  @override
  String get voWifiSipCredentialsRefused => 'SIP 服务器拒绝了用户名或密码';

  @override
  String get voWifiSipServerNotResolved => '无法解析 SIP 服务器名称';

  @override
  String get voWifiSipCertificateNotTrusted => 'SIP 服务器的证书不受信任';

  @override
  String get voWifiSipServerDidNotAnswer => 'SIP 服务器没有响应';

  @override
  String get voWifiSipCouldNotSavePassword => '无法保存 SIP 密码';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      '管理配置或更换读卡器之前，请先停止 Wi-Fi 通话。';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      '通话使用 iPhone 系统通话界面。读卡器短信与 Apple“信息”分开保存。应用进入后台或锁屏后，iOS 可能会暂停空闲连接。返回前台或切换网络时，会检查连接并在需要时重新连接；新的通话和短信会等待检查完成。强制退出会结束会话，重新打开后请手动连接。';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => '手机号码';

  @override
  String get voWifiCountryCodeAndNumber => '+ 国家/地区代码和数字';

  @override
  String get voWifiHideKeyboard => '隐藏键盘';

  @override
  String get voWifiCalls => '通话';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      '已准备好来电 · 系统接听器/拒绝';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls => '连接 Wi-Fi 通话以接听来电';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice => '无法在此设备上保存通话记录';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls => '来电、去电和未接来电';

  @override
  String get voWifiAllMessages => '全部信息';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere => '您最近的阅读消息将出现在这里。';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      '保存在此设备上。已提交的消息不代表已送达。';

  @override
  String get voWifiMessage => '消息';

  @override
  String get voWifiWriteAMessage => '输入消息…';

  @override
  String get voWifiSending => '正在发送…';

  @override
  String get voWifiSendSMS => '发送短信';

  @override
  String get voWifiTo => '收件人';

  @override
  String get voWifiFrom => '发件人';

  @override
  String get voWifiAudioConnected => '已连接音频';

  @override
  String get voWifiAnswer => '接听';

  @override
  String get voWifiDecline => '拒绝';

  @override
  String get voWifiHangUp => '挂断';

  @override
  String get voWifiReader => '读卡器';

  @override
  String get voWifiReady => '就绪';

  @override
  String get voWifiComplete => '已完成';

  @override
  String get voWifiFailed2 => '失败';

  @override
  String get voWifiInProgress => '进行中';

  @override
  String get voWifiWaiting => '等待中';

  @override
  String get voWifiWiFiCallingConnectionProgress => 'Wi-Fi 通话连接进度';

  @override
  String get voWifiCheckingConnection => '正在检查连接…';

  @override
  String get voWifiReadingTheActiveSIM => '正在读取当前启用的 SIM…';

  @override
  String get voWifiPreparingEPDGNetworkPath => '正在准备 ePDG 网络路径…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse => '正在等待 ePDG 首次响应…';

  @override
  String get voWifiWaitingForCarrierAuthentication => '正在等待运营商认证…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest => '正在响应运营商的身份请求…';

  @override
  String get voWifiProcessingSIMAKAAuthentication => '正在处理 SIM AKA 认证…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult => '正在等待运营商认证结果…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel => '正在确认已认证的隧道…';

  @override
  String get voWifiPreparingTheEncryptedTunnel => '正在准备加密隧道…';

  @override
  String get voWifiConnectingToTheCarrierEPDG => '正在连接运营商 ePDG…';

  @override
  String get voWifiRegisteringWithIMS => '正在注册 IMS…';

  @override
  String get voWifiIMSRegistered => 'IMS 已注册';

  @override
  String get voWifiWaitingForIMSRegistration => '正在等待 IMS 注册…';

  @override
  String get voWifiConnectionInterruptedRetrying => '连接中断，正在重试…';

  @override
  String get voWifiConnectionFailed => '连接失败';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground => '应用在后台时会话已停止';

  @override
  String get voWifiDisconnected => '已断开连接';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM => '可使用当前启用的 SIM 连接';

  @override
  String get voWifiShowSensitiveInformation => '显示敏感信息';

  @override
  String get voWifiHideSensitiveInformation => '隐藏敏感信息';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain => '无法完成操作。请重试。';

  @override
  String get voWifiSpeaker => '扬声器';

  @override
  String get voWifiMute => '静音';

  @override
  String get voWifiHideKeypad => '隐藏键盘';

  @override
  String get voWifiEndCall => '结束通话';

  @override
  String get voWifiDeleteRecords => '删除记录？';

  @override
  String get voWifiCancel => '取消';

  @override
  String get voWifiDelete => '删除';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain => '无法更新记录。请重试。';

  @override
  String get voWifiDone => '完成';

  @override
  String get voWifiEdit => '编辑';

  @override
  String get voWifiDeselectAll => '取消全选';

  @override
  String get voWifiSelectAll => '全选';

  @override
  String get voWifiDeleteSelected => '删除所选';

  @override
  String get voWifiRead => '已读';

  @override
  String voWifiDeleteRecordCount(int count) {
    return '要从此设备中删除所选的 $count 条记录吗？此操作无法撤销。';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '已选择 $count 条记录';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'IMEI 必须为 15 位数字';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI 必须为 15 位数字且校验位有效';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings => '无法保存 Wi-Fi 通话设置';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      '此版本不包含原生 Wi-Fi 通话引擎';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit 拒绝了该操作，因为应用需要 VoIP 后台模式。';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive => '已有正在进行的 Wi-Fi 通话会话';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling => '此读卡器不支持 Wi-Fi 通话';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      '启动 Wi-Fi 通话前，请先在“管理”中连接此读卡器';

  @override
  String get voWifiTheSIMReaderDisconnected => 'SIM 读卡器已断开连接';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI => '当前启用的 SIM 未提供 IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Wi-Fi 通话尚未就绪';

  @override
  String get voWifiIMSMessagingIsNotRegistered => 'IMS 消息尚未注册';

  @override
  String get voWifiSIMSessionChanged => 'SIM 会话已更改';

  @override
  String get voWifiSIMSessionHasEnded => 'SIM 会话已结束';

  @override
  String get voWifiSIMSessionWasCancelled => 'SIM 会话已取消。';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice => '无法在此设备上保存收到的短信';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall => '拨打电话需要麦克风权限。';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi => '打开应用以连接 VoWiFi。';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      '连接前请先停止当前的 VoWiFi 会话。';

  @override
  String get voWifiConnectionCancelled => '连接已取消。';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'SIM 读卡器在 30 秒内没有响应。';

  @override
  String get voWifiNewWiFiSMS => '新的 Wi-Fi 短信';

  @override
  String get voWifiOpenToReadYourMessage => '打开应用以阅读消息。';

  @override
  String get voWifiReaderInUse => 'Wi-Fi 通话正在使用读卡器。管理配置前请先停止。';

  @override
  String get voWifiCouldNotConfirmConnectionState => '无法确认当前连接状态';

  @override
  String get voWifiCannotCorrectSIMCommandLength => '无法修正 SIM 命令长度';

  @override
  String get voWifiIncompleteSIMResponse => 'SIM 响应不完整';

  @override
  String get voWifiInvalidSIMCommandBatch => '无效的 SIM 命令批次';

  @override
  String get voWifiInvalidSIMCommandBatchSize => '无效的 SIM 命令批次大小';

  @override
  String get voWifiInvalidSIMCommandEncoding => '无效的 SIM 命令编码';

  @override
  String get voWifiInvalidWiFiCallingResponse => '无效的 Wi-Fi 通话响应';

  @override
  String get voWifiInvalidIncomingSMSSegments => '无效的短信分段';

  @override
  String get voWifiSIMResponseExceedsSizeLimit => 'SIM 响应超出大小限制';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'SIM 读卡器未能重新连接。请重试。';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'SIM 读卡器已断开连接。请重新连接后再次尝试 Wi-Fi 通话。';

  @override
  String get voWifiTheNativeEngineReportedAnError => '原生引擎报告了错误';

  @override
  String get voWifiTooManySIMResponseContinuations => 'SIM 响应的后续数据过多';

  @override
  String get voWifiUnknownWiFiCallingCallback => '未知的 Wi-Fi 通话回调';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个活动会话',
      one: '1 个活动会话',
      zero: '没有活动会话',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => '全部断开';

  @override
  String get voWifiNoActiveSessions => '没有活动的 VoWiFi 会话';

  @override
  String get voWifiLoadSimFromDevicePage => '请在设备页面将 SIM 加载到 VoWiFi。';

  @override
  String get voWifiLoadCurrentSim => '将当前 SIM 加载到 VoWiFi';

  @override
  String get voWifiSessions => '会话';

  @override
  String get voWifiMessagesSubtitle => '此 SIM 的消息以及网络返回的送达状态。';

  @override
  String voWifiNoMessagesFor(String number) {
    return '没有 $number 的消息';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个号码',
      one: '1 个号码',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => '运营商服务短信';

  @override
  String get voWifiBinaryPayloadHidden => '二进制内容已隐藏';

  @override
  String get voWifiTapSenderToReply => '点按发件人即可回复';

  @override
  String get voWifiRecipient => '收件人';

  @override
  String voWifiRecipientFormat(String example) {
    return '请使用带 + 和国家代码的完整号码，例如 $example。';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return '请输入带 + 和国家代码的完整号码，例如 $example';
  }

  @override
  String get voWifiSelectSendingNumber => '选择发送所用的号码';

  @override
  String get voWifiSelectSendingNumberHint => '电话号码优先显示。';

  @override
  String get voWifiConnected => '已连接';

  @override
  String get voWifiRegistered => '已注册';

  @override
  String get voWifiError => '错误';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return '可通过 $reader 收发短信 · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => '网络已接受消息。';

  @override
  String get voWifiSubmissionFailed => '无法发送消息。';

  @override
  String get voWifiSubmitReportReceived => '已收到运营商提交报告。';

  @override
  String get voWifiUpdate => '更新';

  @override
  String get voWifiDeliveryUpdate => '送达状态';

  @override
  String voWifiToRecipient(String number) {
    return '发送至 $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'SIM 状态 $status';
  }

  @override
  String get adbBridgeTitle => '连接正在使用的电脑';

  @override
  String get adbBridgeSubtitle => '通过一次性 ADB 会话访问卡片，无需 root 或 Shizuku';

  @override
  String get adbBridgeDescription =>
      '打开到卡的通道需要系统信任的调用者，而应用程序不被信任。Shell 用户被信任，并且计算机可以通过 ADB 以 shell 身份启动辅助程序。\n\n在手机连接且开启 USB 调试的情况下，打开连接，复制命令，并在计时器运行时在计算机上执行。保持终端打开——关闭它会结束会话。重启或应用更新后重新连接。';

  @override
  String get adbBridgeStart => '开启动连接';

  @override
  String get adbBridgeRestart => '再次启动连接';

  @override
  String get adbBridgeDisconnect => '断开连接';

  @override
  String get adbBridgeCopy => '复制ADB命令';

  @override
  String get adbBridgeCopied => '命令已复制';

  @override
  String get adbBridgeConnected => '已连接';

  @override
  String get adbBridgeWaiting => '正在等待电脑响应…';

  @override
  String get adbBridgeDisconnected => '无连接';

  @override
  String adbBridgeWindow(int seconds) {
    return '请在 $seconds 秒内运行命令。';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (直接访问)';

  @override
  String get seHalReaderSubtitle => 'SIM卡和内置eSIM卡通过SE HAL (需要 Shizuku)';

  @override
  String get seHalAdvancedSettings => 'SE HAL高级设置';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot：借用通道 1';
  }

  @override
  String get seHalBorrowHint => '关闭时会打开新通道。仅当通道 1 已选择 ISD-R 时才打开此项。';

  @override
  String get seHalBorrowTitle => '借用通道 1？';

  @override
  String seHalBorrowWarning(int slot) {
    return '仅当 SIM$slot 的通道 1 当前已选择 ISD-R 时才打开；向其他应用发送命令可能产生不可预知的后果。更换卡片后请关闭。';
  }

  @override
  String get seHalBorrowConfirm => '借用';

  @override
  String get seHalDownloadTitle => 'SE HAL：实验性下载';

  @override
  String get seHalInstallWarning =>
      '这会安装配置文件并保留现有的。完成之前不要使用其他 LPA 或移移除SIM。如果失败了，检查配置文件列表之后，重新使用激活码。';

  @override
  String get seHalPreviewWarning => '预览与服务器和卡片的对话，但没有安装；安装前你再次确认。同时不要使用另一个LPA。';

  @override
  String get seHalAcceptInstall => '安装';

  @override
  String get seHalContinuePreview => '继续预览';

  @override
  String get seHalDownloadUnusedQr => '下载（仅未使用的二维码）';

  @override
  String get seHalReturnToEnable => '返回配置列表以启用';

  @override
  String get seHalSwitchTitle => 'SE HAL：启用配置文件';

  @override
  String get seHalDisableTitle => 'SE HAL：禁用配置文件';

  @override
  String get seHalEnableWarning =>
      '当前启用的配置文件将被禁用，连接可能会稍微下降。 如果结果不清楚，请重新启动设备，然后再重试。';

  @override
  String get seHalDisableWarning =>
      '通过此配置文件进行的调用和数据将停止。如果结果不清楚，请重新启动设备并再次尝试前检查。';

  @override
  String get seHalAcceptSwitch => '启用';

  @override
  String get seHalAcceptDisable => '禁用';

  @override
  String get seHalStateChanged => '配置文件状态已更改。如果连接不返回，请重启设备。';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL：$error 结果未知。在重试之前，请刷新以检查配置文件状态。';
  }

  @override
  String get seHalInstallNotVerified => 'SE HAL：无法确认安装。请在再次使用激活码之前检查配置文件列表。';

  @override
  String seHalDeleteUnknown(String error) {
    return '无法确认删除：$error 请刷新配置文件列表后检查。';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc 奖励';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc 门户';

  @override
  String get pluginEsimGgProfile => 'eSIM.gg 配置';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg 门户网站';

  @override
  String get pluginEsimGgWelcome => '欢迎来到 eSIM.gg 门户网站';

  @override
  String get pluginVisitWebsite => '访问网站';

  @override
  String get omapiEuiccDetectedTitle => '保持此 eUICC 可用';

  @override
  String get omapiEuiccSystemDisableWarning =>
      '在安卓系统设置禁用此 SIM 卡或eSIM 槽可能会阻止OMAPI 检测。请在此应用中启用或切换配置文件。 如果栏位已被禁用，在系统设置中重新启用并刷新阅读器列表。';

  @override
  String get deleteNotificationHistoryEntry => '删除本地历史条目';

  @override
  String get sendErrorReport => '发送报告';

  @override
  String get sendErrorReportTitle => '发送错误报告？';

  @override
  String get sendErrorReportMessage =>
      '这将错误、您的设备型号和应用程序最近的日志发送给开发者审核。 日志可以包含您的 eSIM EID 和个人资料 ICCID。';

  @override
  String errorReportSent(String reference) {
    return '报告已发送。参考：$reference';
  }

  @override
  String get errorReportFailed => '无法发送报告，请检查您的连接并重试。';

  @override
  String get linklanPasswordHint => '6 位卡密码 (默认：EID的最后六位)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      '切换配置时 SIM 重新加载，无法读取结果。切换可能已经生效；请先刷新配置列表再重试。';

  @override
  String get scanQrCodeButton => '扫描二维码';

  @override
  String get chooseQrPicture => '选择图片';

  @override
  String get pasteActivationCode => '粘贴激活码';

  @override
  String get enterServerDetails => '手动输入信息';

  @override
  String get notAnEsimCode => '该二维码不是 eSIM 二维码。请找到运营商提供的二维码。';

  @override
  String get clearServerOid => '移除服务器 ID';

  @override
  String get usePresetServer => '运营商说不需要激活码';

  @override
  String usePresetServerSubtitle(String server) {
    return '在此卡保存的服务器 $server 上查找 eSIM。';
  }

  @override
  String get restrictionsTitle => '此运营商设置的限制';

  @override
  String get restrictionCannotDisable => '此 eSIM 启用后将无法停用，您将不能在此卡上切换到其他 eSIM。';

  @override
  String get restrictionCannotDelete => '此 eSIM 无法从卡上删除。';

  @override
  String get restrictionsAccept => '我已了解，仍要添加此 eSIM';

  @override
  String get restrictionsAcceptFirst => '请先接受运营商的限制';

  @override
  String get restrictionsNotAllowed =>
      '此 eSIM 带有限制，而您的卡片不允许该运营商设置这些限制，因此无法安装。请向运营商索取不带限制的 eSIM。';

  @override
  String get serverIdentityMismatch => '响应的服务器与激活码中的服务器不一致。未下载任何内容。请向运营商核实激活码。';

  @override
  String get downloadDeclined => '您未接受运营商的限制，因此未添加 eSIM。';

  @override
  String get technicalDetails => '技术详情';

  @override
  String get copyDetails => '复制详情';

  @override
  String get copiedToClipboardShort => '已复制';

  @override
  String get errorCodeRefused => '运营商未接受此激活码。它可能已被使用、已过期或输入有误。请向运营商索取新的激活码。';

  @override
  String get errorNothingWaiting => '该服务器上没有等待此卡下载的 eSIM。请向运营商索取二维码或激活码。';

  @override
  String get errorWrongCard => '此 eSIM 是为另一张卡预留的。请让运营商为这张卡签发。';

  @override
  String get errorConfirmationCodeWrong => '确认码错误。请向运营商核实后重试。';

  @override
  String get errorTooManyTries => '此激活码尝试次数过多，已失效。请向运营商索取新的激活码。';

  @override
  String get errorCodeExpired => '此激活码已过期。请向运营商索取新的激活码。';

  @override
  String get errorNotReleased => '运营商尚未发布此 eSIM。请稍后重试或联系运营商。';

  @override
  String get errorCardNotAccepted => '运营商不接受此类卡片。请询问其是否支持可插拔 eSIM 卡。';

  @override
  String get errorProviderRefused => '运营商的服务器拒绝了请求。请稍后重试或联系运营商。';

  @override
  String get errorProviderUnreachable => '无法连接运营商的服务器。请检查网络连接后重试。';

  @override
  String get errorCardFull => '卡片空间不足。请删除不再需要的 eSIM，然后重试。';

  @override
  String get errorAlreadyInstalled => '此 eSIM 已在卡片上。';

  @override
  String get errorInstallInterrupted => '安装已中断。请保持卡片连接并重试。';

  @override
  String get errorSomethingWrong => '出了点问题。请重试。';

  @override
  String get networkCode => '网络代码';

  @override
  String get cardInformation => '卡片信息';

  @override
  String get noCardReplugHint => '如果更换卡片后未能识别，请拔下读卡器并重新插入。';

  @override
  String profileSwitchLabel(String name) {
    return '$name，启用或停用';
  }

  @override
  String get identifiersShowAll => '全部显示';

  @override
  String get identifiersMask => '按设置遮盖';

  @override
  String get identifiersHideAll => '全部隐藏';

  @override
  String get redactionTitle => '信息遮盖';

  @override
  String get redactionSubtitle => '控制应用在屏幕上显示的内容';

  @override
  String get redactionIdentifiers => '标识符';

  @override
  String redactionFirst(int count) {
    return '前 $count 位';
  }

  @override
  String redactionMiddle(int count) {
    return '中间 $count 位';
  }

  @override
  String redactionLast(int count) {
    return '后 $count 位';
  }

  @override
  String get redactionProfileContent => '配置内容';

  @override
  String get redactionFakeProfile => '虚拟配置';

  @override
  String get redactionUseFakeProfile => '使用虚拟的本地配置';

  @override
  String get redactionNone => '不遮盖';

  @override
  String get redactionNickname => '昵称';

  @override
  String get redactionPhoneNumbers => '遮盖电话号码';

  @override
  String get redactionHideNickname => '不显示昵称';

  @override
  String get redactionCarrier => '遮盖运营商';

  @override
  String get redactionCountryOnly => '仅显示国家/地区';

  @override
  String get redactionTags => '标签';

  @override
  String get redactionHideTags => '隐藏标签';

  @override
  String get redactionIcon => '图标';

  @override
  String get redactionHideIcon => '隐藏图标';

  @override
  String get redactionRandomIcon => '使用随机图标';

  @override
  String get cloudSubtitle => '帮助改进兼容性和大小预测';

  @override
  String get cloudStatistics => '统计信息收集';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud 会收集匿名的安装统计信息，以便更准确地预测配置大小和兼容性问题。仅收集安装数据，不含个人信息。关闭后将无法使用大小预测。';

  @override
  String get cloudEnable => '启用 Nekoko Cloud';

  @override
  String get cloudEnableSubtitle => '为改进数据库作出贡献';

  @override
  String get cloudEstimateSize => '估算配置大小';

  @override
  String get cloudEstimateSizeSubtitle => '预测已安装配置的存储占用';

  @override
  String get clearIconCache => '清除图标缓存';

  @override
  String get clearIconCacheSubtitle => '移除所有已缓存的运营商图标';

  @override
  String get clearIconCacheConfirmation => '将移除所有已缓存的运营商图标，需要时会重新下载。';

  @override
  String get clearAction => '清除';

  @override
  String get iconCacheCleared => '图标缓存已清除';

  @override
  String iconCacheClearFailed(String error) {
    return '无法清除图标缓存：$error';
  }

  @override
  String get notificationPermission => '通知权限';

  @override
  String get defaultPasswordSaved => '默认密码已保存';

  @override
  String get databaseFileNotFound => '未找到数据库文件。';

  @override
  String get databaseFolderNotFound => '未找到数据库文件夹。';

  @override
  String databaseFolderOpenFailed(String error) {
    return '无法打开数据库文件夹：$error';
  }

  @override
  String tagsLoadFailed(String error) {
    return '无法加载标签：$error';
  }

  @override
  String get toggleTorch => '打开或关闭照明灯';

  @override
  String get resetToDefault => '恢复默认值';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get deleteReminder => '删除提醒';

  @override
  String get readerWebBluetooth => '通过浏览器';

  @override
  String get readerBluetooth => '无线读卡器';

  @override
  String get readerUsbConnect => '连接 USB 读卡器';

  @override
  String get readerUsbConnectSubtitle => '通过浏览器（SCRP 读卡器）';

  @override
  String get readerExtensionSubtitle => '适用于其他 USB 读卡器';

  @override
  String get readerRemoteSubtitle => '其他设备上的读卡器';

  @override
  String get errorBluetoothLost => '蓝牙读卡器没有响应。请打开它并放在附近，然后重试。';

  @override
  String get copyAddress => '复制地址';

  @override
  String get showOrHidePassword => '显示或隐藏密码';

  @override
  String get addAidTooltip => '添加 AID';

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

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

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
  String get addBluetoothReader => '新增藍牙讀卡機';

  @override
  String get bluetoothSetupFailed => '無法設定藍牙讀卡機。請確認藍牙已開啟且讀卡機在附近，然後再試一次。';

  @override
  String get settingsTitle => '設定';

  @override
  String get displaySettings => '顯示設定';

  @override
  String get appearance => '外觀';

  @override
  String get appearanceSubtitle => '自定義主題、布局和顯示偏好';

  @override
  String get darkMode => '深色模式';

  @override
  String get themeStyle => '主題樣式';

  @override
  String get themeStyleSubtitle => '在自定義和 MD3 樣式之間選擇';

  @override
  String get customDesign => 'Nekoko 樣式';

  @override
  String get stockMD3 => '原生 MD3';

  @override
  String get waterfallLayout => '瀑布流布局';

  @override
  String get waterfallLayoutSubtitle => '在寬屏上使用磚塊式布局';

  @override
  String get system => '跟隨系統';

  @override
  String get light => '淺色';

  @override
  String get dark => '深色';

  @override
  String get language => '語言';

  @override
  String get systemLanguage => '系統語言';

  @override
  String get general => '一般';

  @override
  String get ui => '使用者介面';

  @override
  String get autoLoadProfiles => '自動載入設定檔';

  @override
  String get autoLoadProfilesSubtitle => '選擇讀卡機時自動載入卡片設定';

  @override
  String get loadProfileIcons => '載入設定檔圖示';

  @override
  String get loadProfileIconsSubtitle => '從eUICC讀取圖示（較慢）';

  @override
  String get useNekokoIcons => '使用 Nekoko Cloud 圖示';

  @override
  String get useNekokoIconsSubtitle => '從 Nekoko 獲取電信商圖示';

  @override
  String get forceDeviceDropdown => '強制從下拉選單選擇裝置';

  @override
  String get forceDeviceDropdownSubtitle => '始終使用下拉選單選擇裝置';

  @override
  String get sizeDisplayUnit => '容量顯示單位';

  @override
  String get sizeDisplayUnitSubtitle => '儲存容量的顯示格式';

  @override
  String get phoneFormat => '電話號碼格式';

  @override
  String get phoneFormatSubtitle => '顯示電話號碼的格式';

  @override
  String get notifications => '通知';

  @override
  String get notificationSettings => '通知設定';

  @override
  String get notificationSettingsSubtitle => '設定自動處理和清理';

  @override
  String get notificationHistory => '通知記錄';

  @override
  String get notificationHistorySubtitle => '搜尋、管理和重發已發送的通知';

  @override
  String get tagsAndReminders => '標籤與提醒';

  @override
  String get tagManager => '標籤管理';

  @override
  String get tagManagerSubtitle => '建立和編輯設定檔標籤';

  @override
  String get tagReminders => '標籤提醒';

  @override
  String get tagRemindersSubtitle => '基於日期標籤的排程通知';

  @override
  String get manageTagsAndReminders => '管理標籤與提醒';

  @override
  String get manageTagsAndRemindersSubtitle => '設定標籤、權限和測試警報';

  @override
  String get viewScheduledReminders => '檢視已排程的提醒';

  @override
  String get viewScheduledRemindersSubtitle => '管理即將到來的標籤通知';

  @override
  String get connectivity => '連線';

  @override
  String get remoteReaders => '遠端讀卡機';

  @override
  String get remoteReadersSubtitle => '配置 RemoCard 配件應用';

  @override
  String get enableBle => '藍牙連接器';

  @override
  String get enableBleSubtitle => '啟用掃描和連接藍牙讀卡器';

  @override
  String get enableCcid => 'USB CCID 連接器';

  @override
  String get enableCcidSubtitle => '啟用 USB 智能卡讀卡器 (CCID)';

  @override
  String get enableOmapi => 'OMAPI 連接器';

  @override
  String get enableOmapiSubtitle => '通過 OMAPI 啟用內建 eUICC 存取';

  @override
  String get enableTmapi => 'Telephony API 連接器';

  @override
  String get enableTmapiSubtitle => '通過 Telephony API API 啟用特權存取';

  @override
  String get readerTypes => '讀卡機類型';

  @override
  String get readerTypesSubtitle => '管理已啟用的讀卡機類型（CCID、藍牙、遠端等）';

  @override
  String get enabledReaderTypes => '已啟用的讀卡機類型';

  @override
  String get enabledReaderTypesSubtitle => '控制應用程式中可用的讀卡機類型';

  @override
  String get remoteReaderSettings => '遠端讀卡機設定';

  @override
  String get remoteReaderSettingsSubtitle => '設定遠端讀卡機伺服器和連線';

  @override
  String get ccidReaderTitle => 'CCID（USB/PC/SC）';

  @override
  String get ccidReaderSubtitle => 'USB智慧卡讀卡機和PC/SC裝置';

  @override
  String get phoenixReaderTitle => 'Phoenix 序列讀卡機';

  @override
  String get phoenixReaderSubtitle =>
      'COM 連接埠上的 RS-232 Phoenix/Smartmouse 讀卡機 (PL2303、CH340)';

  @override
  String get bluetoothReaderTitle => '藍牙';

  @override
  String get bluetoothReaderSubtitle => '藍牙LE智慧卡讀卡機和寫卡機';

  @override
  String get remoteReadersTitle => '遠端讀卡機';

  @override
  String get remoteReadersConnectorSubtitle => '網路連接的遠端智慧卡讀卡機';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle => '透過Open Mobile API的內建SIM卡槽';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle => '透過Telephony API的內建eSIM';

  @override
  String get remoteServerConfiguration => '遠端伺服器設定';

  @override
  String get remoteServerConfigurationSubtitle => '管理遠端讀卡機伺服器和連線設定';

  @override
  String get enableBrowser => '啟用瀏覽器';

  @override
  String get enableBrowserSubtitle => '在主畫面顯示商店、購買或幫助等額外標籤';

  @override
  String get transport => '傳輸';

  @override
  String get disableRefreshFlags => '禁用重新整理標誌';

  @override
  String get disableRefreshFlagsSubtitle => '不適用於外部讀卡機';

  @override
  String get apduMaxSegmentSize => 'APDU 最大分段大小';

  @override
  String get apduMaxSegmentSizeSubtitle => '每個 APDU 資料塊的最大大小';

  @override
  String get ensureSingleChannel => '確保單通道';

  @override
  String get ensureSingleChannelSubtitle => '在開啟新邏輯通道前關閉其他通道';

  @override
  String get analytics => '分析與雲端服務';

  @override
  String get nekokoCloud => 'Nekoko 雲';

  @override
  String get nekokoCloudSubtitle => '分析安裝數據以改進預測';

  @override
  String get developer => '開發者';

  @override
  String get developerMode => '開發者模式';

  @override
  String get developerModeSubtitle => '啟用進階偵錯功能';

  @override
  String get exportDatabase => '匯出資料庫';

  @override
  String get exportDatabaseSubtitle => '儲存本機資料庫副本';

  @override
  String get openDatabaseFolder => '開啟資料庫資料夾';

  @override
  String get openDatabaseFolderSubtitle => '開啟包含資料庫檔案的資料夾';

  @override
  String get decodeAsn1 => '解碼 ASN.1 記錄 (慢)';

  @override
  String get decodeAsn1Subtitle => '嚴重影響效能';

  @override
  String get viewAppLogs => '檢視應用程式記錄';

  @override
  String get viewAppLogsSubtitle => '檢視收集的應用程式記錄';

  @override
  String get about => '關於';

  @override
  String get version => '版本';

  @override
  String get build => '組建';

  @override
  String get checkUpdates => '檢查更新';

  @override
  String get checkUpdatesSubtitle => '啟動時自動檢查新版本';

  @override
  String get licenses => '開源許可';

  @override
  String get licensesSubtitle => '所使用的開源函式庫的許可資訊';

  @override
  String get noUpdatesFound => '找不到更新';

  @override
  String get profilesTitle => '設定檔列表';

  @override
  String get switchEstkSlot => '切換 eSTK 插槽';

  @override
  String get notificationsButton => '通知';

  @override
  String get downloadProfile => '新增 eSIM';

  @override
  String get reconnect => '重新連線';

  @override
  String get bluetoothNotConnected => '藍牙未連接';

  @override
  String get bluetoothNotConnectedSubtitle => '請確保藍牙已開啟且設備在附近。點擊連接以開始使用此設備。';

  @override
  String get bluetoothConnectionFailed => '藍牙連接失敗';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return '無法連接到藍牙設備。\n\n$error';
  }

  @override
  String get removeDevice => '移除設備';

  @override
  String get retryConnection => '連接';

  @override
  String get remoteConnectionFailed => '遠端讀卡機連線失敗';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return '確保遠端伺服器正在執行且可存取。\n\n$error';
  }

  @override
  String get errorBluetoothTimeout => '藍牙操作超時。請再試一次。';

  @override
  String get errorOmapiSecurity => '存取卡片遭拒。此卡片可能不允許本應用程式管理。';

  @override
  String get errorApplicationNotFound => '這似乎不是 eSIM 卡。一般 SIM 卡無法存放 eSIM。';

  @override
  String get changeSettings => '更改設定';

  @override
  String get connectCompatibleReader => '請連接您的 eSIM 卡';

  @override
  String get connectReaderMessageBle => '如果您有支援藍牙的 eUICC，也可以掃描藍牙裝置。';

  @override
  String get connectReaderMessageNoBle => '請確保您的 CCID 讀卡機已連接到電腦。';

  @override
  String get downloadSmartCardExtension => '下載智慧卡擴充功能';

  @override
  String get smartCardExtensionMessage => '此瀏覽器需要擴充功能才能存取 USB CCID 讀卡機。';

  @override
  String get scanForBluetooth => '掃描藍牙裝置';

  @override
  String get connectRemote => '連接遠端裝置';

  @override
  String get noCardDetected => '未偵測到卡片';

  @override
  String get noCardDetectedMessage => '在此插槽中未找到可用或活動的 eUICC。';

  @override
  String get noDataLoaded => '未連接';

  @override
  String get loadProfiles => '連接';

  @override
  String get disconnect => '斷開連接';

  @override
  String get disconnecting => '正在中斷連接...';

  @override
  String get profilesEmpty => '卡內無設定檔';

  @override
  String get profilesEmptyMessage => '此 eUICC 卡是空的。';

  @override
  String get renameProfile => '重命名設定檔';

  @override
  String get nickname => '暱稱';

  @override
  String get enterProfileNickname => '輸入設定檔暱稱';

  @override
  String get profileNicknameNote => '注意：標籤透過「標籤管理」選單單獨管理。';

  @override
  String get useProfileIcon => '使用設定檔圖示';

  @override
  String get useProfileIconSubtitle => 'eSIM 卡自帶圖示';

  @override
  String get removeCustomIcon => '移除自訂圖示';

  @override
  String get noRemoteIcon => '該電信商無遠端圖示';

  @override
  String get cancel => '取消';

  @override
  String get ok => '確定';

  @override
  String get save => '儲存';

  @override
  String get delete => '刪除';

  @override
  String get refresh => '重新整理';

  @override
  String get initializing => '正在初始化...';

  @override
  String get refreshingProfiles => '正在重新整理設定檔...';

  @override
  String get retrievingEid => '正在獲取 EID 和資訊...';

  @override
  String get updatingProfile => '正在更新設定檔...';

  @override
  String get manageIsdR => '管理 ISD-R AID';

  @override
  String get manageIsdRSubtitle => '設定 eUICC 的預設應用程式 ID';

  @override
  String get transportFailed => '傳輸失敗';

  @override
  String get remoteTransportFailedMessage =>
      '已連接到遠端伺服器，但命令執行失敗。這通常意味著遠端設備暫時忙碌或與卡片中斷連接。是否重試？';

  @override
  String get retry => '重試';

  @override
  String get scanningForReaders => '正在掃描讀卡機...';

  @override
  String get switchedEstkSlot => '已切換 eSTK 插槽';

  @override
  String get scanningForUnresponsiveDevices => '正在掃描無回應設備...';

  @override
  String get resettingConnection => '正在重設連接...';

  @override
  String get connectingToReader => '正在連接到讀卡機...';

  @override
  String get waitingForBluetooth => '正在等待藍牙開啟...';

  @override
  String get connectingOverBluetooth => '正在透過藍牙連線...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return '正在透過藍牙連線（第 $attempt 次，共 $total 次）...';
  }

  @override
  String get discoveringReaderServices => '正在尋找讀卡機服務...';

  @override
  String get settingUpBluetoothLink => '正在建立藍牙連線...';

  @override
  String get authenticatingWithReader => '正在與讀卡機進行驗證...';

  @override
  String get initializingReader => '正在初始化讀卡機...';

  @override
  String get switchingReaderToEuiccMode => '正在將讀卡機切換至 eUICC 模式...';

  @override
  String get waitingForReaderRestart => '正在等待讀卡機重新啟動...';

  @override
  String get moreOptions => '更多選項';

  @override
  String get retrievingProfiles => '正在獲取設定檔列表...';

  @override
  String get savingProfileMetadata => '正在儲存設定檔元資料...';

  @override
  String get enablingProfile => '正在啟用設定檔...';

  @override
  String get disablingProfile => '正在停用設定檔...';

  @override
  String get deleteProfile => '刪除設定檔';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return '確定要刪除設定檔 $profileName 嗎？\n此操作無法復原。大多數 QR 碼只能使用一次，您可能需要向電信商索取新的 QR 碼。';
  }

  @override
  String get deletingProfile => '正在刪除設定檔...';

  @override
  String get deleting => '正在刪除...';

  @override
  String get dataUsage => '流量消耗';

  @override
  String get details => '詳情';

  @override
  String get rename => '重新命名';

  @override
  String get changeIcon => '變更圖示';

  @override
  String get manageTags => '管理標籤';

  @override
  String get copyIccid => '複製 ICCID';

  @override
  String get notificationProcessingError => '通知正在處理中，無法執行操作';

  @override
  String get operationInProgressError => '操作進行中，請稍候';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID 已複製: $iccid';
  }

  @override
  String get operationRestricted => '操作受限';

  @override
  String get notificationProcessingDownloadError => '通知仍在處理中。請在下載新設定檔前等待處理完成。';

  @override
  String get operational => '營運級';

  @override
  String get test => '測試級';

  @override
  String get provisioning => '預置級';

  @override
  String get profileDetails => '設定檔詳情';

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
  String get profileDetailsSubtitle => '來自 eUICC 該設定檔插槽的資訊。';

  @override
  String get enabled => '已啟用';

  @override
  String get disabled => '已停用';

  @override
  String get tagsManagedSeparately => '注意：標籤透過「管理標籤」選單獨立管理。';

  @override
  String get changeProfileIcon => '變更設定檔圖示';

  @override
  String get selectFromGallery => '從相簿選擇';

  @override
  String get nekokoOperatorIcon => 'Nekoko 營運商圖示';

  @override
  String get iconFromEsim => '來自 eSIM 卡的圖示';

  @override
  String updateIconFailed(Object error) {
    return '更新圖示失敗: $error';
  }

  @override
  String get failedToReadImage => '無法讀取圖片檔案';

  @override
  String get failedToProcessImage => '無法處理圖片';

  @override
  String get customIconSet => '自定義圖示設定成功';

  @override
  String get noMccMnc => '此設定檔沒有可用的 MCC/MNC';

  @override
  String get fetchingRemoteIcon => '正在獲取遠端圖示...';

  @override
  String get remoteIconSaved => '遠端圖示已儲存為自定義圖示';

  @override
  String fetchRemoteIconFailed(Object error) {
    return '獲取遠端圖示失敗: $error';
  }

  @override
  String get noProfileIcon => '沒有可用的設定檔圖示';

  @override
  String get profileIconSaved => '設定檔圖示已儲存為自定義圖示';

  @override
  String get customIconRemoved => '自定義圖示已移除';

  @override
  String get failed => '失敗';

  @override
  String euiccError(Object action) {
    return 'eUICC 在嘗試 $action 設定檔時傳回錯誤。';
  }

  @override
  String get dismiss => '忽略';

  @override
  String get dataPlan => '流量方案';

  @override
  String get used => '已用';

  @override
  String get total => '總量';

  @override
  String expires(Object date) {
    return '到期時間: $date';
  }

  @override
  String get close => '關閉';

  @override
  String get server => '伺服器';

  @override
  String get switchFailed => '切換失敗';

  @override
  String get deviceRefreshFailed => '設備刷新失敗';

  @override
  String get euiccOptions => 'eUICC 選項';

  @override
  String get euiccInfo => 'eUICC 資訊';

  @override
  String get hideEid => '隱藏 EID';

  @override
  String get showEid => '顯示 EID';

  @override
  String get copyEid => '複製 EID';

  @override
  String get eidCopied => 'EID 已複製到剪貼簿';

  @override
  String get connectRemotes => '連接遠端';

  @override
  String get configureRemotes => '設定遠端';

  @override
  String get connectingToRemoteReaders => '正在背景連接遠端讀卡機...';

  @override
  String get noRemoteReadersFound => '未找到遠端讀卡機';

  @override
  String connectedRemoteReaders(Object count) {
    return '已連接 $count 個遠端讀卡機';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return '連接遠端讀卡機失敗: $error';
  }

  @override
  String get remoteReaderPassword => '遠端讀卡機密碼';

  @override
  String get remoteReaderPasswordSubtitle => '此遠端讀卡機需要密碼。';

  @override
  String get password => '密碼';

  @override
  String get deleteConnection => '移除連線';

  @override
  String get connect => '連接';

  @override
  String get remoteReaderConnectionFailed => '遠端讀卡機連接失敗';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return '請確保遠端伺服器正在執行且可存取。\n\n$error';
  }

  @override
  String get connectReader => '連接相容的讀卡機以開始。';

  @override
  String get connectReaderSubtitleBle =>
      '使用藍牙讀卡機？請開啟電源並放在附近，然後掃描。使用 USB 讀卡機？請放入卡片後再插上讀卡機。';

  @override
  String get connectReaderSubtitleCcid => '請將 eSIM 卡放入 USB 讀卡機，然後插上讀卡機。';

  @override
  String get connectReaderSubtitlePhoenix =>
      '請確認 Phoenix（序列）讀卡機已插上，並在「設定 → 讀卡機類型」中啟用。';

  @override
  String get connectReaderSubtitleDesktop =>
      '請確認 CCID 讀卡機已連接。使用 Phoenix 序列讀卡機？請在「設定 → 讀卡機類型」中啟用。';

  @override
  String get downloadExtension => '下載智慧卡擴充功能';

  @override
  String get downloadExtensionSubtitle => '在此瀏覽器中存取 USB CCID 讀卡機需要該擴充功能。';

  @override
  String get cardUnsupported => '不支援該卡片';

  @override
  String get cardUnsupportedSubtitle =>
      '這可能是無法存放 eSIM 的一般 SIM 卡，也可能是此讀卡機無法使用的卡片。如果其他應用程式正在使用該卡，請關閉該應用程式後再試一次。';

  @override
  String get omapiWelcome => '好消息 — 您的設備支援 OMAPI，極有可能相容可拆卸 eUICC 卡片！';

  @override
  String get supportedDevices => '支援的設備';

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
  String get aboutAram => '關於 ARA-M';

  @override
  String get accessDenied => '存取被拒絕';

  @override
  String get accessDeniedSubtitle =>
      '哪些應用程式可以管理卡片由卡片製造商決定，本應用程式不在該卡的允許清單中。該卡在外接讀卡機中可能仍可使用。';

  @override
  String get noCardDetectedSubtitle => '請插入 eSIM 卡，然後點選「重新整理」。';

  @override
  String get noProfilesInstalled => '此卡上還沒有 eSIM';

  @override
  String get noProfilesInstalledSubtitle =>
      '您的卡片運作正常。請新增電信商以 QR 碼或激活碼提供的 eSIM。';

  @override
  String get cardRefreshingTitle => '正在重新整理卡片';

  @override
  String get cardRefreshingMessage => '卡片正在更新狀態。此時無法檢索個人資料列表。請等待幾秒鐘，然後重試。';

  @override
  String get useRemoteIcon => '使用遠端圖示';

  @override
  String get bleDisconnectedTitle => '藍牙連線中斷';

  @override
  String get bleDisconnectedMessage => '與讀卡機的連線突然中斷。請確認它在附近並已開啟。';

  @override
  String get cardStuckRefreshingMessage => '設定檔狀態正在更改——如果卡住，請手動將SIM卡重新插入。';

  @override
  String get cardNeedsReplugTitle => '請重新插拔 SIM 卡';

  @override
  String get cardNeedsReplugMessage => '目前無法管理此卡。請取出卡片並重新插入，然後再試一次。';

  @override
  String get activationCodeTitle => '您的激活碼';

  @override
  String get activationCodeSubtitle => '電信商會提供 QR 碼或激活碼，使用您手上的那一種即可。';

  @override
  String get fullActivationCodeLabel => '激活碼';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => '從剪貼板粘貼';

  @override
  String get selectFromGalleryTooltip => '從相冊選擇';

  @override
  String get scanQrCodeTooltip => '掃描二維碼';

  @override
  String get smdpAddressLabel => 'SM-DP+ 地址';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => '匹配 ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'SM-DP+ OID';

  @override
  String get confirmationCodeLabel => '確認碼';

  @override
  String get confirmationCodeHint => '輸入確認碼';

  @override
  String get continueButton => '繼續';

  @override
  String get invalidLpaClipboard => '複製的文字中沒有激活碼。激活碼以 LPA:1\$ 開頭。';

  @override
  String get invalidFqdnFormat => '請輸入伺服器名稱，例如 smdp.io';

  @override
  String get invalidMatchingIdChars => '匹配 ID 包含非法字符';

  @override
  String get invalidOidFormat => 'OID 格式無效 (例如 1.2.840...)';

  @override
  String get activationCodeRequired => '請先輸入激活碼';

  @override
  String get invalidLpaFormatGeneric => '這不是 eSIM 激活碼。激活碼以 LPA:1\$ 開頭。';

  @override
  String get smdpAddressRequired => '必須輸入 SM-DP+ 地址';

  @override
  String get loadingNotifications => '正在加載通知...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle => '實驗性功能；需要相容的外接讀卡機';

  @override
  String get vowifiDisclaimerTitle => '啟用實驗性 VoWiFi？';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi 為實驗性功能。它會直接與您的行動網路電信商通訊，且僅支援相容原始 APDU 的外接 SIM/eSIM 讀卡機。電信商與讀卡機的相容性可能有所不同。';

  @override
  String get vowifiAutoRenewTitle => '自動續期工作階段';

  @override
  String get vowifiAutoRenewSubtitle => '剩餘時間少於 10% 時續期工作階段，必要時切換設定檔並進行驗證。';

  @override
  String get vowifiAutoRenewEnabled => '已啟用自動續期';

  @override
  String get vowifiAutoRenewDue => '需要續期（剩餘 <10%）';

  @override
  String get processing => '處理中...';

  @override
  String get analyzingImage => '正在分析圖片...';

  @override
  String get noQrFoundInImage => '圖片中未找到二維碼';

  @override
  String get invalidAcInImage => '圖片中包含無效的激活碼';

  @override
  String get invalidAcFormatDetailed => '啟動碼格式無效。必須以 LPA:1\$ 開頭...';

  @override
  String get downloadProfileTitle => '新增 eSIM';

  @override
  String get connectingToEuicc => '正在連接卡片...';

  @override
  String get gettingChallenge => '正在讀取卡片...';

  @override
  String get authenticatingWithSmdp => '正在聯絡電信商...';

  @override
  String get verifyingSignatures => '正在驗證電信商身分...';

  @override
  String get retrievingMetadata => '正在尋找您的 eSIM...';

  @override
  String get preparingDownload => '正在準備下載...';

  @override
  String get preparingEuicc => '正在準備卡片...';

  @override
  String get fetchingProfilePackage => '正在下載 eSIM...';

  @override
  String installing(Object sent, Object total) {
    return '正在安裝，請保持卡片連接。\n$sent / $total 位元組';
  }

  @override
  String get finalizing => '正在完成...';

  @override
  String get profileInstalledSuccessfully => '設定檔安裝成功！';

  @override
  String get provider => '運營商';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => '存儲';

  @override
  String get free => '剩餘';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => '導出證書';

  @override
  String get euiccCert => 'eUICC 證書';

  @override
  String get eumCert => 'EUM 證書';

  @override
  String get enterConfirmationCode => '請輸入運營商要求的確認碼';

  @override
  String get confirmationCodeRequired => '確認碼是必填項';

  @override
  String get download => '下載';

  @override
  String get installationSuccessful => '已新增 eSIM';

  @override
  String get installationSuccessMessage => 'eSIM 已在您的卡片上。啟用後即可使用。';

  @override
  String get consumed => '已用';

  @override
  String get enableProfileNow => '立即啟用';

  @override
  String get done => '完成';

  @override
  String get profileEnabledSuccessfully => '設定檔啟用成功';

  @override
  String get enterNewProfileName => '輸入該設定檔的新名稱，以便您更輕鬆地識別它。';

  @override
  String get profileName => '設定檔名稱';

  @override
  String get profileNameHint => '例如：工作出差';

  @override
  String get profileRenamedSuccessfully => '設定檔重命名成功';

  @override
  String get downloadFailed => '未新增 eSIM';

  @override
  String get tryAgain => '重試';

  @override
  String get savedSuccessfully => '保存成功';

  @override
  String get saveCertificate => '保存證書';

  @override
  String get searchingForReaders => '正在搜尋讀卡機...';

  @override
  String get initializationError => '初始化錯誤';

  @override
  String get noReadersFound => '未找到讀取器';

  @override
  String get noReadersFoundMessage => '插入兼容的讀取器或掃描藍牙設備以管理您的 eSIM 配置。';

  @override
  String get scanBle => '掃描藍牙';

  @override
  String get reminderDetails => '提醒詳情';

  @override
  String get profileNotFound => '未找到設定檔';

  @override
  String get resending => '正在重發...';

  @override
  String get noAddressInNotification => '通知數據中沒有地址';

  @override
  String get sentSuccessfully => '發送成功';

  @override
  String get sendFailed => '發送失敗';

  @override
  String get copiedCurl => 'cURL 指令已複製到剪貼簿';

  @override
  String get noAddressToExport => '沒有要匯出的地址';

  @override
  String get noHistoryAvailable => '沒有歷史記錄';

  @override
  String get searchByIccid => '搜尋 ICCID...';

  @override
  String get resendNotification => '重發通知';

  @override
  String get exportAsCurl => '匯出為 cURL';

  @override
  String get viewDetails => '檢視詳情';

  @override
  String get deleteEntry => '刪除條目';

  @override
  String activeReminders(int count) {
    return '$count 個活動的提醒';
  }

  @override
  String get noScheduledReminders => '沒有已排程的提醒';

  @override
  String get remindersAppearWhen => '當您為設定檔添加日期標籤時，提醒會出現在這裡。';

  @override
  String activeTagsCount(int count) {
    return '所有設定檔中共 $count 個活動標籤';
  }

  @override
  String get searchTagsOrProfiles => '搜尋標籤或設定檔...';

  @override
  String get noTagsFound => '未找到標籤';

  @override
  String get addTagsFromProfileMenu => '從設定檔編輯選單添加標籤即可在此處檢視。';

  @override
  String get expired => '已過期';

  @override
  String daysLeft(int count) {
    return '剩餘 $count 天';
  }

  @override
  String hoursLeft(int count) {
    return '剩餘 $count 小時';
  }

  @override
  String get expiresSoon => '即將過期';

  @override
  String get soon => '即將';

  @override
  String get activeTags => '有效標籤';

  @override
  String get addNewTag => '添加新標籤';

  @override
  String get noTagsAssigned => '此配置未分配標籤';

  @override
  String get textTagHint => '文本標籤 (如: 工作, 旅行)';

  @override
  String get addDateExpiryTag => '添加日期/到期標籤';

  @override
  String get addNoteOptional => '添加備註 (可選)';

  @override
  String get add => '添加';

  @override
  String get noteHint => '如: 到期時間, 10GB 等';

  @override
  String get invalidHexString => '無效的十六進制字符串';

  @override
  String get resetToDefaults => '重置為默認值';

  @override
  String get resetToDefaultsSuccess => '已重置為默認值';

  @override
  String get addAidHex => '添加 AID (十六進位)';

  @override
  String get manageAutoNotif => '管理自動通知處理';

  @override
  String get automaticProcessing => '自動處理';

  @override
  String get notifProcessingInfo =>
      '處理通知有助於同步 eUICC 與 SM-DP+ 伺服器（電信商）。刪除已發送的通知可保持卡片存儲空間整潔。';

  @override
  String get enabling => '啟用時';

  @override
  String get afterEnabling => '啟用設定檔後';

  @override
  String get disabling => '禁用時';

  @override
  String get afterDisabling => '禁用設定檔後';

  @override
  String get installation => '安裝時';

  @override
  String get afterDownload => '下載設定檔後';

  @override
  String get deletion => '刪除時';

  @override
  String get afterDeletion => '刪除設定檔後';

  @override
  String get autoSend => '自動發送';

  @override
  String get autoSendSubtitle => '自動發送到伺服器';

  @override
  String get autoRemove => '自動刪除';

  @override
  String get autoRemoveSubtitle => '發送後從卡片中刪除';

  @override
  String get removeWithoutSending => '不發送直接刪除';

  @override
  String get removeWithoutSendingSubtitle => '謹慎使用：伺服器不會收到通知';

  @override
  String get permissionsActive => '權限已激活';

  @override
  String get permissionsRequired => '需要權限';

  @override
  String get appCanSendNotif => '應用程式可以發送系統通知';

  @override
  String get requiredForReminders => '提醒警報需要此權限';

  @override
  String get unsupportedPlatformCheck => '此平台不支援權限檢查。請進行手動測試。';

  @override
  String get couldNotVerifyStatus => '無法驗證狀態。請手動檢查設置。';

  @override
  String get testNotificationTitle => '測試通知';

  @override
  String get seconds => '秒';

  @override
  String get startTest => '開始測試';

  @override
  String get sendingNotif => '正在發送...';

  @override
  String get hostIpLabel => '主機名 / IP';

  @override
  String get portLabel => '連接埠';

  @override
  String get passwordOptionalLabel => '密碼（可選）';

  @override
  String get configuredServers => '已設定的伺服器';

  @override
  String get secureHttps => '安全 (HTTPS)';

  @override
  String get insecureHttp => '不安全 (HTTP)';

  @override
  String get urlCopied => 'URL 已複製';

  @override
  String get serverAddedSuccessfully => '伺服器添加成功';

  @override
  String get authFailedCheckPassword => '身份驗證失敗。請檢查密碼。';

  @override
  String get addNewServer => '添加新伺服器';

  @override
  String get autoLoadRemotes => '自動載入遠端裝置';

  @override
  String get autoLoadRemotesSubtitle => '應用程式啟動時自動連接到已設定的伺服器';

  @override
  String get getRemoCardGitHub => '從 GitHub 獲取 RemoCard';

  @override
  String get instructions => '說明：';

  @override
  String get instruction1 => '1. 在您的安卓裝置上安裝 RemoCard 應用程式。';

  @override
  String get instruction2 => '2. 在每個 RemoCard 應用程式中啟動伺服器。';

  @override
  String get instruction3 => '3. 在此處輸入 IP 地址。';

  @override
  String get instruction4 => '4. 所有遠端 SIM 插槽將出現在裝置列表中。';

  @override
  String get appLogsCopied => '日誌已複製到剪貼簿';

  @override
  String get aramInfoTitle => 'ARA-M 資訊';

  @override
  String get aramInfoSubtitle => '存取規則小應用詳情';

  @override
  String get whatIsAram => '什麼是 ARA-M？';

  @override
  String get aramDescription =>
      '存取規則小應用 (ARA-M) 是 eUICC (eSIM) 和 SIM 卡上的一種機制，它定義了哪些應用程式被允許管理設定檔或執行低級操作。如果應用程式的哈希值不在卡片的 ARA-M 允許列表中，安卓系統將阻止存取，導致「存取被拒絕」錯誤。';

  @override
  String get appCertHashes => '應用程式證書哈希';

  @override
  String get aramHashInstruction =>
      '為了向此應用程式授予存取權限，您可能需要將以下 SHA-1 證書哈希添加到卡片的 ARA-M 規則中。此哈希值對您當前應用程式組建的證書是唯一的。';

  @override
  String get aramSigningHistoryInstruction =>
      '為相容不同的 Android 版本，請將下方所有 SHA-1 證書雜湊新增到卡片的 ARA-M 規則中。應用簽名金鑰升級後，不同的 Android 版本可能會校驗已驗證簽名歷史中的不同證書。';

  @override
  String get certSha1Hash => '證書 SHA-1 哈希';

  @override
  String get unavailable => '不可用';

  @override
  String get troubleshooting => '故障排除';

  @override
  String get troubleStep1 => '確保您使用了正確的讀卡機。';

  @override
  String get troubleStep2 => '如果使用實體卡，請檢查它是測試卡還是生產卡（生產卡通常鎖定 ARA-M）。';

  @override
  String get troubleStep3 => '上述哈希值取決於您使用的是應用程式的偵錯版、正式版還是特權 (Magisk) 版。';

  @override
  String get troubleStep4 => '考慮使用可以繞過某些安卓 API 限制的特權 (Magisk) 組建版。';

  @override
  String get hashCopied => '哈希已複製到剪貼簿';

  @override
  String get aidCopied => 'AID 已複製到剪貼簿';

  @override
  String get lastSeen => '最後出現';

  @override
  String get unknownProvider => '未知運營商';

  @override
  String get unknownProfile => '未知配置';

  @override
  String get tags => '標籤';

  @override
  String get noTags => '無標籤';

  @override
  String records(int count) {
    return '$count 條記錄';
  }

  @override
  String get bytes => '位元組';

  @override
  String get responseCode => '響應代碼';

  @override
  String get responseBody => '響應體';

  @override
  String get type => '類型';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個設定檔',
      one: '1 個設定檔',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'ISD-R AID';

  @override
  String get configureDefaultAids => '配置默認應用 ID';

  @override
  String get addAidHexHint => '添加 AID (十六進制)';

  @override
  String get notificationProcessing => '通知設置';

  @override
  String get manageAutoNotification => '管理自動通知處理';

  @override
  String get notificationProcessingHelp =>
      '處理通知有助於您的 eUICC 與 SM-DP+ 服務器（運營商）之間的同步。刪除已發送的通知可以保持卡存儲清潔。';

  @override
  String get notificationProcessingTimings => '處理時機';

  @override
  String get notificationProcessingTimingsHelp =>
      '選擇自動處理通知的時機。部分涉及安全的關鍵時機僅在啟用開發者模式後才能關閉。';

  @override
  String get afterEnablingProfile => '啟用配置後';

  @override
  String get afterDisablingProfile => '禁用配置後';

  @override
  String get afterProfileDownload => '下載配置後';

  @override
  String get afterProfileDeletion => '刪除配置後';

  @override
  String get initialLoad => '初次載入';

  @override
  String get processNotificationsOnInitialLoad => '設定檔載入完成後處理通知';

  @override
  String get afterSwitchingProfile => '切換設定檔後';

  @override
  String get processNotificationsAfterSwitchingProfile => '啟用或停用設定檔後處理通知';

  @override
  String get beforeProfileDownload => '下載設定檔前';

  @override
  String get processNotificationsBeforeProfileDownload => '開始下載設定檔前處理通知';

  @override
  String get afterProfileInstalled => '設定檔安裝後';

  @override
  String get processNotificationsAfterProfileInstalled => '設定檔安裝完成後處理通知';

  @override
  String get processNotificationsAfterProfileDeletion => '刪除設定檔後處理通知';

  @override
  String get developerModeRequiredToDisableTiming => '啟用開發者模式後才能關閉此時機。';

  @override
  String get sendToServerAutomatically => '自動發送到服務器';

  @override
  String get removeFromCardAfterSending => '發送後從卡中刪除';

  @override
  String get removeWithoutSendingCaution => '請謹慎使用：服務器將不會收到通知';

  @override
  String get reminderSettings => '提醒設置';

  @override
  String get appCanSendNotifications => '應用可以發送系統通知';

  @override
  String get requiredForReminderAlerts => '接收提醒通知所需';

  @override
  String get enable => '啟用';

  @override
  String get permissionCheckNotSupported => '此平臺不支持權限檢查。請進行手動測試。';

  @override
  String get testNotification => '測試通知';

  @override
  String get notificationsDisabledMessage => '通知已禁用。請在系統設置中啟用它們以接收提醒。';

  @override
  String get openSettings => '打開設置';

  @override
  String get applicationLogs => '應用日誌';

  @override
  String get refreshReload => '刷新/重新加載';

  @override
  String get toggleAutoScroll => '切換自動滾動';

  @override
  String get refreshDevices => '刷新設備';

  @override
  String get scanBluetooth => '掃描藍牙';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => '連接失敗';

  @override
  String get downloadRemoCard => '下載 RemoCard';

  @override
  String get remoCardAndroidApp => 'Android 遠程控制器應用';

  @override
  String get resentSuccessfully => '重發成功';

  @override
  String get resendFailed => '重發失敗';

  @override
  String get eid => 'EID';

  @override
  String get seq => '序列號';

  @override
  String get date => '日期';

  @override
  String errorWithDetails(String error) {
    return '錯誤: $error';
  }

  @override
  String exportFailed(String error) {
    return '導出失敗: $error';
  }

  @override
  String get sasAccreditation => 'SAS 認證';

  @override
  String get firmwareVersion => '韌體版本';

  @override
  String get beeSimFirmwareAction => '更新 BeeSIM 韌體';

  @override
  String get beeSimFirmwareTitle => 'BeeSIM 韌體更新';

  @override
  String get beeSimFirmwareWarning =>
      'BeeSIM 有可用的韌體更新。更新完成前請保持卡片供電、藍牙連接以及應用處於開啟狀態。中斷更新可能導致卡片暫時無法使用。';

  @override
  String get beeSimFirmwareConfirm => '更新韌體';

  @override
  String get platformSupport => '平台支持';

  @override
  String get rspVersion => 'RSP 版本';

  @override
  String get bppVersion => 'BPP 版本';

  @override
  String get gpVersion => 'GlobalPlatform 版本';

  @override
  String get certInfrastructure => '證書基礎結構';

  @override
  String get configuredAddresses => '已配置的地址';

  @override
  String get defaultSmdpAddress => '預設 SM-DP+';

  @override
  String get rootDsAddress => '根 SM-DS';

  @override
  String get euiccSignCi => 'eUICC 簽名 CI';

  @override
  String get euiccVerifyCi => 'eUICC 驗證 CI';

  @override
  String get none => '無';

  @override
  String keysCount(int count) {
    return '$count 個金鑰';
  }

  @override
  String get state => '狀態';

  @override
  String get profileClass => '類別';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'eUICC 規格';

  @override
  String get sending => '正在發送...';

  @override
  String get failedToSaveTags => '儲存標籤失敗';

  @override
  String get note => '備註';

  @override
  String get notificationDetails => '通知詳情';

  @override
  String get unknown => '未知';

  @override
  String get status => '狀態';

  @override
  String get sent => '已發送';

  @override
  String get pending => '待處理';

  @override
  String get notifTypeInstall => '安裝';

  @override
  String get notifTypeDelete => '刪除';

  @override
  String get notifTypeEnable => '啟用';

  @override
  String get notifTypeDisable => '停用';

  @override
  String get notifTypeRpmEnable => 'RPM 啟用';

  @override
  String get notifTypeRpmDisable => 'RPM 停用';

  @override
  String get notifTypeRpmDelete => 'RPM 刪除';

  @override
  String get notifTypeLoadRpm => '載入 RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return '您確定要刪除通知 #$seq 嗎？';
  }

  @override
  String get notificationRemoved => '通知已移除';

  @override
  String failedToRemove(String error) {
    return '移除失敗: $error';
  }

  @override
  String get curlCopied => '已將 cURL 命令複製到剪貼簿';

  @override
  String failedToGenerateCurl(String error) {
    return '生成 cURL 失敗: $error';
  }

  @override
  String get noNotificationAddress => '無可用通知地址';

  @override
  String get sendingNotification => '正在傳送通知...';

  @override
  String get notifSentSuccessfully => '通知傳送成功';

  @override
  String get failedToSendNotification => '傳送通知失敗';

  @override
  String errorSendingNotification(String error) {
    return '傳送通知時出錯: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count 條待處理';
  }

  @override
  String get currentReader => '目前讀卡機';

  @override
  String get errorLoadingNotifications => '載入通知時出錯';

  @override
  String get allCaughtUp => '您已處理完所有內容';

  @override
  String get sequence => '序列號';

  @override
  String get operation => '操作';

  @override
  String get profileNameLabel => '設定檔名稱';

  @override
  String get failedToSend => '傳送失敗';

  @override
  String get onCard => '卡內';

  @override
  String get sendNotification => '傳送通知';

  @override
  String get deleteNotification => '刪除通知';

  @override
  String get noNotifications => '無通知';

  @override
  String get batchDownloadTitle => '批次下載';

  @override
  String get batchDownloadHint => '在此貼上多個 LPA 代碼（每行一個，最多 20 個）';

  @override
  String foundLpaCodes(int count) {
    return '找到 $count 個 LPA 程式碼';
  }

  @override
  String get startBatch => '開始批次任務';

  @override
  String get noLpaCodesFound => '未找到有效的 LPA 程式碼';

  @override
  String get insufficientSpaceStoppingBatch => '空間不足。正在停止批次下載。';

  @override
  String get exportCsv => '匯出為 CSV';

  @override
  String get exportedSuccessfully => '匯出成功';

  @override
  String get exportResults => '匯出結果';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => '確認碼';

  @override
  String get size => '大小';

  @override
  String get message => '內容';

  @override
  String get remainingSpace => '剩餘空間';

  @override
  String get stopBatch => '停止批次';

  @override
  String get stopping => '正在停止...';

  @override
  String get remove => '移除';

  @override
  String get updateAvailable => '發現更新';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return '$appName 的新版本已釋出 (v$version b$build)。現在更新嗎？';
  }

  @override
  String get updateAction => '更新';

  @override
  String get later => '稍後';

  @override
  String get changelog => '更新日誌';

  @override
  String get sortBy => '排序方式';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => '國家/地區';

  @override
  String get sortAscending => '升序';

  @override
  String get sortDescending => '降序';

  @override
  String get searchProfiles => '搜尋設定檔...';

  @override
  String get noProfilesMatch => '沒有符合搜尋條件的設定檔。';

  @override
  String get sortDefault => '預設';

  @override
  String get sortNickname => '暱稱';

  @override
  String get showProfileSearch => '顯示設定檔搜尋';

  @override
  String get showProfileSearchSubtitle => '在設定檔列表中顯示搜尋和排序欄';

  @override
  String get noReaderFound => '找不到讀卡機。請連接您的 eUICC 轉接器。';

  @override
  String get readyToInstallProfile => '準備安裝設定檔。';

  @override
  String get downloadHere => '在此下載';

  @override
  String get manage => '管理';

  @override
  String get buyCard => '卡片';

  @override
  String get buyData => '數據';

  @override
  String get selectDevice => '選擇裝置';

  @override
  String get selectReaderTitle => '選擇卡片';

  @override
  String get authorizeSigning => '授權簽名';

  @override
  String get signingDescription => '網站正在請求您的 eUICC 進行安全簽名。';

  @override
  String get smdpAddress => 'SM-DP+ 地址';

  @override
  String get sign => '簽名';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 設定檔已安裝',
      one: '已安裝1個設定檔',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => '預估下載大小';

  @override
  String get phoneFormatInternationalOnly => '僅 E.164 國際格式';

  @override
  String get phoneFormatInternationalAndMobile => '國際與移動格式';

  @override
  String get phoneFormatInternationalAndAll => '國際與國內格式';

  @override
  String get phoneFormatOff => '關閉';

  @override
  String get settings_item_unit_b => '位元組';

  @override
  String get settings_item_unit_kb => 'kB（1,000 位元組）';

  @override
  String get settings_item_unit_kib => 'kiB（1,024 位元組）';

  @override
  String get settings_item_unit_adaptive_si => 'B / kB 自適應';

  @override
  String get settings_item_unit_adaptive_bi => 'B / kiB 自適應';

  @override
  String get insufficientStorageWarning => '可用空間不足，安裝可能會失敗。';

  @override
  String get estimateProfileSize => '估計配置文件大小';

  @override
  String get estimateProfileSizeSubtitle => '在下載前估計配置文件元數據的大小';

  @override
  String get customize => '自訂';

  @override
  String get customizeDescription => '為您的寫卡機指定新的 6 位十六進位制名稱和密碼。';

  @override
  String get customizeSuccess => '寫卡機已自訂。請重新配對裝置。';

  @override
  String customizeFailed(String error) {
    return '自訂寫卡機失敗：$error';
  }

  @override
  String get defaultPasswordWillChangeTitle => '預設密碼將被更改';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return '此裝置正使用預設密碼連接。重新命名後密碼將變為 $password。請在重新連接前儲存該密碼。';
  }

  @override
  String get savedBleDevices => '曾連接的 BLE 裝置';

  @override
  String get savedBleDevicesSubtitle => '檢視儲存在本裝置上的裝置名稱和密碼';

  @override
  String get savedBleDevicesDescription => '每條記錄都是本地儲存的 NBLESim 密碼，預設密碼也會被儲存。';

  @override
  String get noSavedBleDevices => '沒有曾連接的 BLE 裝置。';

  @override
  String get deviceName => '裝置名稱';

  @override
  String get success => '成功';

  @override
  String get devicePasswordHint => '6 個十六進位制字元或密碼字串';

  @override
  String get sixHexChars => '6 個十六進位制字元';

  @override
  String get database => '資料庫';

  @override
  String exportSuccess(String path) {
    return '資料庫已匯出到: $path';
  }

  @override
  String get importDatabase => '匯入資料庫';

  @override
  String get importDatabaseSubtitle => '從另一個資料庫檔案合併行';

  @override
  String get importDatabaseDialogTitle => '選擇要匯入的資料庫檔案';

  @override
  String get importDatabaseTitle => '匯入資料庫';

  @override
  String get importDatabaseContent =>
      '這將把所選資料庫中的行合併到您目前的資料庫。使用相同鍵的現有行將被覆蓋。是否繼續？';

  @override
  String get import => '匯入';

  @override
  String get importSuccess => '資料庫匯入成功';

  @override
  String importFailed(String error) {
    return '匯出資料庫失敗: $error';
  }

  @override
  String get resetDatabase => '重置資料庫';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle => '清除所有應用資料並重啟';

  @override
  String get resetDatabaseTitle => '重置應用資料庫';

  @override
  String get resetDatabaseContent => '這將完全刪除所有本地儲存的資料、設定檔和日誌。應用程式將關閉。您確定要繼續嗎？';

  @override
  String get deleteDatabase => '刪除資料庫';

  @override
  String resetFailed(String error) {
    return '重置資料庫失敗: $error';
  }

  @override
  String get deviceImei => '裝置 IMEI (TAC)';

  @override
  String get deviceImeiSubtitle => '用於設定檔下載';

  @override
  String get editDeviceImei => '編輯裝置 IMEI';

  @override
  String get editDeviceImeiInfo => '輸入 16 位數 (8 位元組)。標準 IMEI 以 35 開始。';

  @override
  String get imeiDigits => 'IMEI (Digits)';

  @override
  String get importAction => '匯入';

  @override
  String get transferTitle => '轉移 eSIM';

  @override
  String get transferAction => '轉移到此裝置';

  @override
  String get transferCheckingEligibility => '正在檢查資格…';

  @override
  String get transferReadingSource => '正在讀取源 SIM 卡…';

  @override
  String get transferContactingCarrier => '正在聯絡電信商…';

  @override
  String get transferIneligibleReader =>
      '此設定檔無法在該讀卡機上轉移。此處無法存取源 SIM 卡的認證（EAP-AKA）。';

  @override
  String get transferNoEntitlement =>
      '未找到該設定檔的電信商轉移設定檔。您可以手動輸入 entitlement 伺服器。';

  @override
  String transferSourceCarrier(String carrier) {
    return '源電信商：$carrier';
  }

  @override
  String get transferConfirmTitle => '要轉移此訂閱嗎？';

  @override
  String get transferConfirmBody =>
      '電信商會將此訂閱重新簽發到此 eUICC 上。作為轉移的一部分，源設定檔可能會被刪除。';

  @override
  String get transferStart => '開始轉移';

  @override
  String get transferDownloadingProfile => '正在下載已轉移的設定檔…';

  @override
  String get transferDeleteSourceTitle => '刪除源設定檔';

  @override
  String transferDeleteSourceBody(String iccid) {
    return '電信商要求在啟用前刪除源設定檔 $iccid。現在刪除嗎？';
  }

  @override
  String get transferDeleteSourceConfirm => '刪除並繼續';

  @override
  String get transferUserInputSubmit => '提交';

  @override
  String get transferAccept => '接受';

  @override
  String get transferReject => '拒絕';

  @override
  String get transferPendingActivation => '電信商仍在啟用此訂閱，稍後即可完成；您可以關閉此頁面，稍後再檢視。';

  @override
  String get transferDismissed => '電信商已拒絕此次轉移。';

  @override
  String get transferDelayedDownload =>
      '電信商將稍後下發該設定檔。安裝完成後，請輸入已安裝的 ICCID 以結束流程。';

  @override
  String get transferInstalledIccid => '已安裝的 ICCID';

  @override
  String get transferSuccess => '轉移完成';

  @override
  String transferFailed(String error) {
    return '轉移失敗：$error';
  }

  @override
  String get transferManualServerTitle => 'Entitlement 伺服器（高階）';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => '正在準備源設定檔…';

  @override
  String get transferSwitchSourceTitle => '先啟用此設定檔？';

  @override
  String get transferSwitchSourceBody =>
      '轉移前必須先啟用此設定檔。在某些卡片上，設定檔啟用後其存取規則會封鎖本應用程式。若發生這種情況，請透過 SIM 工具組切換回先前的設定檔以恢復存取。';

  @override
  String get transferSwitchSourceConfirm => '啟用並繼續';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return '啟用此設定檔後，本應用程式可能已失去對卡片的存取權，因為其存取規則可能會封鎖本應用程式。請透過 SIM 工具組切換回先前的設定檔，然後重新開啟應用程式。\n\n$error';
  }

  @override
  String get transferClose => '關閉';

  @override
  String get transferContinue => '繼續';

  @override
  String get transferSmdsDiscovering => '正在透過 SM-DS 發現設定檔…';

  @override
  String get transferSmdsNoProfiles => '未透過 SM-DS 發現待處理的設定檔。';

  @override
  String get transferSelectProfile => '選擇要下載的設定檔';

  @override
  String get discoverProfiles => '尋找等待此卡下載的 eSIM (SM-DS)';

  @override
  String get discoveringProfiles => '正在發現設定檔…';

  @override
  String get discoveryNoProfiles => '沒有等待此卡下載的 eSIM。電信商可能已提供您 QR 碼或激活碼。';

  @override
  String get transferSmdsServerTitle => 'SM-DS 伺服器';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$address 上的 $eventId';
  }

  @override
  String get downloadBusyCannotLeave => '請等待目前的操作完成。';

  @override
  String get qrtrReaderTitle => 'Qualcomm 數據機 (QRTR)';

  @override
  String get qrtrReaderSubtitle => 'Qualcomm 的低階數據機協定（需要 Shizuku）';

  @override
  String get qrtrReaderSocketDenied =>
      '遭此韌體的 SELinux 政策封鎖：透過 ADB 啟動的 Shizuku 無法開啟數據機匯流排。在此裝置上使用 QRTR 需要以 root 啟動 Shizuku。';

  @override
  String get voWifiCallHistory => '通話記錄';

  @override
  String get voWifiRefreshCallHistory => '重新整理通話記錄';

  @override
  String get voWifiKeypad => '撥號鍵盤';

  @override
  String get voWifiAllCalls => '所有通話';

  @override
  String get voWifiMissed => '未接';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry => '無法載入通話記錄。向下拉以重試。';

  @override
  String get voWifiNoCallHistoryYet => '尚無通話記錄';

  @override
  String get voWifiCompleted => '已完成';

  @override
  String get voWifiInCall => '通話中';

  @override
  String get voWifiFailed => '失敗';

  @override
  String get voWifiDeclinedBusy => '已拒絕 / 忙線';

  @override
  String get voWifiNotAnswered => '未接聽';

  @override
  String get voWifiInterruptedFinalStateUnknown => '已中斷 · 最終狀態不明';

  @override
  String get voWifiConnecting => '正在連線';

  @override
  String get voWifiIncoming => '來電';

  @override
  String get voWifiOutgoing => '撥出';

  @override
  String get voWifiUnknownCaller => '不明來電者';

  @override
  String get voWifiDuration => '通話時間';

  @override
  String get voWifiUseNumberInDialer => '在撥號器中使用此號碼';

  @override
  String get voWifiFilterMessages => '篩選訊息';

  @override
  String get voWifiAll => '全部';

  @override
  String get voWifiInbox => '收件匣';

  @override
  String get voWifiSent => '已傳送';

  @override
  String get voWifiUnhideToSearch => '取消隱藏即可搜尋';

  @override
  String get voWifiSearch => '搜尋';

  @override
  String get voWifiNewMessage => '新訊息';

  @override
  String get voWifiMessages => '訊息';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry => '無法載入訊息。向下拉以重試。';

  @override
  String get voWifiNoConversations => '沒有對話';

  @override
  String get voWifiNoReceivedMessagesYet => '尚未收到訊息';

  @override
  String get voWifiNoSentMessagesYet => '尚未傳送訊息';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      '請連接 Wi-Fi 通話並讓應用程式保持在前景，以接收來電和簡訊。';

  @override
  String get voWifiMessageHidden => '訊息已隱藏';

  @override
  String get voWifiYesterday => '昨天';

  @override
  String get voWifiConversations => '對話';

  @override
  String get voWifiReply => '回覆';

  @override
  String get voWifiReceived => '已接收';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed => '已送出，尚未確認送達';

  @override
  String get voWifiSubmitting => '正在送出';

  @override
  String get voWifiRecents => '最近';

  @override
  String get voWifiCall => '撥打';

  @override
  String get voWifiDeleteDigit => '刪除一位';

  @override
  String get voWifiIdle => '閒置';

  @override
  String get voWifiCalling => '正在撥打';

  @override
  String get voWifiRinging => '正在響鈴';

  @override
  String get voWifiIncomingCall => '來電';

  @override
  String get voWifiEndingCall => '正在結束通話';

  @override
  String get voWifiCallEnded => '通話已結束';

  @override
  String get voWifiDeclined => '已拒絕';

  @override
  String get voWifiBusy => '忙線';

  @override
  String get voWifiSubmitted => '已送出';

  @override
  String get voWifiWiFiCalling => 'Wi-Fi 通話';

  @override
  String get voWifiDial => '撥號';

  @override
  String get voWifiBack => '返回';

  @override
  String get voWifiConnectionSettings => '連線設定';

  @override
  String get voWifiConnectionOverview => '連線概覽';

  @override
  String get voWifiOverview => '概覽';

  @override
  String get voWifiRecentCalls => '最近通話';

  @override
  String get voWifiIncomingOutgoingAndMissed => '來電、撥出和未接';

  @override
  String get voWifiGroupedBySIMAndNumber => '依 SIM 和號碼分組';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB CCID 智慧卡讀卡機';

  @override
  String get voWifiBluetoothSIMReader => '藍牙 SIM 讀卡機';

  @override
  String get voWifiMyNumber => '我的號碼';

  @override
  String get voWifiCopied => '已複製';

  @override
  String get voWifiCopyMyNumber => '複製我的號碼';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber => '電信商未提供電話號碼';

  @override
  String get voWifiConnectionDetails => '連線詳情';

  @override
  String get voWifiStoppingWiFiCalling => '正在停止 Wi-Fi 通話…';

  @override
  String get voWifiPleaseWait => '請稍候…';

  @override
  String get voWifiStopWiFiCalling => '停止 Wi-Fi 通話';

  @override
  String get voWifiConnect => '連接';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      '電信商設定會從目前啟用的 SIM 自動偵測';

  @override
  String get voWifiEPDGHostOptional => 'ePDG 主機（選填）';

  @override
  String get voWifiProxyURLOptional => 'Proxy 網址（選填）';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 指的是這部 iPhone，不是您的 Mac。若要使用 Mac 上的 Proxy，請輸入其區域網路位址。';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI（選填）';

  @override
  String get voWifiSipBridge => 'SIP 橋接';

  @override
  String get voWifiSipBridgeDescription => '透過您自己的 SIP 伺服器撥打和接聽此 SIM 的電話';

  @override
  String get voWifiSipServer => 'SIP 伺服器';

  @override
  String get voWifiSipTransport => '傳輸方式';

  @override
  String get voWifiSipUserName => '使用者名稱';

  @override
  String get voWifiSipAuthUserOptional => '驗證名稱（選填）';

  @override
  String get voWifiSipPassword => '密碼';

  @override
  String get voWifiSipForwardTo => '來電時響鈴的分機（選填）';

  @override
  String get voWifiSipAllowOutgoing => '允許 SIP 伺服器使用此 SIM 撥出';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      '開啟後，任何能在您的 SIP 伺服器上撥打電話的人都可以使用此 SIM 撥打，費用由此 SIM 負擔。不支援緊急電話。';

  @override
  String get voWifiSipBridgeNote =>
      '請保持應用程式開啟並連接讀卡機。螢幕會保持開啟；應用程式進入背景後，iOS 會停止橋接。這部 iPhone 與 SIP 伺服器之間的通話音訊未加密。';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => '正在連接 SIP 伺服器…';

  @override
  String get voWifiSipRegistered => '已連接到 SIP 伺服器';

  @override
  String get voWifiSipCallBridged => '此通話正在您的 SIP 伺服器上進行';

  @override
  String get voWifiSipServerInvalid => 'SIP 伺服器必須是主機名稱或「主機:連接埠」';

  @override
  String get voWifiSipUserNameInvalid => 'SIP 使用者名稱遺漏或無效';

  @override
  String get voWifiSipForwardToInvalid => '要響鈴的 SIP 分機無效';

  @override
  String get voWifiSipCredentialsRefused => 'SIP 伺服器拒絕了使用者名稱或密碼';

  @override
  String get voWifiSipServerNotResolved => '無法解析 SIP 伺服器名稱';

  @override
  String get voWifiSipCertificateNotTrusted => 'SIP 伺服器的憑證不受信任';

  @override
  String get voWifiSipServerDidNotAnswer => 'SIP 伺服器沒有回應';

  @override
  String get voWifiSipCouldNotSavePassword => '無法儲存 SIP 密碼';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      '管理設定檔或更換讀卡機前，請先停止 Wi-Fi 通話。';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      '通話使用 iPhone 系統通話畫面。讀卡機簡訊與 Apple「訊息」分開儲存。應用程式進入背景或鎖定後，iOS 可能會暫停閒置的連線。返回前景或切換網路時，會檢查連線並在需要時重新連線；新的通話和簡訊會等待檢查完成。強制結束會終止工作階段，重新開啟後請手動連線。';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => '電話號碼';

  @override
  String get voWifiCountryCodeAndNumber => '+ 國碼和號碼';

  @override
  String get voWifiHideKeyboard => '隱藏鍵盤';

  @override
  String get voWifiCalls => '通話';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      '已可接聽來電 · 使用系統的接聽 / 拒絕';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls => '連接 Wi-Fi 通話以接聽來電';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice => '無法在此裝置上儲存通話記錄';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls => '來電、撥出和未接來電';

  @override
  String get voWifiAllMessages => '所有訊息';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere => '您最近的讀卡機訊息會顯示在這裡。';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      '儲存在此裝置上。已送出的訊息不代表已送達。';

  @override
  String get voWifiMessage => '訊息';

  @override
  String get voWifiWriteAMessage => '輸入訊息…';

  @override
  String get voWifiSending => '正在傳送…';

  @override
  String get voWifiSendSMS => '傳送簡訊';

  @override
  String get voWifiTo => '收件人';

  @override
  String get voWifiFrom => '寄件人';

  @override
  String get voWifiAudioConnected => '音訊已連接';

  @override
  String get voWifiAnswer => '接聽';

  @override
  String get voWifiDecline => '拒絕';

  @override
  String get voWifiHangUp => '掛斷';

  @override
  String get voWifiReader => '讀卡機';

  @override
  String get voWifiReady => '就緒';

  @override
  String get voWifiComplete => '已完成';

  @override
  String get voWifiFailed2 => '失敗';

  @override
  String get voWifiInProgress => '進行中';

  @override
  String get voWifiWaiting => '等待中';

  @override
  String get voWifiWiFiCallingConnectionProgress => 'Wi-Fi 通話連線進度';

  @override
  String get voWifiCheckingConnection => '正在檢查連線…';

  @override
  String get voWifiReadingTheActiveSIM => '正在讀取目前啟用的 SIM…';

  @override
  String get voWifiPreparingEPDGNetworkPath => '正在準備 ePDG 網路路徑…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse => '正在等待 ePDG 的首次回應…';

  @override
  String get voWifiWaitingForCarrierAuthentication => '正在等待電信商驗證…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest => '正在回應電信商的身分要求…';

  @override
  String get voWifiProcessingSIMAKAAuthentication => '正在處理 SIM AKA 驗證…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult => '正在等待電信商驗證結果…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel => '正在確認已驗證的通道…';

  @override
  String get voWifiPreparingTheEncryptedTunnel => '正在準備加密通道…';

  @override
  String get voWifiConnectingToTheCarrierEPDG => '正在連接電信商 ePDG…';

  @override
  String get voWifiRegisteringWithIMS => '正在註冊 IMS…';

  @override
  String get voWifiIMSRegistered => 'IMS 已註冊';

  @override
  String get voWifiWaitingForIMSRegistration => '正在等待 IMS 註冊…';

  @override
  String get voWifiConnectionInterruptedRetrying => '連線中斷，正在重試…';

  @override
  String get voWifiConnectionFailed => '連線失敗';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      '應用程式在背景時工作階段已停止';

  @override
  String get voWifiDisconnected => '已中斷連線';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM => '可使用目前啟用的 SIM 連線';

  @override
  String get voWifiShowSensitiveInformation => '顯示敏感資訊';

  @override
  String get voWifiHideSensitiveInformation => '隱藏敏感資訊';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain => '無法完成操作。請再試一次。';

  @override
  String get voWifiSpeaker => '擴音';

  @override
  String get voWifiMute => '靜音';

  @override
  String get voWifiHideKeypad => '隱藏撥號鍵盤';

  @override
  String get voWifiEndCall => '結束通話';

  @override
  String get voWifiDeleteRecords => '刪除記錄？';

  @override
  String get voWifiCancel => '取消';

  @override
  String get voWifiDelete => '刪除';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain => '無法更新記錄。請再試一次。';

  @override
  String get voWifiDone => '完成';

  @override
  String get voWifiEdit => '編輯';

  @override
  String get voWifiDeselectAll => '取消全選';

  @override
  String get voWifiSelectAll => '全選';

  @override
  String get voWifiDeleteSelected => '刪除所選項目';

  @override
  String get voWifiRead => '已讀';

  @override
  String voWifiDeleteRecordCount(int count) {
    return '要從此裝置刪除所選的 $count 筆記錄嗎？此操作無法復原。';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '已選取 $count 筆記錄';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'IMEI 必須為 15 位數字';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI 必須為 15 位數字且檢查碼有效';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings => '無法儲存 Wi-Fi 通話設定';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      '此版本不包含原生 Wi-Fi 通話引擎';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit 拒絕了此操作，因為應用程式需要 VoIP 背景模式。';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive => '已有進行中的 Wi-Fi 通話工作階段';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling => '此讀卡機不支援 Wi-Fi 通話';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      '啟動 Wi-Fi 通話前，請先在「管理」中連接此讀卡機';

  @override
  String get voWifiTheSIMReaderDisconnected => 'SIM 讀卡機已中斷連線';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI => '目前啟用的 SIM 未提供 IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Wi-Fi 通話尚未就緒';

  @override
  String get voWifiIMSMessagingIsNotRegistered => 'IMS 訊息尚未註冊';

  @override
  String get voWifiSIMSessionChanged => 'SIM 工作階段已變更';

  @override
  String get voWifiSIMSessionHasEnded => 'SIM 工作階段已結束';

  @override
  String get voWifiSIMSessionWasCancelled => 'SIM 工作階段已取消。';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice => '無法在此裝置上儲存收到的簡訊';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall => '撥打電話需要麥克風權限。';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi => '開啟應用程式以連接 VoWiFi。';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      '連線前請先停止目前的 VoWiFi 工作階段。';

  @override
  String get voWifiConnectionCancelled => '連線已取消。';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'SIM 讀卡機在 30 秒內沒有回應。';

  @override
  String get voWifiNewWiFiSMS => '新的 Wi-Fi 簡訊';

  @override
  String get voWifiOpenToReadYourMessage => '開啟應用程式以閱讀訊息。';

  @override
  String get voWifiReaderInUse => 'Wi-Fi 通話正在使用讀卡機。管理設定檔前請先停止。';

  @override
  String get voWifiCouldNotConfirmConnectionState => '無法確認目前的連線狀態';

  @override
  String get voWifiCannotCorrectSIMCommandLength => '無法修正 SIM 指令長度';

  @override
  String get voWifiIncompleteSIMResponse => 'SIM 回應不完整';

  @override
  String get voWifiInvalidSIMCommandBatch => '無效的 SIM 指令批次';

  @override
  String get voWifiInvalidSIMCommandBatchSize => '無效的 SIM 指令批次大小';

  @override
  String get voWifiInvalidSIMCommandEncoding => '無效的 SIM 指令編碼';

  @override
  String get voWifiInvalidWiFiCallingResponse => '無效的 Wi-Fi 通話回應';

  @override
  String get voWifiInvalidIncomingSMSSegments => '無效的簡訊分段';

  @override
  String get voWifiSIMResponseExceedsSizeLimit => 'SIM 回應超過大小限制';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'SIM 讀卡機未能重新連線。請再試一次。';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'SIM 讀卡機已中斷連線。請重新連接後再次嘗試 Wi-Fi 通話。';

  @override
  String get voWifiTheNativeEngineReportedAnError => '原生引擎回報錯誤';

  @override
  String get voWifiTooManySIMResponseContinuations => 'SIM 回應的後續資料過多';

  @override
  String get voWifiUnknownWiFiCallingCallback => '不明的 Wi-Fi 通話回呼';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個使用中的工作階段',
      one: '1 個使用中的工作階段',
      zero: '沒有使用中的工作階段',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => '全部中斷連線';

  @override
  String get voWifiNoActiveSessions => '沒有使用中的 VoWiFi 工作階段';

  @override
  String get voWifiLoadSimFromDevicePage => '請在裝置頁面將 SIM 載入 VoWiFi。';

  @override
  String get voWifiLoadCurrentSim => '將目前的 SIM 載入 VoWiFi';

  @override
  String get voWifiSessions => '工作階段';

  @override
  String get voWifiMessagesSubtitle => '此 SIM 的訊息以及網路回傳的送達狀態。';

  @override
  String voWifiNoMessagesFor(String number) {
    return '沒有 $number 的訊息';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個號碼',
      one: '1 個號碼',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => '電信商服務簡訊';

  @override
  String get voWifiBinaryPayloadHidden => '二進位內容已隱藏';

  @override
  String get voWifiTapSenderToReply => '點選寄件人即可回覆';

  @override
  String get voWifiRecipient => '收件人';

  @override
  String voWifiRecipientFormat(String example) {
    return '請使用包含 + 和國碼的完整號碼，例如 $example。';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return '請輸入包含 + 和國碼的完整號碼，例如 $example';
  }

  @override
  String get voWifiSelectSendingNumber => '選擇傳送所用的號碼';

  @override
  String get voWifiSelectSendingNumberHint => '電話號碼優先顯示。';

  @override
  String get voWifiConnected => '已連接';

  @override
  String get voWifiRegistered => '已註冊';

  @override
  String get voWifiError => '錯誤';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return '可透過 $reader 收發簡訊 · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => '網路已接受訊息。';

  @override
  String get voWifiSubmissionFailed => '無法傳送訊息。';

  @override
  String get voWifiSubmitReportReceived => '已收到電信商的送出報告。';

  @override
  String get voWifiUpdate => '更新';

  @override
  String get voWifiDeliveryUpdate => '送達狀態';

  @override
  String voWifiToRecipient(String number) {
    return '傳送至 $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'SIM 狀態 $status';
  }

  @override
  String get adbBridgeTitle => '使用電腦連接';

  @override
  String get adbBridgeSubtitle => '透過一次性 ADB 工作階段存取卡片，無需 root 或 Shizuku';

  @override
  String get adbBridgeDescription =>
      '開啟與卡片的通道需要系統信任的呼叫者，而本應用程式不是。shell 使用者是，電腦可以透過 ADB 以 shell 身分啟動輔助程式。\n\n插上手機並開啟 USB 偵錯後，開啟連線、複製指令，並在倒數期間於電腦上執行。請保持該終端機開啟，關閉會結束工作階段。重新開機或更新應用程式後請重新連線。';

  @override
  String get adbBridgeStart => '開始連線';

  @override
  String get adbBridgeRestart => '重新開始連線';

  @override
  String get adbBridgeDisconnect => '中斷連線';

  @override
  String get adbBridgeCopy => '複製 ADB 指令';

  @override
  String get adbBridgeCopied => '已複製指令';

  @override
  String get adbBridgeConnected => '已連接';

  @override
  String get adbBridgeWaiting => '正在等待電腦…';

  @override
  String get adbBridgeDisconnected => '未連接';

  @override
  String adbBridgeWindow(int seconds) {
    return '請在 $seconds 秒內執行指令。';
  }

  @override
  String get seHalReaderTitle => 'SE HAL（直接存取）';

  @override
  String get seHalReaderSubtitle =>
      '透過 Secure Element HAL 存取 SIM 卡和內建 eSIM（需要 Shizuku）';

  @override
  String get seHalAdvancedSettings => 'SE HAL 進階設定';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot：借用通道 1';
  }

  @override
  String get seHalBorrowHint => '關閉時會開啟新通道。僅在通道 1 已選取 ISD-R 時才開啟此項。';

  @override
  String get seHalBorrowTitle => '借用通道 1？';

  @override
  String seHalBorrowWarning(int slot) {
    return '僅在 SIM$slot 的通道 1 目前已選取 ISD-R 時才開啟；將指令傳送到其他應用程式可能產生無法預期的後果。更換卡片後請關閉。';
  }

  @override
  String get seHalBorrowConfirm => '借用';

  @override
  String get seHalDownloadTitle => 'SE HAL：實驗性下載';

  @override
  String get seHalInstallWarning =>
      '將安裝此設定檔並保留現有的設定檔。完成前請勿使用其他 LPA 或取出 SIM。若失敗，再次使用激活碼前請先查看設定檔列表。';

  @override
  String get seHalPreviewWarning =>
      '預覽會與伺服器和卡片通訊，但不會安裝任何內容；安裝前會再次請您確認。在此期間請勿使用其他 LPA。';

  @override
  String get seHalAcceptInstall => '安裝';

  @override
  String get seHalContinuePreview => '繼續預覽';

  @override
  String get seHalDownloadUnusedQr => '下載（僅限未使用的 QR 碼）';

  @override
  String get seHalReturnToEnable => '返回設定檔列表以啟用';

  @override
  String get seHalSwitchTitle => 'SE HAL：啟用設定檔';

  @override
  String get seHalDisableTitle => 'SE HAL：停用設定檔';

  @override
  String get seHalEnableWarning =>
      '目前啟用的設定檔將被停用，連線可能會短暫中斷。若結果不明，請重新啟動裝置並確認後再試一次。';

  @override
  String get seHalDisableWarning => '透過此設定檔的通話和數據將會停止。若結果不明，請重新啟動裝置並確認後再試一次。';

  @override
  String get seHalAcceptSwitch => '啟用';

  @override
  String get seHalAcceptDisable => '停用';

  @override
  String get seHalStateChanged => '設定檔狀態已變更。若連線未恢復，請重新啟動裝置。';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL：$error\n結果不明。再試一次前，請先重新整理以確認設定檔狀態。';
  }

  @override
  String get seHalInstallNotVerified => 'SE HAL：無法確認安裝結果。再次使用激活碼前，請先查看設定檔列表。';

  @override
  String seHalDeleteUnknown(String error) {
    return '無法確認刪除結果：$error\n請重新整理設定檔列表以確認。';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc 獎勵';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc 入口網站';

  @override
  String get pluginEsimGgProfile => 'eSIM.gg 設定檔';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg 入口網站';

  @override
  String get pluginEsimGgWelcome => '歡迎使用 eSIM.gg 入口網站';

  @override
  String get pluginVisitWebsite => '造訪網站';

  @override
  String get omapiEuiccDetectedTitle => '讓此 eUICC 保持可用';

  @override
  String get omapiEuiccSystemDisableWarning =>
      '在 Android 系統設定中停用此 SIM/eSIM 插槽，可能會使 OMAPI 無法偵測到它。請改在本應用程式中啟用或切換設定檔。若插槽已停用，請在系統設定中重新啟用，並重新整理讀卡機列表。';

  @override
  String get deleteNotificationHistoryEntry => '刪除本機記錄項目';

  @override
  String get sendErrorReport => '傳送報告';

  @override
  String get sendErrorReportTitle => '要傳送錯誤報告嗎？';

  @override
  String get sendErrorReportMessage =>
      '這會將錯誤、您的裝置型號和應用程式最近的記錄檔傳送給開發者檢視。記錄檔可能包含您 eSIM 的 EID 和設定檔的 ICCID。';

  @override
  String errorReportSent(String reference) {
    return '已傳送報告。參考編號：$reference';
  }

  @override
  String get errorReportFailed => '無法傳送報告。請檢查連線後再試一次。';

  @override
  String get linklanPasswordHint => '6 位數卡片密碼（預設：EID 的最後六位數字）';

  @override
  String get omapiSwitchOutcomeUnknown =>
      '切換設定檔時 SIM 重新載入，無法讀取結果。切換可能已經生效；請先重新整理設定檔列表再重試。';

  @override
  String get scanQrCodeButton => '掃描 QR 碼';

  @override
  String get chooseQrPicture => '選擇圖片';

  @override
  String get pasteActivationCode => '貼上激活碼';

  @override
  String get enterServerDetails => '手動輸入資料';

  @override
  String get notAnEsimCode => '這個 QR 碼不是 eSIM 的 QR 碼。請找出電信商提供的 QR 碼。';

  @override
  String get clearServerOid => '移除伺服器 ID';

  @override
  String get usePresetServer => '電信商表示不需要激活碼';

  @override
  String usePresetServerSubtitle(String server) {
    return '在此卡儲存的伺服器 $server 上尋找 eSIM。';
  }

  @override
  String get restrictionsTitle => '此電信商設定的限制';

  @override
  String get restrictionCannotDisable => '此 eSIM 啟用後將無法停用，您將不能在此卡上切換到其他 eSIM。';

  @override
  String get restrictionCannotDelete => '此 eSIM 無法從卡片上刪除。';

  @override
  String get restrictionsAccept => '我已瞭解，仍要新增此 eSIM';

  @override
  String get restrictionsAcceptFirst => '請先接受電信商的限制';

  @override
  String get restrictionsNotAllowed =>
      '此 eSIM 帶有限制，而您的卡片不允許該電信商設定這些限制，因此無法安裝。請向電信商索取不含限制的 eSIM。';

  @override
  String get serverIdentityMismatch => '回應的伺服器與激活碼中的伺服器不符。未下載任何內容。請向電信商確認激活碼。';

  @override
  String get downloadDeclined => '您未接受電信商的限制，因此未新增 eSIM。';

  @override
  String get technicalDetails => '技術詳情';

  @override
  String get copyDetails => '複製詳情';

  @override
  String get copiedToClipboardShort => '已複製';

  @override
  String get errorCodeRefused => '電信商未接受此激活碼。它可能已被使用、已過期或輸入有誤。請向電信商索取新的激活碼。';

  @override
  String get errorNothingWaiting => '該伺服器上沒有等待此卡下載的 eSIM。請向電信商索取 QR 碼或激活碼。';

  @override
  String get errorWrongCard => '此 eSIM 是為另一張卡保留的。請電信商為這張卡核發。';

  @override
  String get errorConfirmationCodeWrong => '確認碼錯誤。請向電信商確認後再試一次。';

  @override
  String get errorTooManyTries => '此激活碼嘗試次數過多，已失效。請向電信商索取新的激活碼。';

  @override
  String get errorCodeExpired => '此激活碼已過期。請向電信商索取新的激活碼。';

  @override
  String get errorNotReleased => '電信商尚未發布此 eSIM。請稍後再試或聯絡電信商。';

  @override
  String get errorCardNotAccepted => '電信商不接受這類卡片。請詢問其是否支援可插拔的 eSIM 卡。';

  @override
  String get errorProviderRefused => '電信商的伺服器拒絕了要求。請稍後再試或聯絡電信商。';

  @override
  String get errorProviderUnreachable => '無法連接電信商的伺服器。請檢查網路連線後再試一次。';

  @override
  String get errorCardFull => '卡片空間不足。請刪除不再需要的 eSIM，然後再試一次。';

  @override
  String get errorAlreadyInstalled => '此 eSIM 已在卡片上。';

  @override
  String get errorInstallInterrupted => '安裝已中斷。請保持卡片連接並再試一次。';

  @override
  String get errorSomethingWrong => '發生問題。請再試一次。';

  @override
  String get networkCode => '網路代碼';

  @override
  String get cardInformation => '卡片資訊';

  @override
  String get noCardReplugHint => '若更換卡片後未能偵測到，請拔下讀卡機並重新插上。';

  @override
  String profileSwitchLabel(String name) {
    return '$name，啟用或停用';
  }

  @override
  String get identifiersShowAll => '全部顯示';

  @override
  String get identifiersMask => '依設定遮蔽';

  @override
  String get identifiersHideAll => '全部隱藏';

  @override
  String get redactionTitle => '資訊遮蔽';

  @override
  String get redactionSubtitle => '控制應用程式在螢幕上顯示的內容';

  @override
  String get redactionIdentifiers => '識別碼';

  @override
  String redactionFirst(int count) {
    return '前 $count 位';
  }

  @override
  String redactionMiddle(int count) {
    return '中間 $count 位';
  }

  @override
  String redactionLast(int count) {
    return '後 $count 位';
  }

  @override
  String get redactionProfileContent => '設定檔內容';

  @override
  String get redactionFakeProfile => '虛擬設定檔';

  @override
  String get redactionUseFakeProfile => '使用虛擬的本機設定檔';

  @override
  String get redactionNone => '不遮蔽';

  @override
  String get redactionNickname => '暱稱';

  @override
  String get redactionPhoneNumbers => '遮蔽電話號碼';

  @override
  String get redactionHideNickname => '不顯示暱稱';

  @override
  String get redactionCarrier => '遮蔽電信商';

  @override
  String get redactionCountryOnly => '僅顯示國家/地區';

  @override
  String get redactionTags => '標籤';

  @override
  String get redactionHideTags => '隱藏標籤';

  @override
  String get redactionIcon => '圖示';

  @override
  String get redactionHideIcon => '隱藏圖示';

  @override
  String get redactionRandomIcon => '使用隨機圖示';

  @override
  String get cloudSubtitle => '協助改善相容性和大小預測';

  @override
  String get cloudStatistics => '統計資料收集';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud 會收集匿名的安裝統計資料，以便更準確地預測設定檔大小和相容性問題。僅收集安裝資料，不含個人資訊。關閉後將無法使用大小預測。';

  @override
  String get cloudEnable => '啟用 Nekoko Cloud';

  @override
  String get cloudEnableSubtitle => '為改善資料庫貢獻一份心力';

  @override
  String get cloudEstimateSize => '估算設定檔大小';

  @override
  String get cloudEstimateSizeSubtitle => '預測已安裝設定檔的儲存空間用量';

  @override
  String get clearIconCache => '清除圖示快取';

  @override
  String get clearIconCacheSubtitle => '移除所有已快取的電信商圖示';

  @override
  String get clearIconCacheConfirmation => '將移除所有已快取的電信商圖示，需要時會重新下載。';

  @override
  String get clearAction => '清除';

  @override
  String get iconCacheCleared => '已清除圖示快取';

  @override
  String iconCacheClearFailed(String error) {
    return '無法清除圖示快取：$error';
  }

  @override
  String get notificationPermission => '通知權限';

  @override
  String get defaultPasswordSaved => '已儲存預設密碼';

  @override
  String get databaseFileNotFound => '找不到資料庫檔案。';

  @override
  String get databaseFolderNotFound => '找不到資料庫資料夾。';

  @override
  String databaseFolderOpenFailed(String error) {
    return '無法開啟資料庫資料夾：$error';
  }

  @override
  String tagsLoadFailed(String error) {
    return '無法載入標籤：$error';
  }

  @override
  String get toggleTorch => '開啟或關閉照明燈';

  @override
  String get resetToDefault => '還原為預設值';

  @override
  String get clearSearch => '清除搜尋';

  @override
  String get deleteReminder => '刪除提醒';

  @override
  String get readerWebBluetooth => '透過瀏覽器';

  @override
  String get readerBluetooth => '無線讀卡機';

  @override
  String get readerUsbConnect => '連接 USB 讀卡機';

  @override
  String get readerUsbConnectSubtitle => '透過瀏覽器（SCRP 讀卡機）';

  @override
  String get readerExtensionSubtitle => '適用於其他 USB 讀卡機';

  @override
  String get readerRemoteSubtitle => '其他裝置上的讀卡機';

  @override
  String get errorBluetoothLost => '藍牙讀卡機沒有回應。請開啟電源並放在附近，然後再試一次。';

  @override
  String get copyAddress => '複製位址';

  @override
  String get showOrHidePassword => '顯示或隱藏密碼';

  @override
  String get addAidTooltip => '新增 AID';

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
