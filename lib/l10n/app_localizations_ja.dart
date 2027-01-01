// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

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
  String get addBluetoothReader => 'Bluetooth リーダーを追加';

  @override
  String get bluetoothSetupFailed =>
      'Bluetooth リーダーを設定できませんでした。Bluetooth がオンで、リーダーが近くにあることを確認してから、もう一度お試しください。';

  @override
  String get settingsTitle => '設定';

  @override
  String get displaySettings => '表示設定';

  @override
  String get appearance => '外観';

  @override
  String get appearanceSubtitle => 'テーマ、レイアウト、表示設定を変更します';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get themeStyle => 'テーマスタイル';

  @override
  String get themeStyleSubtitle => 'Nekoko、MD3 のスタイルが選択できます';

  @override
  String get customDesign => 'Nekoko スタイル';

  @override
  String get stockMD3 => '標準的な MD3';

  @override
  String get waterfallLayout => 'ウォーターフォールレイアウト';

  @override
  String get waterfallLayoutSubtitle => 'ワイドスクリーンで Masonry スタイルのレイアウトを使用します';

  @override
  String get system => 'システム';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get language => '言語';

  @override
  String get systemLanguage => 'システム言語';

  @override
  String get general => '一般';

  @override
  String get ui => 'UI';

  @override
  String get autoLoadProfiles => 'プロファイルを自動で読み込む';

  @override
  String get autoLoadProfilesSubtitle => 'リーダーの選択時にプロファイルを読み込みます';

  @override
  String get loadProfileIcons => 'プロファイルアイコンを読み込む';

  @override
  String get loadProfileIconsSubtitle => 'eUICC からアイコンを取得します (低速)';

  @override
  String get useNekokoIcons => 'Nekoko Cloud からアイコンを取得';

  @override
  String get useNekokoIconsSubtitle => 'Nekoko からキャリアアイコンを取得します';

  @override
  String get forceDeviceDropdown => 'デバイスドロップダウンを強制';

  @override
  String get forceDeviceDropdownSubtitle => 'デバイスの選択で常にドロップダウンを使用します';

  @override
  String get sizeDisplayUnit => 'サイズの表示単位';

  @override
  String get sizeDisplayUnitSubtitle => 'サイズ表示で使用する単位形式を指定します';

  @override
  String get phoneFormat => '電話番号の形式';

  @override
  String get phoneFormatSubtitle => '電話番号の表示形式を指定します';

  @override
  String get notifications => '通知';

  @override
  String get notificationSettings => '通知の設定';

  @override
  String get notificationSettingsSubtitle => '自動処理と削除を設定します';

  @override
  String get notificationHistory => '通知の履歴';

  @override
  String get notificationHistorySubtitle => '送信済みの通知を検索、管理、再送信します';

  @override
  String get tagsAndReminders => 'タグとリマインダー';

  @override
  String get tagManager => 'タグの管理';

  @override
  String get tagManagerSubtitle => 'プロファイルのタグを作成または編集します';

  @override
  String get tagReminders => 'タグのリマインダー';

  @override
  String get tagRemindersSubtitle => '日付のタグに基づいて通知をスケジュールします';

  @override
  String get manageTagsAndReminders => 'タグの管理とリマインダー';

  @override
  String get manageTagsAndRemindersSubtitle => 'タグを構成、テストアラートと通知の権限を確認します';

  @override
  String get viewScheduledReminders => 'スケジュール済みのリマインダーを表示';

  @override
  String get viewScheduledRemindersSubtitle => 'タグベースのリマインダーを管理します';

  @override
  String get connectivity => '接続性';

  @override
  String get remoteReaders => 'リモートリーダー';

  @override
  String get remoteReadersSubtitle => 'RemoCard コンパニオンアプリを構成します';

  @override
  String get enableBle => 'Bluetooth コネクター';

  @override
  String get enableBleSubtitle => 'Bluetooth リーダーのスキャンと接続を有効化します';

  @override
  String get enableCcid => 'USB CCID コネクター';

  @override
  String get enableCcidSubtitle => 'USB スマートカードリーダーを有効化します (CCID)';

  @override
  String get enableOmapi => 'OMAPI コネクター';

  @override
  String get enableOmapiSubtitle =>
      'OMAPI ベースの eUICC 管理のための Open Mobile API 機能を有効化します';

  @override
  String get enableTmapi => 'Telephony API コネクター';

  @override
  String get enableTmapiSubtitle =>
      'Telephony ベースの eUICC 管理のための Open Mobile API 機能を有効化します';

  @override
  String get readerTypes => 'リーダーの種類';

  @override
  String get readerTypesSubtitle => 'リーダーの種類 (CCID、Bluetooth、リモートなど) を管理します';

  @override
  String get enabledReaderTypes => '有効なリーダーの種類';

  @override
  String get enabledReaderTypesSubtitle => 'アプリで利用可能なリーダーの種類を制御します';

  @override
  String get remoteReaderSettings => 'リモートリーダー設定';

  @override
  String get remoteReaderSettingsSubtitle => 'リモートリーダーサーバーと接続を構成';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle => 'USB スマートカードリーダーと PC/SC デバイス';

  @override
  String get phoenixReaderTitle => 'Phoenix シリアルリーダー';

  @override
  String get phoenixReaderSubtitle =>
      'COM ポート接続の RS-232 Phoenix/Smartmouse リーダー (PL2303、CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle => 'Bluetooth LE スマートカードリーダーとライター';

  @override
  String get remoteReadersTitle => 'リモートリーダー';

  @override
  String get remoteReadersConnectorSubtitle => 'ネットワーク接続されたリモートスマートカードリーダー';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle => 'Open Mobile API 経由の内蔵 SIM カードスロット';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle => 'Telephony API経由の内蔵eSIM';

  @override
  String get remoteServerConfiguration => 'リモートサーバー構成';

  @override
  String get remoteServerConfigurationSubtitle => 'リモートリーダーサーバーと接続設定を管理';

  @override
  String get enableBrowser => 'ブラウザを有効化する';

  @override
  String get enableBrowserSubtitle => 'ストア、購入、ヘルプなどのブラウザタブを追加で表示します';

  @override
  String get transport => '転送';

  @override
  String get disableRefreshFlags => '更新フラグを無効化';

  @override
  String get disableRefreshFlagsSubtitle => '外部リーダーには適用されません';

  @override
  String get apduMaxSegmentSize => 'APDU 最大セグメントのサイズ';

  @override
  String get apduMaxSegmentSizeSubtitle => 'APDU チャンクごとの最大サイズを設定します';

  @override
  String get ensureSingleChannel => '単一チャネルの確保';

  @override
  String get ensureSingleChannelSubtitle => '新しい論理チャネルを開く前に他の論理チャネルを閉じます';

  @override
  String get analytics => '解析とクラウドサービス';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle => 'インストールデータを解析して予測精度を向上させます';

  @override
  String get developer => '開発者';

  @override
  String get developerMode => '開発者モード';

  @override
  String get developerModeSubtitle => '高度なデバッグ機能を有効化します';

  @override
  String get exportDatabase => 'データベースをエクスポート';

  @override
  String get exportDatabaseSubtitle => 'ローカルデータベースのコピーを保存します';

  @override
  String get openDatabaseFolder => 'データベースフォルダを開く';

  @override
  String get openDatabaseFolderSubtitle => 'データベースファイルを含むフォルダを開きます';

  @override
  String get decodeAsn1 => 'ASN.1 ログのデコード (低速)';

  @override
  String get decodeAsn1Subtitle => 'パフォーマンスが低下する可能性があります';

  @override
  String get viewAppLogs => 'アプリのログを表示';

  @override
  String get viewAppLogsSubtitle => '収集されたアプリのログを表示します';

  @override
  String get about => 'アプリについて';

  @override
  String get version => 'バージョン';

  @override
  String get build => 'ビルド';

  @override
  String get checkUpdates => '更新を確認';

  @override
  String get checkUpdatesSubtitle => '開始時に最新のバージョンを確認';

  @override
  String get licenses => 'オープンソースライセンス';

  @override
  String get licensesSubtitle => '使用されているオープンソースライブラリのライセンス情報です';

  @override
  String get noUpdatesFound => '更新はありません';

  @override
  String get profilesTitle => 'プロファイル';

  @override
  String get switchEstkSlot => 'eSTK スロットを切り替え';

  @override
  String get notificationsButton => '通知';

  @override
  String get downloadProfile => 'eSIM を追加';

  @override
  String get reconnect => '再接続';

  @override
  String get bluetoothNotConnected => 'Bluetooth が未接続です';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Bluetooth が有効になっていることと、デバイスが近くにあるか確認してください。「接続」をタップして、デバイスの使用を開始してください。';

  @override
  String get bluetoothConnectionFailed => 'Bluetooth の接続に失敗しました';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'Bluetooth デバイスの接続に失敗しました。\n\n$error';
  }

  @override
  String get removeDevice => 'リモートデバイス';

  @override
  String get retryConnection => '接続';

  @override
  String get remoteConnectionFailed => 'リモートリーダーの接続に失敗しました';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'リモートサーバーが実行中であり、アクセスが可能か確認します。\n\n$error';
  }

  @override
  String get errorBluetoothTimeout => 'Bluetooth の操作がタイムアウトしました。やり直してください。';

  @override
  String get errorOmapiSecurity =>
      'カードへのアクセスが拒否されました。このカードは、このアプリによる管理を許可していない可能性があります。';

  @override
  String get errorApplicationNotFound =>
      'eSIM カードではないようです。通常の SIM カードには eSIM を保存できません。';

  @override
  String get changeSettings => '設定を変更';

  @override
  String get connectCompatibleReader => 'eSIM カードを接続してください';

  @override
  String get connectReaderMessageBle =>
      'Bluetooth 対応の eUICC を持っている場合は、互換性のある Bluetooth デバイスをスキャンすることもできます。';

  @override
  String get connectReaderMessageNoBle => 'CCID リーダーがコンピューターに接続されているか確認してください。';

  @override
  String get downloadSmartCardExtension => 'スマートカードの拡張機能をダウンロード';

  @override
  String get smartCardExtensionMessage =>
      'このブラウザで USB CCID リーダーにアクセスするには拡張機能が必要です。';

  @override
  String get scanForBluetooth => 'Bluetooth でスキャン';

  @override
  String get connectRemote => 'リモートに接続';

  @override
  String get noCardDetected => 'カードが未検出です';

  @override
  String get noCardDetectedMessage => 'このスロットは非対応または有効な eUICC が見つかりません。';

  @override
  String get noDataLoaded => '未接続';

  @override
  String get loadProfiles => '接続';

  @override
  String get disconnect => '切断';

  @override
  String get disconnecting => '切断中...';

  @override
  String get profilesEmpty => 'カード上にプロファイルがありません';

  @override
  String get profilesEmptyMessage => 'この eUICC カードは空です。';

  @override
  String get renameProfile => 'プロファイル名を変更';

  @override
  String get nickname => 'ニックネーム';

  @override
  String get enterProfileNickname => 'プロファイルのニックネームを入力';

  @override
  String get profileNicknameNote => '説明: タグは、「タグの管理」メニューから個別に管理されます。';

  @override
  String get useProfileIcon => 'プロファイルアイコンを使用';

  @override
  String get useProfileIconSubtitle => 'eSIM カードのアイコンを使用します';

  @override
  String get removeCustomIcon => 'カスタムアイコンを削除';

  @override
  String get noRemoteIcon => 'このオペレーターにはリモートアイコンがありません';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ok => 'OK';

  @override
  String get save => '保存';

  @override
  String get delete => '削除';

  @override
  String get refresh => '更新';

  @override
  String get initializing => '初期化中...';

  @override
  String get refreshingProfiles => 'プロファイルを更新中...';

  @override
  String get retrievingEid => 'EID と情報を取得中...';

  @override
  String get updatingProfile => 'プロファイルを更新中...';

  @override
  String get manageIsdR => 'ISD-R AID を管理';

  @override
  String get manageIsdRSubtitle => 'eUICC のデフォルトアプリ ID を構成します';

  @override
  String get transportFailed => '転送が失敗しました';

  @override
  String get remoteTransportFailedMessage =>
      'リモートサーバーに接続しましたが、コマンドが失敗しました。これは通常、リモートデバイスが一時的にビジー状態であるか、カードから切断されていることを意味します。再試行しますか？';

  @override
  String get retry => '再試行';

  @override
  String get scanningForReaders => 'リーダーからスキャン中...';

  @override
  String get switchedEstkSlot => 'eSTK スロットを切り替えました';

  @override
  String get scanningForUnresponsiveDevices => '応答のないデバイスをスキャン中...';

  @override
  String get resettingConnection => '接続を再設定中...';

  @override
  String get connectingToReader => 'リーダーに接続中...';

  @override
  String get waitingForBluetooth => 'Bluetooth がオンになるのを待っています...';

  @override
  String get connectingOverBluetooth => 'Bluetooth で接続中...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Bluetooth で接続中 ($attempt/$total 回目)...';
  }

  @override
  String get discoveringReaderServices => 'リーダーのサービスを検索中...';

  @override
  String get settingUpBluetoothLink => 'Bluetooth リンクを設定中...';

  @override
  String get authenticatingWithReader => 'リーダーを認証中...';

  @override
  String get initializingReader => 'リーダーを初期化中...';

  @override
  String get switchingReaderToEuiccMode => 'リーダーを eUICC モードに切り替え中...';

  @override
  String get waitingForReaderRestart => 'リーダーの再起動を待っています...';

  @override
  String get moreOptions => 'その他のオプション';

  @override
  String get retrievingProfiles => 'プロファイルを取得中...';

  @override
  String get savingProfileMetadata => 'プロファイルのメタデータを保存中...';

  @override
  String get enablingProfile => 'プロファイルを有効化中...';

  @override
  String get disablingProfile => 'プロファイルを無効化中...';

  @override
  String get deleteProfile => 'プロファイルを削除';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'プロファイル $profileName を削除しますか？\nこの操作は元に戻せません。ほとんどの QR コードは 1 回しか使えないため、通信事業者から新しいコードをもらう必要がある場合があります。';
  }

  @override
  String get deletingProfile => 'プロファイルを削除中...';

  @override
  String get deleting => '削除中...';

  @override
  String get dataUsage => 'データの使用量';

  @override
  String get details => '詳細';

  @override
  String get rename => '名前を変更';

  @override
  String get changeIcon => 'アイコンを変更';

  @override
  String get manageTags => 'タグを管理';

  @override
  String get copyIccid => 'ICCID をコピー';

  @override
  String get notificationProcessingError => '通知の処理中は操作を実行できません';

  @override
  String get operationInProgressError => '作業が進行中です。お待ちください。';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID をコピーしました: $iccid';
  }

  @override
  String get operationRestricted => '操作の制限';

  @override
  String get notificationProcessingDownloadError =>
      '通知の処理がまだ進行中です。完了するまでお待ち下さい。新しいプロファイルをダウンロードしてください。';

  @override
  String get operational => '運用';

  @override
  String get test => 'テスト';

  @override
  String get provisioning => 'プロビジョニング';

  @override
  String get profileDetails => 'プロファイルの詳細';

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
  String get profileDetailsSubtitle => 'プロファイルスロットの eUICC からの情報';

  @override
  String get enabled => '有効化済み';

  @override
  String get disabled => '無効化済み';

  @override
  String get tagsManagedSeparately => '説明: タグは、「タグの管理」メニューから個別に管理されます。';

  @override
  String get changeProfileIcon => 'プロファイルアイコンを変更';

  @override
  String get selectFromGallery => 'ギャラリーから選択';

  @override
  String get nekokoOperatorIcon => 'Nekoko オペレーターのアイコン';

  @override
  String get iconFromEsim => 'eSIM カードのアイコン';

  @override
  String updateIconFailed(Object error) {
    return 'アイコンの更新に失敗しました: $error';
  }

  @override
  String get failedToReadImage => '画像の読み込みに失敗しました';

  @override
  String get failedToProcessImage => '画像の処理に失敗しました';

  @override
  String get customIconSet => 'カスタムアイコンの設定に成功しました';

  @override
  String get noMccMnc => 'このプロファイルは MCC/MNC は使用できません';

  @override
  String get fetchingRemoteIcon => 'リモートアイコンを取得中...';

  @override
  String get remoteIconSaved => 'リモートアイコンをカスタムアイコンとして保存しました';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'リモートアイコンの取得に失敗しました: $error';
  }

  @override
  String get noProfileIcon => '有効なプロファイルが見つかりません';

  @override
  String get profileIconSaved => 'プロファイルアイコンをカスタムアイコンとして保存しました';

  @override
  String get customIconRemoved => 'カスタムアイコンを削除しました';

  @override
  String get failed => '失敗しました';

  @override
  String euiccError(Object action) {
    return 'プロファイルを$actionしようとしたときに、eUICC がエラーを返しました。';
  }

  @override
  String get dismiss => '破棄';

  @override
  String get dataPlan => 'データプラン';

  @override
  String get used => '使用済み';

  @override
  String get total => '合計';

  @override
  String expires(Object date) {
    return '期限: $date';
  }

  @override
  String get close => '閉じる';

  @override
  String get server => 'サーバー';

  @override
  String get switchFailed => '切り替えに失敗しました';

  @override
  String get deviceRefreshFailed => 'デバイスの更新に失敗しました';

  @override
  String get euiccOptions => 'eUICC のオプション';

  @override
  String get euiccInfo => 'eUICC 情報';

  @override
  String get hideEid => 'EID を非表示';

  @override
  String get showEid => 'EID を表示';

  @override
  String get copyEid => 'EID をコピー';

  @override
  String get eidCopied => 'EID をクリップボードにコピーしました';

  @override
  String get connectRemotes => 'リモートに接続';

  @override
  String get configureRemotes => 'リモートを構成';

  @override
  String get connectingToRemoteReaders => 'バックグラウンドでリモートリーダーに接続中です...';

  @override
  String get noRemoteReadersFound => 'リモートリーダーが見つかりません';

  @override
  String connectedRemoteReaders(Object count) {
    return '$count 個のリモートリーダーに接続しました';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'リモートリーダーの接続に失敗しました: $error';
  }

  @override
  String get remoteReaderPassword => 'リモートリーダーのパスワード';

  @override
  String get remoteReaderPasswordSubtitle => 'このリモートリーダーはパスワードが必要です。';

  @override
  String get password => 'パスワード';

  @override
  String get deleteConnection => '接続を削除';

  @override
  String get connect => '接続';

  @override
  String get remoteReaderConnectionFailed => 'リモートリーダーの接続に失敗しました';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'リモートサーバーが実行中であり、アクセス可能か確認してください。\n\n$error';
  }

  @override
  String get connectReader => '開始するには、互換性のあるリーダーを接続してください。';

  @override
  String get connectReaderSubtitleBle =>
      'Bluetooth カードリーダーの場合は、電源を入れて近くに置き、スキャンしてください。USB リーダーの場合は、カードを入れてから接続してください。';

  @override
  String get connectReaderSubtitleCcid =>
      'eSIM カードを USB カードリーダーに入れてから、リーダーを接続してください。';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Phoenix (シリアル) リーダーが接続されていることを確認し、「設定」→「リーダーの種類」で有効にしてください。';

  @override
  String get connectReaderSubtitleDesktop =>
      'CCID リーダーが接続されていることを確認してください。Phoenix シリアルリーダーの場合は、「設定」→「リーダーの種類」で有効にしてください。';

  @override
  String get downloadExtension => 'スマートカードの拡張機能をダウンロード';

  @override
  String get downloadExtensionSubtitle =>
      'このブラウザで USB CCID リーダーにアクセスするには拡張機能が必要です。';

  @override
  String get cardUnsupported => 'カードが非対応です';

  @override
  String get cardUnsupportedSubtitle =>
      'eSIM を保存できない通常の SIM カードか、このリーダーでは使えないカードの可能性があります。別のアプリがカードを使用している場合は、そのアプリを閉じてからもう一度お試しください。';

  @override
  String get omapiWelcome =>
      '良い点は、使用中のデバイスで OMAPI が対応しており、リムーバブルカードと互換性がある可能性が高いことです。';

  @override
  String get supportedDevices => '対応しているデバイス';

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
  String get aboutAram => 'ARA-M について';

  @override
  String get accessDenied => 'アクセス拒否';

  @override
  String get accessDeniedSubtitle =>
      'カードを管理できるアプリはカードのメーカーが決めており、このアプリはリストに含まれていません。外付けのカードリーダーでは使える場合があります。';

  @override
  String get noCardDetectedSubtitle => 'eSIM カードを入れてから、「更新」をタップしてください。';

  @override
  String get noProfilesInstalled => 'このカードにはまだ eSIM がありません';

  @override
  String get noProfilesInstalledSubtitle =>
      'カードは正常に動作しています。通信事業者から QR コードまたはアクティベーションコードで受け取った eSIM を追加してください。';

  @override
  String get cardRefreshingTitle => 'カードを更新しました';

  @override
  String get cardRefreshingMessage =>
      'カードの状態を更新しています。現時点ではプロファイルの一覧を取得できません。数秒間待った後に再度お試しください。';

  @override
  String get useRemoteIcon => 'リモートアイコンを使用';

  @override
  String get bleDisconnectedTitle => 'Bluetooth が切断されました';

  @override
  String get bleDisconnectedMessage =>
      'カードリーダーとの接続が突然切断されました。カードリーダーが近くにある、または電源が入っているか確認してください。';

  @override
  String get cardStuckRefreshingMessage =>
      'プロファイルの状態を変更中です - 動作しない場合は手動で再接続してください。';

  @override
  String get cardNeedsReplugTitle => 'SIM カードを挿し直してください';

  @override
  String get cardNeedsReplugMessage =>
      '現在このカードを管理できません。カードを取り出して入れ直してから、もう一度お試しください。';

  @override
  String get activationCodeTitle => 'アクティベーションコード';

  @override
  String get activationCodeSubtitle =>
      '通信事業者から QR コードまたはアクティベーションコードが提供されます。お持ちのほうを使ってください。';

  @override
  String get fullActivationCodeLabel => 'アクティベーションコード';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$マッチング ID';

  @override
  String get pasteFromClipboardTooltip => 'クリップボードから貼り付け';

  @override
  String get selectFromGalleryTooltip => 'ギャラリーから選択';

  @override
  String get scanQrCodeTooltip => 'QR コードをスキャン';

  @override
  String get smdpAddressLabel => 'SM-DP+ アドレス';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'マッチング ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'SM-DP+ OID';

  @override
  String get confirmationCodeLabel => '確認コード';

  @override
  String get confirmationCodeHint => '確認コードを入力';

  @override
  String get continueButton => '続行';

  @override
  String get invalidLpaClipboard =>
      'コピーしたテキストにアクティベーションコードが含まれていません。アクティベーションコードは LPA:1\$ で始まります。';

  @override
  String get invalidFqdnFormat => 'サーバー名を入力してください (例: smdp.io)';

  @override
  String get invalidMatchingIdChars => 'マッチング ID に無効な文字が含まれています';

  @override
  String get invalidOidFormat => '無効な OID 形式 (例: 1.2.840...)';

  @override
  String get activationCodeRequired => '先にアクティベーションコードを入力してください';

  @override
  String get invalidLpaFormatGeneric =>
      'これは eSIM のアクティベーションコードではありません。コードは LPA:1\$ で始まります。';

  @override
  String get smdpAddressRequired => 'SM-DP+ が必要です';

  @override
  String get loadingNotifications => '通知を読み込み中...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle => 'Wi-Fi 通話を有効化します (Beta)';

  @override
  String get vowifiDisclaimerTitle => '実験的な VoWiFi を有効にしますか？';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi は実験的な機能です。お使いの携帯電話事業者と直接通信し、生の APDU に対応した互換性のある外付け SIM/eSIM リーダーでのみ動作します。事業者やリーダーによって互換性は異なります。';

  @override
  String get vowifiAutoRenewTitle => 'セッションを自動更新';

  @override
  String get vowifiAutoRenewSubtitle =>
      '残り時間が 10% 未満のセッションを更新します。必要に応じてプロファイルの切り替えと認証を行います。';

  @override
  String get vowifiAutoRenewEnabled => '自動更新が有効';

  @override
  String get vowifiAutoRenewDue => '更新時期です (残り 10% 未満)';

  @override
  String get processing => '処理中...';

  @override
  String get analyzingImage => '画像を解析中...';

  @override
  String get noQrFoundInImage => '画像から QR コードが見つかりません';

  @override
  String get invalidAcInImage => '画像に無効なアクティベーションコードが見つかりました';

  @override
  String get invalidAcFormatDetailed =>
      'アクティベーションコードの形式が無効です。LPA:1\$ で始まっている必要があります...';

  @override
  String get downloadProfileTitle => 'eSIM を追加';

  @override
  String get connectingToEuicc => 'カードに接続中...';

  @override
  String get gettingChallenge => 'カードを読み取り中...';

  @override
  String get authenticatingWithSmdp => '通信事業者に接続中...';

  @override
  String get verifyingSignatures => '通信事業者を確認中...';

  @override
  String get retrievingMetadata => 'eSIM を検索中...';

  @override
  String get preparingDownload => 'ダウンロードを準備中...';

  @override
  String get preparingEuicc => 'カードを準備中...';

  @override
  String get fetchingProfilePackage => 'eSIM をダウンロード中...';

  @override
  String installing(Object sent, Object total) {
    return 'インストール中です。カードを外さないでください。\n$sent / $total バイト';
  }

  @override
  String get finalizing => '完了処理中...';

  @override
  String get profileInstalledSuccessfully => 'プロファイルのインストールが成功しました！';

  @override
  String get provider => 'プロバイダー';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'ストレージ';

  @override
  String get free => '空き容量';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => '証明書をエクスポート';

  @override
  String get euiccCert => 'eUICC 証明書';

  @override
  String get eumCert => 'EUM 証明書';

  @override
  String get enterConfirmationCode => 'キャリアが要求する確認コードを入力してください';

  @override
  String get confirmationCodeRequired => '確認コードが必要です';

  @override
  String get download => 'ダウンロード';

  @override
  String get installationSuccessful => 'eSIM を追加しました';

  @override
  String get installationSuccessMessage => 'カードに保存されました。オンにすると使用できます。';

  @override
  String get consumed => '消費';

  @override
  String get enableProfileNow => '今すぐオンにする';

  @override
  String get done => '完了';

  @override
  String get profileEnabledSuccessfully => 'プロファイルの有効化に成功しました';

  @override
  String get enterNewProfileName => '簡単に識別できるように、プロファイルの新しい名前を入力してください。';

  @override
  String get profileName => 'プロファイル名';

  @override
  String get profileNameHint => '例: 出張';

  @override
  String get profileRenamedSuccessfully => 'プロファイル名の変更が成功しました';

  @override
  String get downloadFailed => 'eSIM は追加されませんでした';

  @override
  String get tryAgain => '再試行';

  @override
  String get savedSuccessfully => '保存に成功しました';

  @override
  String get saveCertificate => '証明書を保存';

  @override
  String get searchingForReaders => 'リーダーを検索中...';

  @override
  String get initializationError => '初期化エラー';

  @override
  String get noReadersFound => 'リーダーが見つかりません';

  @override
  String get noReadersFoundMessage =>
      '互換性のあるリーダーを接続するか、BLE デバイスをスキャンで eSIM プロファイルを管理します。';

  @override
  String get scanBle => 'BLE をスキャン';

  @override
  String get reminderDetails => 'リマインダーの詳細';

  @override
  String get profileNotFound => 'プロファイルが見つかりません';

  @override
  String get resending => '再送信中...';

  @override
  String get noAddressInNotification => '通知データにアドレスがありません';

  @override
  String get sentSuccessfully => '送信が成功しました';

  @override
  String get sendFailed => '送信が失敗しました';

  @override
  String get copiedCurl => 'cURL コマンドをクリップボードにコピーしました';

  @override
  String get noAddressToExport => 'エクスポートするアドレスがありません';

  @override
  String get noHistoryAvailable => '履歴はありません';

  @override
  String get searchByIccid => 'ICCID で検索...';

  @override
  String get resendNotification => '通知を再送信';

  @override
  String get exportAsCurl => 'cURL をエクスポート';

  @override
  String get viewDetails => '詳細を表示';

  @override
  String get deleteEntry => 'エントリを削除';

  @override
  String activeReminders(int count) {
    return '$count 個の有効なリマインダーがあります';
  }

  @override
  String get noScheduledReminders => 'スケジュール済みのリマインダーはありません';

  @override
  String get remindersAppearWhen => 'プロファイルに日付のタグを追加すると、リマインダーが表示されます。';

  @override
  String activeTagsCount(int count) {
    return 'すべてのプロファイルで有効なタグが $count 個あります';
  }

  @override
  String get searchTagsOrProfiles => 'タグまたはプロファイルを検索...';

  @override
  String get noTagsFound => 'タグが見つかりません';

  @override
  String get addTagsFromProfileMenu => 'プロファイル編集メニューからタグを追加することで、ここに表示されます。';

  @override
  String get expired => '期限切れ';

  @override
  String daysLeft(int count) {
    return '残り $count 日';
  }

  @override
  String hoursLeft(int count) {
    return '残り $count 時間';
  }

  @override
  String get expiresSoon => 'まもなく期限切れ';

  @override
  String get soon => '近日';

  @override
  String get activeTags => '有効なタグ';

  @override
  String get addNewTag => '新しいタグを追加';

  @override
  String get noTagsAssigned => 'このプロファイルにはタグが割り当てられていません。';

  @override
  String get textTagHint => 'テキストタグ (例: 仕事、旅行)';

  @override
  String get addDateExpiryTag => '日付/有効期限のタグを追加';

  @override
  String get addNoteOptional => '説明を追加 (任意)';

  @override
  String get add => '追加';

  @override
  String get noteHint => '例: 有効期限、10GB など';

  @override
  String get invalidHexString => '無効な Hex 文字列';

  @override
  String get resetToDefaults => 'デフォルトにリセット';

  @override
  String get resetToDefaultsSuccess => 'デフォルトにリセット';

  @override
  String get addAidHex => 'AID を追加 (Hex)';

  @override
  String get manageAutoNotif => '自動通知処理を管理';

  @override
  String get automaticProcessing => '自動処理';

  @override
  String get notifProcessingInfo =>
      '通知を処理することで、eUICC と SM-DP+ サーバー (キャリア) 間の同期が容易になります。送信済みの通知を削除すると、カードのストレージをクリーンに保つことができます。';

  @override
  String get enabling => '有効化中';

  @override
  String get afterEnabling => 'プロファイルの有効化後';

  @override
  String get disabling => '無効化中';

  @override
  String get afterDisabling => 'プロファイルの無効化後';

  @override
  String get installation => 'インストール';

  @override
  String get afterDownload => 'プロファイルのダウンロード後';

  @override
  String get deletion => '削除';

  @override
  String get afterDeletion => 'プロファイルの削除後';

  @override
  String get autoSend => '自動で送信';

  @override
  String get autoSendSubtitle => 'サーバーに自動で送信します';

  @override
  String get autoRemove => '自動で削除';

  @override
  String get autoRemoveSubtitle => '送信後にカードから削除します';

  @override
  String get removeWithoutSending => '送信をしないで削除';

  @override
  String get removeWithoutSendingSubtitle => '使用上の注意: サーバーに通知されません';

  @override
  String get permissionsActive => '権限が有効';

  @override
  String get permissionsRequired => '権限が必要です';

  @override
  String get appCanSendNotif => 'アプリはシステム通知を送信できます';

  @override
  String get requiredForReminders => 'リマインダーアラートに必要です';

  @override
  String get unsupportedPlatformCheck =>
      'このプラットフォームは権限の確認に対応していません。手動でテストを行ってください。';

  @override
  String get couldNotVerifyStatus => '状態を確認できませんでした。設定を手動で確認してください。';

  @override
  String get testNotificationTitle => 'テスト通知';

  @override
  String get seconds => '秒';

  @override
  String get startTest => 'テストを開始';

  @override
  String get sendingNotif => '送信中...';

  @override
  String get hostIpLabel => 'ホスト名 / IP';

  @override
  String get portLabel => 'ポート';

  @override
  String get passwordOptionalLabel => 'パスワード (任意)';

  @override
  String get configuredServers => '構成済みのサーバー';

  @override
  String get secureHttps => 'セキュア (HTTPS)';

  @override
  String get insecureHttp => '非セキュア (HTTP)';

  @override
  String get urlCopied => 'URL をコピーしました';

  @override
  String get serverAddedSuccessfully => 'サーバーの追加が成功しました';

  @override
  String get authFailedCheckPassword => '認証に失敗しました。パスワードを確認してください。';

  @override
  String get addNewServer => '新しいサーバーを追加';

  @override
  String get autoLoadRemotes => 'リモートデバイスを自動で読み込む';

  @override
  String get autoLoadRemotesSubtitle => 'アプリの起動時に設定されたサーバーに自動で接続します';

  @override
  String get getRemoCardGitHub => 'GitHub から RemoCard を入手';

  @override
  String get instructions => '説明:';

  @override
  String get instruction1 => '1. Android デバイスに RemoCard をインストールします。';

  @override
  String get instruction2 => '2. RemoCard アプリでサーバーを起動します。';

  @override
  String get instruction3 => '3. ここに IP アドレスを入力します。';

  @override
  String get instruction4 => '4. すべてのリモート SIM スロットがデバイスリストに表示されます。';

  @override
  String get appLogsCopied => 'ログをクリップボードにコピーしました';

  @override
  String get aramInfoTitle => 'ARA-M 情報';

  @override
  String get aramInfoSubtitle => 'アクセスルールアプレットの詳細';

  @override
  String get whatIsAram => 'ARA-M とは何ですか？';

  @override
  String get aramDescription =>
      'アクセスルールアプレット (ARA-M) は、eUICC (eSIM) および SIM カード上のメカニズムであり、プロファイルの管理やローレベルの操作の実行を許可するアプリを定義します。アプリのハッシュがカードの ARA-M の許可リストに存在しない場合、Android のシステムはアクセスをブロックして「アクセス拒否」のエラーを返します。';

  @override
  String get appCertHashes => 'アプリ証明書のハッシュ';

  @override
  String get aramHashInstruction =>
      'このアプリにアクセスを許可するには、カードの ARA-M ルールに以下の SHA-1 証明書のハッシュを追加する必要がある場合があります。このハッシュは、現在のアプリビルドの証明書に固有するものです。';

  @override
  String get aramSigningHistoryInstruction =>
      'Android のバージョン間の互換性を保つため、以下のすべての SHA-1 証明書ハッシュをカードの ARA-M ルールに追加してください。アプリの署名鍵を更新した後は、Android のバージョンによって、検証済みの署名履歴のうち異なる証明書が確認される場合があります。';

  @override
  String get certSha1Hash => '証明書の SHA-1 ハッシュ';

  @override
  String get unavailable => '利用不可';

  @override
  String get troubleshooting => 'トラブルシューティング';

  @override
  String get troubleStep1 => '正しいカードリーダーを使用しているか確認してください。';

  @override
  String get troubleStep2 =>
      '物理カードを使用する場合は、それがテストカードか製品版のカードかを確認してください (製品版のカードは ARA-M がロックされていることが多いです)。';

  @override
  String get troubleStep3 =>
      '上記のハッシュはアプリのデバッグバージョン、通常バージョン、特権バージョン (Magisk) のいずれを使用するかによって異なります。';

  @override
  String get troubleStep4 =>
      '一部の Android API 制限を回避可能な、特権バージョン (Magisk) の使用をご検討ください。';

  @override
  String get hashCopied => 'クリップボードにハッシュをコピーしました';

  @override
  String get aidCopied => 'クリップボードに AID をコピーしました';

  @override
  String get lastSeen => '最終確認';

  @override
  String get unknownProvider => '不明なプロバイダー';

  @override
  String get unknownProfile => '不明なプロファイル';

  @override
  String get tags => 'タグ';

  @override
  String get noTags => 'タグなし';

  @override
  String records(int count) {
    return '$count 個のレコードがあります';
  }

  @override
  String get bytes => 'バイト';

  @override
  String get responseCode => 'レスポンスコード';

  @override
  String get responseBody => 'レスポンス本文';

  @override
  String get type => 'タイプ';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のプロファイル',
      one: '1 個のプロファイル',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'ISD-R AID';

  @override
  String get configureDefaultAids => 'デフォルトのアプリ ID を構成します';

  @override
  String get addAidHexHint => 'AID を追加 (Hex)';

  @override
  String get notificationProcessing => '通知';

  @override
  String get manageAutoNotification => '自動通知処理を管理します';

  @override
  String get notificationProcessingHelp =>
      '通知を処理することで、eUICC と SM-DP+ サーバー (キャリア) 間の同期が容易になります。送信済みの通知を削除すると、カードのストレージをクリーンに保つことができます。';

  @override
  String get notificationProcessingTimings => '処理を行うタイミング';

  @override
  String get notificationProcessingTimingsHelp =>
      '自動通知処理を実行するタイミングを選択してください。一部の安全性で重要なタイミングは、開発者モードが有効化されている場合でのみ無効化できます。';

  @override
  String get afterEnablingProfile => 'プロファイルの有効化後';

  @override
  String get afterDisablingProfile => 'プロファイルの無効化後';

  @override
  String get afterProfileDownload => 'プロファイルのダウンロード後';

  @override
  String get afterProfileDeletion => 'プロファイルの削除後';

  @override
  String get initialLoad => '読み込みをした後';

  @override
  String get processNotificationsOnInitialLoad => 'プロファイルの読み込み完了後に通知を処理します';

  @override
  String get afterSwitchingProfile => 'プロファイルを切り替えた後';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'プロファイルの有効化または無効化後に通知を処理します';

  @override
  String get beforeProfileDownload => 'プロファイルをインストールする前';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'プロファイルのダウンロードを開始する前に通知を処理します';

  @override
  String get afterProfileInstalled => 'プロファイルをインストールした後';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'プロファイルをインストール後に通知を処理します';

  @override
  String get processNotificationsAfterProfileDeletion => 'プロファイルを削除後に通知を処理します';

  @override
  String get developerModeRequiredToDisableTiming =>
      'このタイミングを無効化するには、開発者モードを有効化してください。';

  @override
  String get sendToServerAutomatically => '自動でサーバーに送信';

  @override
  String get removeFromCardAfterSending => '送信後にカードから削除';

  @override
  String get removeWithoutSendingCaution => '使用上の注意: サーバーに通知されません';

  @override
  String get reminderSettings => 'リマインダーの設定';

  @override
  String get appCanSendNotifications => 'アプリはシステム通知を送信できます';

  @override
  String get requiredForReminderAlerts => 'リマインダーアラートで必要です';

  @override
  String get enable => '有効';

  @override
  String get permissionCheckNotSupported =>
      'このプラットフォームは権限の確認に対応していません。手動でテストを行ってください。';

  @override
  String get testNotification => 'テスト通知';

  @override
  String get notificationsDisabledMessage =>
      '通知が無効になっています。リマインダーを受け取るには、システム設定で通知を有効にしてください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get applicationLogs => 'アプリのログ';

  @override
  String get refreshReload => '更新/再読み込み';

  @override
  String get toggleAutoScroll => '自動スクロールを切り替え';

  @override
  String get refreshDevices => 'デバイスを更新';

  @override
  String get scanBluetooth => 'Bluetooth をスキャン';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => '接続に失敗しました';

  @override
  String get downloadRemoCard => 'RemoCard をダウンロード';

  @override
  String get remoCardAndroidApp => 'リモートコントロール用の Android アプリです';

  @override
  String get resentSuccessfully => '再送信に成功しました';

  @override
  String get resendFailed => '再送信に失敗しました';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'シーケンス';

  @override
  String get date => '日付';

  @override
  String errorWithDetails(String error) {
    return 'エラー: $error';
  }

  @override
  String exportFailed(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get sasAccreditation => 'SAS 認定';

  @override
  String get firmwareVersion => 'ファームウェアバージョン';

  @override
  String get beeSimFirmwareAction => 'BeeSIM ファームウェアを更新';

  @override
  String get beeSimFirmwareTitle => 'BeeSIM ファームウェアを更新';

  @override
  String get beeSimFirmwareWarning =>
      'BeeSIM のファームウェア更新が利用可能です。完了するまで、カードへの給電、Bluetooth の接続、アプリの起動状態を維持してください。更新を中断すると、カードが一時的に使用できなくなる場合があります。';

  @override
  String get beeSimFirmwareConfirm => 'ファームウェアを更新';

  @override
  String get platformSupport => 'プラットフォームの対応';

  @override
  String get rspVersion => 'RSP バージョン';

  @override
  String get bppVersion => 'BPP バージョン';

  @override
  String get gpVersion => 'グローバルプラットフォームのバージョン';

  @override
  String get certInfrastructure => '証明書のインフラストラクチャー';

  @override
  String get configuredAddresses => '設定済みのアドレス';

  @override
  String get defaultSmdpAddress => '既定の SM-DP+';

  @override
  String get rootDsAddress => 'ルート SM-DS';

  @override
  String get euiccSignCi => 'eUICC 署名 CI';

  @override
  String get euiccVerifyCi => 'eUICC 検証 CI';

  @override
  String get none => 'なし';

  @override
  String keysCount(int count) {
    return '$count 個のキー';
  }

  @override
  String get state => '状態';

  @override
  String get profileClass => 'クラス';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'EUICC の仕様';

  @override
  String get sending => '送信中...';

  @override
  String get failedToSaveTags => 'タグの保存に失敗しました';

  @override
  String get note => '説明';

  @override
  String get notificationDetails => 'ダウンロードの詳細';

  @override
  String get unknown => '不明';

  @override
  String get status => '状態';

  @override
  String get sent => '送信';

  @override
  String get pending => '保留中';

  @override
  String get notifTypeInstall => 'インストール';

  @override
  String get notifTypeDelete => '削除';

  @override
  String get notifTypeEnable => '有効';

  @override
  String get notifTypeDisable => '無効';

  @override
  String get notifTypeRpmEnable => 'RPM を有効';

  @override
  String get notifTypeRpmDisable => 'RPM を無効';

  @override
  String get notifTypeRpmDelete => 'RPM を削除';

  @override
  String get notifTypeLoadRpm => 'RPM を読み込み';

  @override
  String confirmDeleteNotification(int seq) {
    return '「#$seq」の通知を削除してもよろしいですか？';
  }

  @override
  String get notificationRemoved => '通知を削除しました';

  @override
  String failedToRemove(String error) {
    return '削除に失敗しました: $error';
  }

  @override
  String get curlCopied => '抽出済みの cURL コマンドをクリップボードにコピーしました';

  @override
  String failedToGenerateCurl(String error) {
    return 'cURL の生成に失敗しました: $error';
  }

  @override
  String get noNotificationAddress => '通知のアドレスがありません';

  @override
  String get sendingNotification => '通知を送信中...';

  @override
  String get notifSentSuccessfully => '通知の送信に成功しました';

  @override
  String get failedToSendNotification => '通知の送信に失敗しました';

  @override
  String errorSendingNotification(String error) {
    return '通知の送信に失敗しました: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count 個が保留中';
  }

  @override
  String get currentReader => '現在のリーダー';

  @override
  String get errorLoadingNotifications => '通知の読み込み中にエラーが発生しました';

  @override
  String get allCaughtUp => '項目は以上です';

  @override
  String get sequence => 'シーケンス';

  @override
  String get operation => '操作';

  @override
  String get profileNameLabel => 'プロファイル名';

  @override
  String get failedToSend => '送信に失敗しました';

  @override
  String get onCard => 'カード上';

  @override
  String get sendNotification => '通知を送信';

  @override
  String get deleteNotification => '通知を削除';

  @override
  String get noNotifications => '通知はありません';

  @override
  String get batchDownloadTitle => '一括ダウンロード';

  @override
  String get batchDownloadHint => '複数の LPA コードをここに貼り付け (1 行につき 1 個、最大 20 個)';

  @override
  String foundLpaCodes(int count) {
    return '$count 個の LPA コードが見つかりました';
  }

  @override
  String get startBatch => '開始';

  @override
  String get noLpaCodesFound => '有効な LPA コードが見つかりません';

  @override
  String get insufficientSpaceStoppingBatch => '空き容量が不足しています。一括ダウンロードを停止します。';

  @override
  String get exportCsv => 'CSV にエクスポート';

  @override
  String get exportedSuccessfully => 'エクスポートが成功しました';

  @override
  String get exportResults => 'エクスポートの結果';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => '確認コード';

  @override
  String get size => 'サイズ';

  @override
  String get message => 'メッセージ';

  @override
  String get remainingSpace => '残りの空き容量';

  @override
  String get stopBatch => '停止';

  @override
  String get stopping => '停止中...';

  @override
  String get remove => '削除';

  @override
  String get updateAvailable => '更新が利用可能です';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return '$appName の新しいバージョン (v$version b$build) が利用可能です。今すぐ更新しますか？';
  }

  @override
  String get updateAction => '更新';

  @override
  String get later => '後で';

  @override
  String get changelog => '更新履歴';

  @override
  String get sortBy => '並べ替え';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => '国';

  @override
  String get sortAscending => '昇順';

  @override
  String get sortDescending => '降順';

  @override
  String get searchProfiles => 'プロファイルを検索...';

  @override
  String get noProfilesMatch => '検索に一致するプロファイルはありません。';

  @override
  String get sortDefault => 'デフォルト';

  @override
  String get sortNickname => 'ニックネーム';

  @override
  String get showProfileSearch => 'プロファイルの検索を表示';

  @override
  String get showProfileSearchSubtitle => 'プロファイルリストに検索バーと並べ替えバーを表示します';

  @override
  String get noReaderFound => 'リーダーが見つかりません。eUICC アダプターを接続してください。';

  @override
  String get readyToInstallProfile => 'プロファイルをインストールする準備ができました。';

  @override
  String get downloadHere => 'ダウンロードはこちら';

  @override
  String get manage => '管理';

  @override
  String get buyCard => 'カード';

  @override
  String get buyData => 'データ';

  @override
  String get selectDevice => 'デバイスを選択';

  @override
  String get selectReaderTitle => 'カードを選択';

  @override
  String get authorizeSigning => '署名を承認';

  @override
  String get signingDescription => 'ウェブサイトが eUICC からのセキュアな署名を要求します。';

  @override
  String get smdpAddress => 'SM-DP+ アドレス';

  @override
  String get sign => '署名';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のプロファイルがインストール済み',
      one: '1 個のプロファイルがインストール済み',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => '予想のダウンロードサイズ';

  @override
  String get phoneFormatInternationalOnly => 'E.164 番号のみ';

  @override
  String get phoneFormatInternationalAndMobile => 'E.164 番号とモバイル';

  @override
  String get phoneFormatInternationalAndAll => 'E.164 番号と国際電話';

  @override
  String get phoneFormatOff => 'OFF';

  @override
  String get settings_item_unit_b => 'バイト';

  @override
  String get settings_item_unit_kb => 'KB (1,000 バイト)';

  @override
  String get settings_item_unit_kib => 'KiB (1,024 バイト)';

  @override
  String get settings_item_unit_adaptive_si => 'バイト / KB に適応';

  @override
  String get settings_item_unit_adaptive_bi => 'B / KiB に適応';

  @override
  String get insufficientStorageWarning => '空き容量が不足しているため、インストールに失敗する可能性があります。';

  @override
  String get estimateProfileSize => 'プロファイルサイズの推定';

  @override
  String get estimateProfileSizeSubtitle => 'ダウンロード前にプロファイルのメタデータサイズを推定します';

  @override
  String get customize => 'カスタマイズ';

  @override
  String get customizeDescription => 'ライター用の新しい 6 文字の 16 進数名とパスワードを指定してください。';

  @override
  String get customizeSuccess => 'ライターをカスタマイズしました。デバイスをペアリングし直してください。';

  @override
  String customizeFailed(String error) {
    return 'ライターのカスタマイズに失敗しました: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle => '既定のパスワードが変更されます';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'このデバイスは既定のパスワードで接続されています。名前を変更すると、パスワードは $password に設定されます。再接続する前にこのパスワードを保存してください。';
  }

  @override
  String get savedBleDevices => '以前に接続した BLE デバイス';

  @override
  String get savedBleDevicesSubtitle => 'この端末に保存されているデバイス名とパスワードを表示します';

  @override
  String get savedBleDevicesDescription =>
      '各項目はローカルに保存された NBLESim のパスワードです。既定のパスワードも保存されます。';

  @override
  String get noSavedBleDevices => '以前に接続した BLE デバイスはありません。';

  @override
  String get deviceName => 'デバイス名';

  @override
  String get success => '成功しました';

  @override
  String get devicePasswordHint => '6 文字の 16 進数またはパスワードの文字列';

  @override
  String get sixHexChars => '6 桁の 16 進数';

  @override
  String get database => 'データベース';

  @override
  String exportSuccess(String path) {
    return 'データベースを「$path」にエクスポートしました';
  }

  @override
  String get importDatabase => 'データベースをインポート';

  @override
  String get importDatabaseSubtitle => '別のデータベースファイルから行を統合します';

  @override
  String get importDatabaseDialogTitle => 'データベースファイルを選択してインポートします';

  @override
  String get importDatabaseTitle => 'データベースをインポート';

  @override
  String get importDatabaseContent =>
      '選択したデータベースの行が、現在のデータベースに統合されます。同じキーを持つ既存の行は上書きされます。続行しますか？';

  @override
  String get import => 'インポート';

  @override
  String get importSuccess => 'データベースをインポートしました';

  @override
  String importFailed(String error) {
    return 'データベースのインポートに失敗しました: $error';
  }

  @override
  String get resetDatabase => 'データベースをリセット';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle => 'アプリのデータをすべて消去してリセットします';

  @override
  String get resetDatabaseTitle => 'アプリのデータベースをリセット';

  @override
  String get resetDatabaseContent =>
      'ローカルに保存されているすべてのデータ、設定、ログを完全に削除とアプリを終了します。続行しますか？';

  @override
  String get deleteDatabase => 'データベースを削除';

  @override
  String resetFailed(String error) {
    return 'データベースのリセットに失敗しました: $error';
  }

  @override
  String get deviceImei => 'デバイスの IMEI (TAC)';

  @override
  String get deviceImeiSubtitle => 'プロファイルのダウンロードに使用されます';

  @override
  String get editDeviceImei => 'デバイスの IMEI を編集';

  @override
  String get editDeviceImeiInfo =>
      '16 桁 (8 バイト) を入力してください。標準の IMEI は 35 から始まります。';

  @override
  String get imeiDigits => 'IMEI (数字)';

  @override
  String get importAction => 'インポート';

  @override
  String get transferTitle => 'eSIM を転送';

  @override
  String get transferAction => 'このデバイスに転送';

  @override
  String get transferCheckingEligibility => '資格を確認中…';

  @override
  String get transferReadingSource => 'ソース SIM を読み込み中…';

  @override
  String get transferContactingCarrier => 'キャリアにコンタクト中…';

  @override
  String get transferIneligibleReader =>
      'このプロファイルはリーダーで転送できません。送信元の SIM の認証情報 (EAP-AKA) にアクセスできません。';

  @override
  String get transferNoEntitlement =>
      'このプロファイルのキャリア転送設定が見つかりませんでした。エンタイトルメントサーバーを手動で入力してください。';

  @override
  String transferSourceCarrier(String carrier) {
    return 'ソースキャリア: $carrier';
  }

  @override
  String get transferConfirmTitle => 'このサブスクリプションを転送しますか？';

  @override
  String get transferConfirmBody =>
      'キャリアはサブスクリプションをこの eUICC に再発行します。転送時の一環として元のプロファイルが削除される場合があります。';

  @override
  String get transferStart => '転送を開始';

  @override
  String get transferDownloadingProfile => '転送したプロファイルをダウンロード中…';

  @override
  String get transferDeleteSourceTitle => 'ソースプロファイルを削除';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'キャリアはプロファイルの有効化前に $iccid のソースプロファイルを削除することを要求しています。今すぐ削除しますか？';
  }

  @override
  String get transferDeleteSourceConfirm => '削除と続行';

  @override
  String get transferUserInputSubmit => '送信';

  @override
  String get transferAccept => '許可';

  @override
  String get transferReject => '拒否';

  @override
  String get transferPendingActivation =>
      '現在、キャリアがこのサブスクリプションの有効化処理を行っています。まもなく完了するため、この画面を閉じて後ほどご確認ください。';

  @override
  String get transferDismissed => 'キャリアが転送を拒否しました。';

  @override
  String get transferDelayedDownload =>
      'キャリアからプロファイルがまもなく配信されます。プロファイルをインストール後にインストール済みの ICCID を入力して完了です。';

  @override
  String get transferInstalledIccid => 'インストール済みの ICCID';

  @override
  String get transferSuccess => '転送が完了しました';

  @override
  String transferFailed(String error) {
    return '転送に失敗しました: $error';
  }

  @override
  String get transferManualServerTitle => 'エンタイトルメントサーバー (高度)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'ソースプロファイルを準備中…';

  @override
  String get transferSwitchSourceTitle => '先にこのプロファイルを有効化しますか？';

  @override
  String get transferSwitchSourceBody =>
      '転送するには、先にこのプロファイルを有効化する必要があります。カードによっては、有効化したプロファイルのアクセスルールによってこのアプリがブロックされることがあります。その場合は、SIM Toolkit で前のプロファイルに戻すとアクセスできるようになります。';

  @override
  String get transferSwitchSourceConfirm => '有効化して続行';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'このプロファイルのアクセスルールがこのアプリをブロックするため、有効化後にカードへアクセスできなくなった可能性があります。SIM Toolkit で前のプロファイルに戻してから、アプリを開き直してください。\n\n$error';
  }

  @override
  String get transferClose => '閉じる';

  @override
  String get transferContinue => '続行';

  @override
  String get transferSmdsDiscovering => 'SM-DS 経由でプロファイルを検出中…';

  @override
  String get transferSmdsNoProfiles => 'SM-DS による検出では、保留中のプロファイルは見つかりませんでした。';

  @override
  String get transferSelectProfile => 'ダウンロードするプロファイルを選択';

  @override
  String get discoverProfiles => 'このカード宛ての eSIM を検索 (SM-DS)';

  @override
  String get discoveringProfiles => 'プロファイルを検出中…';

  @override
  String get discoveryNoProfiles =>
      'このカード宛ての eSIM はありません。通信事業者から QR コードまたはアクティベーションコードを受け取っている可能性があります。';

  @override
  String get transferSmdsServerTitle => 'SM-DS サーバー';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId - $address';
  }

  @override
  String get downloadBusyCannotLeave => '現在の処理が終わるまでお待ちください。';

  @override
  String get qrtrReaderTitle => 'Qualcomm モデム (QRTR)';

  @override
  String get qrtrReaderSubtitle => 'Qualcomm の低レベルモデムプロトコル (Shizuku が必要)';

  @override
  String get qrtrReaderSocketDenied =>
      'このファームウェアの SELinux ポリシーでブロックされました。ADB で起動した Shizuku はモデムバスを開けません。このデバイスで QRTR を使うには、root で Shizuku を起動する必要があります。';

  @override
  String get voWifiCallHistory => '通話履歴';

  @override
  String get voWifiRefreshCallHistory => '通話履歴を更新';

  @override
  String get voWifiKeypad => 'キーパッド';

  @override
  String get voWifiAllCalls => 'すべての通話';

  @override
  String get voWifiMissed => '不在着信';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      '通話履歴を読み込めませんでした。下に引いて再試行してください。';

  @override
  String get voWifiNoCallHistoryYet => '通話履歴はまだありません';

  @override
  String get voWifiCompleted => '完了';

  @override
  String get voWifiInCall => '通話中';

  @override
  String get voWifiFailed => '失敗';

  @override
  String get voWifiDeclinedBusy => '拒否 / 話し中';

  @override
  String get voWifiNotAnswered => '応答なし';

  @override
  String get voWifiInterruptedFinalStateUnknown => '中断 · 最終状態は不明';

  @override
  String get voWifiConnecting => '接続中';

  @override
  String get voWifiIncoming => '着信';

  @override
  String get voWifiOutgoing => '発信';

  @override
  String get voWifiUnknownCaller => '不明な発信者';

  @override
  String get voWifiDuration => '通話時間';

  @override
  String get voWifiUseNumberInDialer => 'ダイヤラーで番号を使う';

  @override
  String get voWifiFilterMessages => 'メッセージを絞り込む';

  @override
  String get voWifiAll => 'すべて';

  @override
  String get voWifiInbox => '受信箱';

  @override
  String get voWifiSent => '送信済み';

  @override
  String get voWifiUnhideToSearch => '検索するには表示してください';

  @override
  String get voWifiSearch => '検索';

  @override
  String get voWifiNewMessage => '新規メッセージ';

  @override
  String get voWifiMessages => 'メッセージ';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'メッセージを読み込めませんでした。下に引いて再試行してください。';

  @override
  String get voWifiNoConversations => '会話はありません';

  @override
  String get voWifiNoReceivedMessagesYet => '受信メッセージはまだありません';

  @override
  String get voWifiNoSentMessagesYet => '送信メッセージはまだありません';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      '通話や SMS を受けるには、Wi-Fi 通話を接続し、アプリを前面に表示したままにしてください。';

  @override
  String get voWifiMessageHidden => 'メッセージは非表示です';

  @override
  String get voWifiYesterday => '昨日';

  @override
  String get voWifiConversations => '会話';

  @override
  String get voWifiReply => '返信';

  @override
  String get voWifiReceived => '受信済み';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed => '送信済み (配信未確認)';

  @override
  String get voWifiSubmitting => '送信処理中';

  @override
  String get voWifiRecents => '履歴';

  @override
  String get voWifiCall => '発信';

  @override
  String get voWifiDeleteDigit => '1 桁削除';

  @override
  String get voWifiIdle => '待機中';

  @override
  String get voWifiCalling => '発信中';

  @override
  String get voWifiRinging => '呼び出し中';

  @override
  String get voWifiIncomingCall => '着信';

  @override
  String get voWifiEndingCall => '通話を終了中';

  @override
  String get voWifiCallEnded => '通話終了';

  @override
  String get voWifiDeclined => '拒否しました';

  @override
  String get voWifiBusy => '話し中';

  @override
  String get voWifiSubmitted => '送信処理済み';

  @override
  String get voWifiWiFiCalling => 'Wi-Fi 通話';

  @override
  String get voWifiDial => 'ダイヤル';

  @override
  String get voWifiBack => '戻る';

  @override
  String get voWifiConnectionSettings => '接続設定';

  @override
  String get voWifiConnectionOverview => '接続の概要';

  @override
  String get voWifiOverview => '概要';

  @override
  String get voWifiRecentCalls => '最近の通話';

  @override
  String get voWifiIncomingOutgoingAndMissed => '着信、発信、不在着信';

  @override
  String get voWifiGroupedBySIMAndNumber => 'SIM と番号ごとに表示';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB CCID スマートカードリーダー';

  @override
  String get voWifiBluetoothSIMReader => 'Bluetooth SIM リーダー';

  @override
  String get voWifiMyNumber => '自分の番号';

  @override
  String get voWifiCopied => 'コピーしました';

  @override
  String get voWifiCopyMyNumber => '自分の番号をコピー';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      '通信事業者から電話番号が提供されていません';

  @override
  String get voWifiConnectionDetails => '接続の詳細';

  @override
  String get voWifiStoppingWiFiCalling => 'Wi-Fi 通話を停止中…';

  @override
  String get voWifiPleaseWait => 'お待ちください…';

  @override
  String get voWifiStopWiFiCalling => 'Wi-Fi 通話を停止';

  @override
  String get voWifiConnect => '接続';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      '通信事業者の設定は、有効な SIM から検出されます';

  @override
  String get voWifiEPDGHostOptional => 'ePDG ホスト (任意)';

  @override
  String get voWifiProxyURLOptional => 'プロキシ URL (任意)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 は Mac ではなくこの iPhone を指します。Mac のプロキシを使うには、Mac の LAN アドレスを入力してください。';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (任意)';

  @override
  String get voWifiSipBridge => 'SIP ブリッジ';

  @override
  String get voWifiSipBridgeDescription => '自分の SIP サーバーからこの SIM で発着信します';

  @override
  String get voWifiSipServer => 'SIP サーバー';

  @override
  String get voWifiSipTransport => 'トランスポート';

  @override
  String get voWifiSipUserName => 'ユーザー名';

  @override
  String get voWifiSipAuthUserOptional => '認証名 (任意)';

  @override
  String get voWifiSipPassword => 'パスワード';

  @override
  String get voWifiSipForwardTo => '着信時に呼び出す内線 (任意)';

  @override
  String get voWifiSipAllowOutgoing => 'SIP サーバーからこの SIM での発信を許可';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'SIP サーバーで発信できる人は誰でも、この SIM の料金負担で発信できるようになります。緊急通報には対応していません。';

  @override
  String get voWifiSipBridgeNote =>
      'リーダーを接続し、アプリを開いたままにしてください。画面は点灯したままになり、アプリがバックグラウンドになると iOS がブリッジを停止します。この iPhone と SIP サーバー間の通話音声は暗号化されません。';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'SIP サーバーに接続中…';

  @override
  String get voWifiSipRegistered => 'SIP サーバーに接続済み';

  @override
  String get voWifiSipCallBridged => 'この通話は SIP サーバー上にあります';

  @override
  String get voWifiSipServerInvalid => 'SIP サーバーはホスト名または host:port で指定してください';

  @override
  String get voWifiSipUserNameInvalid => 'SIP ユーザー名が未入力か無効です';

  @override
  String get voWifiSipForwardToInvalid => '呼び出す SIP 内線が無効です';

  @override
  String get voWifiSipCredentialsRefused => 'SIP サーバーがユーザー名またはパスワードを拒否しました';

  @override
  String get voWifiSipServerNotResolved => 'SIP サーバー名を解決できませんでした';

  @override
  String get voWifiSipCertificateNotTrusted => 'SIP サーバーの証明書は信頼されていません';

  @override
  String get voWifiSipServerDidNotAnswer => 'SIP サーバーが応答しませんでした';

  @override
  String get voWifiSipCouldNotSavePassword => 'SIP パスワードを保存できませんでした';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'プロファイルの管理やリーダーの変更の前に、Wi-Fi 通話を停止してください。';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      '通話には iPhone のシステム通話画面を使用します。リーダーの SMS は Apple の「メッセージ」とは別に保存されます。バックグラウンドやロック中は、iOS が待機中の接続を一時停止することがあります。前面に戻すかネットワークが変わると接続を確認し、必要に応じて再接続します。その間、新しい通話と SMS は確認を待ちます。アプリを強制終了するとセッションが終了するため、開き直してから手動で再接続してください。';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => '電話番号';

  @override
  String get voWifiCountryCodeAndNumber => '+ 国番号と電話番号';

  @override
  String get voWifiHideKeyboard => 'キーボードを隠す';

  @override
  String get voWifiCalls => '通話';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      '着信の準備完了 · システム画面で応答 / 拒否';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      '着信を受けるには Wi-Fi 通話を接続してください';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'このデバイスに通話履歴を保存できませんでした';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls => '着信、発信、不在着信';

  @override
  String get voWifiAllMessages => 'すべてのメッセージ';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'リーダーの最近のメッセージがここに表示されます。';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'このデバイスに保存されています。送信したメッセージの配信は確認されていません。';

  @override
  String get voWifiMessage => 'メッセージ';

  @override
  String get voWifiWriteAMessage => 'メッセージを入力…';

  @override
  String get voWifiSending => '送信中…';

  @override
  String get voWifiSendSMS => 'SMS を送信';

  @override
  String get voWifiTo => '宛先';

  @override
  String get voWifiFrom => '差出人';

  @override
  String get voWifiAudioConnected => '音声接続済み';

  @override
  String get voWifiAnswer => '応答';

  @override
  String get voWifiDecline => '拒否';

  @override
  String get voWifiHangUp => '電話を切る';

  @override
  String get voWifiReader => 'リーダー';

  @override
  String get voWifiReady => '準備完了';

  @override
  String get voWifiComplete => '完了';

  @override
  String get voWifiFailed2 => '失敗';

  @override
  String get voWifiInProgress => '進行中';

  @override
  String get voWifiWaiting => '待機中';

  @override
  String get voWifiWiFiCallingConnectionProgress => 'Wi-Fi 通話の接続状況';

  @override
  String get voWifiCheckingConnection => '接続を確認中…';

  @override
  String get voWifiReadingTheActiveSIM => '有効な SIM を読み取り中…';

  @override
  String get voWifiPreparingEPDGNetworkPath => 'ePDG のネットワーク経路を準備中…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse => 'ePDG の最初の応答を待っています…';

  @override
  String get voWifiWaitingForCarrierAuthentication => '通信事業者の認証を待っています…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest => '通信事業者の ID 要求に応答中…';

  @override
  String get voWifiProcessingSIMAKAAuthentication => 'SIM AKA 認証を処理中…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      '通信事業者の認証結果を待っています…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel => '認証済みトンネルを確認中…';

  @override
  String get voWifiPreparingTheEncryptedTunnel => '暗号化トンネルを準備中…';

  @override
  String get voWifiConnectingToTheCarrierEPDG => '通信事業者の ePDG に接続中…';

  @override
  String get voWifiRegisteringWithIMS => 'IMS に登録中…';

  @override
  String get voWifiIMSRegistered => 'IMS 登録済み';

  @override
  String get voWifiWaitingForIMSRegistration => 'IMS 登録を待っています…';

  @override
  String get voWifiConnectionInterruptedRetrying => '接続が中断されました。再試行中…';

  @override
  String get voWifiConnectionFailed => '接続に失敗しました';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'アプリがバックグラウンドの間にセッションが停止しました';

  @override
  String get voWifiDisconnected => '切断済み';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM => '有効な SIM で接続できます';

  @override
  String get voWifiShowSensitiveInformation => '機密情報を表示';

  @override
  String get voWifiHideSensitiveInformation => '機密情報を隠す';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      '操作を完了できませんでした。もう一度お試しください。';

  @override
  String get voWifiSpeaker => 'スピーカー';

  @override
  String get voWifiMute => 'ミュート';

  @override
  String get voWifiHideKeypad => 'キーパッドを隠す';

  @override
  String get voWifiEndCall => '通話を終了';

  @override
  String get voWifiDeleteRecords => '履歴を削除しますか？';

  @override
  String get voWifiCancel => 'キャンセル';

  @override
  String get voWifiDelete => '削除';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      '履歴を更新できませんでした。もう一度お試しください。';

  @override
  String get voWifiDone => '完了';

  @override
  String get voWifiEdit => '編集';

  @override
  String get voWifiDeselectAll => '選択をすべて解除';

  @override
  String get voWifiSelectAll => 'すべて選択';

  @override
  String get voWifiDeleteSelected => '選択項目を削除';

  @override
  String get voWifiRead => '既読';

  @override
  String voWifiDeleteRecordCount(int count) {
    return '選択した $count 件をこのデバイスから削除しますか？この操作は元に戻せません。';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count 件を選択中';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'IMEI は 15 桁で入力してください';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI は 15 桁で、チェックディジットが正しい必要があります';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings => 'Wi-Fi 通話の設定を保存できませんでした';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'このビルドではネイティブの Wi-Fi 通話エンジンを利用できません';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'アプリに VoIP バックグラウンドモードが必要なため、CallKit がトランザクションを拒否しました。';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Wi-Fi 通話のセッションはすでに有効です';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'このリーダーは Wi-Fi 通話に対応していません';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Wi-Fi 通話を開始する前に、「管理」でこのリーダーを接続してください';

  @override
  String get voWifiTheSIMReaderDisconnected => 'SIM リーダーが切断されました';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      '有効な SIM から IMSI を取得できませんでした';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Wi-Fi 通話の準備ができていません';

  @override
  String get voWifiIMSMessagingIsNotRegistered => 'IMS メッセージングが登録されていません';

  @override
  String get voWifiSIMSessionChanged => 'SIM セッションが変わりました';

  @override
  String get voWifiSIMSessionHasEnded => 'SIM セッションが終了しました';

  @override
  String get voWifiSIMSessionWasCancelled => 'SIM セッションはキャンセルされました。';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      '受信した SMS をこのデバイスに保存できませんでした';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      '発信するにはマイクの許可が必要です。';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi => 'VoWiFi を接続するにはアプリを開いてください。';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      '接続する前に、現在の VoWiFi セッションを停止してください。';

  @override
  String get voWifiConnectionCancelled => '接続をキャンセルしました。';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'SIM リーダーが 30 秒以内に応答しませんでした。';

  @override
  String get voWifiNewWiFiSMS => '新しい Wi-Fi SMS';

  @override
  String get voWifiOpenToReadYourMessage => 'メッセージを読むにはアプリを開いてください。';

  @override
  String get voWifiReaderInUse =>
      'Wi-Fi 通話がリーダーを使用しています。プロファイルを管理する前に停止してください。';

  @override
  String get voWifiCouldNotConfirmConnectionState => '現在の接続状態を確認できませんでした';

  @override
  String get voWifiCannotCorrectSIMCommandLength => 'SIM コマンドの長さを修正できません';

  @override
  String get voWifiIncompleteSIMResponse => 'SIM の応答が不完全です';

  @override
  String get voWifiInvalidSIMCommandBatch => 'SIM コマンドのバッチが無効です';

  @override
  String get voWifiInvalidSIMCommandBatchSize => 'SIM コマンドのバッチサイズが無効です';

  @override
  String get voWifiInvalidSIMCommandEncoding => 'SIM コマンドのエンコードが無効です';

  @override
  String get voWifiInvalidWiFiCallingResponse => 'Wi-Fi 通話の応答が無効です';

  @override
  String get voWifiInvalidIncomingSMSSegments => '受信 SMS のセグメントが無効です';

  @override
  String get voWifiSIMResponseExceedsSizeLimit => 'SIM の応答がサイズ上限を超えています';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'SIM リーダーが再接続されませんでした。もう一度お試しください。';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'SIM リーダーが切断されました。再接続してから、もう一度 Wi-Fi 通話をお試しください。';

  @override
  String get voWifiTheNativeEngineReportedAnError => 'ネイティブエンジンがエラーを報告しました';

  @override
  String get voWifiTooManySIMResponseContinuations => 'SIM 応答の継続回数が多すぎます';

  @override
  String get voWifiUnknownWiFiCallingCallback => '不明な Wi-Fi 通話コールバック';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の有効なセッション',
      one: '1 件の有効なセッション',
      zero: '有効なセッションはありません',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'すべて切断';

  @override
  String get voWifiNoActiveSessions => '有効な VoWiFi セッションはありません';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'デバイスページから SIM を VoWiFi に読み込んでください。';

  @override
  String get voWifiLoadCurrentSim => '現在の SIM を VoWiFi に読み込む';

  @override
  String get voWifiSessions => 'セッション';

  @override
  String get voWifiMessagesSubtitle => 'この SIM のメッセージと、ネットワークからの配信状況です。';

  @override
  String voWifiNoMessagesFor(String number) {
    return '$number のメッセージはありません';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個の番号',
      one: '1 個の番号',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => '通信事業者のサービス SMS';

  @override
  String get voWifiBinaryPayloadHidden => 'バイナリの内容は非表示です';

  @override
  String get voWifiTapSenderToReply => '送信者をタップして返信';

  @override
  String get voWifiRecipient => '宛先';

  @override
  String voWifiRecipientFormat(String example) {
    return '$example のように、+ と国番号を含む番号を入力してください。';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return '$example のように、+ と国番号を含む番号を入力してください';
  }

  @override
  String get voWifiSelectSendingNumber => '送信に使う番号を選択';

  @override
  String get voWifiSelectSendingNumberHint => '電話番号が先に表示されます。';

  @override
  String get voWifiConnected => '接続済み';

  @override
  String get voWifiRegistered => '登録済み';

  @override
  String get voWifiError => 'エラー';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return '$reader で SMS を利用できます · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'ネットワークがメッセージを受け付けました。';

  @override
  String get voWifiSubmissionFailed => 'メッセージを送信できませんでした。';

  @override
  String get voWifiSubmitReportReceived => '通信事業者の送信レポートを受信しました。';

  @override
  String get voWifiUpdate => '更新情報';

  @override
  String get voWifiDeliveryUpdate => '配信状況';

  @override
  String voWifiToRecipient(String number) {
    return '$number 宛て';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'SIM ステータス $status';
  }

  @override
  String get adbBridgeTitle => 'パソコンを使って接続';

  @override
  String get adbBridgeSubtitle =>
      '1 回限りの ADB セッションでカードにアクセスします (root も Shizuku も不要)';

  @override
  String get adbBridgeDescription =>
      'カードへのチャネルを開くには、システムが信頼する呼び出し元が必要ですが、このアプリは該当しません。shell ユーザーは該当し、パソコンから ADB で補助プログラムを shell として起動できます。\n\nスマートフォンを接続して USB デバッグをオンにし、接続を開いてコマンドをコピーし、タイマーが動いている間にパソコンで実行してください。ターミナルは開いたままにしてください。閉じるとセッションが終了します。再起動やアプリの更新後は、もう一度接続してください。';

  @override
  String get adbBridgeStart => '接続を開始';

  @override
  String get adbBridgeRestart => 'もう一度接続を開始';

  @override
  String get adbBridgeDisconnect => '切断';

  @override
  String get adbBridgeCopy => 'ADB コマンドをコピー';

  @override
  String get adbBridgeCopied => 'コマンドをコピーしました';

  @override
  String get adbBridgeConnected => '接続済み';

  @override
  String get adbBridgeWaiting => 'パソコンを待っています…';

  @override
  String get adbBridgeDisconnected => '未接続';

  @override
  String adbBridgeWindow(int seconds) {
    return '$seconds 秒以内にコマンドを実行してください。';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (直接アクセス)';

  @override
  String get seHalReaderSubtitle =>
      'Secure Element HAL 経由の SIM カードと内蔵 eSIM (Shizuku が必要)';

  @override
  String get seHalAdvancedSettings => 'SE HAL の詳細設定';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: チャネル 1 を借用';
  }

  @override
  String get seHalBorrowHint =>
      'オフの場合は新しいチャネルを開きます。チャネル 1 で ISD-R がすでに選択されている場合のみオンにしてください。';

  @override
  String get seHalBorrowTitle => 'チャネル 1 を借用しますか？';

  @override
  String seHalBorrowWarning(int slot) {
    return 'SIM$slot のチャネル 1 で現在 ISD-R が選択されている場合のみオンにしてください。別のアプリケーションにコマンドを送ると、予期しない影響が出ることがあります。カードを交換したらオフに戻してください。';
  }

  @override
  String get seHalBorrowConfirm => '借用';

  @override
  String get seHalDownloadTitle => 'SE HAL: 試験的なダウンロード';

  @override
  String get seHalInstallWarning =>
      'プロファイルをインストールし、既存のものは残します。終わるまで、ほかの LPA を使ったり SIM を取り外したりしないでください。失敗した場合は、アクティベーションコードを再使用する前にプロファイルの一覧を確認してください。';

  @override
  String get seHalPreviewWarning =>
      'プレビューではサーバーとカードに通信しますが、何もインストールしません。インストール前にもう一度確認します。その間、ほかの LPA を使わないでください。';

  @override
  String get seHalAcceptInstall => 'インストール';

  @override
  String get seHalContinuePreview => 'プレビューに進む';

  @override
  String get seHalDownloadUnusedQr => 'ダウンロード (未使用の QR のみ)';

  @override
  String get seHalReturnToEnable => 'プロファイルに戻って有効化';

  @override
  String get seHalSwitchTitle => 'SE HAL: プロファイルを有効化';

  @override
  String get seHalDisableTitle => 'SE HAL: プロファイルを無効化';

  @override
  String get seHalEnableWarning =>
      '現在有効なプロファイルは無効になり、一時的に接続が切れることがあります。結果がはっきりしない場合は、デバイスを再起動して確認してから、もう一度お試しください。';

  @override
  String get seHalDisableWarning =>
      'このプロファイルでの通話とデータ通信は停止します。結果がはっきりしない場合は、デバイスを再起動して確認してから、もう一度お試しください。';

  @override
  String get seHalAcceptSwitch => '有効化';

  @override
  String get seHalAcceptDisable => '無効化';

  @override
  String get seHalStateChanged => 'プロファイルの状態が変わりました。接続が戻らない場合は、デバイスを再起動してください。';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\n結果は不明です。もう一度試す前に、更新してプロファイルの状態を確認してください。';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: インストールを確認できませんでした。アクティベーションコードを再使用する前に、プロファイルの一覧を確認してください。';

  @override
  String seHalDeleteUnknown(String error) {
    return '削除を確認できませんでした: $error\nプロファイルの一覧を更新して確認してください。';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc リワード';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc ポータル';

  @override
  String get pluginEsimGgProfile => 'eSIM.gg プロファイル';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg ポータル';

  @override
  String get pluginEsimGgWelcome => 'eSIM.gg ポータルへようこそ';

  @override
  String get pluginVisitWebsite => 'ウェブサイトを見る';

  @override
  String get omapiEuiccDetectedTitle => 'この eUICC を利用可能なままにする';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Android のシステム設定でこの SIM/eSIM スロットを無効にすると、OMAPI で検出できなくなることがあります。代わりに、このアプリでプロファイルを有効化または切り替えてください。すでに無効になっている場合は、システム設定で有効に戻し、リーダーの一覧を更新してください。';

  @override
  String get deleteNotificationHistoryEntry => 'ローカル履歴の項目を削除';

  @override
  String get sendErrorReport => 'レポートを送信';

  @override
  String get sendErrorReportTitle => 'エラーレポートを送信しますか？';

  @override
  String get sendErrorReportMessage =>
      'エラー内容、デバイスの機種、アプリの最近のログを開発者に送信します。ログには eSIM の EID とプロファイルの ICCID が含まれる場合があります。';

  @override
  String errorReportSent(String reference) {
    return 'レポートを送信しました。参照番号: $reference';
  }

  @override
  String get errorReportFailed => 'レポートを送信できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get linklanPasswordHint => '6 桁のカードパスワード (初期値: EID の下 6 桁)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'プロファイルの切り替え中に SIM が再読み込みされ、結果を確認できませんでした。切り替えはすでに完了している可能性があります。もう一度試す前に、プロファイルの一覧を更新してください。';

  @override
  String get scanQrCodeButton => 'QR コードをスキャン';

  @override
  String get chooseQrPicture => '画像を選択';

  @override
  String get pasteActivationCode => 'コードを貼り付け';

  @override
  String get enterServerDetails => '手動で入力';

  @override
  String get notAnEsimCode =>
      'この QR コードは eSIM のものではありません。通信事業者の QR コードを探してください。';

  @override
  String get clearServerOid => 'サーバー ID を削除';

  @override
  String get usePresetServer => 'コードは不要と案内された';

  @override
  String usePresetServerSubtitle(String server) {
    return 'このカードに保存されているサーバー $server で eSIM を探します。';
  }

  @override
  String get restrictionsTitle => 'この通信事業者による制限';

  @override
  String get restrictionCannotDisable =>
      'この eSIM は一度オンにするとオフにできません。このカードで別の eSIM に切り替えられなくなります。';

  @override
  String get restrictionCannotDelete => 'この eSIM はカードから削除できません。';

  @override
  String get restrictionsAccept => '理解したうえで、この eSIM を追加します';

  @override
  String get restrictionsAcceptFirst => '先に通信事業者の制限に同意してください';

  @override
  String get restrictionsNotAllowed =>
      'この eSIM には、このカードがこの通信事業者に許可していない制限が付いているため、インストールできません。制限のない eSIM を通信事業者に依頼してください。';

  @override
  String get serverIdentityMismatch =>
      '応答したサーバーが、アクティベーションコードに記載されたサーバーと異なります。何もダウンロードしていません。コードを通信事業者に確認してください。';

  @override
  String get downloadDeclined => '通信事業者の制限に同意しなかったため、eSIM は追加されませんでした。';

  @override
  String get technicalDetails => '技術的な詳細';

  @override
  String get copyDetails => '詳細をコピー';

  @override
  String get copiedToClipboardShort => 'コピーしました';

  @override
  String get errorCodeRefused =>
      '通信事業者がこのコードを受け付けませんでした。使用済み、期限切れ、または入力ミスの可能性があります。新しいコードを通信事業者に依頼してください。';

  @override
  String get errorNothingWaiting =>
      'このサーバーには、このカード宛ての eSIM がありません。QR コードまたはアクティベーションコードを通信事業者に依頼してください。';

  @override
  String get errorWrongCard =>
      'この eSIM は別のカード用に予約されています。このカード用に発行するよう通信事業者に依頼してください。';

  @override
  String get errorConfirmationCodeWrong =>
      '確認コードが正しくありません。通信事業者に確認して、もう一度お試しください。';

  @override
  String get errorTooManyTries =>
      'このコードは試行回数が上限を超えたため使えません。新しいコードを通信事業者に依頼してください。';

  @override
  String get errorCodeExpired => 'このコードは期限切れです。新しいコードを通信事業者に依頼してください。';

  @override
  String get errorNotReleased =>
      'この eSIM はまだ通信事業者から提供されていません。後でもう一度試すか、通信事業者にお問い合わせください。';

  @override
  String get errorCardNotAccepted =>
      '通信事業者はこの種類のカードに対応していません。取り外し可能な eSIM カードに対応しているか、通信事業者にご確認ください。';

  @override
  String get errorProviderRefused =>
      '通信事業者のサーバーが要求を拒否しました。後でもう一度試すか、通信事業者にお問い合わせください。';

  @override
  String get errorProviderUnreachable =>
      '通信事業者のサーバーに接続できませんでした。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get errorCardFull => 'カードの空き容量が足りません。不要な eSIM を削除してから、もう一度お試しください。';

  @override
  String get errorAlreadyInstalled => 'この eSIM はすでにカードにあります。';

  @override
  String get errorInstallInterrupted =>
      'インストールが中断されました。カードを接続したまま、もう一度お試しください。';

  @override
  String get errorSomethingWrong => '問題が発生しました。もう一度お試しください。';

  @override
  String get networkCode => 'ネットワークコード';

  @override
  String get cardInformation => 'カード情報';

  @override
  String get noCardReplugHint => 'カードを交換して検出されない場合は、リーダーを抜いてもう一度接続してください。';

  @override
  String profileSwitchLabel(String name) {
    return '$name、オン / オフの切り替え';
  }

  @override
  String get identifiersShowAll => 'すべて表示';

  @override
  String get identifiersMask => '設定に従って隠す';

  @override
  String get identifiersHideAll => 'すべて隠す';

  @override
  String get redactionTitle => '情報の秘匿';

  @override
  String get redactionSubtitle => '画面に表示する内容を設定します';

  @override
  String get redactionIdentifiers => '識別子';

  @override
  String redactionFirst(int count) {
    return '先頭 $count 桁';
  }

  @override
  String redactionMiddle(int count) {
    return '中央 $count 桁';
  }

  @override
  String redactionLast(int count) {
    return '末尾 $count 桁';
  }

  @override
  String get redactionProfileContent => 'プロファイルの内容';

  @override
  String get redactionFakeProfile => 'ダミープロファイル';

  @override
  String get redactionUseFakeProfile => 'ダミーのローカルプロファイルを使用';

  @override
  String get redactionNone => '秘匿しない';

  @override
  String get redactionNickname => 'ニックネーム';

  @override
  String get redactionPhoneNumbers => '電話番号を隠す';

  @override
  String get redactionHideNickname => 'ニックネームを表示しない';

  @override
  String get redactionCarrier => '通信事業者を隠す';

  @override
  String get redactionCountryOnly => '国のみ表示';

  @override
  String get redactionTags => 'タグ';

  @override
  String get redactionHideTags => 'タグを隠す';

  @override
  String get redactionIcon => 'アイコン';

  @override
  String get redactionHideIcon => 'アイコンを隠す';

  @override
  String get redactionRandomIcon => 'ランダムなアイコンを使用';

  @override
  String get cloudSubtitle => '互換性とサイズ予測の改善に協力します';

  @override
  String get cloudStatistics => '統計情報の収集';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud は、プロファイルのサイズと互換性の問題をより正確に予測するため、匿名化されたインストール統計を収集します。収集するのはインストールデータのみで、個人情報は含まれません。オフにすると、サイズ予測は利用できません。';

  @override
  String get cloudEnable => 'Nekoko Cloud を有効化';

  @override
  String get cloudEnableSubtitle => 'データベースの改善に協力します';

  @override
  String get cloudEstimateSize => 'プロファイルサイズを推定';

  @override
  String get cloudEstimateSizeSubtitle => 'インストール済みプロファイルの使用容量を予測します';

  @override
  String get clearIconCache => 'アイコンのキャッシュを消去';

  @override
  String get clearIconCacheSubtitle => 'キャッシュされた通信事業者アイコンをすべて削除します';

  @override
  String get clearIconCacheConfirmation =>
      'キャッシュされた通信事業者アイコンをすべて削除します。必要になると再度ダウンロードされます。';

  @override
  String get clearAction => '消去';

  @override
  String get iconCacheCleared => 'アイコンのキャッシュを消去しました';

  @override
  String iconCacheClearFailed(String error) {
    return 'アイコンのキャッシュを消去できませんでした: $error';
  }

  @override
  String get notificationPermission => '通知の許可';

  @override
  String get defaultPasswordSaved => '既定のパスワードを保存しました';

  @override
  String get databaseFileNotFound => 'データベースファイルが見つかりません。';

  @override
  String get databaseFolderNotFound => 'データベースフォルダーが見つかりません。';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'データベースフォルダーを開けませんでした: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'タグを読み込めませんでした: $error';
  }

  @override
  String get toggleTorch => 'ライトのオン / オフを切り替え';

  @override
  String get resetToDefault => '既定値に戻す';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get deleteReminder => 'リマインダーを削除';

  @override
  String get readerWebBluetooth => 'ブラウザ経由';

  @override
  String get readerBluetooth => 'ワイヤレスカードリーダー';

  @override
  String get readerUsbConnect => 'USB リーダーを接続';

  @override
  String get readerUsbConnectSubtitle => 'ブラウザ経由 (SCRP リーダー)';

  @override
  String get readerExtensionSubtitle => 'その他の USB カードリーダー用';

  @override
  String get readerRemoteSubtitle => '別のデバイスのカードリーダー';

  @override
  String get errorBluetoothLost =>
      'Bluetooth カードリーダーが応答しません。電源を入れて近くに置き、もう一度お試しください。';

  @override
  String get copyAddress => 'アドレスをコピー';

  @override
  String get showOrHidePassword => 'パスワードの表示 / 非表示';

  @override
  String get addAidTooltip => 'AID を追加';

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
