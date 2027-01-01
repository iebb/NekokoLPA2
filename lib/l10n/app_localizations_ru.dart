// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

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
  String get addBluetoothReader => 'Добавить Bluetooth-считыватель';

  @override
  String get bluetoothSetupFailed =>
      'Не удалось настроить Bluetooth-считыватель. Проверьте, что Bluetooth включён, а считыватель находится рядом, и повторите попытку.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get displaySettings => 'Настройки отображения';

  @override
  String get appearance => 'Оформление';

  @override
  String get appearanceSubtitle => 'Настройка темы, макета и отображения';

  @override
  String get darkMode => 'Тёмный режим';

  @override
  String get themeStyle => 'Стиль темы';

  @override
  String get themeStyleSubtitle =>
      'Выберите между пользовательским и MD3 стилем';

  @override
  String get customDesign => 'Стиль Nekoko';

  @override
  String get stockMD3 => 'Стоковый MD3';

  @override
  String get waterfallLayout => 'Макет Водопад';

  @override
  String get waterfallLayoutSubtitle =>
      'Использовать стиль макета Masonry на широких экранах';

  @override
  String get system => 'Система';

  @override
  String get light => 'Светлый';

  @override
  String get dark => 'Тёмный';

  @override
  String get language => 'Язык';

  @override
  String get systemLanguage => 'Системный язык';

  @override
  String get general => 'Общее';

  @override
  String get ui => 'Интерфейс';

  @override
  String get autoLoadProfiles => 'Автозагрузка профилей';

  @override
  String get autoLoadProfilesSubtitle =>
      'Загружать профили автоматически при выборе считывателя';

  @override
  String get loadProfileIcons => 'Загружать иконки профилей';

  @override
  String get loadProfileIconsSubtitle =>
      'Получать значки профилей из eUICC (медленнее)';

  @override
  String get useNekokoIcons => 'Использовать иконки операторов';

  @override
  String get useNekokoIconsSubtitle => 'Загрузить иконки операторов';

  @override
  String get forceDeviceDropdown => 'Принудительный выпадающий список';

  @override
  String get forceDeviceDropdownSubtitle =>
      'Всегда использовать выпадающий список для выбора устройства';

  @override
  String get sizeDisplayUnit => 'Единицы измерения размера';

  @override
  String get sizeDisplayUnitSubtitle => 'Единицы измерения размера хранилища';

  @override
  String get phoneFormat => 'Формат номера телефона';

  @override
  String get phoneFormatSubtitle => 'Формат отображения телефонных номеров';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notificationSettings => 'Параметры уведомлений';

  @override
  String get notificationSettingsSubtitle =>
      'Настройка автоматической обработки и удаления';

  @override
  String get notificationHistory => 'История уведомлений';

  @override
  String get notificationHistorySubtitle =>
      'Найти, управлять и повторно отправить отправленные уведомления';

  @override
  String get tagsAndReminders => 'Теги и напоминания';

  @override
  String get tagManager => 'Менеджер тегов';

  @override
  String get tagManagerSubtitle => 'Создать и редактировать теги профиля';

  @override
  String get tagReminders => 'Напоминания о тегах';

  @override
  String get tagRemindersSubtitle =>
      'Запланированные уведомления, основанные на тегах даты';

  @override
  String get manageTagsAndReminders => 'Управление тегами и напоминаниями';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'Настройка меток, прав доступа и оповещений';

  @override
  String get viewScheduledReminders => 'Просмотр запланированных напоминаний';

  @override
  String get viewScheduledRemindersSubtitle =>
      'Управление предстоящими уведомлениями на основе тегов';

  @override
  String get connectivity => 'Соединение';

  @override
  String get remoteReaders => 'Удаленные ридеры';

  @override
  String get remoteReadersSubtitle => 'Приложение RemoCard';

  @override
  String get enableBle => 'Bluetooth-ридер';

  @override
  String get enableBleSubtitle =>
      'Включить сканирование и подключение к Bluetooth-ридерам';

  @override
  String get enableCcid => 'USB CCID ридер';

  @override
  String get enableCcidSubtitle => 'Включить USB кард ридер (CCID)';

  @override
  String get enableOmapi => 'OMAPI считыватель';

  @override
  String get enableOmapiSubtitle => 'Включить Open Mobile API.';

  @override
  String get enableTmapi => 'Tmapi считыватель';

  @override
  String get enableTmapiSubtitle =>
      'Включить Telephony API для управления eUICC.';

  @override
  String get readerTypes => 'Типы считывателей';

  @override
  String get readerTypesSubtitle =>
      'Управление включенными типами считывателя (CCID, Bluetooth, Remote, и т. д.)';

  @override
  String get enabledReaderTypes => 'Разрешенные типы считывателей';

  @override
  String get enabledReaderTypesSubtitle =>
      'Управление доступными в приложении типами считывателей';

  @override
  String get remoteReaderSettings => 'Настройки удаленных кард ридеров';

  @override
  String get remoteReaderSettingsSubtitle =>
      'Настройка удаленных серверов и подключений';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle =>
      'USB смарт-карты считыватели и PC/SC устройства';

  @override
  String get phoenixReaderTitle => 'Последовательный считыватель Phoenix';

  @override
  String get phoenixReaderSubtitle =>
      'Считыватели RS-232 Phoenix/Smartmouse на COM-порту (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle => 'Bluetooth LE кард ридеры';

  @override
  String get remoteReadersTitle => 'Удаленные считыватели';

  @override
  String get remoteReadersConnectorSubtitle => 'Удаленные считыватели по сети';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'Встроенные слоты SIM-карты через Open Mobile API';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle =>
      'Встроенные слоты SIM-карт через Telephony API';

  @override
  String get remoteServerConfiguration => 'Настройка удалённого сервера';

  @override
  String get remoteServerConfigurationSubtitle =>
      'Управление удалёнными серверами считывателей и параметрами подключения';

  @override
  String get enableBrowser => 'Включить браузер';

  @override
  String get enableBrowserSubtitle =>
      'Показывать дополнительные вкладки: Магазин, Покупка, Помощь';

  @override
  String get transport => 'Передача данных';

  @override
  String get disableRefreshFlags => 'Отключить флаги обновления';

  @override
  String get disableRefreshFlagsSubtitle =>
      'Не применяется к внешним считывателям';

  @override
  String get apduMaxSegmentSize => 'Максимальный размер сегмента APDU';

  @override
  String get apduMaxSegmentSizeSubtitle =>
      'Максимальный объём данных в одном фрагменте APDU';

  @override
  String get ensureSingleChannel => 'Только один логический канал';

  @override
  String get ensureSingleChannelSubtitle =>
      'Закрывать другие логические каналы перед открытием нового';

  @override
  String get analytics => 'Аналитика и облачные сервисы';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle =>
      'Анализ данных об установке для более точного прогноза';

  @override
  String get developer => 'Разработчик';

  @override
  String get developerMode => 'Режим разработчика';

  @override
  String get developerModeSubtitle => 'Включить расширенные средства отладки';

  @override
  String get exportDatabase => 'Экспорт базы данных';

  @override
  String get exportDatabaseSubtitle =>
      'Сохранить копию базы данных приложения во внешнее хранилище.';

  @override
  String get openDatabaseFolder => 'Открыть папку базы данных';

  @override
  String get openDatabaseFolderSubtitle =>
      'Показать папку локального хранилища в проводнике';

  @override
  String get decodeAsn1 => 'Декодировать журналы ASN.1 (медленно)';

  @override
  String get decodeAsn1Subtitle => 'Существенно снижает производительность';

  @override
  String get viewAppLogs => 'Просмотр журналов приложения';

  @override
  String get viewAppLogsSubtitle => 'Просмотр собранных журналов приложения';

  @override
  String get about => 'О приложении';

  @override
  String get version => 'Версия';

  @override
  String get build => 'Сборка';

  @override
  String get checkUpdates => 'Проверять обновления';

  @override
  String get checkUpdatesSubtitle =>
      'Автоматически проверять новые версии при запуске';

  @override
  String get licenses => 'Лицензии открытого ПО';

  @override
  String get licensesSubtitle =>
      'Сведения о лицензиях используемых библиотек с открытым исходным кодом';

  @override
  String get noUpdatesFound => 'Обновлений не найдено';

  @override
  String get profilesTitle => 'Профили';

  @override
  String get switchEstkSlot => 'Переключить слот eSTK';

  @override
  String get notificationsButton => 'Уведомления';

  @override
  String get downloadProfile => 'Добавить eSIM';

  @override
  String get reconnect => 'Переподключить';

  @override
  String get bluetoothNotConnected => 'Bluetooth не подключён';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Убедитесь, что Bluetooth включён и устройство находится рядом. Нажмите «Подключить», чтобы начать работу с этим устройством.';

  @override
  String get bluetoothConnectionFailed =>
      'Не удалось подключиться по Bluetooth';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'Не удалось подключиться к устройству Bluetooth.\n\n$error';
  }

  @override
  String get removeDevice => 'Удалить устройство';

  @override
  String get retryConnection => 'Подключить';

  @override
  String get remoteConnectionFailed =>
      'Не удалось подключиться к удалённому считывателю';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'Убедитесь, что удалённый сервер запущен и доступен.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout =>
      'Истекло время ожидания операции Bluetooth. Повторите попытку.';

  @override
  String get errorOmapiSecurity =>
      'В доступе к карте отказано. Возможно, карта не разрешает этому приложению управлять ею.';

  @override
  String get errorApplicationNotFound =>
      'Похоже, это не карта eSIM. Обычные SIM-карты не могут хранить eSIM.';

  @override
  String get changeSettings => 'Изменить настройки';

  @override
  String get connectCompatibleReader => 'Подключите карту eSIM';

  @override
  String get connectReaderMessageBle =>
      'Также можно выполнить поиск совместимых устройств Bluetooth, если у вас есть eUICC с поддержкой Bluetooth.';

  @override
  String get connectReaderMessageNoBle =>
      'Убедитесь, что считыватель CCID подключён к компьютеру.';

  @override
  String get downloadSmartCardExtension =>
      'Загрузить расширение для смарт-карт';

  @override
  String get smartCardExtensionMessage =>
      'Расширение необходимо для доступа к USB-считывателям CCID в этом браузере.';

  @override
  String get scanForBluetooth => 'Искать по Bluetooth';

  @override
  String get connectRemote => 'Подключить удалённый';

  @override
  String get noCardDetected => 'Карта не обнаружена';

  @override
  String get noCardDetectedMessage =>
      'В этом слоте не найдено активной или поддерживаемой eUICC.';

  @override
  String get noDataLoaded => 'Не подключено';

  @override
  String get loadProfiles => 'Подключить';

  @override
  String get disconnect => 'Отключить';

  @override
  String get disconnecting => 'Отключение…';

  @override
  String get profilesEmpty => 'На карте нет профилей';

  @override
  String get profilesEmptyMessage => 'Эта карта eUICC пуста.';

  @override
  String get renameProfile => 'Переименовать профиль';

  @override
  String get nickname => 'Имя';

  @override
  String get enterProfileNickname => 'Введите имя профиля';

  @override
  String get profileNicknameNote =>
      'Примечание: метки настраиваются отдельно в меню «Управление метками».';

  @override
  String get useProfileIcon => 'Использовать значок профиля';

  @override
  String get useProfileIconSubtitle => 'Значок с карты eSIM';

  @override
  String get removeCustomIcon => 'Удалить свой значок';

  @override
  String get noRemoteIcon => 'Для этого оператора нет доступного значка';

  @override
  String get cancel => 'Отмена';

  @override
  String get ok => 'ОК';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get refresh => 'Обновить';

  @override
  String get initializing => 'Инициализация…';

  @override
  String get refreshingProfiles => 'Обновление профилей…';

  @override
  String get retrievingEid => 'Получение EID и сведений…';

  @override
  String get updatingProfile => 'Обновление профиля…';

  @override
  String get manageIsdR => 'Управление AID для ISD-R';

  @override
  String get manageIsdRSubtitle =>
      'Настройка идентификаторов приложений по умолчанию для eUICC';

  @override
  String get transportFailed => 'Сбой передачи данных';

  @override
  String get remoteTransportFailedMessage =>
      'Подключение к удалённому серверу установлено, но команда не выполнена. Обычно это означает, что удалённое устройство временно занято или потеряло связь с картой. Повторить попытку?';

  @override
  String get retry => 'Повторить';

  @override
  String get scanningForReaders => 'Поиск считывателей…';

  @override
  String get switchedEstkSlot => 'Слот eSTK переключён';

  @override
  String get scanningForUnresponsiveDevices => 'Поиск не отвечающих устройств…';

  @override
  String get resettingConnection => 'Сброс подключения…';

  @override
  String get connectingToReader => 'Подключение к считывателю…';

  @override
  String get waitingForBluetooth => 'Ожидание включения Bluetooth...';

  @override
  String get connectingOverBluetooth => 'Подключение по Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Подключение по Bluetooth (попытка $attempt из $total)...';
  }

  @override
  String get discoveringReaderServices => 'Поиск служб считывателя...';

  @override
  String get settingUpBluetoothLink => 'Настройка связи Bluetooth...';

  @override
  String get authenticatingWithReader => 'Аутентификация считывателя...';

  @override
  String get initializingReader => 'Инициализация считывателя...';

  @override
  String get switchingReaderToEuiccMode =>
      'Переключение считывателя в режим eUICC...';

  @override
  String get waitingForReaderRestart => 'Ожидание перезапуска считывателя...';

  @override
  String get moreOptions => 'Дополнительно';

  @override
  String get retrievingProfiles => 'Получение профилей…';

  @override
  String get savingProfileMetadata => 'Сохранение метаданных профиля…';

  @override
  String get enablingProfile => 'Включение профиля…';

  @override
  String get disablingProfile => 'Отключение профиля…';

  @override
  String get deleteProfile => 'Удалить профиль';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'Удалить профиль $profileName?\nЭто действие нельзя отменить. Большинство QR-кодов работает только один раз, поэтому может понадобиться новый код от оператора.';
  }

  @override
  String get deletingProfile => 'Удаление профиля…';

  @override
  String get deleting => 'Удаление…';

  @override
  String get dataUsage => 'Использование трафика';

  @override
  String get details => 'Подробности';

  @override
  String get rename => 'Переименовать';

  @override
  String get changeIcon => 'Изменить значок';

  @override
  String get manageTags => 'Управление метками';

  @override
  String get copyIccid => 'Копировать ICCID';

  @override
  String get notificationProcessingError =>
      'Операции недоступны, пока обрабатываются уведомления';

  @override
  String get operationInProgressError => 'Операция выполняется, подождите';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID скопирован: $iccid';
  }

  @override
  String get operationRestricted => 'Операция недоступна';

  @override
  String get notificationProcessingDownloadError =>
      'Уведомления ещё обрабатываются. Дождитесь завершения, прежде чем загружать новые профили.';

  @override
  String get operational => 'Рабочий';

  @override
  String get test => 'Тестовый';

  @override
  String get provisioning => 'Инициализационный';

  @override
  String get profileDetails => 'Сведения о профиле';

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
  String get profileDetailsSubtitle => 'Данные eUICC для этого слота профиля.';

  @override
  String get enabled => 'Включён';

  @override
  String get disabled => 'Отключён';

  @override
  String get tagsManagedSeparately =>
      'Примечание: метки настраиваются отдельно в меню «Управление метками».';

  @override
  String get changeProfileIcon => 'Изменить значок профиля';

  @override
  String get selectFromGallery => 'Выбрать из галереи';

  @override
  String get nekokoOperatorIcon => 'Значок оператора';

  @override
  String get iconFromEsim => 'Значок с карты eSIM';

  @override
  String updateIconFailed(Object error) {
    return 'Не удалось обновить значок: $error';
  }

  @override
  String get failedToReadImage => 'Не удалось прочитать файл изображения';

  @override
  String get failedToProcessImage => 'Не удалось обработать изображение';

  @override
  String get customIconSet => 'Свой значок установлен';

  @override
  String get noMccMnc => 'Для этого профиля нет данных MCC/MNC';

  @override
  String get fetchingRemoteIcon => 'Загрузка значка…';

  @override
  String get remoteIconSaved => 'Значок сохранён как пользовательский';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'Не удалось загрузить значок: $error';
  }

  @override
  String get noProfileIcon => 'У профиля нет значка';

  @override
  String get profileIconSaved => 'Значок профиля сохранён как пользовательский';

  @override
  String get customIconRemoved => 'Пользовательский значок удалён';

  @override
  String get failed => 'Ошибка';

  @override
  String euiccError(Object action) {
    return 'eUICC вернула ошибку при попытке выполнить действие «$action» с профилем.';
  }

  @override
  String get dismiss => 'Закрыть';

  @override
  String get dataPlan => 'Тарифный план';

  @override
  String get used => 'использовано';

  @override
  String get total => 'всего';

  @override
  String expires(Object date) {
    return 'Истекает: $date';
  }

  @override
  String get close => 'Закрыть';

  @override
  String get server => 'Сервер';

  @override
  String get switchFailed => 'Не удалось переключить';

  @override
  String get deviceRefreshFailed => 'Не удалось обновить устройство';

  @override
  String get euiccOptions => 'Параметры eUICC';

  @override
  String get euiccInfo => 'Сведения об eUICC';

  @override
  String get hideEid => 'Скрыть EID';

  @override
  String get showEid => 'Показать EID';

  @override
  String get copyEid => 'Копировать EID';

  @override
  String get eidCopied => 'EID скопирован в буфер обмена';

  @override
  String get connectRemotes => 'Подключить удалённые';

  @override
  String get configureRemotes => 'Настроить удалённые';

  @override
  String get connectingToRemoteReaders =>
      'Фоновое подключение к удалённым считывателям…';

  @override
  String get noRemoteReadersFound => 'Удалённые считыватели не найдены';

  @override
  String connectedRemoteReaders(Object count) {
    return 'Подключено удалённых считывателей: $count';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'Не удалось подключить удалённые считыватели: $error';
  }

  @override
  String get remoteReaderPassword => 'Пароль удалённого считывателя';

  @override
  String get remoteReaderPasswordSubtitle =>
      'Этот удалённый считыватель требует пароль.';

  @override
  String get password => 'Пароль';

  @override
  String get deleteConnection => 'Удалить подключение';

  @override
  String get connect => 'Подключить';

  @override
  String get remoteReaderConnectionFailed =>
      'Не удалось подключиться к удалённому считывателю';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'Убедитесь, что удалённый сервер запущен и доступен.\n\n$error';
  }

  @override
  String get connectReader =>
      'Подключите совместимый считыватель, чтобы начать.';

  @override
  String get connectReaderSubtitleBle =>
      'Используете Bluetooth-считыватель? Включите его, держите рядом и запустите поиск. Используете USB-считыватель? Вставьте в него карту и подключите его.';

  @override
  String get connectReaderSubtitleCcid =>
      'Вставьте карту eSIM в USB-считыватель, затем подключите считыватель.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Убедитесь, что считыватель Phoenix (последовательный) подключён, и включите его в разделе «Настройки» → «Типы считывателей».';

  @override
  String get connectReaderSubtitleDesktop =>
      'Убедитесь, что считыватель CCID подключён. Используете последовательный считыватель Phoenix? Включите его в разделе «Настройки» → «Типы считывателей».';

  @override
  String get downloadExtension => 'Загрузить расширение для смарт-карт';

  @override
  String get downloadExtensionSubtitle =>
      'Расширение необходимо для доступа к USB-считывателям CCID в этом браузере.';

  @override
  String get cardUnsupported => 'Карта не поддерживается';

  @override
  String get cardUnsupportedSubtitle =>
      'Возможно, это обычная SIM-карта, которая не может хранить eSIM, или карта, с которой этот считыватель не работает. Если карту использует другое приложение, закройте его и повторите попытку.';

  @override
  String get omapiWelcome =>
      'Хорошая новость: ваше устройство поддерживает OMAPI и, скорее всего, совместимо со съёмными картами!';

  @override
  String get supportedDevices => 'Поддерживаемые устройства';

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
  String get aboutAram => 'Об ARA-M';

  @override
  String get accessDenied => 'Доступ запрещён';

  @override
  String get accessDeniedSubtitle =>
      'Производитель карты решает, каким приложениям можно ею управлять, и этого приложения нет в списке. Возможно, карта будет работать во внешнем считывателе.';

  @override
  String get noCardDetectedSubtitle =>
      'Вставьте карту eSIM и нажмите «Обновить».';

  @override
  String get noProfilesInstalled => 'На этой карте пока нет eSIM';

  @override
  String get noProfilesInstalledSubtitle =>
      'Карта работает. Добавьте eSIM, которую оператор выдал вам в виде QR-кода или кода активации.';

  @override
  String get cardRefreshingTitle => 'Карта обновляется';

  @override
  String get cardRefreshingMessage =>
      'Карта сейчас обновляет своё состояние. Получить список профилей пока невозможно. Подождите несколько секунд и повторите попытку.';

  @override
  String get useRemoteIcon => 'Использовать значок из сети';

  @override
  String get bleDisconnectedTitle => 'Соединение Bluetooth потеряно';

  @override
  String get bleDisconnectedMessage =>
      'Связь со считывателем неожиданно прервалась. Убедитесь, что он находится рядом и включён.';

  @override
  String get cardStuckRefreshingMessage =>
      'Идёт смена состояния профиля — если процесс завис, попробуйте вручную переустановить SIM-карту.';

  @override
  String get cardNeedsReplugTitle => 'Переустановите SIM-карту';

  @override
  String get cardNeedsReplugMessage =>
      'Сейчас картой нельзя управлять. Извлеките её, вставьте обратно и повторите попытку.';

  @override
  String get activationCodeTitle => 'Ваш код активации';

  @override
  String get activationCodeSubtitle =>
      'Оператор выдаёт QR-код или код активации. Используйте тот, что у вас есть.';

  @override
  String get fullActivationCodeLabel => 'Код активации';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'Вставить из буфера обмена';

  @override
  String get selectFromGalleryTooltip => 'Выбрать из галереи';

  @override
  String get scanQrCodeTooltip => 'Сканировать QR-код';

  @override
  String get smdpAddressLabel => 'Адрес SM-DP+';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'Matching ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'OID SM-DP+';

  @override
  String get confirmationCodeLabel => 'Код подтверждения';

  @override
  String get confirmationCodeHint => 'Введите секретный код';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get invalidLpaClipboard =>
      'В скопированном тексте нет кода активации. Коды активации начинаются с LPA:1\$.';

  @override
  String get invalidFqdnFormat => 'Введите имя сервера, например smdp.io';

  @override
  String get invalidMatchingIdChars => 'Недопустимые символы в Matching ID';

  @override
  String get invalidOidFormat => 'Неверный формат OID (например, 1.2.840…)';

  @override
  String get activationCodeRequired => 'Сначала введите код активации';

  @override
  String get invalidLpaFormatGeneric =>
      'Это не код активации eSIM. Такие коды начинаются с LPA:1\$.';

  @override
  String get smdpAddressRequired => 'Требуется адрес SM-DP+';

  @override
  String get loadingNotifications => 'Загрузка уведомлений…';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle =>
      'Экспериментально; требуется совместимый внешний считыватель';

  @override
  String get vowifiDisclaimerTitle => 'Включить экспериментальный VoWiFi?';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi — экспериментальная функция. Она напрямую взаимодействует с вашим мобильным оператором и работает только с совместимым внешним считывателем SIM/eSIM, поддерживающим сырые APDU. Совместимость с оператором и считывателем может отличаться.';

  @override
  String get vowifiAutoRenewTitle => 'Автопродление сеансов';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Продлевать сеансы, у которых осталось менее 10 % времени, при необходимости переключая профили и проходя аутентификацию.';

  @override
  String get vowifiAutoRenewEnabled => 'Автопродление включено';

  @override
  String get vowifiAutoRenewDue => 'Пора продлить (осталось <10 %)';

  @override
  String get processing => 'Обработка…';

  @override
  String get analyzingImage => 'Анализ изображения…';

  @override
  String get noQrFoundInImage => 'На изображении не найден QR-код';

  @override
  String get invalidAcInImage =>
      'На изображении найден недействительный код активации';

  @override
  String get invalidAcFormatDetailed =>
      'Неверный формат кода активации. Он должен начинаться с LPA:1\$…';

  @override
  String get downloadProfileTitle => 'Добавить eSIM';

  @override
  String get connectingToEuicc => 'Подключение к карте...';

  @override
  String get gettingChallenge => 'Чтение карты...';

  @override
  String get authenticatingWithSmdp => 'Связь с оператором...';

  @override
  String get verifyingSignatures => 'Проверка подлинности оператора...';

  @override
  String get retrievingMetadata => 'Поиск вашей eSIM...';

  @override
  String get preparingDownload => 'Подготовка к загрузке…';

  @override
  String get preparingEuicc => 'Подготовка карты...';

  @override
  String get fetchingProfilePackage => 'Загрузка eSIM...';

  @override
  String installing(Object sent, Object total) {
    return 'Идёт установка. Не отключайте карту.\n$sent / $total байт';
  }

  @override
  String get finalizing => 'Завершение...';

  @override
  String get profileInstalledSuccessfully => 'Профиль успешно установлен!';

  @override
  String get provider => 'Оператор';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'Память';

  @override
  String get free => 'Свободно';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'Экспорт сертификатов';

  @override
  String get euiccCert => 'Сертификат eUICC';

  @override
  String get eumCert => 'Сертификат EUM';

  @override
  String get enterConfirmationCode =>
      'Введите код, который требует ваш оператор';

  @override
  String get confirmationCodeRequired => 'Требуется код подтверждения';

  @override
  String get download => 'Загрузить';

  @override
  String get installationSuccessful => 'eSIM добавлена';

  @override
  String get installationSuccessMessage =>
      'Она на вашей карте. Включите её, чтобы начать пользоваться.';

  @override
  String get consumed => 'Занято';

  @override
  String get enableProfileNow => 'Включить сейчас';

  @override
  String get done => 'Готово';

  @override
  String get profileEnabledSuccessfully => 'Профиль успешно включён';

  @override
  String get enterNewProfileName =>
      'Введите новое имя для этого профиля, чтобы легче его различать.';

  @override
  String get profileName => 'Имя профиля';

  @override
  String get profileNameHint => 'например, Рабочие поездки';

  @override
  String get profileRenamedSuccessfully => 'Профиль переименован';

  @override
  String get downloadFailed => 'eSIM не добавлена';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get savedSuccessfully => 'Сохранено';

  @override
  String get saveCertificate => 'Сохранить сертификат';

  @override
  String get searchingForReaders => 'Поиск считывателей…';

  @override
  String get initializationError => 'Ошибка инициализации';

  @override
  String get noReadersFound => 'Считыватели не найдены';

  @override
  String get noReadersFoundMessage =>
      'Подключите совместимый считыватель или выполните поиск BLE-устройств, чтобы управлять профилями eSIM.';

  @override
  String get scanBle => 'Искать BLE';

  @override
  String get reminderDetails => 'Сведения о напоминании';

  @override
  String get profileNotFound => 'Профиль не найден';

  @override
  String get resending => 'Повторная отправка…';

  @override
  String get noAddressInNotification => 'В данных уведомления нет адреса';

  @override
  String get sentSuccessfully => 'Отправлено';

  @override
  String get sendFailed => 'Не удалось отправить';

  @override
  String get copiedCurl => 'Команда cURL скопирована в буфер обмена';

  @override
  String get noAddressToExport => 'Нет адреса для экспорта';

  @override
  String get noHistoryAvailable => 'История недоступна';

  @override
  String get searchByIccid => 'Поиск по ICCID…';

  @override
  String get resendNotification => 'Отправить уведомление повторно';

  @override
  String get exportAsCurl => 'Экспортировать как cURL';

  @override
  String get viewDetails => 'Показать подробности';

  @override
  String get deleteEntry => 'Удалить запись';

  @override
  String activeReminders(int count) {
    return 'Активных напоминаний: $count';
  }

  @override
  String get noScheduledReminders => 'Нет запланированных напоминаний';

  @override
  String get remindersAppearWhen =>
      'Напоминания появляются, когда вы добавляете к профилям метки с датой.';

  @override
  String activeTagsCount(int count) {
    return 'Активных меток по всем профилям: $count';
  }

  @override
  String get searchTagsOrProfiles => 'Поиск меток или профилей…';

  @override
  String get noTagsFound => 'Метки не найдены';

  @override
  String get addTagsFromProfileMenu =>
      'Добавьте метки к профилям в меню редактирования профиля, чтобы увидеть их здесь.';

  @override
  String get expired => 'Истёк';

  @override
  String daysLeft(int count) {
    return 'осталось $count дн.';
  }

  @override
  String hoursLeft(int count) {
    return 'осталось $count ч.';
  }

  @override
  String get expiresSoon => 'Скоро истекает';

  @override
  String get soon => 'скоро';

  @override
  String get activeTags => 'Активные метки';

  @override
  String get addNewTag => 'Добавить метку';

  @override
  String get noTagsAssigned => 'Этому профилю не назначены метки';

  @override
  String get textTagHint => 'Текстовая метка (например, Работа, Поездка)';

  @override
  String get addDateExpiryTag => 'Добавить метку с датой или сроком';

  @override
  String get addNoteOptional => 'Добавить заметку (необязательно)';

  @override
  String get add => 'Добавить';

  @override
  String get noteHint => 'например, Срок, 10 ГБ и т. п.';

  @override
  String get invalidHexString => 'Неверная шестнадцатеричная строка';

  @override
  String get resetToDefaults => 'Сбросить по умолчанию';

  @override
  String get resetToDefaultsSuccess => 'Сброшено к значениям по умолчанию';

  @override
  String get addAidHex => 'Добавить AID (hex)';

  @override
  String get manageAutoNotif =>
      'Управление автоматической обработкой уведомлений';

  @override
  String get automaticProcessing => 'АВТОМАТИЧЕСКАЯ ОБРАБОТКА';

  @override
  String get notifProcessingInfo =>
      'Обработка уведомлений помогает синхронизировать вашу eUICC с сервером SM-DP+ (оператором). Удаление отправленных уведомлений освобождает память карты.';

  @override
  String get enabling => 'Включение';

  @override
  String get afterEnabling => 'После включения профиля';

  @override
  String get disabling => 'Отключение';

  @override
  String get afterDisabling => 'После отключения профиля';

  @override
  String get installation => 'Установка';

  @override
  String get afterDownload => 'После загрузки профиля';

  @override
  String get deletion => 'Удаление';

  @override
  String get afterDeletion => 'После удаления профиля';

  @override
  String get autoSend => 'Автоотправка';

  @override
  String get autoSendSubtitle => 'Отправлять на сервер автоматически';

  @override
  String get autoRemove => 'Автоудаление';

  @override
  String get autoRemoveSubtitle => 'Удалять с карты после отправки';

  @override
  String get removeWithoutSending => 'Удалять без отправки';

  @override
  String get removeWithoutSendingSubtitle =>
      'Используйте с осторожностью: сервер не будет уведомлён';

  @override
  String get permissionsActive => 'Разрешения предоставлены';

  @override
  String get permissionsRequired => 'Требуются разрешения';

  @override
  String get appCanSendNotif =>
      'Приложение может отправлять системные уведомления';

  @override
  String get requiredForReminders => 'Необходимо для оповещений о напоминаниях';

  @override
  String get unsupportedPlatformCheck =>
      'Проверка разрешений не поддерживается на этой платформе. Проверьте вручную.';

  @override
  String get couldNotVerifyStatus =>
      'Не удалось проверить состояние. Проверьте настройки вручную.';

  @override
  String get testNotificationTitle => 'Тестовое уведомление';

  @override
  String get seconds => 'сек.';

  @override
  String get startTest => 'Начать проверку';

  @override
  String get sendingNotif => 'Отправка…';

  @override
  String get hostIpLabel => 'Имя узла или IP';

  @override
  String get portLabel => 'Порт';

  @override
  String get passwordOptionalLabel => 'Пароль (необязательно)';

  @override
  String get configuredServers => 'Настроенные серверы';

  @override
  String get secureHttps => 'Защищённое (HTTPS)';

  @override
  String get insecureHttp => 'Незащищённое (HTTP)';

  @override
  String get urlCopied => 'URL скопирован';

  @override
  String get serverAddedSuccessfully => 'Сервер добавлен';

  @override
  String get authFailedCheckPassword =>
      'Ошибка аутентификации. Проверьте пароль.';

  @override
  String get addNewServer => 'Добавить сервер';

  @override
  String get autoLoadRemotes => 'Автоподключение удалённых устройств';

  @override
  String get autoLoadRemotesSubtitle =>
      'Автоматически подключаться к настроенным серверам при запуске приложения';

  @override
  String get getRemoCardGitHub => 'Скачать RemoCard на GitHub';

  @override
  String get instructions => 'Инструкция:';

  @override
  String get instruction1 =>
      '1. Установите приложение RemoCard на свои Android-устройства.';

  @override
  String get instruction2 =>
      '2. Запустите сервер в каждом приложении RemoCard.';

  @override
  String get instruction3 => '3. Введите здесь их IP-адреса.';

  @override
  String get instruction4 =>
      '4. Все удалённые слоты SIM появятся в списке устройств.';

  @override
  String get appLogsCopied => 'Журналы скопированы в буфер обмена';

  @override
  String get aramInfoTitle => 'Сведения об ARA-M';

  @override
  String get aramInfoSubtitle => 'Подробности апплета правил доступа';

  @override
  String get whatIsAram => 'Что такое ARA-M?';

  @override
  String get aramDescription =>
      'Access Rule Applet (ARA-M) — механизм в eUICC (eSIM) и SIM-картах, определяющий, каким приложениям разрешено управлять профилями или выполнять низкоуровневые операции. Если хеш приложения отсутствует в списке разрешений ARA-M на карте, система Android заблокирует доступ и выдаст ошибку «Доступ запрещён».';

  @override
  String get appCertHashes => 'Хеши сертификатов приложения';

  @override
  String get aramHashInstruction =>
      'Чтобы предоставить приложению доступ, может потребоваться добавить следующий хеш сертификата SHA-1 в правила ARA-M вашей карты. Этот хеш уникален для сертификата текущей сборки приложения.';

  @override
  String get aramSigningHistoryInstruction =>
      'Для совместимости с разными версиями Android добавьте в правила ARA-M карты все приведённые ниже хеши SHA-1. После смены ключа подписи разные версии Android могут проверять разные сертификаты из истории подписи.';

  @override
  String get certSha1Hash => 'Хеш сертификата SHA-1';

  @override
  String get unavailable => 'Недоступно';

  @override
  String get troubleshooting => 'Устранение неполадок';

  @override
  String get troubleStep1 =>
      'Убедитесь, что используете правильный считыватель карт.';

  @override
  String get troubleStep2 =>
      'Если используется физическая карта, проверьте, тестовая она или промышленная (на промышленных ARA-M часто заблокирован).';

  @override
  String get troubleStep3 =>
      'Приведённые хеши зависят от того, какую сборку вы используете: отладочную, обычную или привилегированную (Magisk).';

  @override
  String get troubleStep4 =>
      'Попробуйте привилегированную сборку (Magisk) — она обходит некоторые ограничения Android API.';

  @override
  String get hashCopied => 'Хеш скопирован в буфер обмена';

  @override
  String get aidCopied => 'AID скопирован в буфер обмена';

  @override
  String get lastSeen => 'Последняя активность';

  @override
  String get unknownProvider => 'Неизвестный оператор';

  @override
  String get unknownProfile => 'Неизвестный профиль';

  @override
  String get tags => 'Метки';

  @override
  String get noTags => 'Нет меток';

  @override
  String records(int count) {
    return 'Записей: $count';
  }

  @override
  String get bytes => 'байт';

  @override
  String get responseCode => 'Код ответа';

  @override
  String get responseBody => 'Тело ответа';

  @override
  String get type => 'Тип';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count профиля',
      many: '$count профилей',
      few: '$count профиля',
      one: '$count профиль',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'AID для ISD-R';

  @override
  String get configureDefaultAids =>
      'Настройка идентификаторов приложений по умолчанию';

  @override
  String get addAidHexHint => 'Добавить AID (hex)';

  @override
  String get notificationProcessing => 'Уведомления';

  @override
  String get manageAutoNotification =>
      'Управление автоматической обработкой уведомлений';

  @override
  String get notificationProcessingHelp =>
      'Обработка уведомлений помогает синхронизировать вашу eUICC с сервером SM-DP+ (оператором). Удаление отправленных уведомлений освобождает память карты.';

  @override
  String get notificationProcessingTimings => 'Моменты обработки';

  @override
  String get notificationProcessingTimingsHelp =>
      'Выберите, когда выполняется автоматическая обработка уведомлений. Некоторые критически важные моменты можно отключить только в режиме разработчика.';

  @override
  String get afterEnablingProfile => 'После включения профиля';

  @override
  String get afterDisablingProfile => 'После отключения профиля';

  @override
  String get afterProfileDownload => 'После загрузки профиля';

  @override
  String get afterProfileDeletion => 'После удаления профиля';

  @override
  String get initialLoad => 'Первая загрузка';

  @override
  String get processNotificationsOnInitialLoad =>
      'Обрабатывать уведомления после завершения загрузки профилей';

  @override
  String get afterSwitchingProfile => 'После переключения профиля';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'Обрабатывать уведомления после включения или отключения профиля';

  @override
  String get beforeProfileDownload => 'Перед загрузкой профиля';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'Обрабатывать уведомления перед началом загрузки профиля';

  @override
  String get afterProfileInstalled => 'После установки профиля';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'Обрабатывать уведомления после установки профиля';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'Обрабатывать уведомления после удаления профиля';

  @override
  String get developerModeRequiredToDisableTiming =>
      'Чтобы отключить этот момент, включите режим разработчика.';

  @override
  String get sendToServerAutomatically => 'Отправлять на сервер автоматически';

  @override
  String get removeFromCardAfterSending => 'Удалять с карты после отправки';

  @override
  String get removeWithoutSendingCaution =>
      'Используйте с осторожностью: сервер не будет уведомлён';

  @override
  String get reminderSettings => 'Настройки напоминаний';

  @override
  String get appCanSendNotifications =>
      'Приложение может отправлять системные уведомления';

  @override
  String get requiredForReminderAlerts =>
      'Необходимо для оповещений о напоминаниях';

  @override
  String get enable => 'Включить';

  @override
  String get permissionCheckNotSupported =>
      'Проверка разрешений не поддерживается на этой платформе. Проверьте вручную.';

  @override
  String get testNotification => 'Тестовое уведомление';

  @override
  String get notificationsDisabledMessage =>
      'Уведомления отключены. Включите их в системных настройках, чтобы получать напоминания.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get applicationLogs => 'Журналы приложения';

  @override
  String get refreshReload => 'Обновить';

  @override
  String get toggleAutoScroll => 'Автопрокрутка';

  @override
  String get refreshDevices => 'Обновить список устройств';

  @override
  String get scanBluetooth => 'Искать по Bluetooth';

  @override
  String get lessThan1Kb => '< 1 КБ';

  @override
  String get connectionFailed => 'Не удалось подключиться';

  @override
  String get downloadRemoCard => 'Скачать RemoCard';

  @override
  String get remoCardAndroidApp =>
      'Android-приложение для удалённых считывателей';

  @override
  String get resentSuccessfully => 'Отправлено повторно';

  @override
  String get resendFailed => 'Не удалось отправить повторно';

  @override
  String get eid => 'EID';

  @override
  String get seq => '№';

  @override
  String get date => 'Дата';

  @override
  String errorWithDetails(String error) {
    return 'Ошибка: $error';
  }

  @override
  String exportFailed(String error) {
    return 'Не удалось экспортировать базу данных: $error';
  }

  @override
  String get sasAccreditation => 'Аккредитация SAS';

  @override
  String get firmwareVersion => 'Версия прошивки';

  @override
  String get beeSimFirmwareAction => 'Обновить прошивку BeeSIM';

  @override
  String get beeSimFirmwareTitle => 'Обновление прошивки BeeSIM';

  @override
  String get beeSimFirmwareWarning =>
      'Доступно обновление прошивки BeeSIM. До завершения не отключайте питание карты, не разрывайте соединение Bluetooth и не закрывайте приложение. Прерывание обновления может временно вывести карту из строя.';

  @override
  String get beeSimFirmwareConfirm => 'Обновить прошивку';

  @override
  String get platformSupport => 'ПОДДЕРЖКА ПЛАТФОРМЫ';

  @override
  String get rspVersion => 'Версия RSP';

  @override
  String get bppVersion => 'Версия BPP';

  @override
  String get gpVersion => 'Версия GlobalPlatform';

  @override
  String get certInfrastructure => 'ИНФРАСТРУКТУРА СЕРТИФИКАТОВ';

  @override
  String get configuredAddresses => 'НАСТРОЕННЫЕ АДРЕСА';

  @override
  String get defaultSmdpAddress => 'SM-DP+ по умолчанию';

  @override
  String get rootDsAddress => 'Корневой SM-DS';

  @override
  String get euiccSignCi => 'CI подписи eUICC';

  @override
  String get euiccVerifyCi => 'CI проверки eUICC';

  @override
  String get none => 'Нет';

  @override
  String keysCount(int count) {
    return 'Ключей: $count';
  }

  @override
  String get state => 'Состояние';

  @override
  String get profileClass => 'Класс';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'СПЕЦИФИКАЦИИ EUICC';

  @override
  String get sending => 'Отправка…';

  @override
  String get failedToSaveTags => 'Не удалось сохранить метки';

  @override
  String get note => 'Заметка';

  @override
  String get notificationDetails => 'Сведения об уведомлении';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get status => 'Статус';

  @override
  String get sent => 'Отправлено';

  @override
  String get pending => 'Ожидает';

  @override
  String get notifTypeInstall => 'Установка';

  @override
  String get notifTypeDelete => 'Удаление';

  @override
  String get notifTypeEnable => 'Включение';

  @override
  String get notifTypeDisable => 'Отключение';

  @override
  String get notifTypeRpmEnable => 'RPM: включение';

  @override
  String get notifTypeRpmDisable => 'RPM: отключение';

  @override
  String get notifTypeRpmDelete => 'RPM: удаление';

  @override
  String get notifTypeLoadRpm => 'Загрузка RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return 'Удалить уведомление №$seq?';
  }

  @override
  String get notificationRemoved => 'Уведомление удалено';

  @override
  String failedToRemove(String error) {
    return 'Не удалось удалить: $error';
  }

  @override
  String get curlCopied => 'Команда cURL скопирована в буфер обмена';

  @override
  String failedToGenerateCurl(String error) {
    return 'Не удалось сформировать cURL: $error';
  }

  @override
  String get noNotificationAddress => 'Адрес для уведомления недоступен';

  @override
  String get sendingNotification => 'Отправка уведомления…';

  @override
  String get notifSentSuccessfully => 'Уведомление отправлено';

  @override
  String get failedToSendNotification => 'Не удалось отправить уведомление';

  @override
  String errorSendingNotification(String error) {
    return 'Ошибка при отправке уведомления: $error';
  }

  @override
  String pendingCount(int count) {
    return 'Ожидает: $count';
  }

  @override
  String get currentReader => 'Текущий считыватель';

  @override
  String get errorLoadingNotifications => 'Ошибка загрузки уведомлений';

  @override
  String get allCaughtUp => 'Всё обработано';

  @override
  String get sequence => 'Последовательность';

  @override
  String get operation => 'Операция';

  @override
  String get profileNameLabel => 'Имя профиля';

  @override
  String get failedToSend => 'Не удалось отправить';

  @override
  String get onCard => 'На карте';

  @override
  String get sendNotification => 'Отправить уведомление';

  @override
  String get deleteNotification => 'Удалить уведомление';

  @override
  String get noNotifications => 'Нет уведомлений';

  @override
  String get batchDownloadTitle => 'Пакетная загрузка';

  @override
  String get batchDownloadHint =>
      'Вставьте несколько кодов LPA (по одному в строке, не более 20)';

  @override
  String foundLpaCodes(int count) {
    return 'Найдено кодов LPA: $count';
  }

  @override
  String get startBatch => 'Начать пакетную загрузку';

  @override
  String get noLpaCodesFound => 'Корректные коды LPA не найдены';

  @override
  String get insufficientSpaceStoppingBatch =>
      'Недостаточно места. Пакетная загрузка остановлена.';

  @override
  String get exportCsv => 'Экспорт в CSV';

  @override
  String get exportedSuccessfully => 'Экспортировано';

  @override
  String get exportResults => 'Экспорт результатов';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'Код подтверждения';

  @override
  String get size => 'Размер';

  @override
  String get message => 'Сообщение';

  @override
  String get remainingSpace => 'Свободное место';

  @override
  String get stopBatch => 'Остановить';

  @override
  String get stopping => 'Остановка…';

  @override
  String get remove => 'Удалить';

  @override
  String get updateAvailable => 'Доступно обновление';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'Доступна новая версия $appName (v$version b$build). Обновить сейчас?';
  }

  @override
  String get updateAction => 'Обновить';

  @override
  String get later => 'Позже';

  @override
  String get changelog => 'Список изменений';

  @override
  String get sortBy => 'Сортировка';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'Страна';

  @override
  String get sortAscending => 'По возрастанию';

  @override
  String get sortDescending => 'По убыванию';

  @override
  String get searchProfiles => 'Поиск профилей…';

  @override
  String get noProfilesMatch => 'Нет профилей, соответствующих запросу.';

  @override
  String get sortDefault => 'По умолчанию';

  @override
  String get sortNickname => 'По имени';

  @override
  String get showProfileSearch => 'Показывать поиск профилей';

  @override
  String get showProfileSearchSubtitle =>
      'Показывать панель поиска и сортировки в списке профилей';

  @override
  String get noReaderFound =>
      'Считыватель не найден. Подключите адаптер eUICC.';

  @override
  String get readyToInstallProfile => 'Профиль готов к установке.';

  @override
  String get downloadHere => 'Загрузить сюда';

  @override
  String get manage => 'Управление';

  @override
  String get buyCard => 'Карта';

  @override
  String get buyData => 'Трафик';

  @override
  String get selectDevice => 'Выбор устройства';

  @override
  String get selectReaderTitle => 'Выбор карты';

  @override
  String get authorizeSigning => 'Разрешить подпись';

  @override
  String get signingDescription =>
      'Веб-сайт запрашивает защищённую подпись у вашей eUICC.';

  @override
  String get smdpAddress => 'Адрес SM-DP+';

  @override
  String get sign => 'Подписать';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count профиля установлено',
      many: '$count профилей установлено',
      few: '$count профиля установлено',
      one: '$count профиль установлен',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'Предполагаемый размер загрузки';

  @override
  String get phoneFormatInternationalOnly => 'Только E.164';

  @override
  String get phoneFormatInternationalAndMobile => 'Междунар. и мобильные';

  @override
  String get phoneFormatInternationalAndAll => 'Междунар. и национальные';

  @override
  String get phoneFormatOff => 'Выключено';

  @override
  String get settings_item_unit_b => 'Байты';

  @override
  String get settings_item_unit_kb => 'кБ (1000 байт)';

  @override
  String get settings_item_unit_kib => 'КиБ (1024 байта)';

  @override
  String get settings_item_unit_adaptive_si => 'Б / кБ автоматически';

  @override
  String get settings_item_unit_adaptive_bi => 'Б / КиБ автоматически';

  @override
  String get insufficientStorageWarning =>
      'Недостаточно места для установки. Установка может завершиться ошибкой.';

  @override
  String get estimateProfileSize => 'Оценивать размер профиля';

  @override
  String get estimateProfileSizeSubtitle =>
      'Оценивать размер метаданных профиля перед загрузкой';

  @override
  String get customize => 'Настроить';

  @override
  String get customizeDescription =>
      'Задайте новое имя из 6 шестнадцатеричных символов и пароль для вашего считывателя.';

  @override
  String get customizeSuccess =>
      'Считыватель настроен. Выполните сопряжение заново.';

  @override
  String customizeFailed(String error) {
    return 'Не удалось настроить считыватель: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle =>
      'Пароль по умолчанию будет изменён';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'Это устройство подключено со стандартным паролем. После переименования пароль станет $password. Сохраните его перед повторным подключением.';
  }

  @override
  String get savedBleDevices => 'Ранее подключённые BLE-устройства';

  @override
  String get savedBleDevicesSubtitle =>
      'Просмотр имён и паролей устройств, сохранённых на этом устройстве';

  @override
  String get savedBleDevicesDescription =>
      'Каждая запись — локально сохранённый пароль NBLESim. Стандартные пароли также сохраняются.';

  @override
  String get noSavedBleDevices => 'Ранее подключённых BLE-устройств нет.';

  @override
  String get deviceName => 'Имя устройства';

  @override
  String get success => 'Готово';

  @override
  String get devicePasswordHint => '6 шестнадцатеричных символов или пароль';

  @override
  String get sixHexChars => '6 шестнадцатеричных символов';

  @override
  String get database => 'База данных';

  @override
  String exportSuccess(String path) {
    return 'База данных экспортирована в $path';
  }

  @override
  String get importDatabase => 'Импорт базы данных';

  @override
  String get importDatabaseSubtitle =>
      'Объединить записи из другого файла базы данных';

  @override
  String get importDatabaseDialogTitle =>
      'Выберите файл базы данных для импорта';

  @override
  String get importDatabaseTitle => 'Импорт базы данных';

  @override
  String get importDatabaseContent =>
      'Записи из выбранной базы будут объединены с текущей. Существующие записи с такими же ключами будут перезаписаны. Продолжить?';

  @override
  String get import => 'Импортировать';

  @override
  String get importSuccess => 'База данных импортирована';

  @override
  String importFailed(String error) {
    return 'Не удалось импортировать базу данных: $error';
  }

  @override
  String get resetDatabase => 'Сбросить базу данных';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle =>
      'Удалить все данные приложения и перезапустить';

  @override
  String get resetDatabaseTitle => 'Сброс базы данных приложения';

  @override
  String get resetDatabaseContent =>
      'Все локально сохранённые данные, настройки и журналы будут полностью удалены. Приложение закроется. Продолжить?';

  @override
  String get deleteDatabase => 'Удалить базу данных';

  @override
  String resetFailed(String error) {
    return 'Не удалось сбросить базу данных: $error';
  }

  @override
  String get deviceImei => 'TAC устройства';

  @override
  String get deviceImeiSubtitle => 'Используется при загрузке профилей';

  @override
  String get editDeviceImei => 'Изменить TAC устройства';

  @override
  String get editDeviceImeiInfo =>
      'Введите 8-значный TAC или 15-значный IMEI. TAC по умолчанию: 35383741.';

  @override
  String get imeiDigits => 'Цифры TAC или IMEI';

  @override
  String get importAction => 'Импортировать';

  @override
  String get transferTitle => 'Перенос eSIM';

  @override
  String get transferAction => 'Перенести на это устройство';

  @override
  String get transferCheckingEligibility => 'Проверка возможности переноса…';

  @override
  String get transferReadingSource => 'Чтение исходной SIM…';

  @override
  String get transferContactingCarrier => 'Связь с оператором…';

  @override
  String get transferIneligibleReader =>
      'Этот профиль нельзя перенести с помощью данного считывателя. Аутентификация исходной SIM (EAP-AKA) здесь недоступна.';

  @override
  String get transferNoEntitlement =>
      'Для этого профиля не найдена конфигурация переноса оператора. Вы можете указать сервер entitlement вручную.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'Исходный оператор: $carrier';
  }

  @override
  String get transferConfirmTitle => 'Перенести эту подписку?';

  @override
  String get transferConfirmBody =>
      'Оператор перевыпустит эту подписку на данную eUICC. Исходный профиль может быть удалён в процессе переноса.';

  @override
  String get transferStart => 'Начать перенос';

  @override
  String get transferDownloadingProfile => 'Загрузка перенесённого профиля…';

  @override
  String get transferDeleteSourceTitle => 'Удалить исходный профиль';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'Оператор требует удалить исходный профиль $iccid до активации. Удалить его сейчас?';
  }

  @override
  String get transferDeleteSourceConfirm => 'Удалить и продолжить';

  @override
  String get transferUserInputSubmit => 'Отправить';

  @override
  String get transferAccept => 'Принять';

  @override
  String get transferReject => 'Отклонить';

  @override
  String get transferPendingActivation =>
      'Оператор ещё активирует эту подписку. Это скоро завершится; можно закрыть окно и проверить позже.';

  @override
  String get transferDismissed => 'Оператор отклонил перенос.';

  @override
  String get transferDelayedDownload =>
      'Оператор доставит профиль в ближайшее время. После установки введите ICCID установленного профиля, чтобы завершить перенос.';

  @override
  String get transferInstalledIccid => 'ICCID установленного профиля';

  @override
  String get transferSuccess => 'Перенос завершён';

  @override
  String transferFailed(String error) {
    return 'Не удалось выполнить перенос: $error';
  }

  @override
  String get transferManualServerTitle => 'Сервер entitlement (для опытных)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'Подготовка исходного профиля…';

  @override
  String get transferSwitchSourceTitle => 'Сначала включить этот профиль?';

  @override
  String get transferSwitchSourceBody =>
      'Для переноса сначала нужно включить этот профиль. На некоторых картах правила доступа включённого профиля блокируют это приложение. В таком случае вернитесь к предыдущему профилю через SIM Toolkit, чтобы восстановить доступ.';

  @override
  String get transferSwitchSourceConfirm => 'Включить и продолжить';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'Возможно, после включения этого профиля приложение потеряло доступ к карте, так как правила доступа профиля могут его блокировать. Вернитесь к предыдущему профилю через SIM Toolkit и снова откройте приложение.\n\n$error';
  }

  @override
  String get transferClose => 'Закрыть';

  @override
  String get transferContinue => 'Продолжить';

  @override
  String get transferSmdsDiscovering => 'Поиск профилей через SM-DS…';

  @override
  String get transferSmdsNoProfiles =>
      'Ожидающих профилей через SM-DS не найдено.';

  @override
  String get transferSelectProfile => 'Выберите профиль для загрузки';

  @override
  String get discoverProfiles => 'Найти eSIM, ожидающие эту карту (SM-DS)';

  @override
  String get discoveringProfiles => 'Поиск профилей…';

  @override
  String get discoveryNoProfiles =>
      'Для этой карты нет ожидающих eSIM. Возможно, оператор выдал вам QR-код или код активации.';

  @override
  String get transferSmdsServerTitle => 'Сервер SM-DS';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId на $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Дождитесь завершения текущей операции.';

  @override
  String get qrtrReaderTitle => 'Модем Qualcomm (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Низкоуровневый протокол модема Qualcomm (требуется Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'Заблокировано политикой SELinux этой прошивки: Shizuku, запущенный через ADB, не может открыть шину модема. Для QRTR на этом устройстве нужно запустить Shizuku с root-правами.';

  @override
  String get voWifiCallHistory => 'История вызовов';

  @override
  String get voWifiRefreshCallHistory => 'Обновить историю вызовов';

  @override
  String get voWifiKeypad => 'Клавиатура';

  @override
  String get voWifiAllCalls => 'Все вызовы';

  @override
  String get voWifiMissed => 'Пропущенные';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'Не удалось загрузить историю вызовов. Потяните вниз, чтобы повторить.';

  @override
  String get voWifiNoCallHistoryYet => 'Вызовов пока нет';

  @override
  String get voWifiCompleted => 'Завершён';

  @override
  String get voWifiInCall => 'Идёт разговор';

  @override
  String get voWifiFailed => 'Ошибка';

  @override
  String get voWifiDeclinedBusy => 'Отклонён / занято';

  @override
  String get voWifiNotAnswered => 'Без ответа';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Прерван · итоговое состояние неизвестно';

  @override
  String get voWifiConnecting => 'Подключение';

  @override
  String get voWifiIncoming => 'Входящий';

  @override
  String get voWifiOutgoing => 'Исходящий';

  @override
  String get voWifiUnknownCaller => 'Неизвестный абонент';

  @override
  String get voWifiDuration => 'Длительность';

  @override
  String get voWifiUseNumberInDialer => 'Использовать номер для набора';

  @override
  String get voWifiFilterMessages => 'Фильтр сообщений';

  @override
  String get voWifiAll => 'Все';

  @override
  String get voWifiInbox => 'Входящие';

  @override
  String get voWifiSent => 'Отправлено';

  @override
  String get voWifiUnhideToSearch => 'Покажите данные для поиска';

  @override
  String get voWifiSearch => 'Поиск';

  @override
  String get voWifiNewMessage => 'Новое сообщение';

  @override
  String get voWifiMessages => 'Сообщения';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'Не удалось загрузить сообщения. Потяните вниз, чтобы повторить.';

  @override
  String get voWifiNoConversations => 'Нет переписок';

  @override
  String get voWifiNoReceivedMessagesYet => 'Полученных сообщений пока нет';

  @override
  String get voWifiNoSentMessagesYet => 'Отправленных сообщений пока нет';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Подключите вызовы по Wi-Fi и не сворачивайте приложение, чтобы получать вызовы и SMS.';

  @override
  String get voWifiMessageHidden => 'Сообщение скрыто';

  @override
  String get voWifiYesterday => 'Вчера';

  @override
  String get voWifiConversations => 'Переписки';

  @override
  String get voWifiReply => 'Ответить';

  @override
  String get voWifiReceived => 'Получено';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Передано, доставка не подтверждена';

  @override
  String get voWifiSubmitting => 'Передача';

  @override
  String get voWifiRecents => 'Недавние';

  @override
  String get voWifiCall => 'Позвонить';

  @override
  String get voWifiDeleteDigit => 'Удалить цифру';

  @override
  String get voWifiIdle => 'Ожидание';

  @override
  String get voWifiCalling => 'Вызов';

  @override
  String get voWifiRinging => 'Звонок';

  @override
  String get voWifiIncomingCall => 'Входящий вызов';

  @override
  String get voWifiEndingCall => 'Завершение вызова';

  @override
  String get voWifiCallEnded => 'Вызов завершён';

  @override
  String get voWifiDeclined => 'Отклонён';

  @override
  String get voWifiBusy => 'Занято';

  @override
  String get voWifiSubmitted => 'Передано';

  @override
  String get voWifiWiFiCalling => 'Вызовы по Wi-Fi';

  @override
  String get voWifiDial => 'Набрать';

  @override
  String get voWifiBack => 'Назад';

  @override
  String get voWifiConnectionSettings => 'Настройки подключения';

  @override
  String get voWifiConnectionOverview => 'Обзор подключения';

  @override
  String get voWifiOverview => 'Обзор';

  @override
  String get voWifiRecentCalls => 'Недавние вызовы';

  @override
  String get voWifiIncomingOutgoingAndMissed =>
      'Входящие, исходящие и пропущенные';

  @override
  String get voWifiGroupedBySIMAndNumber => 'Сгруппированы по SIM и номеру';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB-считыватель смарт-карт CCID';

  @override
  String get voWifiBluetoothSIMReader => 'Bluetooth-считыватель SIM';

  @override
  String get voWifiMyNumber => 'Мой номер';

  @override
  String get voWifiCopied => 'Скопировано';

  @override
  String get voWifiCopyMyNumber => 'Скопировать мой номер';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'Оператор не предоставил номер телефона';

  @override
  String get voWifiConnectionDetails => 'Сведения о подключении';

  @override
  String get voWifiStoppingWiFiCalling => 'Остановка вызовов по Wi-Fi…';

  @override
  String get voWifiPleaseWait => 'Подождите…';

  @override
  String get voWifiStopWiFiCalling => 'Остановить вызовы по Wi-Fi';

  @override
  String get voWifiConnect => 'Подключить';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Настройки оператора определяются по активной SIM';

  @override
  String get voWifiEPDGHostOptional => 'Хост ePDG (необязательно)';

  @override
  String get voWifiProxyURLOptional => 'URL прокси (необязательно)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 указывает на этот iPhone, а не на Mac. Чтобы использовать прокси на Mac, введите его адрес в локальной сети.';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (необязательно)';

  @override
  String get voWifiSipBridge => 'SIP-мост';

  @override
  String get voWifiSipBridgeDescription =>
      'Совершайте и принимайте вызовы этой SIM через собственный SIP-сервер';

  @override
  String get voWifiSipServer => 'SIP-сервер';

  @override
  String get voWifiSipTransport => 'Транспорт';

  @override
  String get voWifiSipUserName => 'Имя пользователя';

  @override
  String get voWifiSipAuthUserOptional =>
      'Имя для аутентификации (необязательно)';

  @override
  String get voWifiSipPassword => 'Пароль';

  @override
  String get voWifiSipForwardTo =>
      'Внутренний номер для входящих вызовов (необязательно)';

  @override
  String get voWifiSipAllowOutgoing =>
      'Разрешить SIP-серверу звонить с этой SIM';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'Любой, кто может звонить через ваш SIP-сервер, сможет звонить за счёт этой SIM. Экстренные вызовы не поддерживаются.';

  @override
  String get voWifiSipBridgeNote =>
      'Не закрывайте приложение и не отключайте считыватель. Экран остаётся включённым, а при переходе приложения в фон iOS останавливает мост. Звук вызовов между этим iPhone и SIP-сервером не шифруется.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'Подключение к SIP-серверу…';

  @override
  String get voWifiSipRegistered => 'Подключено к SIP-серверу';

  @override
  String get voWifiSipCallBridged => 'Этот вызов идёт через ваш SIP-сервер';

  @override
  String get voWifiSipServerInvalid =>
      'SIP-сервер должен быть именем хоста или host:port';

  @override
  String get voWifiSipUserNameInvalid =>
      'Имя пользователя SIP не указано или недопустимо';

  @override
  String get voWifiSipForwardToInvalid => 'Недопустимый внутренний номер SIP';

  @override
  String get voWifiSipCredentialsRefused =>
      'SIP-сервер отклонил имя пользователя или пароль';

  @override
  String get voWifiSipServerNotResolved =>
      'Не удалось определить адрес SIP-сервера';

  @override
  String get voWifiSipCertificateNotTrusted =>
      'Сертификат SIP-сервера не является доверенным';

  @override
  String get voWifiSipServerDidNotAnswer => 'SIP-сервер не ответил';

  @override
  String get voWifiSipCouldNotSavePassword => 'Не удалось сохранить пароль SIP';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Остановите вызовы по Wi-Fi, прежде чем управлять профилями или менять считыватель.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Для вызовов используется системный экран iPhone. SMS считывателя хранятся отдельно от «Сообщений» Apple. В фоне или при блокировке iOS может приостановить неактивное подключение. При возврате в приложение или смене сети подключение проверяется и при необходимости восстанавливается; новые вызовы и SMS ждут проверки. Принудительное закрытие завершает сеанс, поэтому после открытия подключитесь снова вручную.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => 'Номер телефона';

  @override
  String get voWifiCountryCodeAndNumber => '+ код страны и номер';

  @override
  String get voWifiHideKeyboard => 'Скрыть клавиатуру';

  @override
  String get voWifiCalls => 'Вызовы';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Готово к входящим вызовам · системные «Ответить» / «Отклонить»';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'Подключите вызовы по Wi-Fi, чтобы принимать звонки';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'Не удалось сохранить историю вызовов на этом устройстве';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Входящие, исходящие и пропущенные вызовы';

  @override
  String get voWifiAllMessages => 'Все сообщения';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'Здесь появятся недавние сообщения считывателя.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Хранятся на этом устройстве. Доставка переданных сообщений не подтверждена.';

  @override
  String get voWifiMessage => 'Сообщение';

  @override
  String get voWifiWriteAMessage => 'Напишите сообщение…';

  @override
  String get voWifiSending => 'Отправка…';

  @override
  String get voWifiSendSMS => 'Отправить SMS';

  @override
  String get voWifiTo => 'Кому';

  @override
  String get voWifiFrom => 'От';

  @override
  String get voWifiAudioConnected => 'Звук подключён';

  @override
  String get voWifiAnswer => 'Ответить';

  @override
  String get voWifiDecline => 'Отклонить';

  @override
  String get voWifiHangUp => 'Положить трубку';

  @override
  String get voWifiReader => 'Считыватель';

  @override
  String get voWifiReady => 'Готово';

  @override
  String get voWifiComplete => 'завершено';

  @override
  String get voWifiFailed2 => 'ошибка';

  @override
  String get voWifiInProgress => 'выполняется';

  @override
  String get voWifiWaiting => 'ожидание';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Ход подключения вызовов по Wi-Fi';

  @override
  String get voWifiCheckingConnection => 'Проверка подключения…';

  @override
  String get voWifiReadingTheActiveSIM => 'Чтение активной SIM…';

  @override
  String get voWifiPreparingEPDGNetworkPath =>
      'Подготовка сетевого пути к ePDG…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'Ожидание первого ответа ePDG…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'Ожидание аутентификации оператора…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Ответ на запрос идентификации оператора…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'Обработка аутентификации SIM AKA…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'Ожидание результата аутентификации оператора…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Подтверждение аутентифицированного туннеля…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Подготовка зашифрованного туннеля…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Подключение к ePDG оператора…';

  @override
  String get voWifiRegisteringWithIMS => 'Регистрация в IMS…';

  @override
  String get voWifiIMSRegistered => 'Зарегистрировано в IMS';

  @override
  String get voWifiWaitingForIMSRegistration => 'Ожидание регистрации в IMS…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Подключение прервано; повторная попытка…';

  @override
  String get voWifiConnectionFailed => 'Не удалось подключиться';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'Сеанс остановлен, пока приложение было в фоне';

  @override
  String get voWifiDisconnected => 'Отключено';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Готово к подключению с активной SIM';

  @override
  String get voWifiShowSensitiveInformation =>
      'Показать конфиденциальные данные';

  @override
  String get voWifiHideSensitiveInformation => 'Скрыть конфиденциальные данные';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'Не удалось выполнить действие. Повторите попытку.';

  @override
  String get voWifiSpeaker => 'Динамик';

  @override
  String get voWifiMute => 'Без звука';

  @override
  String get voWifiHideKeypad => 'Скрыть клавиатуру набора';

  @override
  String get voWifiEndCall => 'Завершить вызов';

  @override
  String get voWifiDeleteRecords => 'Удалить записи?';

  @override
  String get voWifiCancel => 'Отмена';

  @override
  String get voWifiDelete => 'Удалить';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'Не удалось обновить записи. Повторите попытку.';

  @override
  String get voWifiDone => 'Готово';

  @override
  String get voWifiEdit => 'Изменить';

  @override
  String get voWifiDeselectAll => 'Снять выделение';

  @override
  String get voWifiSelectAll => 'Выбрать все';

  @override
  String get voWifiDeleteSelected => 'Удалить выбранные';

  @override
  String get voWifiRead => 'Прочитано';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'Удалить выбранные записи ($count) с этого устройства? Это действие нельзя отменить.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return 'Выбрано записей: $count';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'IMEI должен содержать 15 цифр';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'IMEI должен содержать 15 цифр и верную контрольную цифру';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'Не удалось сохранить настройки вызовов по Wi-Fi';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'Встроенный модуль вызовов по Wi-Fi недоступен в этой сборке';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit отклонил операцию, так как приложению нужен фоновый режим VoIP.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Сеанс вызовов по Wi-Fi уже активен';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'Этот считыватель не поддерживает вызовы по Wi-Fi';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Подключите этот считыватель в разделе «Управление», прежде чем запускать вызовы по Wi-Fi';

  @override
  String get voWifiTheSIMReaderDisconnected => 'Считыватель SIM отключился';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'Активная SIM не предоставила IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Вызовы по Wi-Fi не готовы';

  @override
  String get voWifiIMSMessagingIsNotRegistered =>
      'Сообщения IMS не зарегистрированы';

  @override
  String get voWifiSIMSessionChanged => 'Сеанс SIM изменился';

  @override
  String get voWifiSIMSessionHasEnded => 'Сеанс SIM завершён';

  @override
  String get voWifiSIMSessionWasCancelled => 'Сеанс SIM отменён.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'Не удалось сохранить входящее SMS на этом устройстве';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'Для вызова нужен доступ к микрофону.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Откройте приложение, чтобы подключить VoWiFi.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Остановите текущий сеанс VoWiFi перед подключением.';

  @override
  String get voWifiConnectionCancelled => 'Подключение отменено.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'Считыватель SIM не ответил в течение 30 секунд.';

  @override
  String get voWifiNewWiFiSMS => 'Новое SMS по Wi-Fi';

  @override
  String get voWifiOpenToReadYourMessage =>
      'Откройте приложение, чтобы прочитать сообщение.';

  @override
  String get voWifiReaderInUse =>
      'Считыватель занят вызовами по Wi-Fi. Остановите их, прежде чем управлять профилями.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'Не удалось подтвердить текущее состояние подключения';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'Не удаётся исправить длину команды SIM';

  @override
  String get voWifiIncompleteSIMResponse => 'Неполный ответ SIM';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Недопустимый пакет команд SIM';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Недопустимый размер пакета команд SIM';

  @override
  String get voWifiInvalidSIMCommandEncoding =>
      'Недопустимая кодировка команды SIM';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Недопустимый ответ вызовов по Wi-Fi';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'Недопустимые сегменты входящего SMS';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'Ответ SIM превышает допустимый размер';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'Считыватель SIM не подключился повторно. Повторите попытку.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'Считыватель SIM отключился. Подключите его снова и повторите попытку.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'Встроенный модуль сообщил об ошибке';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Слишком много продолжений ответа SIM';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Неизвестный обратный вызов модуля Wi-Fi';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активного сеанса',
      many: '$count активных сеансов',
      few: '$count активных сеанса',
      one: '$count активный сеанс',
      zero: 'Нет активных сеансов',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'Отключить все';

  @override
  String get voWifiNoActiveSessions => 'Нет активных сеансов VoWiFi';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'Загрузите SIM в VoWiFi на странице устройства.';

  @override
  String get voWifiLoadCurrentSim => 'Загрузить текущую SIM в VoWiFi';

  @override
  String get voWifiSessions => 'Сеансы';

  @override
  String get voWifiMessagesSubtitle =>
      'Сообщения этой SIM и данные о доставке от сети.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'Нет сообщений для $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count номера',
      many: '$count номеров',
      few: '$count номера',
      one: '$count номер',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'Служебное SMS оператора';

  @override
  String get voWifiBinaryPayloadHidden => 'Двоичное содержимое скрыто';

  @override
  String get voWifiTapSenderToReply => 'Нажмите на отправителя, чтобы ответить';

  @override
  String get voWifiRecipient => 'Получатель';

  @override
  String voWifiRecipientFormat(String example) {
    return 'Используйте полный номер с + и кодом страны, например $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'Введите полный номер с + и кодом страны, например $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'Выберите номер для отправки';

  @override
  String get voWifiSelectSendingNumberHint =>
      'Телефонные номера показаны первыми.';

  @override
  String get voWifiConnected => 'Подключено';

  @override
  String get voWifiRegistered => 'Зарегистрировано';

  @override
  String get voWifiError => 'Ошибка';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'Готово к SMS через $reader · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'Сеть приняла сообщение.';

  @override
  String get voWifiSubmissionFailed => 'Не удалось отправить сообщение.';

  @override
  String get voWifiSubmitReportReceived =>
      'Получен отчёт оператора о передаче.';

  @override
  String get voWifiUpdate => 'Обновление';

  @override
  String get voWifiDeliveryUpdate => 'Статус доставки';

  @override
  String voWifiToRecipient(String number) {
    return 'Кому: $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'Состояние SIM $status';
  }

  @override
  String get adbBridgeTitle => 'Подключить через компьютер';

  @override
  String get adbBridgeSubtitle =>
      'Доступ к карте через разовый сеанс ADB — без root и Shizuku';

  @override
  String get adbBridgeDescription =>
      'Чтобы открыть канал к карте, нужен процесс, которому доверяет система, а приложение к таким не относится. Пользователь shell относится, и компьютер может запустить вспомогательную программу от имени shell через ADB.\n\nПодключите телефон, включите отладку по USB, откройте подключение, скопируйте команду и выполните её на компьютере, пока идёт таймер. Не закрывайте терминал — это завершит сеанс. После перезагрузки или обновления приложения подключитесь снова.';

  @override
  String get adbBridgeStart => 'Начать подключение';

  @override
  String get adbBridgeRestart => 'Начать подключение снова';

  @override
  String get adbBridgeDisconnect => 'Отключить';

  @override
  String get adbBridgeCopy => 'Скопировать команду ADB';

  @override
  String get adbBridgeCopied => 'Команда скопирована';

  @override
  String get adbBridgeConnected => 'Подключено';

  @override
  String get adbBridgeWaiting => 'Ожидание компьютера…';

  @override
  String get adbBridgeDisconnected => 'Не подключено';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Выполните команду в течение $seconds с.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (прямой доступ)';

  @override
  String get seHalReaderSubtitle =>
      'SIM-карты и встроенные eSIM через Secure Element HAL (требуется Shizuku)';

  @override
  String get seHalAdvancedSettings => 'Расширенные настройки SE HAL';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: занять канал 1';
  }

  @override
  String get seHalBorrowHint =>
      'Если выключено, открывается новый канал. Включайте, только если на канале 1 уже выбран ISD-R.';

  @override
  String get seHalBorrowTitle => 'Занять канал 1?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'Включайте, только если на канале 1 в SIM$slot сейчас выбран ISD-R; команды, отправленные другому приложению карты, могут привести к непредсказуемым последствиям. После смены карты выключите.';
  }

  @override
  String get seHalBorrowConfirm => 'Занять';

  @override
  String get seHalDownloadTitle => 'SE HAL: экспериментальная загрузка';

  @override
  String get seHalInstallWarning =>
      'Профиль будет установлен, а существующие сохранятся. До завершения не используйте другой LPA и не извлекайте SIM. При сбое проверьте список профилей, прежде чем снова использовать код активации.';

  @override
  String get seHalPreviewWarning =>
      'Предпросмотр обращается к серверу и карте, но ничего не устанавливает; перед установкой потребуется ещё одно подтверждение. В это время не используйте другой LPA.';

  @override
  String get seHalAcceptInstall => 'Установить';

  @override
  String get seHalContinuePreview => 'Перейти к предпросмотру';

  @override
  String get seHalDownloadUnusedQr => 'Загрузить (только неиспользованный QR)';

  @override
  String get seHalReturnToEnable => 'Вернуться к профилям, чтобы включить';

  @override
  String get seHalSwitchTitle => 'SE HAL: включить профиль';

  @override
  String get seHalDisableTitle => 'SE HAL: отключить профиль';

  @override
  String get seHalEnableWarning =>
      'Активный профиль будет отключён, связь может ненадолго прерваться. Если результат неясен, перезагрузите устройство и проверьте, прежде чем повторять попытку.';

  @override
  String get seHalDisableWarning =>
      'Вызовы и передача данных через этот профиль прекратятся. Если результат неясен, перезагрузите устройство и проверьте, прежде чем повторять попытку.';

  @override
  String get seHalAcceptSwitch => 'Включить';

  @override
  String get seHalAcceptDisable => 'Отключить';

  @override
  String get seHalStateChanged =>
      'Состояние профиля изменилось. Если связь не восстановится, перезагрузите устройство.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nРезультат неизвестен. Обновите и проверьте состояние профиля, прежде чем повторять попытку.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: не удалось подтвердить установку. Проверьте список профилей, прежде чем снова использовать код активации.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'Не удалось подтвердить удаление: $error\nОбновите список профилей для проверки.';
  }

  @override
  String get pluginEsimCcRewards => 'Бонусы eSIM.cc';

  @override
  String get pluginEsimCcPortal => 'Портал eSIM.cc';

  @override
  String get pluginEsimGgProfile => 'Профиль eSIM.gg';

  @override
  String get pluginEsimGgPortal => 'Портал eSIM.gg';

  @override
  String get pluginEsimGgWelcome => 'Добро пожаловать на портал eSIM.gg';

  @override
  String get pluginVisitWebsite => 'Открыть сайт';

  @override
  String get omapiEuiccDetectedTitle => 'Сохраните доступ к этой eUICC';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Если отключить этот слот SIM/eSIM в системных настройках Android, OMAPI может перестать его обнаруживать. Включайте и переключайте профили в этом приложении. Если слот уже отключён, включите его в системных настройках и обновите список считывателей.';

  @override
  String get deleteNotificationHistoryEntry =>
      'Удалить запись из локальной истории';

  @override
  String get sendErrorReport => 'Отправить отчёт';

  @override
  String get sendErrorReportTitle => 'Отправить отчёт об ошибке?';

  @override
  String get sendErrorReportMessage =>
      'Разработчикам будут отправлены ошибка, модель устройства и недавний журнал приложения. В журнале могут быть EID вашей eSIM и ICCID профилей.';

  @override
  String errorReportSent(String reference) {
    return 'Отчёт отправлен. Номер: $reference';
  }

  @override
  String get errorReportFailed =>
      'Не удалось отправить отчёт. Проверьте подключение и повторите попытку.';

  @override
  String get linklanPasswordHint =>
      '6-значный пароль карты (по умолчанию — последние шесть цифр EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'Во время переключения профиля SIM перезагрузилась, и результат не удалось прочитать. Возможно, переключение уже выполнено; обновите список профилей, прежде чем повторять попытку.';

  @override
  String get scanQrCodeButton => 'Сканировать QR-код';

  @override
  String get chooseQrPicture => 'Выбрать изображение';

  @override
  String get pasteActivationCode => 'Вставить код';

  @override
  String get enterServerDetails => 'Ввести данные вручную';

  @override
  String get notAnEsimCode =>
      'Этот QR-код не относится к eSIM. Найдите код от вашего оператора.';

  @override
  String get clearServerOid => 'Удалить ID сервера';

  @override
  String get usePresetServer => 'Оператор сказал, что код не нужен';

  @override
  String usePresetServerSubtitle(String server) {
    return 'Искать eSIM на $server — сервере, сохранённом на этой карте.';
  }

  @override
  String get restrictionsTitle => 'Ограничения этого оператора';

  @override
  String get restrictionCannotDisable =>
      'После включения эту eSIM нельзя отключить. Вы не сможете переключиться на другую eSIM на этой карте.';

  @override
  String get restrictionCannotDelete => 'Эту eSIM нельзя удалить с карты.';

  @override
  String get restrictionsAccept => 'Я понимаю и всё равно хочу эту eSIM';

  @override
  String get restrictionsAcceptFirst => 'Сначала примите ограничения оператора';

  @override
  String get restrictionsNotAllowed =>
      'У этой eSIM есть ограничения, которые карта не разрешает устанавливать этому оператору, поэтому её нельзя установить. Попросите у оператора eSIM без них.';

  @override
  String get serverIdentityMismatch =>
      'Ответивший сервер не совпадает с указанным в коде активации. Ничего не загружено. Уточните код у оператора.';

  @override
  String get downloadDeclined =>
      'Вы не приняли ограничения оператора, поэтому eSIM не добавлена.';

  @override
  String get technicalDetails => 'Технические сведения';

  @override
  String get copyDetails => 'Скопировать сведения';

  @override
  String get copiedToClipboardShort => 'Скопировано';

  @override
  String get errorCodeRefused =>
      'Оператор не принял этот код. Возможно, он уже использован, истёк или введён с ошибкой. Попросите у оператора новый.';

  @override
  String get errorNothingWaiting =>
      'На этом сервере нет eSIM для этой карты. Попросите у оператора QR-код или код активации.';

  @override
  String get errorWrongCard =>
      'Эта eSIM предназначена для другой карты. Попросите оператора выпустить её для этой.';

  @override
  String get errorConfirmationCodeWrong =>
      'Неверный код подтверждения. Уточните его у оператора и повторите попытку.';

  @override
  String get errorTooManyTries =>
      'Этот код вводили слишком много раз, и он больше не работает. Попросите у оператора новый.';

  @override
  String get errorCodeExpired =>
      'Срок действия кода истёк. Попросите у оператора новый.';

  @override
  String get errorNotReleased =>
      'Оператор ещё не выпустил эту eSIM. Повторите попытку позже или свяжитесь с ним.';

  @override
  String get errorCardNotAccepted =>
      'Оператор не принимает карты такого типа. Уточните, поддерживает ли он съёмные карты eSIM.';

  @override
  String get errorProviderRefused =>
      'Сервер оператора отклонил запрос. Повторите попытку позже или свяжитесь с оператором.';

  @override
  String get errorProviderUnreachable =>
      'Не удалось связаться с сервером оператора. Проверьте подключение к интернету и повторите попытку.';

  @override
  String get errorCardFull =>
      'На карте недостаточно места. Удалите ненужную eSIM и повторите попытку.';

  @override
  String get errorAlreadyInstalled => 'Эта eSIM уже есть на карте.';

  @override
  String get errorInstallInterrupted =>
      'Установка прервана. Не отключайте карту и повторите попытку.';

  @override
  String get errorSomethingWrong => 'Что-то пошло не так. Повторите попытку.';

  @override
  String get networkCode => 'Код сети';

  @override
  String get cardInformation => 'Сведения о карте';

  @override
  String get noCardReplugHint =>
      'Если вы сменили карту и она не найдена, отключите считыватель и подключите его снова.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, включить или отключить';
  }

  @override
  String get identifiersShowAll => 'Показать все';

  @override
  String get identifiersMask => 'Скрывать согласно настройкам';

  @override
  String get identifiersHideAll => 'Скрыть все';

  @override
  String get redactionTitle => 'Скрытие данных';

  @override
  String get redactionSubtitle =>
      'Выберите, что приложение показывает на экране';

  @override
  String get redactionIdentifiers => 'Идентификаторы';

  @override
  String redactionFirst(int count) {
    return 'Первые $count';
  }

  @override
  String redactionMiddle(int count) {
    return 'Средние $count';
  }

  @override
  String redactionLast(int count) {
    return 'Последние $count';
  }

  @override
  String get redactionProfileContent => 'Содержимое профиля';

  @override
  String get redactionFakeProfile => 'Фиктивный профиль';

  @override
  String get redactionUseFakeProfile =>
      'Использовать фиктивный локальный профиль';

  @override
  String get redactionNone => 'Без скрытия';

  @override
  String get redactionNickname => 'Имя';

  @override
  String get redactionPhoneNumbers => 'Скрывать номера телефонов';

  @override
  String get redactionHideNickname => 'Не показывать имя';

  @override
  String get redactionCarrier => 'Скрывать оператора';

  @override
  String get redactionCountryOnly => 'Показывать только страну';

  @override
  String get redactionTags => 'Теги';

  @override
  String get redactionHideTags => 'Скрывать теги';

  @override
  String get redactionIcon => 'Значок';

  @override
  String get redactionHideIcon => 'Скрывать значок';

  @override
  String get redactionRandomIcon => 'Использовать случайный значок';

  @override
  String get cloudSubtitle =>
      'Помогите улучшить совместимость и прогноз размера';

  @override
  String get cloudStatistics => 'Сбор статистики';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud собирает обезличенную статистику установок, чтобы точнее прогнозировать размер профилей и проблемы совместимости. Собираются только данные об установке, без личной информации. Если функция выключена, прогноз размера недоступен.';

  @override
  String get cloudEnable => 'Включить Nekoko Cloud';

  @override
  String get cloudEnableSubtitle => 'Участвовать в улучшении базы данных';

  @override
  String get cloudEstimateSize => 'Оценивать размер профиля';

  @override
  String get cloudEstimateSizeSubtitle =>
      'Прогнозировать место, занимаемое установленными профилями';

  @override
  String get clearIconCache => 'Очистить кэш значков';

  @override
  String get clearIconCacheSubtitle =>
      'Удалить все сохранённые значки операторов';

  @override
  String get clearIconCacheConfirmation =>
      'Все сохранённые значки операторов будут удалены. При необходимости они загрузятся снова.';

  @override
  String get clearAction => 'Очистить';

  @override
  String get iconCacheCleared => 'Кэш значков очищен';

  @override
  String iconCacheClearFailed(String error) {
    return 'Не удалось очистить кэш значков: $error';
  }

  @override
  String get notificationPermission => 'Разрешение на уведомления';

  @override
  String get defaultPasswordSaved => 'Пароль по умолчанию сохранён';

  @override
  String get databaseFileNotFound => 'Файл базы данных не найден.';

  @override
  String get databaseFolderNotFound => 'Папка базы данных не найдена.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'Не удалось открыть папку базы данных: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'Не удалось загрузить теги: $error';
  }

  @override
  String get toggleTorch => 'Включить или выключить подсветку';

  @override
  String get resetToDefault => 'Сбросить по умолчанию';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get deleteReminder => 'Удалить напоминание';

  @override
  String get readerWebBluetooth => 'Через браузер';

  @override
  String get readerBluetooth => 'Беспроводной считыватель карт';

  @override
  String get readerUsbConnect => 'Подключить USB-считыватель';

  @override
  String get readerUsbConnectSubtitle => 'Через браузер (считыватели SCRP)';

  @override
  String get readerExtensionSubtitle => 'Для других USB-считывателей карт';

  @override
  String get readerRemoteSubtitle => 'Считыватель карт на другом устройстве';

  @override
  String get errorBluetoothLost =>
      'Bluetooth-считыватель не отвечает. Включите его, держите рядом и повторите попытку.';

  @override
  String get copyAddress => 'Скопировать адрес';

  @override
  String get showOrHidePassword => 'Показать или скрыть пароль';

  @override
  String get addAidTooltip => 'Добавить AID';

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
