// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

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
  String get addBluetoothReader => '블루투스 리더 추가';

  @override
  String get bluetoothSetupFailed =>
      '블루투스 리더를 설정할 수 없습니다. 블루투스가 켜져 있고 리더가 가까이 있는지 확인한 후 다시 시도하세요.';

  @override
  String get settingsTitle => '설정';

  @override
  String get displaySettings => '디스플레이 설정';

  @override
  String get appearance => '외관';

  @override
  String get appearanceSubtitle => '테마, 레이아웃 및 디스플레이 기본 설정을 사용자 지정합니다.';

  @override
  String get darkMode => '다크 모드';

  @override
  String get themeStyle => '테마 스타일';

  @override
  String get themeStyleSubtitle => '사용자 지정 스타일과 MD3 스타일 중 선택';

  @override
  String get customDesign => 'Nekoko 스타일';

  @override
  String get stockMD3 => '기본 MD3';

  @override
  String get waterfallLayout => '워터폴 레이아웃';

  @override
  String get waterfallLayoutSubtitle => '와이드 스크린에서 Masonry 스타일 레이아웃 사용합니다.';

  @override
  String get system => '시스템';

  @override
  String get light => '라이트';

  @override
  String get dark => '다크';

  @override
  String get language => '언어';

  @override
  String get systemLanguage => '시스템 언어';

  @override
  String get general => '일반';

  @override
  String get ui => 'UI';

  @override
  String get autoLoadProfiles => '프로파일 자동 로드';

  @override
  String get autoLoadProfilesSubtitle => '리더 선택 시 프로파일을 불러옵니다.';

  @override
  String get loadProfileIcons => '프로파일 아이콘 로드';

  @override
  String get loadProfileIconsSubtitle => 'eUICC에서 아이콘을 가져옵니다 (느림)';

  @override
  String get useNekokoIcons => '통신사 아이콘 사용';

  @override
  String get useNekokoIconsSubtitle => 'operator-icons에서 통신사 아이콘을 가져옵니다.';

  @override
  String get forceDeviceDropdown => '기기 드롭다운 강제 사용';

  @override
  String get forceDeviceDropdownSubtitle => '기기 선택 시 항상 드롭다운을 사용합니다.';

  @override
  String get sizeDisplayUnit => '크기 표시 단위';

  @override
  String get sizeDisplayUnitSubtitle => '크기 표시에 사용할 단위 형식을 지정합니다.';

  @override
  String get phoneFormat => '전화번호 형식';

  @override
  String get phoneFormatSubtitle => '전화번호 표시 형식을 지정합니다.';

  @override
  String get notifications => '알림';

  @override
  String get notificationSettings => '알림 설정';

  @override
  String get notificationSettingsSubtitle => '자동 처리 및 삭제를 설정합니다.';

  @override
  String get notificationHistory => '알림 내역';

  @override
  String get notificationHistorySubtitle => '전송된 알림 검색, 관리 및 재전송';

  @override
  String get tagsAndReminders => '태그 및 리마인더';

  @override
  String get tagManager => '태그 관리';

  @override
  String get tagManagerSubtitle => '프로파일 태그 생성 또는 편집';

  @override
  String get tagReminders => '태그 리마인더';

  @override
  String get tagRemindersSubtitle => '날짜 태그를 기반으로 알림 예약';

  @override
  String get manageTagsAndReminders => '태그 및 리마인더 관리';

  @override
  String get manageTagsAndRemindersSubtitle => '태그 구성, 테스트 알림 및 권한 확인';

  @override
  String get viewScheduledReminders => '예약된 리마인더 보기';

  @override
  String get viewScheduledRemindersSubtitle => '태그 기반 리마인더 관리';

  @override
  String get connectivity => '연결';

  @override
  String get remoteReaders => '원격 리더';

  @override
  String get remoteReadersSubtitle => 'RemoCard 컴패니언 앱 구성';

  @override
  String get enableBle => '블루투스 커넥터';

  @override
  String get enableBleSubtitle => '블루투스 리더 스캔 및 연결 활성화';

  @override
  String get enableCcid => 'USB CCID 커넥터';

  @override
  String get enableCcidSubtitle => 'USB 스마트 카드 리더 활성화 (CCID)';

  @override
  String get enableOmapi => '안드로이드 OMAPI 커넥터';

  @override
  String get enableOmapiSubtitle =>
      'OMAPI 기반 eUICC 관리를 위한 Open Mobile API 기능 활성화';

  @override
  String get enableTmapi => '안드로이드 Telephony 커넥터';

  @override
  String get enableTmapiSubtitle =>
      'Telephony 기반 eUICC 관리를 위한 Open Mobile API 기능 활성화';

  @override
  String get readerTypes => '리더 유형';

  @override
  String get readerTypesSubtitle => '활성화된 리더 유형 관리 (CCID, 블루투스, 원격 등)';

  @override
  String get enabledReaderTypes => '활성화된 리더 유형';

  @override
  String get enabledReaderTypesSubtitle => '앱에서 사용 가능한 리더 유형 제어';

  @override
  String get remoteReaderSettings => '원격 리더 설정';

  @override
  String get remoteReaderSettingsSubtitle => '원격 리더 서버 및 연결 구성';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle => 'USB 스마트 카드 리더 및 PC/SC 장치';

  @override
  String get phoenixReaderTitle => 'Phoenix 시리얼 리더';

  @override
  String get phoenixReaderSubtitle =>
      'COM 포트의 RS-232 Phoenix/Smartmouse 리더 (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => '블루투스';

  @override
  String get bluetoothReaderSubtitle => '블루투스 LE 스마트 카드 리더 및 라이터';

  @override
  String get remoteReadersTitle => '원격 리더';

  @override
  String get remoteReadersConnectorSubtitle => '네트워크 연결 원격 스마트 카드 리더';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle => 'Open Mobile API를 통한 내장 SIM 카드 슬롯';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle => 'Telephony API를 통한 내장 eSIM';

  @override
  String get remoteServerConfiguration => '원격 서버 구성';

  @override
  String get remoteServerConfigurationSubtitle => '원격 리더 서버 및 연결 설정 관리';

  @override
  String get enableBrowser => '브라우저 활성화';

  @override
  String get enableBrowserSubtitle => '스토어, 구매 또는 도움말과 같은 추가 브라우저 탭 표시';

  @override
  String get transport => '전송';

  @override
  String get disableRefreshFlags => '새로고침 플래그 비활성화';

  @override
  String get disableRefreshFlagsSubtitle => '외부 리더에는 적용되지 않습니다';

  @override
  String get apduMaxSegmentSize => 'APDU 최대 세그먼트 크기';

  @override
  String get apduMaxSegmentSizeSubtitle => 'APDU 청크당 최대 크기 설정';

  @override
  String get ensureSingleChannel => '단일 채널 보장';

  @override
  String get ensureSingleChannelSubtitle => '새 논리 채널을 열기 전에 다른 논리 채널을 닫습니다';

  @override
  String get analytics => '분석 및 클라우드 서비스';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle => '설치 데이터를 분석하여 예측 정확도 향상';

  @override
  String get developer => '개발자';

  @override
  String get developerMode => '개발자 모드';

  @override
  String get developerModeSubtitle => '고급 디버깅 기능 활성화';

  @override
  String get exportDatabase => '데이터베이스 내보내기';

  @override
  String get exportDatabaseSubtitle => '로컬 데이터베이스 사본 저장';

  @override
  String get openDatabaseFolder => '데이터베이스 폴더 열기';

  @override
  String get openDatabaseFolderSubtitle => '데이터베이스 파일이 포함된 폴더 열기';

  @override
  String get decodeAsn1 => 'ASN.1 로그 디코드 (느림)';

  @override
  String get decodeAsn1Subtitle => '성능에 큰 영향을 미칩니다';

  @override
  String get viewAppLogs => '앱 로그 보기';

  @override
  String get viewAppLogsSubtitle => '수집된 앱 로그를 표시합니다';

  @override
  String get about => '정보';

  @override
  String get version => '버전';

  @override
  String get build => '빌드';

  @override
  String get checkUpdates => '업데이트 확인';

  @override
  String get checkUpdatesSubtitle => '시작 시 최신 버전 확인';

  @override
  String get licenses => '오픈소스 라이선스';

  @override
  String get licensesSubtitle => '사용된 오픈소스 라이브러리의 라이선스 정보';

  @override
  String get noUpdatesFound => '업데이트가 없습니다';

  @override
  String get profilesTitle => '프로파일';

  @override
  String get switchEstkSlot => 'eSTK 슬롯 전환';

  @override
  String get notificationsButton => '알림';

  @override
  String get downloadProfile => 'eSIM 추가';

  @override
  String get reconnect => '재연결';

  @override
  String get bluetoothNotConnected => '블루투스가 연결되지 않았습니다';

  @override
  String get bluetoothNotConnectedSubtitle =>
      '블루투스가 활성화되어 있고 기기가 근처에 있는지 확인하세요. \'연결\'을 탭하여 기기 사용을 시작하세요.';

  @override
  String get bluetoothConnectionFailed => '블루투스 연결에 실패했습니다';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return '블루투스 기기 연결에 실패했습니다.\n\n$error';
  }

  @override
  String get removeDevice => '원격 기기';

  @override
  String get retryConnection => '연결';

  @override
  String get remoteConnectionFailed => '원격 리더 연결에 실패했습니다';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return '원격 서버가 실행 중이며 액세스 가능한지 확인하세요.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout => '블루투스 작업 시간이 초과되었습니다. 다시 시도해 주세요.';

  @override
  String get errorOmapiSecurity =>
      '카드 접근이 거부되었습니다. 카드에서 이 앱의 관리를 허용하지 않을 수 있습니다.';

  @override
  String get errorApplicationNotFound =>
      'eSIM 카드가 아닌 것 같습니다. 일반 SIM 카드에는 eSIM을 저장할 수 없습니다.';

  @override
  String get changeSettings => '설정 변경';

  @override
  String get connectCompatibleReader => 'eSIM 카드를 연결하세요';

  @override
  String get connectReaderMessageBle =>
      '블루투스 지원 eUICC가 있는 경우 호환되는 블루투스 기기를 스캔할 수도 있습니다.';

  @override
  String get connectReaderMessageNoBle => 'CCID 리더가 컴퓨터에 연결되어 있는지 확인하세요.';

  @override
  String get downloadSmartCardExtension => '스마트 카드 확장 프로그램 다운로드';

  @override
  String get smartCardExtensionMessage =>
      '이 브라우저에서 USB CCID 리더에 액세스하려면 확장 프로그램이 필요합니다.';

  @override
  String get scanForBluetooth => '블루투스 스캔';

  @override
  String get connectRemote => '원격 연결';

  @override
  String get noCardDetected => '카드가 감지되지 않았습니다';

  @override
  String get noCardDetectedMessage => '이 슬롯은 지원되지 않거나 유효한 eUICC를 찾을 수 없습니다.';

  @override
  String get noDataLoaded => '연결되지 않음';

  @override
  String get loadProfiles => '연결';

  @override
  String get disconnect => '연결 해제';

  @override
  String get disconnecting => '연결 해제 중...';

  @override
  String get profilesEmpty => '카드에 프로파일이 없습니다';

  @override
  String get profilesEmptyMessage => '이 eUICC 카드는 비어 있습니다.';

  @override
  String get renameProfile => '프로파일 이름 변경';

  @override
  String get nickname => '닉네임';

  @override
  String get enterProfileNickname => '프로파일 닉네임 입력';

  @override
  String get profileNicknameNote => '참고: 태그는 \'태그 관리\' 메뉴에서 개별적으로 관리됩니다.';

  @override
  String get useProfileIcon => '프로파일 아이콘 사용';

  @override
  String get useProfileIconSubtitle => 'eSIM 카드 아이콘을 사용합니다';

  @override
  String get removeCustomIcon => '사용자 지정 아이콘 제거';

  @override
  String get noRemoteIcon => '이 통신사에는 원격 아이콘이 없습니다';

  @override
  String get cancel => '취소';

  @override
  String get ok => '확인';

  @override
  String get save => '저장';

  @override
  String get delete => '삭제';

  @override
  String get refresh => '새로고침';

  @override
  String get initializing => '초기화 중...';

  @override
  String get refreshingProfiles => '프로파일 새로고침 중...';

  @override
  String get retrievingEid => 'EID 및 정보 검색 중...';

  @override
  String get updatingProfile => '프로파일 업데이트 중...';

  @override
  String get manageIsdR => 'ISD-R AID 관리';

  @override
  String get manageIsdRSubtitle => 'eUICC 기본 앱 ID 구성';

  @override
  String get transportFailed => '전송 실패';

  @override
  String get remoteTransportFailedMessage =>
      '원격 서버에 연결되었지만 명령이 실패했습니다. 이는 일반적으로 원격 기기가 일시적으로 사용 중이거나 카드에서 연결이 끊어졌음을 의미합니다. 다시 시도하시겠습니까?';

  @override
  String get retry => '다시 시도';

  @override
  String get scanningForReaders => '리더 스캔 중...';

  @override
  String get switchedEstkSlot => 'eSTK 슬롯을 전환했습니다';

  @override
  String get scanningForUnresponsiveDevices => '응답 없는 기기 스캔 중...';

  @override
  String get resettingConnection => '연결 재설정 중...';

  @override
  String get connectingToReader => '리더에 연결 중...';

  @override
  String get waitingForBluetooth => '블루투스가 켜지기를 기다리는 중...';

  @override
  String get connectingOverBluetooth => '블루투스로 연결 중...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return '블루투스로 연결 중 ($attempt/$total회 시도)...';
  }

  @override
  String get discoveringReaderServices => '리더 서비스를 찾는 중...';

  @override
  String get settingUpBluetoothLink => '블루투스 연결을 설정하는 중...';

  @override
  String get authenticatingWithReader => '리더 인증 중...';

  @override
  String get initializingReader => '리더 초기화 중...';

  @override
  String get switchingReaderToEuiccMode => '리더를 eUICC 모드로 전환 중...';

  @override
  String get waitingForReaderRestart => '리더가 다시 시작되기를 기다리는 중...';

  @override
  String get moreOptions => '추가 옵션';

  @override
  String get retrievingProfiles => '프로파일 검색 중...';

  @override
  String get savingProfileMetadata => '프로파일 메타데이터 저장 중...';

  @override
  String get enablingProfile => '프로파일 활성화 중...';

  @override
  String get disablingProfile => '프로파일 비활성화 중...';

  @override
  String get deleteProfile => '프로파일 삭제';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return '$profileName 프로파일을 삭제하시겠습니까?\n이 작업은 취소할 수 없습니다. 대부분의 QR 코드는 한 번만 사용할 수 있으므로 통신사에서 새 코드를 받아야 할 수 있습니다.';
  }

  @override
  String get deletingProfile => '프로파일 삭제 중...';

  @override
  String get deleting => '삭제 중...';

  @override
  String get dataUsage => '데이터 사용량';

  @override
  String get details => '세부 정보';

  @override
  String get rename => '이름 변경';

  @override
  String get changeIcon => '아이콘 변경';

  @override
  String get manageTags => '태그 관리';

  @override
  String get copyIccid => 'ICCID 복사';

  @override
  String get notificationProcessingError => '알림 처리 중에는 작업을 수행할 수 없습니다';

  @override
  String get operationInProgressError => '작업이 진행 중입니다. 잠시만 기다려 주세요.';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID 복사됨: $iccid';
  }

  @override
  String get operationRestricted => '작업 제한됨';

  @override
  String get notificationProcessingDownloadError =>
      '알림 처리가 아직 진행 중입니다. 완료될 때까지 기다렸다가 새 프로파일을 다운로드하세요.';

  @override
  String get operational => '운영';

  @override
  String get test => '테스트';

  @override
  String get provisioning => '프로비저닝';

  @override
  String get profileDetails => '프로파일 세부 정보';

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
  String get profileDetailsSubtitle => '프로파일 슬롯의 eUICC 정보';

  @override
  String get enabled => '활성화됨';

  @override
  String get disabled => '비활성화됨';

  @override
  String get tagsManagedSeparately => '참고: 태그는 \'태그 관리\' 메뉴에서 개별적으로 관리됩니다.';

  @override
  String get changeProfileIcon => '프로파일 아이콘 변경';

  @override
  String get selectFromGallery => '갤러리에서 선택';

  @override
  String get nekokoOperatorIcon => '통신사 아이콘';

  @override
  String get iconFromEsim => 'eSIM 카드 아이콘';

  @override
  String updateIconFailed(Object error) {
    return '아이콘 업데이트 실패: $error';
  }

  @override
  String get failedToReadImage => '이미지 읽기 실패';

  @override
  String get failedToProcessImage => '이미지 처리 실패';

  @override
  String get customIconSet => '사용자 지정 아이콘이 설정되었습니다';

  @override
  String get noMccMnc => '이 프로파일은 MCC/MNC를 사용할 수 없습니다';

  @override
  String get fetchingRemoteIcon => '원격 아이콘 가져오는 중...';

  @override
  String get remoteIconSaved => '원격 아이콘을 사용자 지정 아이콘으로 저장했습니다';

  @override
  String fetchRemoteIconFailed(Object error) {
    return '원격 아이콘 가져오기 실패: $error';
  }

  @override
  String get noProfileIcon => '유효한 프로파일 아이콘을 찾을 수 없습니다';

  @override
  String get profileIconSaved => '프로파일 아이콘을 사용자 지정 아이콘으로 저장했습니다';

  @override
  String get customIconRemoved => '사용자 지정 아이콘이 제거되었습니다';

  @override
  String get failed => '실패';

  @override
  String euiccError(Object action) {
    return '프로파일을 $action하려고 할 때 eUICC에서 오류를 반환했습니다.';
  }

  @override
  String get dismiss => '닫기';

  @override
  String get dataPlan => '데이터 요금제';

  @override
  String get used => '사용됨';

  @override
  String get total => '총';

  @override
  String expires(Object date) {
    return '만료일: $date';
  }

  @override
  String get close => '닫기';

  @override
  String get server => '서버';

  @override
  String get switchFailed => '전환 실패';

  @override
  String get deviceRefreshFailed => '기기 새로고침 실패';

  @override
  String get euiccOptions => 'eUICC 옵션';

  @override
  String get euiccInfo => 'eUICC 정보';

  @override
  String get hideEid => 'EID 숨기기';

  @override
  String get showEid => 'EID 표시';

  @override
  String get copyEid => 'EID 복사';

  @override
  String get eidCopied => 'EID가 클립보드에 복사되었습니다';

  @override
  String get connectRemotes => '원격 연결';

  @override
  String get configureRemotes => '원격 구성';

  @override
  String get connectingToRemoteReaders => '백그라운드에서 원격 리더에 연결 중...';

  @override
  String get noRemoteReadersFound => '원격 리더를 찾을 수 없습니다';

  @override
  String connectedRemoteReaders(Object count) {
    return '$count개의 원격 리더에 연결되었습니다';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return '원격 리더 연결 실패: $error';
  }

  @override
  String get remoteReaderPassword => '원격 리더 비밀번호';

  @override
  String get remoteReaderPasswordSubtitle => '이 원격 리더에는 비밀번호가 필요합니다.';

  @override
  String get password => '비밀번호';

  @override
  String get deleteConnection => '연결 삭제';

  @override
  String get connect => '연결';

  @override
  String get remoteReaderConnectionFailed => '원격 리더 연결 실패';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return '원격 서버가 실행 중이며 액세스 가능한지 확인하세요.\n\n$error';
  }

  @override
  String get connectReader => '시작하려면 호환되는 리더를 연결하세요.';

  @override
  String get connectReaderSubtitleBle =>
      '블루투스 카드 리더를 사용하나요? 전원을 켜고 가까이 둔 다음 검색하세요. USB 리더를 사용하나요? 카드를 넣고 연결하세요.';

  @override
  String get connectReaderSubtitleCcid =>
      'eSIM 카드를 USB 카드 리더에 넣은 다음 리더를 연결하세요.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Phoenix(시리얼) 리더가 연결되어 있는지 확인하고 설정 → 리더 유형에서 켜세요.';

  @override
  String get connectReaderSubtitleDesktop =>
      'CCID 리더가 연결되어 있는지 확인하세요. Phoenix 시리얼 리더를 사용하나요? 설정 → 리더 유형에서 활성화하세요.';

  @override
  String get downloadExtension => '스마트 카드 확장 프로그램 다운로드';

  @override
  String get downloadExtensionSubtitle =>
      '이 브라우저에서 USB CCID 리더에 액세스하려면 확장 프로그램이 필요합니다.';

  @override
  String get cardUnsupported => '지원되지 않는 카드';

  @override
  String get cardUnsupportedSubtitle =>
      'eSIM을 저장할 수 없는 일반 SIM 카드이거나 이 리더에서 사용할 수 없는 카드일 수 있습니다. 다른 앱이 카드를 사용 중이면 그 앱을 닫고 다시 시도하세요.';

  @override
  String get omapiWelcome =>
      '좋은 소식은 사용 중인 기기에서 OMAPI를 지원하며, 이동식 카드와 호환될 가능성이 높다는 것입니다.';

  @override
  String get supportedDevices => '지원되는 기기';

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
  String get aboutAram => 'ARA-M 정보';

  @override
  String get accessDenied => '액세스 거부됨';

  @override
  String get accessDeniedSubtitle =>
      '카드를 관리할 수 있는 앱은 카드 제조사가 정하며, 이 앱은 목록에 없습니다. 외부 카드 리더에서는 카드를 사용할 수 있을지도 모릅니다.';

  @override
  String get noCardDetectedSubtitle => 'eSIM 카드를 넣은 다음 새로고침을 누르세요.';

  @override
  String get noProfilesInstalled => '이 카드에 아직 eSIM이 없습니다';

  @override
  String get noProfilesInstalledSubtitle =>
      '카드가 정상 작동합니다. 통신사에서 QR 코드나 활성화 코드로 받은 eSIM을 추가하세요.';

  @override
  String get cardRefreshingTitle => '카드 새로고침 중';

  @override
  String get cardRefreshingMessage =>
      '카드가 현재 상태를 업데이트하고 있습니다. 지금은 프로파일 목록을 불러올 수 없습니다. 몇 초 후에 다시 시도해 주세요.';

  @override
  String get useRemoteIcon => '원격 아이콘 사용';

  @override
  String get bleDisconnectedTitle => '블루투스 연결 끊김';

  @override
  String get bleDisconnectedMessage =>
      '카드 리더와의 연결이 갑자기 끊어졌습니다. 기기가 근처에 있고 켜져 있는지 확인해 주세요.';

  @override
  String get cardStuckRefreshingMessage =>
      '프로파일 상태 변경이 진행 중입니다 - 멈춘 경우 SIM 카드를 수동으로 다시 꽂아 보세요.';

  @override
  String get cardNeedsReplugTitle => 'SIM 카드를 다시 삽입하세요';

  @override
  String get cardNeedsReplugMessage =>
      '지금은 카드를 관리할 수 없습니다. 카드를 뺐다가 다시 넣은 후 시도하세요.';

  @override
  String get activationCodeTitle => '활성화 코드';

  @override
  String get activationCodeSubtitle =>
      '통신사에서 QR 코드나 활성화 코드를 제공합니다. 가지고 있는 것을 사용하세요.';

  @override
  String get fullActivationCodeLabel => '활성화 코드';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$매칭_ID';

  @override
  String get pasteFromClipboardTooltip => '클립보드에서 붙여넣기';

  @override
  String get selectFromGalleryTooltip => '갤러리에서 선택';

  @override
  String get scanQrCodeTooltip => 'QR 코드 스캔';

  @override
  String get smdpAddressLabel => 'SM-DP+ 주소';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => '매칭 ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'SM-DP+ OID';

  @override
  String get confirmationCodeLabel => '확인 코드';

  @override
  String get confirmationCodeHint => '확인 코드 입력';

  @override
  String get continueButton => '계속';

  @override
  String get invalidLpaClipboard =>
      '복사한 텍스트에 활성화 코드가 없습니다. 활성화 코드는 LPA:1\$로 시작합니다.';

  @override
  String get invalidFqdnFormat => 'smdp.io와 같은 서버 이름을 입력하세요';

  @override
  String get invalidMatchingIdChars => '매칭 ID에 잘못된 문자가 포함되어 있습니다';

  @override
  String get invalidOidFormat => '잘못된 OID 형식 (예: 1.2.840...)';

  @override
  String get activationCodeRequired => '먼저 활성화 코드를 입력하세요';

  @override
  String get invalidLpaFormatGeneric =>
      'eSIM 활성화 코드가 아닙니다. 활성화 코드는 LPA:1\$로 시작합니다.';

  @override
  String get smdpAddressRequired => 'SM-DP+ 주소가 필요합니다';

  @override
  String get loadingNotifications => '알림 로드 중...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle => '실험적 기능이며, 호환되는 외장 리더가 필요합니다';

  @override
  String get vowifiDisclaimerTitle => '실험적 VoWiFi를 활성화할까요?';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi는 실험적 기능입니다. 이동통신사와 직접 통신하며, 원시 APDU를 지원하는 호환 외장 SIM/eSIM 리더에서만 작동합니다. 통신사와 리더에 따라 호환성이 다를 수 있습니다.';

  @override
  String get vowifiAutoRenewTitle => '세션 자동 갱신';

  @override
  String get vowifiAutoRenewSubtitle =>
      '남은 시간이 10% 미만인 세션을 갱신하며, 필요하면 프로파일을 전환하고 인증합니다.';

  @override
  String get vowifiAutoRenewEnabled => '자동 갱신 켜짐';

  @override
  String get vowifiAutoRenewDue => '갱신 필요 (10% 미만 남음)';

  @override
  String get processing => '처리 중...';

  @override
  String get analyzingImage => '이미지 분석 중...';

  @override
  String get noQrFoundInImage => '이미지에서 QR 코드를 찾을 수 없습니다';

  @override
  String get invalidAcInImage => '이미지에서 유효하지 않은 활성화 코드가 발견되었습니다';

  @override
  String get invalidAcFormatDetailed =>
      '활성화 코드 형식이 잘못되었습니다. LPA:1\$로 시작해야 합니다...';

  @override
  String get downloadProfileTitle => 'eSIM 추가';

  @override
  String get connectingToEuicc => '카드에 연결 중...';

  @override
  String get gettingChallenge => '카드를 읽는 중...';

  @override
  String get authenticatingWithSmdp => '통신사에 연결 중...';

  @override
  String get verifyingSignatures => '통신사 신원을 확인하는 중...';

  @override
  String get retrievingMetadata => 'eSIM을 찾는 중...';

  @override
  String get preparingDownload => '다운로드 준비 중...';

  @override
  String get preparingEuicc => '카드를 준비하는 중...';

  @override
  String get fetchingProfilePackage => 'eSIM 다운로드 중...';

  @override
  String installing(Object sent, Object total) {
    return '설치 중입니다. 카드를 연결된 상태로 유지하세요.\n$sent / $total바이트';
  }

  @override
  String get finalizing => '마무리하는 중...';

  @override
  String get profileInstalledSuccessfully => '프로파일이 성공적으로 설치되었습니다!';

  @override
  String get provider => '공급자';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => '저장소';

  @override
  String get free => '여유 공간';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => '인증서 내보내기';

  @override
  String get euiccCert => 'eUICC 인증서';

  @override
  String get eumCert => 'EUM 인증서';

  @override
  String get enterConfirmationCode => '통신사에서 요구하는 확인 코드를 입력하세요';

  @override
  String get confirmationCodeRequired => '확인 코드가 필요합니다';

  @override
  String get download => '다운로드';

  @override
  String get installationSuccessful => 'eSIM 추가됨';

  @override
  String get installationSuccessMessage => '카드에 저장되었습니다. 켜면 사용할 수 있습니다.';

  @override
  String get consumed => '소비됨';

  @override
  String get enableProfileNow => '지금 켜기';

  @override
  String get done => '완료';

  @override
  String get profileEnabledSuccessfully => '프로파일이 성공적으로 활성화되었습니다';

  @override
  String get enterNewProfileName => '쉽게 식별할 수 있도록 프로파일의 새 이름을 입력하세요.';

  @override
  String get profileName => '프로파일 이름';

  @override
  String get profileNameHint => '예: 출장';

  @override
  String get profileRenamedSuccessfully => '프로파일 이름이 성공적으로 변경되었습니다';

  @override
  String get downloadFailed => 'eSIM이 추가되지 않았습니다';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get savedSuccessfully => '성공적으로 저장되었습니다';

  @override
  String get saveCertificate => '인증서 저장';

  @override
  String get searchingForReaders => '리더 검색 중...';

  @override
  String get initializationError => '초기화 오류';

  @override
  String get noReadersFound => '리더를 찾을 수 없습니다';

  @override
  String get noReadersFoundMessage =>
      '호환되는 리더를 연결하거나 BLE 기기를 스캔하여 eSIM 프로파일을 관리하세요.';

  @override
  String get scanBle => 'BLE 스캔';

  @override
  String get reminderDetails => '리마인더 세부 정보';

  @override
  String get profileNotFound => '프로파일을 찾을 수 없습니다';

  @override
  String get resending => '재전송 중...';

  @override
  String get noAddressInNotification => '알림 데이터에 주소가 없습니다';

  @override
  String get sentSuccessfully => '성공적으로 전송되었습니다';

  @override
  String get sendFailed => '전송 실패';

  @override
  String get copiedCurl => 'cURL 명령이 클립보드에 복사되었습니다';

  @override
  String get noAddressToExport => '내보낼 주소가 없습니다';

  @override
  String get noHistoryAvailable => '사용 가능한 내역이 없습니다';

  @override
  String get searchByIccid => 'ICCID로 검색...';

  @override
  String get resendNotification => '알림 재전송';

  @override
  String get exportAsCurl => 'cURL로 내보내기';

  @override
  String get viewDetails => '세부 정보 보기';

  @override
  String get deleteEntry => '항목 삭제';

  @override
  String activeReminders(int count) {
    return '$count개의 활성 리마인더가 있습니다';
  }

  @override
  String get noScheduledReminders => '예약된 리마인더 없음';

  @override
  String get remindersAppearWhen => '프로파일에 날짜 태그를 추가하면 여기에 리마인더가 표시됩니다.';

  @override
  String activeTagsCount(int count) {
    return '모든 프로파일에 걸쳐 $count개의 활성 태그가 있습니다';
  }

  @override
  String get searchTagsOrProfiles => '태그 또는 프로파일 검색...';

  @override
  String get noTagsFound => '태그를 찾을 수 없습니다';

  @override
  String get addTagsFromProfileMenu => '프로파일 편집 메뉴에서 태그를 추가하면 여기에 표시됩니다.';

  @override
  String get expired => '만료됨';

  @override
  String daysLeft(int count) {
    return '$count일 남음';
  }

  @override
  String hoursLeft(int count) {
    return '$count시간 남음';
  }

  @override
  String get expiresSoon => '곧 만료됨';

  @override
  String get soon => '곧';

  @override
  String get activeTags => '활성 태그';

  @override
  String get addNewTag => '새 태그 추가';

  @override
  String get noTagsAssigned => '이 프로파일에 할당된 태그가 없습니다.';

  @override
  String get textTagHint => '텍스트 태그 (예: 업무, 여행)';

  @override
  String get addDateExpiryTag => '날짜/만료 태그 추가';

  @override
  String get addNoteOptional => '메모 추가 (선택 사항)';

  @override
  String get add => '추가';

  @override
  String get noteHint => '예: 만료일, 10GB 등';

  @override
  String get invalidHexString => '잘못된 Hex 문자열';

  @override
  String get resetToDefaults => '기본값으로 재설정';

  @override
  String get resetToDefaultsSuccess => '기본값으로 재설정됨';

  @override
  String get addAidHex => 'AID 추가 (Hex)';

  @override
  String get manageAutoNotif => '자동 알림 처리 관리';

  @override
  String get automaticProcessing => '자동 처리';

  @override
  String get notifProcessingInfo =>
      '알림을 처리하면 eUICC와 SM-DP+ 서버(통신사) 간의 동기화가 용이해집니다. 전송된 알림을 삭제하면 카드의 저장 공간을 깔끔하게 유지할 수 있습니다.';

  @override
  String get enabling => '활성화';

  @override
  String get afterEnabling => '프로파일 활성화 후';

  @override
  String get disabling => '비활성화';

  @override
  String get afterDisabling => '프로파일 비활성화 후';

  @override
  String get installation => '설치';

  @override
  String get afterDownload => '프로파일 다운로드 후';

  @override
  String get deletion => '삭제';

  @override
  String get afterDeletion => '프로파일 삭제 후';

  @override
  String get autoSend => '자동 전송';

  @override
  String get autoSendSubtitle => '서버에 자동으로 전송합니다';

  @override
  String get autoRemove => '자동 삭제';

  @override
  String get autoRemoveSubtitle => '전송 후 카드에서 삭제합니다';

  @override
  String get removeWithoutSending => '전송하지 않고 삭제';

  @override
  String get removeWithoutSendingSubtitle => '주의: 서버에 알리지 않습니다';

  @override
  String get permissionsActive => '권한 활성화됨';

  @override
  String get permissionsRequired => '권한 필요';

  @override
  String get appCanSendNotif => '앱에서 시스템 알림을 보낼 수 있습니다';

  @override
  String get requiredForReminders => '리마인더 알림에 필요합니다';

  @override
  String get unsupportedPlatformCheck =>
      '이 플랫폼은 권한 확인을 지원하지 않습니다. 수동으로 테스트하십시오.';

  @override
  String get couldNotVerifyStatus => '상태를 확인할 수 없습니다. 설정을 수동으로 확인하십시오.';

  @override
  String get testNotificationTitle => '테스트 알림';

  @override
  String get seconds => '초';

  @override
  String get startTest => '테스트 시작';

  @override
  String get sendingNotif => '보내는 중...';

  @override
  String get hostIpLabel => '호스트 이름 / IP';

  @override
  String get portLabel => '포트';

  @override
  String get passwordOptionalLabel => '비밀번호 (선택 사항)';

  @override
  String get configuredServers => '구성된 서버';

  @override
  String get secureHttps => '보안 (HTTPS)';

  @override
  String get insecureHttp => '비보안 (HTTP)';

  @override
  String get urlCopied => 'URL 복사됨';

  @override
  String get serverAddedSuccessfully => '서버가 성공적으로 추가되었습니다';

  @override
  String get authFailedCheckPassword => '인증 실패. 비밀번호를 확인하십시오.';

  @override
  String get addNewServer => '새 서버 추가';

  @override
  String get autoLoadRemotes => '원격 기기 자동 로드';

  @override
  String get autoLoadRemotesSubtitle => '앱 시작 시 구성된 서버에 자동 연결';

  @override
  String get getRemoCardGitHub => 'GitHub에서 RemoCard 받기';

  @override
  String get instructions => '설명:';

  @override
  String get instruction1 => '1. 안드로이드 기기에 RemoCard를 설치합니다.';

  @override
  String get instruction2 => '2. RemoCard 앱에서 서버를 시작합니다.';

  @override
  String get instruction3 => '3. 여기에 IP 주소를 입력합니다.';

  @override
  String get instruction4 => '4. 모든 원격 SIM 슬롯이 기기 목록에 표시됩니다.';

  @override
  String get appLogsCopied => '로그가 클립보드에 복사되었습니다';

  @override
  String get aramInfoTitle => 'ARA-M 정보';

  @override
  String get aramInfoSubtitle => '액세스 규칙 애플릿 세부 정보';

  @override
  String get whatIsAram => 'ARA-M이란 무엇입니까?';

  @override
  String get aramDescription =>
      '액세스 규칙 애플릿(ARA-M)은 eUICC(eSIM) 및 SIM 카드에 있는 메커니즘으로, 프로파일 관리 및 하위 수준 작업을 수행할 수 있는 앱을 정의합니다. 앱의 해시가 카드의 ARA-M 허용 목록에 없으면 안드로이드 시스템은 액세스를 차단하고 \'액세스 거부됨\' 오류를 반환합니다.';

  @override
  String get appCertHashes => '앱 인증서 해시';

  @override
  String get aramHashInstruction =>
      'Android 버전 간 호환성을 위해 아래의 모든 SHA-1 인증서 해시를 카드의 ARA-M 규칙에 추가하세요. 앱 서명 키를 업그레이드한 후에는 Android 버전에 따라 검증된 서명 기록의 서로 다른 인증서를 확인할 수 있습니다.';

  @override
  String get aramSigningHistoryInstruction =>
      'Android 버전 간 호환성을 위해 아래의 모든 SHA-1 인증서 해시를 카드의 ARA-M 규칙에 추가하세요. 앱 서명 키를 변경한 뒤에는 Android 버전에 따라 확인된 서명 기록의 서로 다른 인증서를 검사할 수 있습니다.';

  @override
  String get certSha1Hash => '인증서 SHA-1 해시';

  @override
  String get unavailable => '사용할 수 없음';

  @override
  String get troubleshooting => '문제 해결';

  @override
  String get troubleStep1 => '올바른 카드 리더기를 사용하고 있는지 확인하십시오.';

  @override
  String get troubleStep2 =>
      '물리적 카드를 사용하는 경우 테스트 카드인지 상용 카드인지 확인하십시오(상용 카드는 종종 ARA-M이 잠겨 있습니다).';

  @override
  String get troubleStep3 =>
      '위의 해시는 앱의 디버그, 일반, 특권(Magisk) 버전 중 어떤 것을 사용하는지에 따라 다릅니다.';

  @override
  String get troubleStep4 =>
      '일부 안드로이드 API 제한을 우회할 수 있는 특권 버전(Magisk) 사용을 고려하십시오.';

  @override
  String get hashCopied => '해시가 클립보드에 복사되었습니다';

  @override
  String get aidCopied => 'AID가 클립보드에 복사되었습니다';

  @override
  String get lastSeen => '마지막 확인';

  @override
  String get unknownProvider => '알 수 없는 공급자';

  @override
  String get unknownProfile => '알 수 없는 프로파일';

  @override
  String get tags => '태그';

  @override
  String get noTags => '태그 없음';

  @override
  String records(int count) {
    return '$count개의 레코드가 있습니다';
  }

  @override
  String get bytes => '바이트';

  @override
  String get responseCode => '응답 코드';

  @override
  String get responseBody => '응답 본문';

  @override
  String get type => '유형';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 프로파일',
      one: '1개의 프로파일',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'ISD-R AID';

  @override
  String get configureDefaultAids => '기본 앱 ID 구성';

  @override
  String get addAidHexHint => 'AID 추가 (Hex)';

  @override
  String get notificationProcessing => '알림 처리';

  @override
  String get manageAutoNotification => '자동 알림 처리를 관리합니다';

  @override
  String get notificationProcessingHelp =>
      '알림을 처리하면 eUICC와 SM-DP+ 서버(통신사) 간의 동기화가 용이해집니다. 전송된 알림을 삭제하면 카드의 저장 공간을 깔끔하게 유지할 수 있습니다.';

  @override
  String get notificationProcessingTimings => '처리 시점';

  @override
  String get notificationProcessingTimingsHelp =>
      '자동 알림 처리가 실행되는 시점을 선택하세요. 일부 안전이 중요한 시점은 개발자 모드가 활성화된 경우에만 비활성화할 수 있습니다.';

  @override
  String get afterEnablingProfile => '프로파일 활성화 후';

  @override
  String get afterDisablingProfile => '프로파일 비활성화 후';

  @override
  String get afterProfileDownload => '프로파일 다운로드 후';

  @override
  String get afterProfileDeletion => '프로파일 삭제 후';

  @override
  String get initialLoad => '초기 로드';

  @override
  String get processNotificationsOnInitialLoad => '프로파일 로드 완료 후 알림 처리';

  @override
  String get afterSwitchingProfile => '프로파일 전환 후';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      '프로파일 활성화 또는 비활성화 후 알림 처리';

  @override
  String get beforeProfileDownload => '프로파일 다운로드 전';

  @override
  String get processNotificationsBeforeProfileDownload =>
      '프로파일 다운로드 시작 전 알림 처리';

  @override
  String get afterProfileInstalled => '프로파일 설치 후';

  @override
  String get processNotificationsAfterProfileInstalled => '프로파일 설치 완료 후 알림 처리';

  @override
  String get processNotificationsAfterProfileDeletion => '프로파일 삭제 후 알림 처리';

  @override
  String get developerModeRequiredToDisableTiming =>
      '이 시점을 비활성화하려면 개발자 모드를 활성화하세요.';

  @override
  String get sendToServerAutomatically => '서버에 자동으로 전송';

  @override
  String get removeFromCardAfterSending => '전송 후 카드에서 삭제';

  @override
  String get removeWithoutSendingCaution => '주의: 서버에 알리지 않고 삭제';

  @override
  String get reminderSettings => '리마인더 설정';

  @override
  String get appCanSendNotifications => '앱에서 시스템 알림을 보낼 수 있습니다';

  @override
  String get requiredForReminderAlerts => '리마인더 알림에 필요합니다';

  @override
  String get enable => '활성화';

  @override
  String get permissionCheckNotSupported =>
      '이 플랫폼은 권한 확인을 지원하지 않습니다. 수동으로 테스트하십시오.';

  @override
  String get testNotification => '테스트 알림';

  @override
  String get notificationsDisabledMessage =>
      '알림이 비활성화되었습니다. 리마인더를 받으려면 시스템 설정에서 알림을 켜주세요.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get applicationLogs => '앱 로그';

  @override
  String get refreshReload => '새로고침/다시 로드';

  @override
  String get toggleAutoScroll => '자동 스크롤 전환';

  @override
  String get refreshDevices => '기기 새로고침';

  @override
  String get scanBluetooth => '블루투스 스캔';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => '연결 실패';

  @override
  String get downloadRemoCard => 'RemoCard 다운로드';

  @override
  String get remoCardAndroidApp => '원격 제어용 안드로이드 앱';

  @override
  String get resentSuccessfully => '성공적으로 재전송되었습니다';

  @override
  String get resendFailed => '재전송 실패';

  @override
  String get eid => 'EID';

  @override
  String get seq => '순서';

  @override
  String get date => '날짜';

  @override
  String errorWithDetails(String error) {
    return '오류: $error';
  }

  @override
  String exportFailed(String error) {
    return '내보내기 실패: $error';
  }

  @override
  String get sasAccreditation => 'SAS 인증';

  @override
  String get firmwareVersion => '펌웨어 버전';

  @override
  String get beeSimFirmwareAction => 'BeeSIM 펌웨어 업데이트';

  @override
  String get beeSimFirmwareTitle => 'BeeSIM 펌웨어 업데이트';

  @override
  String get beeSimFirmwareWarning =>
      'BeeSIM 펌웨어 업데이트를 사용할 수 있습니다. 완료될 때까지 카드에 전원을 유지하고 Bluetooth 연결과 앱 실행 상태를 유지하세요. 업데이트를 중단하면 카드를 일시적으로 사용할 수 없게 될 수 있습니다.';

  @override
  String get beeSimFirmwareConfirm => '펌웨어 업데이트';

  @override
  String get platformSupport => '플랫폼 지원';

  @override
  String get rspVersion => 'RSP 버전';

  @override
  String get bppVersion => 'BPP 버전';

  @override
  String get gpVersion => '글로벌 플랫폼 버전';

  @override
  String get certInfrastructure => '인증서 인프라';

  @override
  String get configuredAddresses => '구성된 주소';

  @override
  String get defaultSmdpAddress => '기본 SM-DP+';

  @override
  String get rootDsAddress => '루트 SM-DS';

  @override
  String get euiccSignCi => 'eUICC 서명 CI';

  @override
  String get euiccVerifyCi => 'eUICC 검증 CI';

  @override
  String get none => '없음';

  @override
  String keysCount(int count) {
    return '$count개의 키';
  }

  @override
  String get state => '상태';

  @override
  String get profileClass => '클래스';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'EUICC 사양';

  @override
  String get sending => '보내는 중...';

  @override
  String get failedToSaveTags => '태그 저장 실패';

  @override
  String get note => '메모';

  @override
  String get notificationDetails => '알림 세부 정보';

  @override
  String get unknown => '알 수 없음';

  @override
  String get status => '상태';

  @override
  String get sent => '전송됨';

  @override
  String get pending => '대기 중';

  @override
  String get notifTypeInstall => '설치';

  @override
  String get notifTypeDelete => '삭제';

  @override
  String get notifTypeEnable => '활성화';

  @override
  String get notifTypeDisable => '비활성화';

  @override
  String get notifTypeRpmEnable => 'RPM 활성화';

  @override
  String get notifTypeRpmDisable => 'RPM 비활성화';

  @override
  String get notifTypeRpmDelete => 'RPM 삭제';

  @override
  String get notifTypeLoadRpm => 'RPM 로드';

  @override
  String confirmDeleteNotification(int seq) {
    return '알림 \'#$seq\'을(를) 삭제하시겠습니까?';
  }

  @override
  String get notificationRemoved => '알림이 삭제되었습니다';

  @override
  String failedToRemove(String error) {
    return '삭제 실패: $error';
  }

  @override
  String get curlCopied => '추출된 cURL 명령이 클립보드에 복사되었습니다';

  @override
  String failedToGenerateCurl(String error) {
    return 'cURL 생성 실패: $error';
  }

  @override
  String get noNotificationAddress => '알림 주소가 없습니다';

  @override
  String get sendingNotification => '알림 전송 중...';

  @override
  String get notifSentSuccessfully => '알림이 성공적으로 전송되었습니다';

  @override
  String get failedToSendNotification => '알림 전송 실패';

  @override
  String errorSendingNotification(String error) {
    return '알림 전송 중 오류 발생: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count개 대기 중';
  }

  @override
  String get currentReader => '현재 리더';

  @override
  String get errorLoadingNotifications => '알림을 로드하는 중 오류가 발생했습니다';

  @override
  String get allCaughtUp => '모든 항목을 확인했습니다';

  @override
  String get sequence => '순서';

  @override
  String get operation => '작업';

  @override
  String get profileNameLabel => '프로파일 이름';

  @override
  String get failedToSend => '전송 실패';

  @override
  String get onCard => '카드에 있음';

  @override
  String get sendNotification => '알림 전송';

  @override
  String get deleteNotification => '알림 삭제';

  @override
  String get noNotifications => '알림 없음';

  @override
  String get batchDownloadTitle => '일괄 다운로드';

  @override
  String get batchDownloadHint => '여러 LPA 코드를 여기에 붙여넣으세요 (한 줄에 1개씩, 최대 20개)';

  @override
  String foundLpaCodes(int count) {
    return '$count개의 LPA 코드를 찾았습니다';
  }

  @override
  String get startBatch => '시작';

  @override
  String get noLpaCodesFound => '유효한 LPA 코드를 찾을 수 없습니다';

  @override
  String get insufficientSpaceStoppingBatch => '공간이 부족합니다. 일괄 다운로드를 중지합니다.';

  @override
  String get exportCsv => 'CSV로 내보내기';

  @override
  String get exportedSuccessfully => '성공적으로 내보냈습니다';

  @override
  String get exportResults => '내보내기 결과';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => '확인 코드';

  @override
  String get size => '크기';

  @override
  String get message => '메시지';

  @override
  String get remainingSpace => '남은 공간';

  @override
  String get stopBatch => '중지';

  @override
  String get stopping => '중지 중...';

  @override
  String get remove => '제거';

  @override
  String get updateAvailable => '업데이트 가능';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return '$appName의 새 버전(v$version b$build)을 사용할 수 있습니다. 지금 업데이트하시겠습니까?';
  }

  @override
  String get updateAction => '업데이트';

  @override
  String get later => '나중에';

  @override
  String get changelog => '변경 내역';

  @override
  String get sortBy => '정렬 기준';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => '국가';

  @override
  String get sortAscending => '오름차순';

  @override
  String get sortDescending => '내림차순';

  @override
  String get searchProfiles => '프로파일 검색...';

  @override
  String get noProfilesMatch => '검색어와 일치하는 프로파일이 없습니다.';

  @override
  String get sortDefault => '기본값';

  @override
  String get sortNickname => '닉네임';

  @override
  String get showProfileSearch => '프로파일 검색 표시';

  @override
  String get showProfileSearchSubtitle => '프로파일 목록에 검색 및 정렬 표시줄을 표시합니다';

  @override
  String get noReaderFound => '리더를 찾을 수 없습니다. eUICC 어댑터를 연결하세요.';

  @override
  String get readyToInstallProfile => '프로파일을 설치할 준비가 되었습니다.';

  @override
  String get downloadHere => '여기에서 다운로드';

  @override
  String get manage => '관리';

  @override
  String get buyCard => '카드 구매';

  @override
  String get buyData => '데이터 구매';

  @override
  String get selectDevice => '기기 선택';

  @override
  String get selectReaderTitle => '카드 선택';

  @override
  String get authorizeSigning => '서명 승인';

  @override
  String get signingDescription => '웹사이트가 eUICC의 안전한 서명을 요구합니다.';

  @override
  String get smdpAddress => 'SM-DP+ 주소';

  @override
  String get sign => '서명';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 프로파일이 설치됨',
      one: '1개의 프로파일이 설치됨',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => '예상 다운로드 크기';

  @override
  String get phoneFormatInternationalOnly => 'E.164 국제 전용';

  @override
  String get phoneFormatInternationalAndMobile => '국제 & 휴대전화';

  @override
  String get phoneFormatInternationalAndAll => '국제 & 국내';

  @override
  String get phoneFormatOff => '끄기';

  @override
  String get settings_item_unit_b => '바이트';

  @override
  String get settings_item_unit_kb => 'kB (1,000바이트)';

  @override
  String get settings_item_unit_kib => 'kiB (1,024바이트)';

  @override
  String get settings_item_unit_adaptive_si => 'B / kB 자동';

  @override
  String get settings_item_unit_adaptive_bi => 'B / kiB 자동';

  @override
  String get insufficientStorageWarning => '저장 공간이 부족하여 설치가 실패할 수 있습니다.';

  @override
  String get estimateProfileSize => '프로파일 크기 예측';

  @override
  String get estimateProfileSizeSubtitle => '다운로드 전 프로파일 메타데이터 크기 예측';

  @override
  String get customize => '사용자 지정';

  @override
  String get customizeDescription => '라이터에 사용할 새 6자리 16진수 이름과 비밀번호를 지정하세요.';

  @override
  String get customizeSuccess => '라이터가 사용자 지정되었습니다. 기기를 다시 페어링해 주세요.';

  @override
  String customizeFailed(String error) {
    return '라이터 사용자 지정 실패: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle => '기본 비밀번호가 변경됩니다';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return '이 기기는 기본 비밀번호로 연결되어 있습니다. 이름을 변경하면 비밀번호가 $password(으)로 설정됩니다. 다시 연결하기 전에 이 비밀번호를 저장하세요.';
  }

  @override
  String get savedBleDevices => '이전에 연결한 BLE 기기';

  @override
  String get savedBleDevicesSubtitle => '이 기기에 저장된 기기 이름과 비밀번호를 확인합니다';

  @override
  String get savedBleDevicesDescription =>
      '각 항목은 로컬에 저장된 NBLESim 비밀번호입니다. 기본 비밀번호도 함께 저장됩니다.';

  @override
  String get noSavedBleDevices => '이전에 연결한 BLE 기기가 없습니다.';

  @override
  String get deviceName => '기기 이름';

  @override
  String get success => '성공';

  @override
  String get devicePasswordHint => '6자리 16진수 또는 비밀번호 문자열';

  @override
  String get sixHexChars => '6자리 16진수';

  @override
  String get database => '데이터베이스';

  @override
  String exportSuccess(String path) {
    return '데이터베이스를 $path에 내보냈습니다';
  }

  @override
  String get importDatabase => '데이터베이스 가져오기';

  @override
  String get importDatabaseSubtitle => '다른 데이터베이스 파일에서 행 병합';

  @override
  String get importDatabaseDialogTitle => '가져올 데이터베이스 파일 선택';

  @override
  String get importDatabaseTitle => '데이터베이스 가져오기';

  @override
  String get importDatabaseContent =>
      '선택한 데이터베이스의 행을 현재 데이터베이스로 병합합니다. 키가 같은 기존 행은 덮어쓰여집니다. 계속하시겠습니까?';

  @override
  String get import => '가져오기';

  @override
  String get importSuccess => '데이터베이스를 성공적으로 가져왔습니다';

  @override
  String importFailed(String error) {
    return '데이터베이스 가져오기 실패: $error';
  }

  @override
  String get resetDatabase => '데이터베이스 초기화';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle => '모든 애플리케이션 데이터를 지우고 다시 시작';

  @override
  String get resetDatabaseTitle => '애플리케이션 데이터베이스 초기화';

  @override
  String get resetDatabaseContent =>
      '이 작업은 로컬에 저장된 모든 데이터, 설정 및 로그를 완전히 삭제합니다. 애플리케이션이 종료됩니다. 계속하시겠습니까?';

  @override
  String get deleteDatabase => '데이터베이스 삭제';

  @override
  String resetFailed(String error) {
    return '데이터베이스 초기화 실패: $error';
  }

  @override
  String get deviceImei => '기기 TAC';

  @override
  String get deviceImeiSubtitle => '프로파일 다운로드에 사용됩니다';

  @override
  String get editDeviceImei => '기기 TAC 편집';

  @override
  String get editDeviceImeiInfo =>
      '8자리 TAC 또는 15자리 IMEI를 입력하세요. 기본 TAC: 35383741.';

  @override
  String get imeiDigits => 'TAC 또는 IMEI 숫자';

  @override
  String get importAction => '가져오기';

  @override
  String get transferTitle => 'eSIM 이전';

  @override
  String get transferAction => '이 기기로 이전';

  @override
  String get transferCheckingEligibility => '이전 가능 여부 확인 중…';

  @override
  String get transferReadingSource => '원본 SIM 읽는 중…';

  @override
  String get transferContactingCarrier => '통신사에 연결하는 중…';

  @override
  String get transferIneligibleReader =>
      '이 리더에서는 이 프로파일을 이전할 수 없습니다. 원본 SIM의 인증(EAP-AKA)에 여기서 접근할 수 없습니다.';

  @override
  String get transferNoEntitlement =>
      '이 프로파일에 대한 통신사 이전 설정을 찾을 수 없습니다. Entitlement 서버를 직접 입력할 수 있습니다.';

  @override
  String transferSourceCarrier(String carrier) {
    return '원본 통신사: $carrier';
  }

  @override
  String get transferConfirmTitle => '이 가입 회선을 이전할까요?';

  @override
  String get transferConfirmBody =>
      '통신사가 이 가입 회선을 이 eUICC로 다시 발급합니다. 이전 과정에서 원본 프로파일이 삭제될 수 있습니다.';

  @override
  String get transferStart => '이전 시작';

  @override
  String get transferDownloadingProfile => '이전된 프로파일 다운로드 중…';

  @override
  String get transferDeleteSourceTitle => '원본 프로파일 삭제';

  @override
  String transferDeleteSourceBody(String iccid) {
    return '통신사에서 활성화 전에 원본 프로파일 $iccid을(를) 삭제하도록 요구합니다. 지금 삭제할까요?';
  }

  @override
  String get transferDeleteSourceConfirm => '삭제 후 계속';

  @override
  String get transferUserInputSubmit => '제출';

  @override
  String get transferAccept => '수락';

  @override
  String get transferReject => '거부';

  @override
  String get transferPendingActivation =>
      '통신사에서 아직 이 가입 회선을 활성화하는 중입니다. 곧 완료되며, 이 창을 닫고 나중에 다시 확인해도 됩니다.';

  @override
  String get transferDismissed => '통신사가 이전을 거부했습니다.';

  @override
  String get transferDelayedDownload =>
      '통신사가 곧 프로파일을 전달합니다. 설치를 완료한 뒤 설치된 ICCID를 입력하여 마무리하세요.';

  @override
  String get transferInstalledIccid => '설치된 ICCID';

  @override
  String get transferSuccess => '이전 완료';

  @override
  String transferFailed(String error) {
    return '이전 실패: $error';
  }

  @override
  String get transferManualServerTitle => 'Entitlement 서버(고급)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => '원본 프로파일 준비 중…';

  @override
  String get transferSwitchSourceTitle => '먼저 이 프로파일을 활성화할까요?';

  @override
  String get transferSwitchSourceBody =>
      '이전하려면 먼저 이 프로파일을 활성화해야 합니다. 일부 카드에서는 프로파일이 활성화되면 해당 접근 규칙이 이 앱을 차단합니다. 이 경우 SIM 툴킷으로 이전 프로파일로 되돌리면 다시 접근할 수 있습니다.';

  @override
  String get transferSwitchSourceConfirm => '활성화하고 계속';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return '이 프로파일의 접근 규칙이 앱을 차단할 수 있어, 활성화 후 카드에 접근하지 못하게 되었을 수 있습니다. SIM 툴킷으로 이전 프로파일로 되돌린 다음 앱을 다시 여세요.\n\n$error';
  }

  @override
  String get transferClose => '닫기';

  @override
  String get transferContinue => '계속';

  @override
  String get transferSmdsDiscovering => 'SM-DS로 프로파일 검색 중…';

  @override
  String get transferSmdsNoProfiles => 'SM-DS 검색으로 대기 중인 프로파일을 찾지 못했습니다.';

  @override
  String get transferSelectProfile => '다운로드할 프로파일 선택';

  @override
  String get discoverProfiles => '이 카드에 대기 중인 eSIM 찾기 (SM-DS)';

  @override
  String get discoveringProfiles => '프로파일 검색 중…';

  @override
  String get discoveryNoProfiles =>
      '이 카드에 대기 중인 eSIM이 없습니다. 통신사에서 QR 코드나 활성화 코드를 제공했을 수 있습니다.';

  @override
  String get transferSmdsServerTitle => 'SM-DS 서버';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$address의 $eventId';
  }

  @override
  String get downloadBusyCannotLeave => '현재 작업이 끝날 때까지 기다려 주세요.';

  @override
  String get qrtrReaderTitle => 'Qualcomm 모뎀 (QRTR)';

  @override
  String get qrtrReaderSubtitle => 'Qualcomm의 저수준 모뎀 프로토콜 (Shizuku 필요)';

  @override
  String get qrtrReaderSocketDenied =>
      '이 펌웨어의 SELinux 정책에 의해 차단됨: ADB로 시작한 Shizuku는 모뎀 버스를 열 수 없습니다. 이 기기에서 QRTR을 사용하려면 루트 권한으로 Shizuku를 시작해야 합니다.';

  @override
  String get voWifiCallHistory => '통화 기록';

  @override
  String get voWifiRefreshCallHistory => '통화 기록 새로고침';

  @override
  String get voWifiKeypad => '키패드';

  @override
  String get voWifiAllCalls => '모든 통화';

  @override
  String get voWifiMissed => '부재중';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      '통화 기록을 불러올 수 없습니다. 아래로 당겨 다시 시도하세요.';

  @override
  String get voWifiNoCallHistoryYet => '아직 통화 기록이 없습니다';

  @override
  String get voWifiCompleted => '완료됨';

  @override
  String get voWifiInCall => '통화 중';

  @override
  String get voWifiFailed => '실패';

  @override
  String get voWifiDeclinedBusy => '거절됨 / 통화 중';

  @override
  String get voWifiNotAnswered => '응답 없음';

  @override
  String get voWifiInterruptedFinalStateUnknown => '중단됨 · 최종 상태 알 수 없음';

  @override
  String get voWifiConnecting => '연결 중';

  @override
  String get voWifiIncoming => '수신';

  @override
  String get voWifiOutgoing => '발신';

  @override
  String get voWifiUnknownCaller => '알 수 없는 발신자';

  @override
  String get voWifiDuration => '통화 시간';

  @override
  String get voWifiUseNumberInDialer => '다이얼러에서 번호 사용';

  @override
  String get voWifiFilterMessages => '메시지 필터';

  @override
  String get voWifiAll => '전체';

  @override
  String get voWifiInbox => '받은 메시지함';

  @override
  String get voWifiSent => '보냄';

  @override
  String get voWifiUnhideToSearch => '검색하려면 숨김을 해제하세요';

  @override
  String get voWifiSearch => '검색';

  @override
  String get voWifiNewMessage => '새 메시지';

  @override
  String get voWifiMessages => '메시지';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      '메시지를 불러올 수 없습니다. 아래로 당겨 다시 시도하세요.';

  @override
  String get voWifiNoConversations => '대화 없음';

  @override
  String get voWifiNoReceivedMessagesYet => '아직 받은 메시지가 없습니다';

  @override
  String get voWifiNoSentMessagesYet => '아직 보낸 메시지가 없습니다';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      '전화와 SMS를 받으려면 Wi-Fi 통화를 연결하고 앱을 화면에 열어 두세요.';

  @override
  String get voWifiMessageHidden => '메시지 숨김';

  @override
  String get voWifiYesterday => '어제';

  @override
  String get voWifiConversations => '대화';

  @override
  String get voWifiReply => '답장';

  @override
  String get voWifiReceived => '받음';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed => '전송됨, 전달 미확인';

  @override
  String get voWifiSubmitting => '전송 중';

  @override
  String get voWifiRecents => '최근 기록';

  @override
  String get voWifiCall => '전화 걸기';

  @override
  String get voWifiDeleteDigit => '숫자 지우기';

  @override
  String get voWifiIdle => '대기 중';

  @override
  String get voWifiCalling => '거는 중';

  @override
  String get voWifiRinging => '벨 울림';

  @override
  String get voWifiIncomingCall => '수신 전화';

  @override
  String get voWifiEndingCall => '통화 종료 중';

  @override
  String get voWifiCallEnded => '통화 종료됨';

  @override
  String get voWifiDeclined => '거절됨';

  @override
  String get voWifiBusy => '통화 중';

  @override
  String get voWifiSubmitted => '전송됨';

  @override
  String get voWifiWiFiCalling => 'Wi-Fi 통화';

  @override
  String get voWifiDial => '다이얼';

  @override
  String get voWifiBack => '뒤로';

  @override
  String get voWifiConnectionSettings => '연결 설정';

  @override
  String get voWifiConnectionOverview => '연결 개요';

  @override
  String get voWifiOverview => '개요';

  @override
  String get voWifiRecentCalls => '최근 통화';

  @override
  String get voWifiIncomingOutgoingAndMissed => '수신, 발신 및 부재중';

  @override
  String get voWifiGroupedBySIMAndNumber => 'SIM 및 번호별로 묶음';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB CCID 스마트 카드 리더';

  @override
  String get voWifiBluetoothSIMReader => '블루투스 SIM 리더';

  @override
  String get voWifiMyNumber => '내 번호';

  @override
  String get voWifiCopied => '복사됨';

  @override
  String get voWifiCopyMyNumber => '내 번호 복사';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      '통신사에서 전화번호를 제공하지 않았습니다';

  @override
  String get voWifiConnectionDetails => '연결 세부 정보';

  @override
  String get voWifiStoppingWiFiCalling => 'Wi-Fi 통화를 중지하는 중…';

  @override
  String get voWifiPleaseWait => '잠시 기다려 주세요…';

  @override
  String get voWifiStopWiFiCalling => 'Wi-Fi 통화 중지';

  @override
  String get voWifiConnect => '연결';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      '통신사 설정은 활성 SIM에서 감지됩니다';

  @override
  String get voWifiEPDGHostOptional => 'ePDG 호스트 (선택 사항)';

  @override
  String get voWifiProxyURLOptional => '프록시 URL (선택 사항)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1은 Mac이 아니라 이 iPhone을 가리킵니다. Mac의 프록시를 사용하려면 Mac의 LAN 주소를 입력하세요.';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (선택 사항)';

  @override
  String get voWifiSipBridge => 'SIP 브리지';

  @override
  String get voWifiSipBridgeDescription => '내 SIP 서버에서 이 SIM으로 전화를 걸고 받습니다';

  @override
  String get voWifiSipServer => 'SIP 서버';

  @override
  String get voWifiSipTransport => '전송 방식';

  @override
  String get voWifiSipUserName => '사용자 이름';

  @override
  String get voWifiSipAuthUserOptional => '인증 이름 (선택 사항)';

  @override
  String get voWifiSipPassword => '비밀번호';

  @override
  String get voWifiSipForwardTo => '수신 전화 시 울릴 내선 번호 (선택 사항)';

  @override
  String get voWifiSipAllowOutgoing => 'SIP 서버가 이 SIM으로 전화를 걸도록 허용';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'SIP 서버에서 전화를 걸 수 있는 사람은 누구나 이 SIM의 요금으로 전화를 걸 수 있게 됩니다. 긴급 전화는 지원되지 않습니다.';

  @override
  String get voWifiSipBridgeNote =>
      '리더를 연결하고 앱을 열어 두세요. 화면은 계속 켜져 있으며, 앱이 백그라운드로 전환되면 iOS가 브리지를 중지합니다. 이 iPhone과 SIP 서버 사이의 통화 음성은 암호화되지 않습니다.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'SIP 서버에 연결 중…';

  @override
  String get voWifiSipRegistered => 'SIP 서버에 연결됨';

  @override
  String get voWifiSipCallBridged => '이 통화는 SIP 서버에서 진행 중입니다';

  @override
  String get voWifiSipServerInvalid => 'SIP 서버는 호스트 이름 또는 호스트:포트여야 합니다';

  @override
  String get voWifiSipUserNameInvalid => 'SIP 사용자 이름이 없거나 잘못되었습니다';

  @override
  String get voWifiSipForwardToInvalid => '울릴 SIP 내선 번호가 잘못되었습니다';

  @override
  String get voWifiSipCredentialsRefused => 'SIP 서버가 사용자 이름 또는 비밀번호를 거부했습니다';

  @override
  String get voWifiSipServerNotResolved => 'SIP 서버 이름을 확인할 수 없습니다';

  @override
  String get voWifiSipCertificateNotTrusted => 'SIP 서버의 인증서를 신뢰할 수 없습니다';

  @override
  String get voWifiSipServerDidNotAnswer => 'SIP 서버가 응답하지 않았습니다';

  @override
  String get voWifiSipCouldNotSavePassword => 'SIP 비밀번호를 저장할 수 없습니다';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      '프로파일을 관리하거나 리더를 변경하기 전에 Wi-Fi 통화를 중지하세요.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      '통화에는 iPhone 시스템 통화 화면이 사용됩니다. 리더 SMS는 Apple 메시지와 별도로 저장됩니다. 백그라운드이거나 잠겨 있으면 iOS가 유휴 연결을 일시 중지할 수 있습니다. 앱으로 돌아오거나 네트워크가 바뀌면 연결을 확인하고 필요하면 다시 연결하며, 새 통화와 SMS는 확인이 끝날 때까지 기다립니다. 앱을 강제 종료하면 세션이 끝나므로 다시 연 후 직접 연결하세요.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => '전화번호';

  @override
  String get voWifiCountryCodeAndNumber => '+ 국가 번호와 전화번호';

  @override
  String get voWifiHideKeyboard => '키보드 숨기기';

  @override
  String get voWifiCalls => '통화';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      '전화 받을 준비 완료 · 시스템 화면에서 응답 / 거절';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      '전화를 받으려면 Wi-Fi 통화를 연결하세요';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      '통화 기록을 이 기기에 저장할 수 없습니다';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls => '수신, 발신 및 부재중 전화';

  @override
  String get voWifiAllMessages => '모든 메시지';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      '리더의 최근 메시지가 여기에 표시됩니다.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      '이 기기에 저장됩니다. 전송된 메시지의 전달 여부는 확인되지 않습니다.';

  @override
  String get voWifiMessage => '메시지';

  @override
  String get voWifiWriteAMessage => '메시지 작성…';

  @override
  String get voWifiSending => '보내는 중…';

  @override
  String get voWifiSendSMS => 'SMS 보내기';

  @override
  String get voWifiTo => '받는 사람';

  @override
  String get voWifiFrom => '보낸 사람';

  @override
  String get voWifiAudioConnected => '오디오 연결됨';

  @override
  String get voWifiAnswer => '응답';

  @override
  String get voWifiDecline => '거절';

  @override
  String get voWifiHangUp => '전화 끊기';

  @override
  String get voWifiReader => '리더';

  @override
  String get voWifiReady => '준비됨';

  @override
  String get voWifiComplete => '완료';

  @override
  String get voWifiFailed2 => '실패';

  @override
  String get voWifiInProgress => '진행 중';

  @override
  String get voWifiWaiting => '대기 중';

  @override
  String get voWifiWiFiCallingConnectionProgress => 'Wi-Fi 통화 연결 진행 상황';

  @override
  String get voWifiCheckingConnection => '연결 확인 중…';

  @override
  String get voWifiReadingTheActiveSIM => '활성 SIM을 읽는 중…';

  @override
  String get voWifiPreparingEPDGNetworkPath => 'ePDG 네트워크 경로 준비 중…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse => '첫 ePDG 응답을 기다리는 중…';

  @override
  String get voWifiWaitingForCarrierAuthentication => '통신사 인증을 기다리는 중…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest => '통신사 신원 요청에 응답하는 중…';

  @override
  String get voWifiProcessingSIMAKAAuthentication => 'SIM AKA 인증 처리 중…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      '통신사 인증 결과를 기다리는 중…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel => '인증된 터널 확인 중…';

  @override
  String get voWifiPreparingTheEncryptedTunnel => '암호화된 터널 준비 중…';

  @override
  String get voWifiConnectingToTheCarrierEPDG => '통신사 ePDG에 연결 중…';

  @override
  String get voWifiRegisteringWithIMS => 'IMS에 등록 중…';

  @override
  String get voWifiIMSRegistered => 'IMS 등록됨';

  @override
  String get voWifiWaitingForIMSRegistration => 'IMS 등록을 기다리는 중…';

  @override
  String get voWifiConnectionInterruptedRetrying => '연결이 중단됨, 다시 시도 중…';

  @override
  String get voWifiConnectionFailed => '연결 실패';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      '앱이 백그라운드에 있는 동안 세션이 중지되었습니다';

  @override
  String get voWifiDisconnected => '연결 해제됨';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM => '활성 SIM으로 연결할 준비가 되었습니다';

  @override
  String get voWifiShowSensitiveInformation => '민감한 정보 표시';

  @override
  String get voWifiHideSensitiveInformation => '민감한 정보 숨기기';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      '작업을 완료할 수 없습니다. 다시 시도하세요.';

  @override
  String get voWifiSpeaker => '스피커';

  @override
  String get voWifiMute => '음소거';

  @override
  String get voWifiHideKeypad => '키패드 숨기기';

  @override
  String get voWifiEndCall => '통화 종료';

  @override
  String get voWifiDeleteRecords => '기록을 삭제할까요?';

  @override
  String get voWifiCancel => '취소';

  @override
  String get voWifiDelete => '삭제';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      '기록을 업데이트할 수 없습니다. 다시 시도하세요.';

  @override
  String get voWifiDone => '완료';

  @override
  String get voWifiEdit => '편집';

  @override
  String get voWifiDeselectAll => '모두 선택 해제';

  @override
  String get voWifiSelectAll => '모두 선택';

  @override
  String get voWifiDeleteSelected => '선택 항목 삭제';

  @override
  String get voWifiRead => '읽음';

  @override
  String voWifiDeleteRecordCount(int count) {
    return '선택한 기록 $count개를 이 기기에서 삭제할까요? 이 작업은 취소할 수 없습니다.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '기록 $count개 선택됨';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'IMEI는 15자리여야 합니다';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI는 15자리이고 검사 숫자가 올바라야 합니다';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings => 'Wi-Fi 통화 설정을 저장할 수 없습니다';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      '이 빌드에서는 기본 Wi-Fi 통화 엔진을 사용할 수 없습니다';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      '앱에 VoIP 백그라운드 모드가 필요하므로 CallKit이 트랜잭션을 거부했습니다.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Wi-Fi 통화 세션이 이미 활성화되어 있습니다';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      '이 리더는 Wi-Fi 통화를 지원하지 않습니다';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Wi-Fi 통화를 시작하기 전에 관리에서 이 리더를 연결하세요';

  @override
  String get voWifiTheSIMReaderDisconnected => 'SIM 리더 연결이 끊어졌습니다';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      '활성 SIM에서 IMSI를 제공하지 않았습니다';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Wi-Fi 통화가 준비되지 않았습니다';

  @override
  String get voWifiIMSMessagingIsNotRegistered => 'IMS 메시지가 등록되지 않았습니다';

  @override
  String get voWifiSIMSessionChanged => 'SIM 세션이 변경되었습니다';

  @override
  String get voWifiSIMSessionHasEnded => 'SIM 세션이 종료되었습니다';

  @override
  String get voWifiSIMSessionWasCancelled => 'SIM 세션이 취소되었습니다.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      '수신 SMS를 이 기기에 저장할 수 없습니다';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      '전화를 걸려면 마이크 권한이 필요합니다.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi => 'VoWiFi를 연결하려면 앱을 여세요.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      '연결하기 전에 현재 VoWiFi 세션을 중지하세요.';

  @override
  String get voWifiConnectionCancelled => '연결이 취소되었습니다.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'SIM 리더가 30초 이내에 응답하지 않았습니다.';

  @override
  String get voWifiNewWiFiSMS => '새 Wi-Fi SMS';

  @override
  String get voWifiOpenToReadYourMessage => '메시지를 읽으려면 앱을 여세요.';

  @override
  String get voWifiReaderInUse => 'Wi-Fi 통화가 리더를 사용 중입니다. 프로파일을 관리하기 전에 중지하세요.';

  @override
  String get voWifiCouldNotConfirmConnectionState => '현재 연결 상태를 확인할 수 없습니다';

  @override
  String get voWifiCannotCorrectSIMCommandLength => 'SIM 명령 길이를 수정할 수 없습니다';

  @override
  String get voWifiIncompleteSIMResponse => 'SIM 응답이 불완전합니다';

  @override
  String get voWifiInvalidSIMCommandBatch => '잘못된 SIM 명령 묶음';

  @override
  String get voWifiInvalidSIMCommandBatchSize => '잘못된 SIM 명령 묶음 크기';

  @override
  String get voWifiInvalidSIMCommandEncoding => '잘못된 SIM 명령 인코딩';

  @override
  String get voWifiInvalidWiFiCallingResponse => '잘못된 Wi-Fi 통화 응답';

  @override
  String get voWifiInvalidIncomingSMSSegments => '잘못된 수신 SMS 세그먼트';

  @override
  String get voWifiSIMResponseExceedsSizeLimit => 'SIM 응답이 크기 제한을 초과했습니다';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'SIM 리더가 다시 연결되지 않았습니다. 다시 시도하세요.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'SIM 리더 연결이 끊어졌습니다. 다시 연결한 후 Wi-Fi 통화를 다시 시도하세요.';

  @override
  String get voWifiTheNativeEngineReportedAnError => '기본 엔진에서 오류를 보고했습니다';

  @override
  String get voWifiTooManySIMResponseContinuations => 'SIM 응답이 너무 여러 번 이어졌습니다';

  @override
  String get voWifiUnknownWiFiCallingCallback => '알 수 없는 Wi-Fi 통화 콜백';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '활성 세션 $count개',
      one: '활성 세션 1개',
      zero: '활성 세션 없음',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => '모두 연결 해제';

  @override
  String get voWifiNoActiveSessions => '활성 VoWiFi 세션 없음';

  @override
  String get voWifiLoadSimFromDevicePage => '기기 페이지에서 SIM을 VoWiFi로 불러오세요.';

  @override
  String get voWifiLoadCurrentSim => '현재 SIM을 VoWiFi로 불러오기';

  @override
  String get voWifiSessions => '세션';

  @override
  String get voWifiMessagesSubtitle => '이 SIM의 메시지와 네트워크의 전달 상태입니다.';

  @override
  String voWifiNoMessagesFor(String number) {
    return '$number의 메시지가 없습니다';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '번호 $count개',
      one: '번호 1개',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => '통신사 서비스 SMS';

  @override
  String get voWifiBinaryPayloadHidden => '바이너리 내용 숨김';

  @override
  String get voWifiTapSenderToReply => '보낸 사람을 눌러 답장';

  @override
  String get voWifiRecipient => '받는 사람';

  @override
  String voWifiRecipientFormat(String example) {
    return '$example처럼 +와 국가 번호가 포함된 전체 번호를 사용하세요.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return '$example처럼 +와 국가 번호가 포함된 전체 번호를 입력하세요';
  }

  @override
  String get voWifiSelectSendingNumber => '보낼 번호 선택';

  @override
  String get voWifiSelectSendingNumberHint => '전화번호가 먼저 표시됩니다.';

  @override
  String get voWifiConnected => '연결됨';

  @override
  String get voWifiRegistered => '등록됨';

  @override
  String get voWifiError => '오류';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return '$reader에서 SMS 사용 가능 · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => '네트워크에서 메시지를 수락했습니다.';

  @override
  String get voWifiSubmissionFailed => '메시지를 보낼 수 없습니다.';

  @override
  String get voWifiSubmitReportReceived => '통신사 전송 보고서를 받았습니다.';

  @override
  String get voWifiUpdate => '업데이트';

  @override
  String get voWifiDeliveryUpdate => '전달 상태 업데이트';

  @override
  String voWifiToRecipient(String number) {
    return '받는 사람: $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'SIM 상태 $status';
  }

  @override
  String get adbBridgeTitle => '컴퓨터로 연결';

  @override
  String get adbBridgeSubtitle =>
      '일회성 ADB 세션으로 카드에 접근합니다. 루트와 Shizuku가 필요 없습니다';

  @override
  String get adbBridgeDescription =>
      '카드에 채널을 열려면 시스템이 신뢰하는 호출자가 필요하지만 이 앱은 그렇지 않습니다. shell 사용자는 신뢰되며, 컴퓨터에서 ADB를 통해 도우미를 shell로 시작할 수 있습니다.\n\n휴대전화를 연결하고 USB 디버깅을 켠 상태에서 연결을 열고, 명령을 복사한 다음 타이머가 끝나기 전에 컴퓨터에서 실행하세요. 터미널은 열어 두세요. 닫으면 세션이 종료됩니다. 재부팅하거나 앱을 업데이트한 후에는 다시 연결하세요.';

  @override
  String get adbBridgeStart => '연결 시작';

  @override
  String get adbBridgeRestart => '연결 다시 시작';

  @override
  String get adbBridgeDisconnect => '연결 해제';

  @override
  String get adbBridgeCopy => 'ADB 명령 복사';

  @override
  String get adbBridgeCopied => '명령 복사됨';

  @override
  String get adbBridgeConnected => '연결됨';

  @override
  String get adbBridgeWaiting => '컴퓨터를 기다리는 중…';

  @override
  String get adbBridgeDisconnected => '연결되지 않음';

  @override
  String adbBridgeWindow(int seconds) {
    return '$seconds초 이내에 명령을 실행하세요.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (직접 접근)';

  @override
  String get seHalReaderSubtitle =>
      'Secure Element HAL을 통한 SIM 카드 및 내장 eSIM (Shizuku 필요)';

  @override
  String get seHalAdvancedSettings => 'SE HAL 고급 설정';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: 채널 1 빌려 쓰기';
  }

  @override
  String get seHalBorrowHint => '끄면 새 채널을 엽니다. 채널 1에 이미 ISD-R이 선택된 경우에만 켜세요.';

  @override
  String get seHalBorrowTitle => '채널 1을 빌려 쓸까요?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'SIM$slot의 채널 1에 현재 ISD-R이 선택된 경우에만 켜세요. 다른 애플리케이션으로 명령을 보내면 예기치 않은 결과가 생길 수 있습니다. 카드를 바꾼 후에는 다시 끄세요.';
  }

  @override
  String get seHalBorrowConfirm => '빌려 쓰기';

  @override
  String get seHalDownloadTitle => 'SE HAL: 실험적 다운로드';

  @override
  String get seHalInstallWarning =>
      '프로파일을 설치하고 기존 프로파일은 유지합니다. 완료될 때까지 다른 LPA를 사용하거나 SIM을 제거하지 마세요. 실패하면 활성화 코드를 다시 사용하기 전에 프로파일 목록을 확인하세요.';

  @override
  String get seHalPreviewWarning =>
      '미리보기는 서버 및 카드와 통신하지만 아무것도 설치하지 않습니다. 설치 전에 다시 확인합니다. 그동안 다른 LPA를 사용하지 마세요.';

  @override
  String get seHalAcceptInstall => '설치';

  @override
  String get seHalContinuePreview => '미리보기로 계속';

  @override
  String get seHalDownloadUnusedQr => '다운로드 (사용하지 않은 QR만)';

  @override
  String get seHalReturnToEnable => '활성화하려면 프로파일로 돌아가기';

  @override
  String get seHalSwitchTitle => 'SE HAL: 프로파일 활성화';

  @override
  String get seHalDisableTitle => 'SE HAL: 프로파일 비활성화';

  @override
  String get seHalEnableWarning =>
      '현재 활성화된 프로파일이 비활성화되며 연결이 잠시 끊길 수 있습니다. 결과가 분명하지 않으면 기기를 재시작하고 확인한 후 다시 시도하세요.';

  @override
  String get seHalDisableWarning =>
      '이 프로파일을 통한 통화와 데이터가 중지됩니다. 결과가 분명하지 않으면 기기를 재시작하고 확인한 후 다시 시도하세요.';

  @override
  String get seHalAcceptSwitch => '활성화';

  @override
  String get seHalAcceptDisable => '비활성화';

  @override
  String get seHalStateChanged => '프로파일 상태가 변경되었습니다. 연결이 복구되지 않으면 기기를 재시작하세요.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\n결과를 알 수 없습니다. 다시 시도하기 전에 새로고침하여 프로파일 상태를 확인하세요.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: 설치를 확인할 수 없습니다. 활성화 코드를 다시 사용하기 전에 프로파일 목록을 확인하세요.';

  @override
  String seHalDeleteUnknown(String error) {
    return '삭제를 확인할 수 없습니다: $error\n프로파일 목록을 새로고침하여 확인하세요.';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc 리워드';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc 포털';

  @override
  String get pluginEsimGgProfile => 'eSIM.gg 프로파일';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg 포털';

  @override
  String get pluginEsimGgWelcome => 'eSIM.gg 포털에 오신 것을 환영합니다';

  @override
  String get pluginVisitWebsite => '웹사이트 방문';

  @override
  String get omapiEuiccDetectedTitle => '이 eUICC를 사용 가능한 상태로 유지';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Android 시스템 설정에서 이 SIM/eSIM 슬롯을 비활성화하면 OMAPI가 감지하지 못할 수 있습니다. 대신 이 앱에서 프로파일을 활성화하거나 전환하세요. 슬롯이 이미 비활성화되어 있으면 시스템 설정에서 다시 활성화하고 리더 목록을 새로고침하세요.';

  @override
  String get deleteNotificationHistoryEntry => '로컬 기록 항목 삭제';

  @override
  String get sendErrorReport => '보고서 보내기';

  @override
  String get sendErrorReportTitle => '오류 보고서를 보낼까요?';

  @override
  String get sendErrorReportMessage =>
      '오류, 기기 모델 및 앱의 최근 로그를 검토를 위해 개발자에게 보냅니다. 로그에는 eSIM의 EID와 프로파일 ICCID가 포함될 수 있습니다.';

  @override
  String errorReportSent(String reference) {
    return '보고서를 보냈습니다. 참조: $reference';
  }

  @override
  String get errorReportFailed => '보고서를 보낼 수 없습니다. 연결을 확인하고 다시 시도하세요.';

  @override
  String get linklanPasswordHint => '6자리 카드 비밀번호 (기본값: EID 마지막 6자리)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      '프로파일 전환 중 SIM이 다시 로드되어 결과를 읽을 수 없습니다. 전환이 이미 적용되었을 수 있으니 다시 시도하기 전에 프로파일 목록을 새로고침하세요.';

  @override
  String get scanQrCodeButton => 'QR 코드 스캔';

  @override
  String get chooseQrPicture => '사진 선택';

  @override
  String get pasteActivationCode => '코드 붙여넣기';

  @override
  String get enterServerDetails => '직접 입력';

  @override
  String get notAnEsimCode => '이 QR 코드는 eSIM용이 아닙니다. 통신사에서 받은 QR 코드를 찾아보세요.';

  @override
  String get clearServerOid => '서버 ID 제거';

  @override
  String get usePresetServer => '통신사에서 코드가 필요 없다고 했습니다';

  @override
  String usePresetServerSubtitle(String server) {
    return '이 카드에 저장된 서버 $server에서 eSIM을 찾습니다.';
  }

  @override
  String get restrictionsTitle => '이 통신사가 설정한 제한';

  @override
  String get restrictionCannotDisable =>
      '이 eSIM은 한 번 켜면 끌 수 없습니다. 이 카드에서 다른 eSIM으로 전환할 수 없게 됩니다.';

  @override
  String get restrictionCannotDelete => '이 eSIM은 카드에서 삭제할 수 없습니다.';

  @override
  String get restrictionsAccept => '이해했으며 이 eSIM을 추가하겠습니다';

  @override
  String get restrictionsAcceptFirst => '먼저 통신사의 제한에 동의하세요';

  @override
  String get restrictionsNotAllowed =>
      '이 eSIM에는 카드에서 이 통신사에 허용하지 않는 제한이 있어 설치할 수 없습니다. 통신사에 제한이 없는 eSIM을 요청하세요.';

  @override
  String get serverIdentityMismatch =>
      '응답한 서버가 활성화 코드에 지정된 서버와 다릅니다. 아무것도 다운로드되지 않았습니다. 통신사에 코드를 확인하세요.';

  @override
  String get downloadDeclined => '통신사의 제한에 동의하지 않아 eSIM이 추가되지 않았습니다.';

  @override
  String get technicalDetails => '기술 세부 정보';

  @override
  String get copyDetails => '세부 정보 복사';

  @override
  String get copiedToClipboardShort => '복사됨';

  @override
  String get errorCodeRefused =>
      '통신사에서 이 코드를 수락하지 않았습니다. 이미 사용되었거나 만료되었거나 잘못 입력되었을 수 있습니다. 통신사에 새 코드를 요청하세요.';

  @override
  String get errorNothingWaiting =>
      '이 서버에는 이 카드에 대기 중인 eSIM이 없습니다. 통신사에 QR 코드나 활성화 코드를 요청하세요.';

  @override
  String get errorWrongCard =>
      '이 eSIM은 다른 카드용으로 예약되어 있습니다. 통신사에 이 카드용으로 발급해 달라고 요청하세요.';

  @override
  String get errorConfirmationCodeWrong =>
      '확인 코드가 잘못되었습니다. 통신사에 확인한 후 다시 시도하세요.';

  @override
  String get errorTooManyTries =>
      '이 코드는 시도 횟수를 초과하여 더 이상 사용할 수 없습니다. 통신사에 새 코드를 요청하세요.';

  @override
  String get errorCodeExpired => '이 코드는 만료되었습니다. 통신사에 새 코드를 요청하세요.';

  @override
  String get errorNotReleased =>
      '통신사에서 아직 이 eSIM을 제공하지 않았습니다. 나중에 다시 시도하거나 통신사에 문의하세요.';

  @override
  String get errorCardNotAccepted =>
      '통신사에서 이 종류의 카드를 허용하지 않습니다. 분리형 eSIM 카드를 지원하는지 통신사에 문의하세요.';

  @override
  String get errorProviderRefused =>
      '통신사 서버가 요청을 거부했습니다. 나중에 다시 시도하거나 통신사에 문의하세요.';

  @override
  String get errorProviderUnreachable =>
      '통신사 서버에 연결할 수 없습니다. 인터넷 연결을 확인하고 다시 시도하세요.';

  @override
  String get errorCardFull => '카드에 공간이 부족합니다. 더 이상 필요 없는 eSIM을 삭제한 후 다시 시도하세요.';

  @override
  String get errorAlreadyInstalled => '이 eSIM은 이미 카드에 있습니다.';

  @override
  String get errorInstallInterrupted =>
      '설치가 중단되었습니다. 카드를 연결된 상태로 유지하고 다시 시도하세요.';

  @override
  String get errorSomethingWrong => '문제가 발생했습니다. 다시 시도하세요.';

  @override
  String get networkCode => '네트워크 코드';

  @override
  String get cardInformation => '카드 정보';

  @override
  String get noCardReplugHint => '카드를 바꾼 후 찾을 수 없으면 리더를 뽑았다가 다시 연결하세요.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, 켜기 또는 끄기';
  }

  @override
  String get identifiersShowAll => '모두 표시';

  @override
  String get identifiersMask => '설정에 따라 가리기';

  @override
  String get identifiersHideAll => '모두 숨기기';

  @override
  String get redactionTitle => '정보 가리기';

  @override
  String get redactionSubtitle => '앱이 화면에 표시하는 내용을 설정합니다';

  @override
  String get redactionIdentifiers => '식별자';

  @override
  String redactionFirst(int count) {
    return '처음 $count자리';
  }

  @override
  String redactionMiddle(int count) {
    return '가운데 $count자리';
  }

  @override
  String redactionLast(int count) {
    return '마지막 $count자리';
  }

  @override
  String get redactionProfileContent => '프로파일 내용';

  @override
  String get redactionFakeProfile => '가짜 프로파일';

  @override
  String get redactionUseFakeProfile => '가짜 로컬 프로파일 사용';

  @override
  String get redactionNone => '가리지 않음';

  @override
  String get redactionNickname => '닉네임';

  @override
  String get redactionPhoneNumbers => '전화번호 가리기';

  @override
  String get redactionHideNickname => '닉네임 표시 안 함';

  @override
  String get redactionCarrier => '통신사 가리기';

  @override
  String get redactionCountryOnly => '국가만 표시';

  @override
  String get redactionTags => '태그';

  @override
  String get redactionHideTags => '태그 숨기기';

  @override
  String get redactionIcon => '아이콘';

  @override
  String get redactionHideIcon => '아이콘 숨기기';

  @override
  String get redactionRandomIcon => '임의 아이콘 사용';

  @override
  String get cloudSubtitle => '호환성 및 크기 예측 개선에 참여합니다';

  @override
  String get cloudStatistics => '통계 수집';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud는 프로파일 크기와 호환성 문제를 더 잘 예측하기 위해 익명화된 설치 통계를 수집합니다. 개인 정보 없이 설치 데이터만 수집합니다. 이 기능을 끄면 크기 예측을 사용할 수 없습니다.';

  @override
  String get cloudEnable => 'Nekoko Cloud 활성화';

  @override
  String get cloudEnableSubtitle => '데이터베이스 개선에 기여합니다';

  @override
  String get cloudEstimateSize => '프로파일 크기 추정';

  @override
  String get cloudEstimateSizeSubtitle => '설치된 프로파일의 저장 공간 사용량을 예측합니다';

  @override
  String get clearIconCache => '아이콘 캐시 지우기';

  @override
  String get clearIconCacheSubtitle => '캐시된 모든 통신사 아이콘을 제거합니다';

  @override
  String get clearIconCacheConfirmation =>
      '캐시된 모든 통신사 아이콘을 제거합니다. 필요할 때 다시 다운로드됩니다.';

  @override
  String get clearAction => '지우기';

  @override
  String get iconCacheCleared => '아이콘 캐시를 지웠습니다';

  @override
  String iconCacheClearFailed(String error) {
    return '아이콘 캐시를 지울 수 없습니다: $error';
  }

  @override
  String get notificationPermission => '알림 권한';

  @override
  String get defaultPasswordSaved => '기본 비밀번호 저장됨';

  @override
  String get databaseFileNotFound => '데이터베이스 파일을 찾을 수 없습니다.';

  @override
  String get databaseFolderNotFound => '데이터베이스 폴더를 찾을 수 없습니다.';

  @override
  String databaseFolderOpenFailed(String error) {
    return '데이터베이스 폴더를 열 수 없습니다: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return '태그를 불러올 수 없습니다: $error';
  }

  @override
  String get toggleTorch => '조명 켜기 또는 끄기';

  @override
  String get resetToDefault => '기본값으로 재설정';

  @override
  String get clearSearch => '검색 지우기';

  @override
  String get deleteReminder => '리마인더 삭제';

  @override
  String get readerWebBluetooth => '브라우저를 통해 연결';

  @override
  String get readerBluetooth => '무선 카드 리더';

  @override
  String get readerUsbConnect => 'USB 리더 연결';

  @override
  String get readerUsbConnectSubtitle => '브라우저를 통해 연결 (SCRP 리더)';

  @override
  String get readerExtensionSubtitle => '기타 USB 카드 리더용';

  @override
  String get readerRemoteSubtitle => '다른 기기의 카드 리더';

  @override
  String get errorBluetoothLost =>
      '블루투스 카드 리더가 응답하지 않습니다. 전원을 켜고 가까이 둔 다음 다시 시도하세요.';

  @override
  String get copyAddress => '주소 복사';

  @override
  String get showOrHidePassword => '비밀번호 표시 또는 숨기기';

  @override
  String get addAidTooltip => 'AID 추가';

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
