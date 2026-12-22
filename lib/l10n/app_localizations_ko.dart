// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get addBluetoothReader => 'Add Bluetooth reader';

  @override
  String get bluetoothSetupFailed =>
      'Unable to set up the Bluetooth reader. Check that Bluetooth is on and the reader is nearby, then try again.';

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
  String get phoenixReaderTitle => 'Phoenix serial reader';

  @override
  String get phoenixReaderSubtitle =>
      'RS-232 Phoenix/Smartmouse readers on a COM port (PL2303, CH340)';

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
  String get downloadProfile => '프로파일 다운로드';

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
  String get errorOmapiSecurity => '보안 오류: OS 또는 ARA-M 규칙에 의해 카드 액세스가 거부되었습니다.';

  @override
  String get errorApplicationNotFound =>
      'eUICC 관리 애플리케이션(ISD-R)을 찾을 수 없습니다. 이 카드는 유효한 eUICC가 아닐 수 있습니다.';

  @override
  String get changeSettings => '설정 변경';

  @override
  String get connectCompatibleReader => '시작하려면 호환되는 리더를 연결하세요.';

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
  String get waitingForBluetooth => 'Waiting for Bluetooth to turn on...';

  @override
  String get connectingOverBluetooth => 'Connecting over Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Connecting over Bluetooth (attempt $attempt of $total)...';
  }

  @override
  String get discoveringReaderServices => 'Discovering reader services...';

  @override
  String get settingUpBluetoothLink => 'Setting up the Bluetooth link...';

  @override
  String get authenticatingWithReader => 'Authenticating with the reader...';

  @override
  String get initializingReader => 'Initializing the reader...';

  @override
  String get switchingReaderToEuiccMode =>
      'Switching the reader to eUICC mode...';

  @override
  String get waitingForReaderRestart => 'Waiting for the reader to restart...';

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
    return '\'$profileName\' 프로파일을 삭제하시겠습니까?\n이 작업은 취소할 수 없습니다.';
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
      '블루투스 지원 eUICC가 있는 경우 호환되는 블루투스 기기를 스캔할 수도 있습니다.';

  @override
  String get connectReaderSubtitleCcid => 'CCID 리더가 컴퓨터에 연결되어 있는지 확인하세요.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Make sure your Phoenix (serial) reader is plugged in, and turn it on under Settings → Reader types.';

  @override
  String get connectReaderSubtitleDesktop =>
      'Ensure your CCID reader is connected. Using a Phoenix serial reader? Enable it under Settings → Reader types.';

  @override
  String get downloadExtension => '스마트 카드 확장 프로그램 다운로드';

  @override
  String get downloadExtensionSubtitle =>
      '이 브라우저에서 USB CCID 리더에 액세스하려면 확장 프로그램이 필요합니다.';

  @override
  String get cardUnsupported => '지원되지 않는 카드';

  @override
  String get cardUnsupportedSubtitle =>
      '이 카드는 eUICC가 아니거나, 리더에서 지원하지 않거나, 다른 리더에서 사용 중일 수 있습니다.';

  @override
  String get omapiWelcome =>
      '좋은 소식은 사용 중인 기기에서 OMAPI를 지원하며, 이동식 카드와 호환될 가능성이 높다는 것입니다.';

  @override
  String get supportedDevices => '지원되는 기기';

  @override
  String get aboutAram => 'ARA-M 정보';

  @override
  String get accessDenied => '액세스 거부됨';

  @override
  String get accessDeniedSubtitle =>
      '이 eUICC에 액세스하려면 통신사 권한이 필요합니다. 카드의 ARA-M 허용 목록이 앱 서명과 일치하지 않습니다.';

  @override
  String get noCardDetectedSubtitle => '이 슬롯은 지원되지 않거나 유효한 eUICC를 찾을 수 없습니다.';

  @override
  String get noProfilesInstalled => '설치된 프로파일 없음';

  @override
  String get noProfilesInstalledSubtitle => '이 eUICC 카드는 비어 있습니다.';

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
      '카드가 eUICC 애플릿을 넘겨주지 않아 지금은 관리할 수 없습니다. SIM 카드를 제거한 뒤 다시 삽입하고 한 번 더 시도하세요.';

  @override
  String get activationCodeTitle => '활성화 코드';

  @override
  String get activationCodeSubtitle =>
      'QR 코드를 스캔하거나 이미지를 불러오거나 LPA 문자열을 수동으로 입력하세요.';

  @override
  String get fullActivationCodeLabel => '전체 활성화 코드';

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
  String get invalidLpaClipboard => '클립보드에 유효한 LPA 문자열이 없습니다.';

  @override
  String get invalidFqdnFormat => '잘못된 FQDN 형식';

  @override
  String get invalidMatchingIdChars => '매칭 ID에 잘못된 문자가 포함되어 있습니다';

  @override
  String get invalidOidFormat => '잘못된 OID 형식 (예: 1.2.840...)';

  @override
  String get activationCodeRequired => '활성화 코드가 필요합니다';

  @override
  String get invalidLpaFormatGeneric => '잘못된 LPA 형식';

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
  String get vowifiAutoRenewTitle => 'Auto-renew sessions';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Renew sessions with less than 10% time remaining, switching profiles and authenticating when needed.';

  @override
  String get vowifiAutoRenewEnabled => 'Auto-renew enabled';

  @override
  String get vowifiAutoRenewDue => 'Renewal due (<10% remaining)';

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
  String get downloadProfileTitle => '프로파일 다운로드';

  @override
  String get connectingToEuicc => 'eUICC에 연결 중...';

  @override
  String get gettingChallenge => 'eUICC 챌린지 가져오는 중...';

  @override
  String get authenticatingWithSmdp => 'SM-DP+ 인증 중...';

  @override
  String get verifyingSignatures => 'SM-DP+ 서명 확인 중...';

  @override
  String get retrievingMetadata => '프로파일 메타데이터 검색 중...';

  @override
  String get preparingDownload => '다운로드 준비 중...';

  @override
  String get preparingEuicc => 'eUICC 준비 중...';

  @override
  String get fetchingProfilePackage => '프로파일 패키지 가져오는 중...';

  @override
  String installing(Object sent, Object total) {
    return '설치 중 ($sent / $total 바이트)...';
  }

  @override
  String get finalizing => '마무리 중 (저장소 정보 업데이트 중)...';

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
  String get installationSuccessful => '설치 성공';

  @override
  String get installationSuccessMessage => '프로파일이 eUICC에 설치되었습니다.';

  @override
  String get consumed => '소비됨';

  @override
  String get enableProfileNow => '지금 프로파일 활성화';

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
  String get downloadFailed => '다운로드 실패';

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
  String get transferSwitchSourceTitle => 'Enable this profile first?';

  @override
  String get transferSwitchSourceBody =>
      'The transfer has to enable this profile first. On some cards, a profile\'s access rules block this app once it is enabled. If that happens, switch back to your previous profile with SIM Toolkit to regain access.';

  @override
  String get transferSwitchSourceConfirm => 'Enable and continue';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'The app may have lost access to the card after enabling this profile, because its access rules can block this app. Switch back to your previous profile with SIM Toolkit, then reopen the app.\n\n$error';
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
  String get discoverProfiles => '프로파일 검색 (SM-DS)';

  @override
  String get discoveringProfiles => '프로파일 검색 중…';

  @override
  String get discoveryNoProfiles => 'SM-DS 검색으로 대기 중인 프로파일을 찾지 못했습니다.';

  @override
  String get transferSmdsServerTitle => 'SM-DS 서버';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$address의 $eventId';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Please wait for the current operation to finish.';

  @override
  String get qrtrReaderTitle => 'Qualcomm modem (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Qualcomm\'s low-level modem protocol (requires Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'Blocked by this firmware\'s SELinux policy: Shizuku started over ADB may not open the modem bus. QRTR needs Shizuku started with root on this device.';

  @override
  String get voWifiCallHistory => 'Call history';

  @override
  String get voWifiRefreshCallHistory => 'Refresh call history';

  @override
  String get voWifiKeypad => 'Keypad';

  @override
  String get voWifiAllCalls => 'All calls';

  @override
  String get voWifiMissed => 'Missed';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'Could not load call history. Pull down to retry.';

  @override
  String get voWifiNoCallHistoryYet => 'No call history yet';

  @override
  String get voWifiCompleted => 'Completed';

  @override
  String get voWifiInCall => 'In call';

  @override
  String get voWifiFailed => 'Failed';

  @override
  String get voWifiDeclinedBusy => 'Declined / busy';

  @override
  String get voWifiNotAnswered => 'Not answered';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Interrupted · final state unknown';

  @override
  String get voWifiConnecting => 'Connecting';

  @override
  String get voWifiIncoming => 'Incoming';

  @override
  String get voWifiOutgoing => 'Outgoing';

  @override
  String get voWifiUnknownCaller => 'Unknown caller';

  @override
  String get voWifiDuration => 'Duration';

  @override
  String get voWifiUseNumberInDialer => 'Use number in dialer';

  @override
  String get voWifiFilterMessages => 'Filter messages';

  @override
  String get voWifiAll => 'All';

  @override
  String get voWifiInbox => 'Inbox';

  @override
  String get voWifiSent => 'Sent';

  @override
  String get voWifiUnhideToSearch => 'Unhide to search';

  @override
  String get voWifiSearch => 'Search';

  @override
  String get voWifiNewMessage => 'New message';

  @override
  String get voWifiMessages => 'Messages';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'Could not load messages. Pull down to retry.';

  @override
  String get voWifiNoConversations => 'No conversations';

  @override
  String get voWifiNoReceivedMessagesYet => 'No received messages yet';

  @override
  String get voWifiNoSentMessagesYet => 'No sent messages yet';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Connect Wi-Fi calling and keep the app in the foreground to receive calls and SMS.';

  @override
  String get voWifiMessageHidden => 'Message hidden';

  @override
  String get voWifiYesterday => 'Yesterday';

  @override
  String get voWifiConversations => 'Conversations';

  @override
  String get voWifiReply => 'Reply';

  @override
  String get voWifiReceived => 'Received';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Submitted, delivery unconfirmed';

  @override
  String get voWifiSubmitting => 'Submitting';

  @override
  String get voWifiRecents => 'Recents';

  @override
  String get voWifiCall => 'Call';

  @override
  String get voWifiDeleteDigit => 'Delete digit';

  @override
  String get voWifiIdle => 'Idle';

  @override
  String get voWifiCalling => 'Calling';

  @override
  String get voWifiRinging => 'Ringing';

  @override
  String get voWifiIncomingCall => 'Incoming call';

  @override
  String get voWifiEndingCall => 'Ending call';

  @override
  String get voWifiCallEnded => 'Call ended';

  @override
  String get voWifiDeclined => 'Declined';

  @override
  String get voWifiBusy => 'Busy';

  @override
  String get voWifiSubmitted => 'Submitted';

  @override
  String get voWifiWiFiCalling => 'Wi-Fi calling';

  @override
  String get voWifiDial => 'Dial';

  @override
  String get voWifiBack => 'Back';

  @override
  String get voWifiConnectionSettings => 'Connection settings';

  @override
  String get voWifiConnectionOverview => 'Connection overview';

  @override
  String get voWifiOverview => 'Overview';

  @override
  String get voWifiRecentCalls => 'Recent calls';

  @override
  String get voWifiIncomingOutgoingAndMissed => 'Incoming, outgoing and missed';

  @override
  String get voWifiGroupedBySIMAndNumber => 'Grouped by SIM and number';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB CCID smart-card reader';

  @override
  String get voWifiBluetoothSIMReader => 'Bluetooth SIM reader';

  @override
  String get voWifiMyNumber => 'My number';

  @override
  String get voWifiCopied => 'Copied';

  @override
  String get voWifiCopyMyNumber => 'Copy my number';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'The carrier has not supplied a phone number';

  @override
  String get voWifiConnectionDetails => 'Connection details';

  @override
  String get voWifiStoppingWiFiCalling => 'Stopping Wi-Fi calling…';

  @override
  String get voWifiPleaseWait => 'Please wait…';

  @override
  String get voWifiStopWiFiCalling => 'Stop Wi-Fi calling';

  @override
  String get voWifiConnect => 'Connect';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Carrier settings are detected from the active SIM';

  @override
  String get voWifiEPDGHostOptional => 'ePDG host (optional)';

  @override
  String get voWifiProxyURLOptional => 'Proxy URL (optional)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 refers to this iPhone, not your Mac. To use a proxy on your Mac, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (optional)';

  @override
  String get voWifiSipBridge => 'SIP bridge';

  @override
  String get voWifiSipBridgeDescription =>
      'Make and receive this SIM\'s calls from your own SIP server';

  @override
  String get voWifiSipServer => 'SIP server';

  @override
  String get voWifiSipTransport => 'Transport';

  @override
  String get voWifiSipUserName => 'User name';

  @override
  String get voWifiSipAuthUserOptional => 'Authentication name (optional)';

  @override
  String get voWifiSipPassword => 'Password';

  @override
  String get voWifiSipForwardTo =>
      'Extension to ring for incoming calls (optional)';

  @override
  String get voWifiSipAllowOutgoing =>
      'Let the SIP server call out on this SIM';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'Anyone who can place calls on your SIP server can then call at this SIM\'s cost. Emergency calls are not supported.';

  @override
  String get voWifiSipBridgeNote =>
      'Keep the app open with the reader connected. The screen stays on, and iOS stops the bridge when the app is in the background. Call audio between this iPhone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'Connecting to the SIP server…';

  @override
  String get voWifiSipRegistered => 'Connected to the SIP server';

  @override
  String get voWifiSipCallBridged => 'This call is on your SIP server';

  @override
  String get voWifiSipServerInvalid =>
      'SIP server must be a host name or host:port';

  @override
  String get voWifiSipUserNameInvalid => 'SIP user name is missing or invalid';

  @override
  String get voWifiSipForwardToInvalid => 'SIP extension to ring is invalid';

  @override
  String get voWifiSipCredentialsRefused =>
      'The SIP server refused the user name or password';

  @override
  String get voWifiSipServerNotResolved =>
      'The SIP server name could not be resolved';

  @override
  String get voWifiSipCertificateNotTrusted =>
      'The SIP server\'s certificate is not trusted';

  @override
  String get voWifiSipServerDidNotAnswer => 'The SIP server did not answer';

  @override
  String get voWifiSipCouldNotSavePassword => 'Could not save the SIP password';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Stop Wi-Fi calling before managing profiles or changing readers.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Calls use the iPhone system call screen. Reader SMS is stored separately from Apple Messages. iOS may pause an idle connection after backgrounding or locking. Returning to the foreground or changing networks checks the connection and reconnects when needed; new calls and SMS wait for verification. Force-quitting ends the session, so reconnect manually after reopening.';

  @override
  String get voWifiPhoneNumber => 'Phone number';

  @override
  String get voWifiCountryCodeAndNumber => '+ country code and number';

  @override
  String get voWifiHideKeyboard => 'Hide keyboard';

  @override
  String get voWifiCalls => 'Calls';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Ready for incoming calls · system Answer / Decline';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'Connect Wi-Fi calling to receive calls';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'Call history could not be saved on this device';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Incoming, outgoing and missed calls';

  @override
  String get voWifiAllMessages => 'All messages';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'Your recent reader messages will appear here.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Stored on this device. Submitted messages are not confirmed delivered.';

  @override
  String get voWifiMessage => 'Message';

  @override
  String get voWifiWriteAMessage => 'Write a message…';

  @override
  String get voWifiSending => 'Sending…';

  @override
  String get voWifiSendSMS => 'Send SMS';

  @override
  String get voWifiTo => 'To';

  @override
  String get voWifiFrom => 'From';

  @override
  String get voWifiAudioConnected => 'Audio connected';

  @override
  String get voWifiAnswer => 'Answer';

  @override
  String get voWifiDecline => 'Decline';

  @override
  String get voWifiHangUp => 'Hang up';

  @override
  String get voWifiReader => 'Reader';

  @override
  String get voWifiReady => 'Ready';

  @override
  String get voWifiComplete => 'complete';

  @override
  String get voWifiFailed2 => 'failed';

  @override
  String get voWifiInProgress => 'in progress';

  @override
  String get voWifiWaiting => 'waiting';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Wi-Fi calling connection progress';

  @override
  String get voWifiCheckingConnection => 'Checking connection…';

  @override
  String get voWifiReadingTheActiveSIM => 'Reading the active SIM…';

  @override
  String get voWifiPreparingEPDGNetworkPath => 'Preparing ePDG network path…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'Waiting for the first ePDG response…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'Waiting for carrier authentication…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Responding to carrier identity request…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'Processing SIM AKA authentication…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'Waiting for carrier authentication result…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Confirming the authenticated tunnel…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Preparing the encrypted tunnel…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Connecting to the carrier ePDG…';

  @override
  String get voWifiRegisteringWithIMS => 'Registering with IMS…';

  @override
  String get voWifiIMSRegistered => 'IMS registered';

  @override
  String get voWifiWaitingForIMSRegistration => 'Waiting for IMS registration…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Connection interrupted; retrying…';

  @override
  String get voWifiConnectionFailed => 'Connection failed';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'Session stopped while the app was in the background';

  @override
  String get voWifiDisconnected => 'Disconnected';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Ready to connect with the active SIM';

  @override
  String get voWifiShowSensitiveInformation => 'Show sensitive information';

  @override
  String get voWifiHideSensitiveInformation => 'Hide sensitive information';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'The action could not be completed. Try again.';

  @override
  String get voWifiSpeaker => 'Speaker';

  @override
  String get voWifiMute => 'Mute';

  @override
  String get voWifiHideKeypad => 'Hide keypad';

  @override
  String get voWifiEndCall => 'End call';

  @override
  String get voWifiDeleteRecords => 'Delete records?';

  @override
  String get voWifiCancel => 'Cancel';

  @override
  String get voWifiDelete => 'Delete';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'Could not update records. Try again.';

  @override
  String get voWifiDone => 'Done';

  @override
  String get voWifiEdit => 'Edit';

  @override
  String get voWifiDeselectAll => 'Deselect all';

  @override
  String get voWifiSelectAll => 'Select all';

  @override
  String get voWifiDeleteSelected => 'Delete selected';

  @override
  String get voWifiRead => 'Read';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'Delete the $count selected records from this device? This cannot be undone.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count records selected';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'IMEI must contain 15 digits';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI must have 15 digits and a valid check digit';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'Could not save Wi-Fi calling settings';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'The native Wi-Fi calling engine is unavailable in this build';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit rejected the transaction because the app needs the VoIP background mode.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'A Wi-Fi calling session is already active';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'This reader does not support Wi-Fi calling';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Connect this reader in Manage before starting Wi-Fi calling';

  @override
  String get voWifiTheSIMReaderDisconnected => 'The SIM reader disconnected';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'The active SIM did not provide an IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Wi-Fi calling is not ready';

  @override
  String get voWifiIMSMessagingIsNotRegistered =>
      'IMS messaging is not registered';

  @override
  String get voWifiSIMSessionChanged => 'SIM session changed';

  @override
  String get voWifiSIMSessionHasEnded => 'SIM session has ended';

  @override
  String get voWifiSIMSessionWasCancelled => 'SIM session was cancelled.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'Incoming SMS could not be saved on this device';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'Microphone permission is required to make a call.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Open the app to connect VoWiFi.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Stop the current VoWiFi session before connecting.';

  @override
  String get voWifiConnectionCancelled => 'Connection cancelled.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'The SIM reader did not answer within 30 seconds.';

  @override
  String get voWifiNewWiFiSMS => 'New Wi-Fi SMS';

  @override
  String get voWifiOpenToReadYourMessage =>
      'Open the app to read your message.';

  @override
  String get voWifiReaderInUse =>
      'Wi-Fi calling is using the reader. Stop it before managing profiles.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'Could not confirm the current connection state';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'Cannot correct SIM command length';

  @override
  String get voWifiIncompleteSIMResponse => 'Incomplete SIM response';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Invalid SIM command batch';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Invalid SIM command batch size';

  @override
  String get voWifiInvalidSIMCommandEncoding => 'Invalid SIM command encoding';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Invalid Wi-Fi calling response';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'Invalid incoming SMS segments';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'SIM response exceeds size limit';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'The SIM reader did not reconnect. Please retry.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'The SIM reader disconnected. Reconnect it and try Wi-Fi calling again.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'The native engine reported an error';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Too many SIM response continuations';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Unknown Wi-Fi calling callback';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active sessions',
      one: '1 active session',
      zero: 'No active sessions',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'Disconnect all';

  @override
  String get voWifiNoActiveSessions => 'No active VoWiFi sessions';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'Load a SIM into VoWiFi from the device page.';

  @override
  String get voWifiLoadCurrentSim => 'Load current SIM to VoWiFi';

  @override
  String get voWifiSessions => 'Sessions';

  @override
  String get voWifiMessagesSubtitle =>
      'Messages on this SIM, with delivery updates from the network.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'No messages for $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numbers',
      one: '1 number',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'Carrier service SMS';

  @override
  String get voWifiBinaryPayloadHidden => 'Binary content hidden';

  @override
  String get voWifiTapSenderToReply => 'Tap a sender to reply';

  @override
  String get voWifiRecipient => 'Recipient';

  @override
  String voWifiRecipientFormat(String example) {
    return 'Use the full number with + and country code, like $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'Enter the full number with + and country code, like $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'Choose the number to send from';

  @override
  String get voWifiSelectSendingNumberHint => 'Phone numbers are listed first.';

  @override
  String get voWifiConnected => 'Connected';

  @override
  String get voWifiRegistered => 'Registered';

  @override
  String get voWifiError => 'Error';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'Ready for SMS over $reader · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'Message accepted by the network.';

  @override
  String get voWifiSubmissionFailed => 'The message could not be sent.';

  @override
  String get voWifiSubmitReportReceived => 'Carrier submit report received.';

  @override
  String get voWifiUpdate => 'Update';

  @override
  String get voWifiDeliveryUpdate => 'Delivery update';

  @override
  String voWifiToRecipient(String number) {
    return 'To $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'SIM status $status';
  }

  @override
  String get adbBridgeTitle => 'Connect using computer';

  @override
  String get adbBridgeSubtitle =>
      'Reach the card over a one-time ADB session — no root, no Shizuku';

  @override
  String get adbBridgeDescription =>
      'Opening a channel to the card needs a caller the system trusts, which the app is not. The shell user is, and a computer can start a helper as shell over ADB.\n\nWith the phone plugged in and USB debugging on, open the connection, copy the command, and run it on the computer while the timer is going. Keep that terminal open — closing it ends the session. Reconnect after a reboot or an app update.';

  @override
  String get adbBridgeStart => 'Start connection';

  @override
  String get adbBridgeRestart => 'Start connection again';

  @override
  String get adbBridgeDisconnect => 'Disconnect';

  @override
  String get adbBridgeCopy => 'Copy ADB command';

  @override
  String get adbBridgeCopied => 'Command copied';

  @override
  String get adbBridgeConnected => 'Connected';

  @override
  String get adbBridgeWaiting => 'Waiting for the computer…';

  @override
  String get adbBridgeDisconnected => 'Not connected';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Run the command within ${seconds}s.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (direct access)';

  @override
  String get seHalReaderSubtitle =>
      'SIM cards and built-in eSIMs through the Secure Element HAL (requires Shizuku)';

  @override
  String get seHalAdvancedSettings => 'SE HAL advanced settings';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: borrow channel 1';
  }

  @override
  String get seHalBorrowHint =>
      'Off opens a new channel. Turn on only if channel 1 already has ISD-R selected.';

  @override
  String get seHalBorrowTitle => 'Borrow channel 1?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'Turn this on only if channel 1 on SIM$slot has ISD-R selected right now; commands sent to another application can have unpredictable effects. Turn it off again after changing the card.';
  }

  @override
  String get seHalBorrowConfirm => 'Borrow';

  @override
  String get seHalDownloadTitle => 'SE HAL: experimental download';

  @override
  String get seHalInstallWarning =>
      'This installs the profile and keeps the existing ones. Do not use another LPA or remove the SIM until it finishes. If it fails, check the profile list before using the activation code again.';

  @override
  String get seHalPreviewWarning =>
      'The preview talks to the server and the card but installs nothing; you confirm again before installing. Do not use another LPA meanwhile.';

  @override
  String get seHalAcceptInstall => 'Install';

  @override
  String get seHalContinuePreview => 'Continue to preview';

  @override
  String get seHalDownloadUnusedQr => 'Download (unused QR only)';

  @override
  String get seHalReturnToEnable => 'Return to profiles to enable';

  @override
  String get seHalSwitchTitle => 'SE HAL: enable profile';

  @override
  String get seHalDisableTitle => 'SE HAL: disable profile';

  @override
  String get seHalEnableWarning =>
      'The currently enabled profile will be disabled, and the connection may drop for a moment. If the result is unclear, restart the device and check before trying again.';

  @override
  String get seHalDisableWarning =>
      'Calls and data through this profile will stop. If the result is unclear, restart the device and check before trying again.';

  @override
  String get seHalAcceptSwitch => 'Enable';

  @override
  String get seHalAcceptDisable => 'Disable';

  @override
  String get seHalStateChanged =>
      'Profile state changed. Restart the device if the connection does not come back.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nThe result is unknown. Refresh to check the profile state before trying again.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: the installation could not be confirmed. Check the profile list before using the activation code again.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'The deletion could not be confirmed: $error\nRefresh the profile list to check.';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc Rewards';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc Portal';

  @override
  String get pluginEsimGgProfile => 'eSIM.gg Profile';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg Portal';

  @override
  String get pluginEsimGgWelcome => 'Welcome to eSIM.gg Portal';

  @override
  String get pluginVisitWebsite => 'Visit Website';

  @override
  String get omapiEuiccDetectedTitle => 'Keep this eUICC available';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Disabling this SIM/eSIM slot in Android system settings may stop OMAPI from detecting it. Enable or switch profiles in this app instead. If the slot is already disabled, re-enable it in system settings and refresh the reader list.';

  @override
  String get deleteNotificationHistoryEntry => 'Delete local history entry';

  @override
  String get sendErrorReport => 'Send report';

  @override
  String get sendErrorReportTitle => 'Send error report?';

  @override
  String get sendErrorReportMessage =>
      'This sends the error, your device model and the app\'s recent log to the developers for review. The log can include your eSIM\'s EID and profile ICCIDs.';

  @override
  String errorReportSent(String reference) {
    return 'Report sent. Reference: $reference';
  }

  @override
  String get errorReportFailed =>
      'Couldn\'t send the report. Check your connection and try again.';

  @override
  String get linklanPasswordHint =>
      '6-digit card password (default: last six digits of the EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'The SIM reloaded during the profile switch and the result could not be read back. The switch may already have taken effect; refresh the profile list before trying again.';

  @override
  String get scanQrCodeButton => 'Scan QR code';

  @override
  String get chooseQrPicture => 'Choose a picture';

  @override
  String get pasteActivationCode => 'Paste code';

  @override
  String get enterServerDetails => 'Enter the details by hand';

  @override
  String get notAnEsimCode =>
      'That QR code isn\'t for an eSIM. Look for the one from your mobile provider.';

  @override
  String get clearServerOid => 'Remove the server ID';

  @override
  String get usePresetServer => 'My provider said no code is needed';

  @override
  String usePresetServerSubtitle(String server) {
    return 'Look for an eSIM on $server, the server stored on this card.';
  }

  @override
  String get restrictionsTitle => 'Limits set by this provider';

  @override
  String get restrictionCannotDisable =>
      'Once turned on, this eSIM can\'t be turned off. You won\'t be able to switch to another eSIM on this card.';

  @override
  String get restrictionCannotDelete =>
      'This eSIM can\'t be deleted from the card.';

  @override
  String get restrictionsAccept => 'I understand and still want this eSIM';

  @override
  String get restrictionsAcceptFirst => 'Accept the provider\'s limits first';

  @override
  String get restrictionsNotAllowed =>
      'This eSIM comes with limits that your card doesn\'t allow this provider to set, so it can\'t be installed. Ask your provider for an eSIM without them.';

  @override
  String get serverIdentityMismatch =>
      'The server that answered is not the one named in your activation code. Nothing was downloaded. Check the code with your provider.';

  @override
  String get downloadDeclined =>
      'You didn\'t accept the provider\'s limits, so the eSIM was not added.';

  @override
  String get technicalDetails => 'Technical details';

  @override
  String get copyDetails => 'Copy details';

  @override
  String get copiedToClipboardShort => 'Copied';

  @override
  String get errorCodeRefused =>
      'Your provider didn\'t accept this code. It may have been used already, expired or been mistyped. Ask your provider for a new one.';

  @override
  String get errorNothingWaiting =>
      'That server has no eSIM waiting for this card. Ask your provider for a QR code or an activation code.';

  @override
  String get errorWrongCard =>
      'This eSIM is reserved for a different card. Ask your provider to issue it for this one.';

  @override
  String get errorConfirmationCodeWrong =>
      'The confirmation code is wrong. Check it with your provider and try again.';

  @override
  String get errorTooManyTries =>
      'This code has been tried too many times and no longer works. Ask your provider for a new one.';

  @override
  String get errorCodeExpired =>
      'This code has expired. Ask your provider for a new one.';

  @override
  String get errorNotReleased =>
      'Your provider hasn\'t released this eSIM yet. Try again later, or contact them.';

  @override
  String get errorCardNotAccepted =>
      'Your provider doesn\'t accept this kind of card. Ask them whether they support removable eSIM cards.';

  @override
  String get errorProviderRefused =>
      'Your provider\'s server refused the request. Try again later, or contact your provider.';

  @override
  String get errorProviderUnreachable =>
      'Couldn\'t reach your provider\'s server. Check your internet connection and try again.';

  @override
  String get errorCardFull =>
      'There isn\'t enough space on the card. Delete an eSIM you no longer need, then try again.';

  @override
  String get errorAlreadyInstalled => 'This eSIM is already on the card.';

  @override
  String get errorInstallInterrupted =>
      'The installation was interrupted. Keep the card connected and try again.';

  @override
  String get errorSomethingWrong => 'Something went wrong. Try again.';

  @override
  String get networkCode => 'Network code';

  @override
  String get cardInformation => 'Card information';

  @override
  String get noCardReplugHint =>
      'If you changed the card and it isn\'t found, unplug the reader and plug it in again.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, turn on or off';
  }

  @override
  String get identifiersShowAll => 'Show all';

  @override
  String get identifiersMask => 'Mask as configured';

  @override
  String get identifiersHideAll => 'Hide all';

  @override
  String get redactionTitle => 'Redaction';

  @override
  String get redactionSubtitle => 'Control what the app shows on screen';

  @override
  String get redactionIdentifiers => 'Identifiers';

  @override
  String redactionFirst(int count) {
    return 'First $count';
  }

  @override
  String redactionMiddle(int count) {
    return 'Mid $count';
  }

  @override
  String redactionLast(int count) {
    return 'Last $count';
  }

  @override
  String get redactionProfileContent => 'Profile content';

  @override
  String get redactionFakeProfile => 'Fake profile';

  @override
  String get redactionUseFakeProfile => 'Use fake local profile';

  @override
  String get redactionNone => 'No redaction';

  @override
  String get redactionNickname => 'Nickname';

  @override
  String get redactionPhoneNumbers => 'Redact phone numbers';

  @override
  String get redactionHideNickname => 'Don\'t show nickname';

  @override
  String get redactionCarrier => 'Redact carrier';

  @override
  String get redactionCountryOnly => 'Display country only';

  @override
  String get redactionTags => 'Tags';

  @override
  String get redactionHideTags => 'Hide tags';

  @override
  String get redactionIcon => 'Icon';

  @override
  String get redactionHideIcon => 'Hide icon';

  @override
  String get redactionRandomIcon => 'Use random icon';

  @override
  String get cloudSubtitle => 'Help improve compatibility and size prediction';

  @override
  String get cloudStatistics => 'Statistics collection';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud collects anonymized installation statistics to better predict profile sizes and compatibility issues. Only installation data is collected, without personal information. Size prediction is not available when this is turned off.';

  @override
  String get cloudEnable => 'Enable Nekoko Cloud';

  @override
  String get cloudEnableSubtitle => 'Contribute to database improvement';

  @override
  String get cloudEstimateSize => 'Estimate profile size';

  @override
  String get cloudEstimateSizeSubtitle =>
      'Predict storage usage for installed profiles';

  @override
  String get clearIconCache => 'Clear icon cache';

  @override
  String get clearIconCacheSubtitle => 'Remove all cached operator icons';

  @override
  String get clearIconCacheConfirmation =>
      'This removes all cached operator icons. They are downloaded again when needed.';

  @override
  String get clearAction => 'Clear';

  @override
  String get iconCacheCleared => 'Icon cache cleared';

  @override
  String iconCacheClearFailed(String error) {
    return 'Couldn\'t clear the icon cache: $error';
  }

  @override
  String get notificationPermission => 'Notification permission';

  @override
  String get defaultPasswordSaved => 'Default password saved';

  @override
  String get databaseFileNotFound => 'Database file not found.';

  @override
  String get databaseFolderNotFound => 'Database folder not found.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'Couldn\'t open the database folder: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'Couldn\'t load tags: $error';
  }

  @override
  String get toggleTorch => 'Turn the light on or off';

  @override
  String get resetToDefault => 'Reset to default';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get deleteReminder => 'Delete reminder';

  @override
  String get readerWebBluetooth => 'Through your browser';

  @override
  String get readerBluetooth => 'Wireless card reader';

  @override
  String get readerUsbConnect => 'Connect USB reader';

  @override
  String get readerUsbConnectSubtitle => 'Through your browser (SCRP readers)';

  @override
  String get readerExtensionSubtitle => 'For other USB card readers';

  @override
  String get readerRemoteSubtitle => 'A card reader on another device';

  @override
  String get errorBluetoothLost =>
      'The Bluetooth card reader isn\'t responding. Turn it on, keep it close and try again.';

  @override
  String get copyAddress => 'Copy address';

  @override
  String get showOrHidePassword => 'Show or hide password';

  @override
  String get addAidTooltip => 'Add AID';
}
