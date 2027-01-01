// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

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
  String get addBluetoothReader => 'Bluetooth-Lesegerät hinzufügen';

  @override
  String get bluetoothSetupFailed =>
      'Das Bluetooth-Lesegerät konnte nicht eingerichtet werden. Prüfen Sie, ob Bluetooth eingeschaltet und das Lesegerät in der Nähe ist, und versuchen Sie es erneut.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get displaySettings => 'Anzeige-Einstellungen';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get appearanceSubtitle =>
      'Thema, Layout und Anzeigeeinstellungen anpassen';

  @override
  String get darkMode => 'Dunkelmodus';

  @override
  String get themeStyle => 'Themenstil';

  @override
  String get themeStyleSubtitle =>
      'Zwischen benutzerdefiniertem und MD3-Stil wählen';

  @override
  String get customDesign => 'Nekoko-Stil';

  @override
  String get stockMD3 => 'Standard MD3';

  @override
  String get waterfallLayout => 'Wasserfall-Layout';

  @override
  String get waterfallLayoutSubtitle =>
      'Masonry-Stil auf breiten Bildschirmen verwenden';

  @override
  String get system => 'System';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get language => 'Sprache';

  @override
  String get systemLanguage => 'Systemsprache';

  @override
  String get general => 'Allgemein';

  @override
  String get ui => 'Benutzeroberfläche';

  @override
  String get autoLoadProfiles => 'Profile automatisch laden';

  @override
  String get autoLoadProfilesSubtitle =>
      'Profile laden, wenn ein Lesegerät ausgewählt wird';

  @override
  String get loadProfileIcons => 'Profil-Icons laden';

  @override
  String get loadProfileIconsSubtitle =>
      'Profil-Icons von eUICC abrufen (langsamer)';

  @override
  String get useNekokoIcons => 'Icons von Nekoko Cloud verwenden';

  @override
  String get useNekokoIconsSubtitle => 'Anbieter-Logos von Nekoko abrufen';

  @override
  String get forceDeviceDropdown => 'Geräte-Dropdown erzwingen';

  @override
  String get forceDeviceDropdownSubtitle =>
      'Immer Dropdown zur Geräteauswahl verwenden';

  @override
  String get sizeDisplayUnit => 'Größen-Anzeigeeinheit';

  @override
  String get sizeDisplayUnitSubtitle =>
      'Einheitenformat für Speicherplatzanzeige';

  @override
  String get phoneFormat => 'Telefonnummernformat';

  @override
  String get phoneFormatSubtitle => 'Format für die Anzeige von Telefonnummern';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get notificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String get notificationSettingsSubtitle =>
      'Automatische Verarbeitung und Entfernung konfigurieren';

  @override
  String get notificationHistory => 'Benachrichtigungsverlauf';

  @override
  String get notificationHistorySubtitle =>
      'Gesendete Benachrichtigungen finden, verwalten und erneut senden';

  @override
  String get tagsAndReminders => 'Tags & Erinnerungen';

  @override
  String get tagManager => 'Tag-Manager';

  @override
  String get tagManagerSubtitle => 'Profil-Tags erstellen und bearbeiten';

  @override
  String get tagReminders => 'Tag-Erinnerungen';

  @override
  String get tagRemindersSubtitle =>
      'Geplante Benachrichtigungen basierend auf Datums-Tags';

  @override
  String get manageTagsAndReminders => 'Tags & Erinnerungen verwalten';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'Tags, Berechtigungen und Testalarme konfigurieren';

  @override
  String get viewScheduledReminders => 'Geplante Erinnerungen anzeigen';

  @override
  String get viewScheduledRemindersSubtitle =>
      'Bevorstehende tag-basierte Benachrichtigungen verwalten';

  @override
  String get connectivity => 'Konnektivität';

  @override
  String get remoteReaders => 'Remote-Leser';

  @override
  String get remoteReadersSubtitle => 'RemoCard-Begleit-Apps konfigurieren';

  @override
  String get enableBle => 'Bluetooth-Anschluss';

  @override
  String get enableBleSubtitle =>
      'Scannen und Verbinden mit Bluetooth-Lesern aktivieren';

  @override
  String get enableCcid => 'USB-CCID-Anschluss';

  @override
  String get enableCcidSubtitle => 'USB-Smartcard-Leser (CCID) aktivieren';

  @override
  String get enableOmapi => 'Android-OMAPI-Anschluss';

  @override
  String get enableOmapiSubtitle =>
      'Integrierten eUICC-Zugriff über OMAPI aktivieren';

  @override
  String get enableTmapi => 'Android-Telephony-Anschluss';

  @override
  String get enableTmapiSubtitle =>
      'Privilegierten Zugriff über Telephony API API aktivieren';

  @override
  String get readerTypes => 'Lesertypen';

  @override
  String get readerTypesSubtitle =>
      'Aktivierte Lesertypen verwalten (CCID, Bluetooth, Remote usw.)';

  @override
  String get enabledReaderTypes => 'Aktivierte Lesertypen';

  @override
  String get enabledReaderTypesSubtitle =>
      'Steuern Sie, welche Lesertypen in der App verfügbar sind';

  @override
  String get remoteReaderSettings => 'Remote-Leser-Einstellungen';

  @override
  String get remoteReaderSettingsSubtitle =>
      'Remote-Leser-Server und Verbindungen konfigurieren';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle => 'USB-Smartcard-Leser und PC/SC-Geräte';

  @override
  String get phoenixReaderTitle => 'Serielles Phoenix-Lesegerät';

  @override
  String get phoenixReaderSubtitle =>
      'RS-232-Lesegeräte (Phoenix/Smartmouse) an einem COM-Port (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle =>
      'Bluetooth LE Smartcard-Leser und -Schreiber';

  @override
  String get remoteReadersTitle => 'Remote-Leser';

  @override
  String get remoteReadersConnectorSubtitle =>
      'Netzwerkverbundene Remote-Smartcard-Leser';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'Integrierte SIM-Kartensteckplätze über Open Mobile API';

  @override
  String get tmapiReaderTitle => 'Telephony API';

  @override
  String get tmapiReaderSubtitle => 'Integrierte eSIM über Telephony API';

  @override
  String get remoteServerConfiguration => 'Remote-Server-Konfiguration';

  @override
  String get remoteServerConfigurationSubtitle =>
      'Remote-Leser-Server und Verbindungseinstellungen verwalten';

  @override
  String get enableBrowser => 'Browser aktivieren';

  @override
  String get enableBrowserSubtitle =>
      'Zusätzliche Browser-Tabs wie Store, Kauf oder Hilfe anzeigen';

  @override
  String get transport => 'Transport';

  @override
  String get disableRefreshFlags => 'Aktualisierungs-Flags deaktivieren';

  @override
  String get disableRefreshFlagsSubtitle =>
      'Dies gilt nicht für externe Lesegeräte';

  @override
  String get apduMaxSegmentSize => 'Maximale APDU-Segmentgröße';

  @override
  String get apduMaxSegmentSizeSubtitle => 'Maximale Datengröße pro APDU-Block';

  @override
  String get ensureSingleChannel => 'Einzelnen Kanal erzwingen';

  @override
  String get ensureSingleChannelSubtitle =>
      'Andere logische Kanäle schließen, bevor ein neuer geöffnet wird';

  @override
  String get analytics => 'Analyse & Cloud-Dienste';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle =>
      'Installationsdaten für bessere Vorhersagen analysieren';

  @override
  String get developer => 'Entwickler';

  @override
  String get developerMode => 'Entwicklermodus';

  @override
  String get developerModeSubtitle =>
      'Erweiterte Debugging-Funktionen aktivieren';

  @override
  String get exportDatabase => 'Datenbank exportieren';

  @override
  String get exportDatabaseSubtitle =>
      'Eine Kopie der lokalen Datenbank speichern';

  @override
  String get openDatabaseFolder => 'Datenbankordner öffnen';

  @override
  String get openDatabaseFolderSubtitle =>
      'Den Ordner öffnen, der die Datenbankdatei enthält';

  @override
  String get decodeAsn1 => 'ASN.1-Protokolle dekodieren (langsam)';

  @override
  String get decodeAsn1Subtitle => 'Beeinträchtigt die Leistung erheblich';

  @override
  String get viewAppLogs => 'App-Protokolle anzeigen';

  @override
  String get viewAppLogsSubtitle => 'Gesammelte Anwendungsprotokolle anzeigen';

  @override
  String get about => 'Über';

  @override
  String get version => 'Version';

  @override
  String get build => 'Build';

  @override
  String get checkUpdates => 'Nach Updates suchen';

  @override
  String get checkUpdatesSubtitle =>
      'Beim Start automatisch nach neuen Versionen suchen';

  @override
  String get licenses => 'Open-Source-Lizenzen';

  @override
  String get licensesSubtitle =>
      'Lizenzinformationen für verwendete Open-Source-Libraries';

  @override
  String get noUpdatesFound => 'Keine Updates verfügbar';

  @override
  String get profilesTitle => 'Profile';

  @override
  String get switchEstkSlot => 'eSTK-Slot wechseln';

  @override
  String get notificationsButton => 'Benachrichtigungen';

  @override
  String get downloadProfile => 'eSIM hinzufügen';

  @override
  String get reconnect => 'Erneut verbinden';

  @override
  String get bluetoothNotConnected => 'Bluetooth nicht verbunden';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Stellen Sie sicher, dass Bluetooth aktiviert ist und das Gerät in der Nähe ist. Tippen Sie auf Verbinden, um dieses Gerät zu verwenden.';

  @override
  String get bluetoothConnectionFailed => 'Bluetooth-Verbindung fehlgeschlagen';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'Verbindung zum Bluetooth-Gerät fehlgeschlagen.\n\n$error';
  }

  @override
  String get removeDevice => 'Gerät entfernen';

  @override
  String get retryConnection => 'Verbinden';

  @override
  String get remoteConnectionFailed => 'Remote-Lese-Verbindung fehlgeschlagen';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'Stellen Sie sicher, dass der Remote-Server läuft und erreichbar ist.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout =>
      'Bluetooth Timeout. Bitte erneut versuchen.';

  @override
  String get errorOmapiSecurity =>
      'Der Zugriff auf die Karte wurde verweigert. Möglicherweise erlaubt die Karte dieser App keine Verwaltung.';

  @override
  String get errorApplicationNotFound =>
      'Das scheint keine eSIM-Karte zu sein. Gewöhnliche SIM-Karten können keine eSIMs speichern.';

  @override
  String get changeSettings => 'Einstellungen ändern';

  @override
  String get connectCompatibleReader => 'Verbinden Sie Ihre eSIM-Karte';

  @override
  String get connectReaderMessageBle =>
      'Sie können auch nach kompatiblen Bluetooth-Geräten suchen, wenn Sie eine eUICC mit Bluetooth-Unterstützung haben.';

  @override
  String get connectReaderMessageNoBle =>
      'Stellen Sie sicher, dass Ihr CCID-Leser an Ihren Computer angeschlossen ist.';

  @override
  String get downloadSmartCardExtension =>
      'Smartcard-Erweiterung herunterladen';

  @override
  String get smartCardExtensionMessage =>
      'Die Erweiterung ist erforderlich, um in diesem Browser auf USB-CCID-Leser zuzugreifen.';

  @override
  String get scanForBluetooth => 'Nach Bluetooth scannen';

  @override
  String get connectRemote => 'Remote verbinden';

  @override
  String get noCardDetected => 'Keine Karte erkannt';

  @override
  String get noCardDetectedMessage =>
      'Keine nicht unterstützte oder aktive eUICC in diesem Slot gefunden.';

  @override
  String get noDataLoaded => 'Nicht verbunden';

  @override
  String get loadProfiles => 'Verbinden';

  @override
  String get disconnect => 'Trennen';

  @override
  String get disconnecting => 'Verbindung wird getrennt...';

  @override
  String get profilesEmpty => 'Keine Profile auf der Karte';

  @override
  String get profilesEmptyMessage => 'Diese eUICC-Karte ist leer.';

  @override
  String get renameProfile => 'Profil umbenennen';

  @override
  String get nickname => 'Spitzname';

  @override
  String get enterProfileNickname => 'Profil-Spitznamen eingeben';

  @override
  String get profileNicknameNote =>
      'Hinweis: Tags werden separat über das Menü \'Tags verwalten\' verwaltet.';

  @override
  String get useProfileIcon => 'Profil-Icon verwenden';

  @override
  String get useProfileIconSubtitle => 'Icon von der eSIM-Karte';

  @override
  String get removeCustomIcon => 'Benutzerdefiniertes Icon entfernen';

  @override
  String get noRemoteIcon => 'Kein Remote-Icon für diesen Anbieter verfügbar';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get initializing => 'Initialisierung...';

  @override
  String get refreshingProfiles => 'Profile werden aktualisiert...';

  @override
  String get retrievingEid => 'EID und Informationen werden abgerufen...';

  @override
  String get updatingProfile => 'Profil wird aktualisiert...';

  @override
  String get manageIsdR => 'ISD-R-AIDs verwalten';

  @override
  String get manageIsdRSubtitle =>
      'Standard-Anwendungs-IDs für eUICC konfigurieren';

  @override
  String get transportFailed => 'Transport fehlgeschlagen';

  @override
  String get remoteTransportFailedMessage =>
      'Mit dem Remote-Server verbunden, aber der Befehl ist fehlgeschlagen. Dies bedeutet normalerweise, dass das Remote-Gerät vorübergehend beschäftigt oder von der Karte getrennt ist. Möchten Sie es erneut versuchen?';

  @override
  String get retry => 'Wiederholen';

  @override
  String get scanningForReaders => 'Suche nach Lesegeräten...';

  @override
  String get switchedEstkSlot => 'eSTK-Slot gewechselt';

  @override
  String get scanningForUnresponsiveDevices =>
      'Suche nach nicht reagierenden Geräten...';

  @override
  String get resettingConnection => 'Verbindung wird zurückgesetzt...';

  @override
  String get connectingToReader =>
      'Verbindung zum Lesegerät wird hergestellt...';

  @override
  String get waitingForBluetooth =>
      'Warten, bis Bluetooth eingeschaltet wird...';

  @override
  String get connectingOverBluetooth => 'Verbindung über Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Verbindung über Bluetooth (Versuch $attempt von $total)...';
  }

  @override
  String get discoveringReaderServices =>
      'Dienste des Lesegeräts werden gesucht...';

  @override
  String get settingUpBluetoothLink =>
      'Bluetooth-Verbindung wird eingerichtet...';

  @override
  String get authenticatingWithReader => 'Authentifizierung beim Lesegerät...';

  @override
  String get initializingReader => 'Lesegerät wird initialisiert...';

  @override
  String get switchingReaderToEuiccMode =>
      'Lesegerät wird in den eUICC-Modus geschaltet...';

  @override
  String get waitingForReaderRestart =>
      'Warten auf den Neustart des Lesegeräts...';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get retrievingProfiles => 'Profile werden abgerufen...';

  @override
  String get savingProfileMetadata => 'Profil-Metadaten werden gespeichert...';

  @override
  String get enablingProfile => 'Profil wird aktiviert...';

  @override
  String get disablingProfile => 'Profil wird deaktiviert...';

  @override
  String get deleteProfile => 'Profil löschen';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'Möchten Sie das Profil $profileName wirklich löschen?\nDies kann nicht rückgängig gemacht werden. Die meisten QR-Codes funktionieren nur einmal, daher benötigen Sie eventuell einen neuen von Ihrem Anbieter.';
  }

  @override
  String get deletingProfile => 'Profil wird gelöscht...';

  @override
  String get deleting => 'Löschvorgang...';

  @override
  String get dataUsage => 'Datennutzung';

  @override
  String get details => 'Details';

  @override
  String get rename => 'Umbenennen';

  @override
  String get changeIcon => 'Icon ändern';

  @override
  String get manageTags => 'Tags verwalten';

  @override
  String get copyIccid => 'ICCID kopieren';

  @override
  String get notificationProcessingError =>
      'Aktionen können nicht ausgeführt werden, während Benachrichtigungen verarbeitet werden';

  @override
  String get operationInProgressError =>
      'Vorgang wird ausgeführt, bitte warten';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID kopiert: $iccid';
  }

  @override
  String get operationRestricted => 'Vorgang eingeschränkt';

  @override
  String get notificationProcessingDownloadError =>
      'Benachrichtigungen werden noch verarbeitet. Bitte warten Sie bis zum Abschluss, bevor Sie neue Profile herunterladen.';

  @override
  String get operational => 'Operativ';

  @override
  String get test => 'Test';

  @override
  String get provisioning => 'Bereitstellung';

  @override
  String get profileDetails => 'Profildetails';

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
      'Informationen von der eUICC für diesen Profil-Slot.';

  @override
  String get enabled => 'Aktiviert';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get tagsManagedSeparately =>
      'Hinweis: Tags werden separat über das Menü \'Tags verwalten\' verwaltet.';

  @override
  String get changeProfileIcon => 'Profil-Icon ändern';

  @override
  String get selectFromGallery => 'Aus Galerie auswählen';

  @override
  String get nekokoOperatorIcon => 'Nekoko-Anbieter-Logo';

  @override
  String get iconFromEsim => 'Icon von der eSIM-Karte';

  @override
  String updateIconFailed(Object error) {
    return 'Icon-Update fehlgeschlagen: $error';
  }

  @override
  String get failedToReadImage => 'Bilddatei konnte nicht gelesen werden';

  @override
  String get failedToProcessImage => 'Bild konnte nicht verarbeitet werden';

  @override
  String get customIconSet => 'Benutzerdefiniertes Icon erfolgreich gesetzt';

  @override
  String get noMccMnc => 'Kein MCC/MNC für dieses Profil verfügbar';

  @override
  String get fetchingRemoteIcon => 'Remote-Icon wird abgerufen...';

  @override
  String get remoteIconSaved =>
      'Remote-Icon als benutzerdefiniertes Icon gespeichert';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'Abrufen des Remote-Icons fehlgeschlagen: $error';
  }

  @override
  String get noProfileIcon => 'Kein Profil-Icon verfügbar';

  @override
  String get profileIconSaved =>
      'Profil-Icon als benutzerdefiniertes Icon gespeichert';

  @override
  String get customIconRemoved => 'Benutzerdefiniertes Icon entfernt';

  @override
  String get failed => 'Fehlgeschlagen';

  @override
  String euiccError(Object action) {
    return 'Die eUICC hat beim Versuch, das Profil zu $action, einen Fehler zurückgegeben.';
  }

  @override
  String get dismiss => 'Verwerfen';

  @override
  String get dataPlan => 'Datenplan';

  @override
  String get used => 'genutzt';

  @override
  String get total => 'insgesamt';

  @override
  String expires(Object date) {
    return 'Läuft ab am: $date';
  }

  @override
  String get close => 'Schließen';

  @override
  String get server => 'Server';

  @override
  String get switchFailed => 'Wechsel fehlgeschlagen';

  @override
  String get deviceRefreshFailed => 'Geräteaktualisierung fehlgeschlagen';

  @override
  String get euiccOptions => 'eUICC-Optionen';

  @override
  String get euiccInfo => 'eUICC-Info';

  @override
  String get hideEid => 'EID ausblenden';

  @override
  String get showEid => 'EID anzeigen';

  @override
  String get copyEid => 'EID kopieren';

  @override
  String get eidCopied => 'EID in die Zwischenablage kopiert';

  @override
  String get connectRemotes => 'Remote-Geräte verbinden';

  @override
  String get configureRemotes => 'Remote-Geräte konfigurieren';

  @override
  String get connectingToRemoteReaders =>
      'Verbindung zu Remote-Lesern im Hintergrund...';

  @override
  String get noRemoteReadersFound => 'Keine Remote-Leser gefunden';

  @override
  String connectedRemoteReaders(Object count) {
    return '$count Remote-Leser verbunden';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'Verbindung zu Remote-Lesern fehlgeschlagen: $error';
  }

  @override
  String get remoteReaderPassword => 'Passwort für Remote-Leser';

  @override
  String get remoteReaderPasswordSubtitle =>
      'Dieses Remote-Lesegerät erfordert ein Passwort.';

  @override
  String get password => 'Passwort';

  @override
  String get deleteConnection => 'Verbindung löschen';

  @override
  String get connect => 'Verbinden';

  @override
  String get remoteReaderConnectionFailed =>
      'Remote-Lese-Verbindung fehlgeschlagen';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'Stellen Sie sicher, dass der Remote-Server läuft und erreichbar ist.\n\n$error';
  }

  @override
  String get connectReader =>
      'Verbinden Sie ein kompatibles Lesegerät, um zu beginnen.';

  @override
  String get connectReaderSubtitleBle =>
      'Sie verwenden ein Bluetooth-Kartenlesegerät? Schalten Sie es ein, halten Sie es in der Nähe und suchen Sie danach. Sie verwenden ein USB-Lesegerät? Legen Sie die Karte ein und schließen Sie es an.';

  @override
  String get connectReaderSubtitleCcid =>
      'Legen Sie Ihre eSIM-Karte in ein USB-Kartenlesegerät und schließen Sie es an.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Prüfen Sie, ob Ihr serielles Phoenix-Lesegerät angeschlossen ist, und aktivieren Sie es unter Einstellungen → Lesertypen.';

  @override
  String get connectReaderSubtitleDesktop =>
      'Prüfen Sie, ob Ihr CCID-Lesegerät angeschlossen ist. Sie verwenden ein serielles Phoenix-Lesegerät? Aktivieren Sie es unter Einstellungen → Lesertypen.';

  @override
  String get downloadExtension => 'Smartcard-Erweiterung herunterladen';

  @override
  String get downloadExtensionSubtitle =>
      'Die Erweiterung ist erforderlich, um in diesem Browser auf USB-CCID-Leser zuzugreifen.';

  @override
  String get cardUnsupported => 'Karte nicht unterstützt';

  @override
  String get cardUnsupportedSubtitle =>
      'Das ist möglicherweise eine gewöhnliche SIM-Karte, die keine eSIMs speichern kann, oder eine Karte, die dieses Lesegerät nicht nutzen kann. Falls eine andere App die Karte verwendet, schließen Sie diese und versuchen Sie es erneut.';

  @override
  String get omapiWelcome =>
      'Gute Nachricht — Ihr Gerät unterstützt OMAPI und ist höchstwahrscheinlich mit wechselbaren Karten kompatibel!';

  @override
  String get supportedDevices => 'Unterstützte Geräte';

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
  String get aboutAram => 'Über ARA-M';

  @override
  String get accessDenied => 'Zugriff verweigert';

  @override
  String get accessDeniedSubtitle =>
      'Der Hersteller der Karte legt fest, welche Apps sie verwalten dürfen, und diese App steht nicht auf der Liste. In einem externen Kartenlesegerät funktioniert die Karte eventuell trotzdem.';

  @override
  String get noCardDetectedSubtitle =>
      'Legen Sie Ihre eSIM-Karte ein und tippen Sie auf „Aktualisieren“.';

  @override
  String get noProfilesInstalled => 'Noch keine eSIMs auf dieser Karte';

  @override
  String get noProfilesInstalledSubtitle =>
      'Ihre Karte funktioniert. Fügen Sie die eSIM hinzu, die Sie von Ihrem Mobilfunkanbieter als QR-Code oder Aktivierungscode erhalten haben.';

  @override
  String get cardRefreshingTitle => 'Karte wird neu eingelesen';

  @override
  String get cardRefreshingMessage =>
      'Die Profilliste kann im Moment nicht geladen werden da die Karte aktuell umgeschalten wird. Bitte versuche es in ein paar Sekunden erneut.';

  @override
  String get useRemoteIcon => 'Remote-Icon verwenden';

  @override
  String get bleDisconnectedTitle => 'Bluetooth-Verbindung verloren';

  @override
  String get bleDisconnectedMessage =>
      'Die Verbindung zum Kartenlesegerät wurde unerwartet unterbrochen. Bitte stelle sicher, dass dieser sich in der Nähe befindet und eingeschalten ist.';

  @override
  String get cardStuckRefreshingMessage =>
      'Profilstatus wird gerade geändert – falls es hängen bleibt, die SIM-Karte manuell neu einstecken.';

  @override
  String get cardNeedsReplugTitle => 'SIM-Karte neu einstecken';

  @override
  String get cardNeedsReplugMessage =>
      'Die Karte kann derzeit nicht verwaltet werden. Nehmen Sie sie heraus, legen Sie sie wieder ein und versuchen Sie es erneut.';

  @override
  String get activationCodeTitle => 'Ihr Aktivierungscode';

  @override
  String get activationCodeSubtitle =>
      'Ihr Mobilfunkanbieter gibt Ihnen einen QR-Code oder einen Aktivierungscode. Verwenden Sie, was Sie haben.';

  @override
  String get fullActivationCodeLabel => 'Aktivierungscode';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'Aus Zwischenablage einfügen';

  @override
  String get selectFromGalleryTooltip => 'Aus Galerie auswählen';

  @override
  String get scanQrCodeTooltip => 'QR-Code scannen';

  @override
  String get smdpAddressLabel => 'SM-DP+-Adresse';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'Matching-ID';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'SM-DP+-OID';

  @override
  String get confirmationCodeLabel => 'Bestätigungscode';

  @override
  String get confirmationCodeHint => 'Geheimcode eingeben';

  @override
  String get continueButton => 'Weiter';

  @override
  String get invalidLpaClipboard =>
      'Der kopierte Text enthält keinen Aktivierungscode. Aktivierungscodes beginnen mit LPA:1\$.';

  @override
  String get invalidFqdnFormat =>
      'Geben Sie einen Servernamen ein, z. B. smdp.io';

  @override
  String get invalidMatchingIdChars => 'Ungültige Zeichen in der Matching-ID';

  @override
  String get invalidOidFormat => 'Ungültiges OID-Format (z. B. 1.2.840...)';

  @override
  String get activationCodeRequired =>
      'Geben Sie zuerst Ihren Aktivierungscode ein';

  @override
  String get invalidLpaFormatGeneric =>
      'Das ist kein eSIM-Aktivierungscode. Diese beginnen mit LPA:1\$.';

  @override
  String get smdpAddressRequired => 'SM-DP+-Adresse ist erforderlich';

  @override
  String get loadingNotifications => 'Benachrichtigungen werden geladen...';

  @override
  String get vowifi => 'WLAN-Telefonie';

  @override
  String get vowifiSubtitle => 'WLAN-Telefonie aktivieren (BETA)';

  @override
  String get vowifiDisclaimerTitle => 'Experimentelles VoWiFi aktivieren?';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi ist experimentell. Es kommuniziert direkt mit Ihrem Mobilfunkanbieter und funktioniert nur mit einem kompatiblen externen SIM-/eSIM-Leser, der rohe APDUs unterstützt. Die Kompatibilität von Anbietern und Lesern kann variieren.';

  @override
  String get vowifiAutoRenewTitle => 'Sitzungen automatisch verlängern';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Sitzungen mit weniger als 10 % Restzeit verlängern; bei Bedarf wird das Profil gewechselt und neu authentifiziert.';

  @override
  String get vowifiAutoRenewEnabled => 'Automatische Verlängerung aktiviert';

  @override
  String get vowifiAutoRenewDue => 'Verlängerung fällig (<10 % verbleibend)';

  @override
  String get processing => 'Wird verarbeitet...';

  @override
  String get analyzingImage => 'Bild wird analysiert...';

  @override
  String get noQrFoundInImage => 'Kein QR-Code im Bild gefunden';

  @override
  String get invalidAcInImage => 'Ungültiger Aktivierungscode im Bild gefunden';

  @override
  String get invalidAcFormatDetailed =>
      'Ungültiges Aktivierungscode-Format. Muss mit LPA:1\$ beginnen...';

  @override
  String get downloadProfileTitle => 'eSIM hinzufügen';

  @override
  String get connectingToEuicc => 'Verbindung zur Karte wird hergestellt...';

  @override
  String get gettingChallenge => 'Karte wird gelesen...';

  @override
  String get authenticatingWithSmdp => 'Ihr Anbieter wird kontaktiert...';

  @override
  String get verifyingSignatures => 'Identität des Anbieters wird geprüft...';

  @override
  String get retrievingMetadata => 'Ihre eSIM wird gesucht...';

  @override
  String get preparingDownload => 'Download wird vorbereitet...';

  @override
  String get preparingEuicc => 'Karte wird vorbereitet...';

  @override
  String get fetchingProfilePackage => 'eSIM wird heruntergeladen...';

  @override
  String installing(Object sent, Object total) {
    return 'Installation läuft. Lassen Sie die Karte verbunden.\n$sent / $total Bytes';
  }

  @override
  String get finalizing => 'Wird abgeschlossen...';

  @override
  String get profileInstalledSuccessfully => 'Profil erfolgreich installiert!';

  @override
  String get provider => 'Anbieter';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'Speicher';

  @override
  String get free => 'Frei';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'Zertifikate exportieren';

  @override
  String get euiccCert => 'eUICC-Zertifikat';

  @override
  String get eumCert => 'EUM-Zertifikat';

  @override
  String get enterConfirmationCode =>
      'Geben Sie den von Ihrem Anbieter geforderten Code ein';

  @override
  String get confirmationCodeRequired => 'Bestätigungscode ist erforderlich';

  @override
  String get download => 'Herunterladen';

  @override
  String get installationSuccessful => 'eSIM hinzugefügt';

  @override
  String get installationSuccessMessage =>
      'Sie ist auf Ihrer Karte. Schalten Sie sie ein, um sie zu nutzen.';

  @override
  String get consumed => 'Genutzt';

  @override
  String get enableProfileNow => 'Jetzt einschalten';

  @override
  String get done => 'Fertig';

  @override
  String get profileEnabledSuccessfully => 'Profil erfolgreich aktiviert';

  @override
  String get enterNewProfileName =>
      'Geben Sie einen neuen Namen für dieses Profil ein, um es leichter identifizieren zu können.';

  @override
  String get profileName => 'Profilname';

  @override
  String get profileNameHint => 'z. B. Dienstreise';

  @override
  String get profileRenamedSuccessfully => 'Profil erfolgreich umbenannt';

  @override
  String get downloadFailed => 'Die eSIM wurde nicht hinzugefügt';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get savedSuccessfully => 'Erfolgreich gespeichert';

  @override
  String get saveCertificate => 'Zertifikat speichern';

  @override
  String get searchingForReaders => 'Suche nach Lesegeräten...';

  @override
  String get initializationError => 'Initialisierungsfehler';

  @override
  String get noReadersFound => 'Keine Lesegeräte gefunden';

  @override
  String get noReadersFoundMessage =>
      'Schließen Sie ein kompatibles Lesegerät an oder scannen Sie nach BLE-Geräten, um Ihre eSIM-Profile zu verwalten.';

  @override
  String get scanBle => 'Nach BLE scannen';

  @override
  String get reminderDetails => 'Erinnerungsdetails';

  @override
  String get profileNotFound => 'Profil nicht gefunden';

  @override
  String get resending => 'Wird erneut gesendet...';

  @override
  String get noAddressInNotification =>
      'Keine Adresse in den Benachrichtigungsdaten';

  @override
  String get sentSuccessfully => 'Erfolgreich gesendet';

  @override
  String get sendFailed => 'Senden fehlgeschlagen';

  @override
  String get copiedCurl => 'cURL-Befehl in Zwischenablage kopiert';

  @override
  String get noAddressToExport => 'Keine Adresse zum Exportieren';

  @override
  String get noHistoryAvailable => 'Kein Verlauf verfügbar';

  @override
  String get searchByIccid => 'Nach ICCID suchen...';

  @override
  String get resendNotification => 'Benachrichtigung erneut senden';

  @override
  String get exportAsCurl => 'Als cURL exportieren';

  @override
  String get viewDetails => 'Details anzeigen';

  @override
  String get deleteEntry => 'Eintrag löschen';

  @override
  String activeReminders(int count) {
    return '$count aktive Erinnerungen';
  }

  @override
  String get noScheduledReminders => 'Keine geplanten Erinnerungen';

  @override
  String get remindersAppearWhen =>
      'Erinnerungen erscheinen, wenn Sie Datums-Tags zu Profilen hinzufügen.';

  @override
  String activeTagsCount(int count) {
    return '$count aktive Tags über alle Profile hinweg';
  }

  @override
  String get searchTagsOrProfiles => 'Tags oder Profile suchen...';

  @override
  String get noTagsFound => 'Keine Tags gefunden';

  @override
  String get addTagsFromProfileMenu =>
      'Fügen Sie Tags zu Ihren Profilen über das Profil-Bearbeitungsmenü hinzu, um sie hier zu sehen.';

  @override
  String get expired => 'Abgelaufen';

  @override
  String daysLeft(int count) {
    return 'Noch $count T.';
  }

  @override
  String hoursLeft(int count) {
    return 'Noch $count Std.';
  }

  @override
  String get expiresSoon => 'Läuft bald ab';

  @override
  String get soon => 'bald';

  @override
  String get activeTags => 'Aktive Tags';

  @override
  String get addNewTag => 'Neuen Tag hinzufügen';

  @override
  String get noTagsAssigned => 'Diesem Profil sind keine Tags zugewiesen';

  @override
  String get textTagHint => 'Text-Tag (z. B. Arbeit, Reise)';

  @override
  String get addDateExpiryTag => 'Datums-/Ablauf-Tag hinzufügen';

  @override
  String get addNoteOptional => 'Notiz hinzufügen (optional)';

  @override
  String get add => 'Hinzufügen';

  @override
  String get noteHint => 'z. B. Ablauf, 10GB usw.';

  @override
  String get invalidHexString => 'Ungültiger Hex-String';

  @override
  String get resetToDefaults => 'Auf Standard zurücksetzen';

  @override
  String get resetToDefaultsSuccess => 'Auf Standard zurückgesetzt';

  @override
  String get addAidHex => 'AID hinzufügen (Hex)';

  @override
  String get manageAutoNotif =>
      'Automatische Benachrichtigungsverarbeitung verwalten';

  @override
  String get automaticProcessing => 'AUTOMATISCHE VERARBEITUNG';

  @override
  String get notifProcessingInfo =>
      'Das Verarbeiten von Benachrichtigungen hilft bei der Synchronisation zwischen Ihrer eUICC und dem SM-DP+-Server (Anbieter). Das Entfernen gesendeter Benachrichtigungen hält Ihren Kartenspeicher sauber.';

  @override
  String get enabling => 'Aktivieren';

  @override
  String get afterEnabling => 'Nach dem Aktivieren des Profils';

  @override
  String get disabling => 'Deaktivieren';

  @override
  String get afterDisabling => 'Nach dem Deaktivieren des Profils';

  @override
  String get installation => 'Installation';

  @override
  String get afterDownload => 'Nach dem Profil-Download';

  @override
  String get deletion => 'Löschen';

  @override
  String get afterDeletion => 'Nach dem Löschen des Profils';

  @override
  String get autoSend => 'Auto-Senden';

  @override
  String get autoSendSubtitle => 'Automatisch an Server senden';

  @override
  String get autoRemove => 'Auto-Entfernen';

  @override
  String get autoRemoveSubtitle => 'Nach dem Senden von der Karte löschen';

  @override
  String get removeWithoutSending => 'Ohne Senden entfernen';

  @override
  String get removeWithoutSendingSubtitle =>
      'Mit Vorsicht verwenden: Server wird nicht benachrichtigt';

  @override
  String get permissionsActive => 'Berechtigungen aktiv';

  @override
  String get permissionsRequired => 'Berechtigungen erforderlich';

  @override
  String get appCanSendNotif => 'App kann Systembenachrichtungen senden';

  @override
  String get requiredForReminders => 'Erforderlich für Erinnerungsalarme';

  @override
  String get unsupportedPlatformCheck =>
      'Berechtigungsprüfung wird auf dieser Plattform nicht unterstützt. Bitte testen Sie manuell.';

  @override
  String get couldNotVerifyStatus =>
      'Status konnte nicht verifiziert werden. Bitte prüfen Sie die Einstellungen manuell.';

  @override
  String get testNotificationTitle => 'Test-Benachrichtigung';

  @override
  String get seconds => 'Sekunden';

  @override
  String get startTest => 'Test starten';

  @override
  String get sendingNotif => 'Wird gesendet...';

  @override
  String get hostIpLabel => 'Hostname / IP';

  @override
  String get portLabel => 'Port';

  @override
  String get passwordOptionalLabel => 'Passwort (optional)';

  @override
  String get configuredServers => 'Konfigurierte Server';

  @override
  String get secureHttps => 'Sicher (HTTPS)';

  @override
  String get insecureHttp => 'Unsicher (HTTP)';

  @override
  String get urlCopied => 'URL kopiert';

  @override
  String get serverAddedSuccessfully => 'Server erfolgreich hinzugefügt';

  @override
  String get authFailedCheckPassword =>
      'Authentifizierung fehlgeschlagen. Passwort prüfen.';

  @override
  String get addNewServer => 'Neuen Server hinzufügen';

  @override
  String get autoLoadRemotes => 'Remote-Geräte automatisch laden';

  @override
  String get autoLoadRemotesSubtitle =>
      'Beim App-Start automatisch mit konfigurierten Servern verbinden';

  @override
  String get getRemoCardGitHub => 'RemoCard von GitHub herunterladen';

  @override
  String get instructions => 'Anleitung:';

  @override
  String get instruction1 =>
      '1. Installieren Sie die RemoCard-App auf Ihren Android-Geräten.';

  @override
  String get instruction2 => '2. Starten Sie den Server in jeder RemoCard-App.';

  @override
  String get instruction3 => '3. Geben Sie die IP-Adressen hier ein.';

  @override
  String get instruction4 =>
      '4. Alle Remote-SIM-Slots erscheinen in der Geräteliste.';

  @override
  String get appLogsCopied => 'Protokolle in die Zwischenablage kopiert';

  @override
  String get aramInfoTitle => 'ARA-M-Informationen';

  @override
  String get aramInfoSubtitle => 'Details zum Access Rule Applet';

  @override
  String get whatIsAram => 'Was ist ARA-M?';

  @override
  String get aramDescription =>
      'Das Access Rule Applet (ARA-M) ist ein Mechanismus auf eUICCs (eSIMs) und SIM-Karten, der festlegt, welche Anwendungen Profile verwalten oder Low-Level-Operationen durchführen dürfen. Wenn der Hash der App nicht in der ARA-M-Erlaubnisliste der Karte enthalten ist, blockiert das Android-System den Zugriff, was zu einem Fehler \'Zugriff verweigert\' führt.';

  @override
  String get appCertHashes => 'App-Zertifikats-Hashes';

  @override
  String get aramHashInstruction =>
      'Um dieser App Zugriff zu gewähren, müssen Sie möglicherweise den folgenden SHA-1-Zertifikatshash zu den ARA-M-Regeln Ihrer Karte hinzufügen. Dieser Hash ist für das Zertifikat Ihres aktuellen App-Builds einzigartig.';

  @override
  String get aramSigningHistoryInstruction =>
      'Fügen Sie für die Kompatibilität mit verschiedenen Android-Versionen alle unten aufgeführten SHA-1-Zertifikats-Hashes zu den ARA-M-Regeln Ihrer Karte hinzu. Nach einem Wechsel des App-Signaturschlüssels können unterschiedliche Android-Versionen verschiedene Zertifikate aus dem verifizierten Signaturverlauf prüfen.';

  @override
  String get certSha1Hash => 'Zertifikats-SHA-1-Hash';

  @override
  String get unavailable => 'Nicht verfügbar';

  @override
  String get troubleshooting => 'Fehlerbehebung';

  @override
  String get troubleStep1 =>
      'Stellen Sie sicher, dass Sie das richtige Kartenlesegerät verwenden.';

  @override
  String get troubleStep2 =>
      'Wenn Sie eine physische Karte verwenden, prüfen Sie, ob es eine Testkarte oder eine Produktionskarte ist (Produktionskarten sperren oft ARA-M).';

  @override
  String get troubleStep3 =>
      'Die obigen Hashes hängen davon ab, ob Sie die Debug-, reguläre oder privilegierte (Magisk)-Version der App verwenden.';

  @override
  String get troubleStep4 =>
      'Erwägen Sie die Verwendung des privilegierten (Magisk)-Builds, der einige Android-API-Einschränkungen umgehen kann.';

  @override
  String get hashCopied => 'Hash in die Zwischenablage kopiert';

  @override
  String get aidCopied => 'AID in die Zwischenablage kopiert';

  @override
  String get lastSeen => 'Zuletzt gesehen';

  @override
  String get unknownProvider => 'Unbekannter Anbieter';

  @override
  String get unknownProfile => 'Unbekanntes Profil';

  @override
  String get tags => 'Etiketten';

  @override
  String get noTags => 'Keine Tags';

  @override
  String records(int count) {
    return '$count Datensätze';
  }

  @override
  String get bytes => 'Bytes';

  @override
  String get responseCode => 'Antwortcode';

  @override
  String get responseBody => 'Antwortkörper';

  @override
  String get type => 'Typ';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Profile',
      one: '1 Profil',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'ISD-R-AIDs';

  @override
  String get configureDefaultAids => 'Standard-Anwendungs-IDs konfigurieren';

  @override
  String get addAidHexHint => 'AID hinzufügen (Hex)';

  @override
  String get notificationProcessing => 'Benachrichtigungen';

  @override
  String get manageAutoNotification =>
      'Automatische Benachrichtigungsverarbeitung verwalten';

  @override
  String get notificationProcessingHelp =>
      'Das Verarbeiten von Benachrichtigungen hilft bei der Synchronisation zwischen Ihrer eUICC und dem SM-DP+-Server (Anbieter). Das Entfernen gesendeter Benachrichtigungen hält Ihren Kartenspeicher sauber.';

  @override
  String get notificationProcessingTimings => 'Verarbeitungszeitpunkte';

  @override
  String get notificationProcessingTimingsHelp =>
      'Legen Sie fest, wann die automatische Benachrichtigungsverarbeitung ausgeführt wird. Einige sicherheitskritische Zeitpunkte lassen sich nur bei aktiviertem Entwicklermodus deaktivieren.';

  @override
  String get afterEnablingProfile => 'Nach dem Aktivieren des Profils';

  @override
  String get afterDisablingProfile => 'Nach dem Deaktivieren des Profils';

  @override
  String get afterProfileDownload => 'Nach dem Profil-Download';

  @override
  String get afterProfileDeletion => 'Nach dem Löschen des Profils';

  @override
  String get initialLoad => 'Erstes Laden';

  @override
  String get processNotificationsOnInitialLoad =>
      'Benachrichtigungen verarbeiten, nachdem die Profile geladen wurden';

  @override
  String get afterSwitchingProfile => 'Nach dem Profilwechsel';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'Benachrichtigungen nach dem Aktivieren oder Deaktivieren eines Profils verarbeiten';

  @override
  String get beforeProfileDownload => 'Vor dem Profil-Download';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'Benachrichtigungen vor dem Start eines Profil-Downloads verarbeiten';

  @override
  String get afterProfileInstalled => 'Nach der Profilinstallation';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'Benachrichtigungen nach der Installation eines Profils verarbeiten';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'Benachrichtigungen nach dem Löschen eines Profils verarbeiten';

  @override
  String get developerModeRequiredToDisableTiming =>
      'Aktivieren Sie den Entwicklermodus, um diesen Zeitpunkt zu deaktivieren.';

  @override
  String get sendToServerAutomatically => 'Automatisch an Server senden';

  @override
  String get removeFromCardAfterSending =>
      'Nach dem Senden von der Karte löschen';

  @override
  String get removeWithoutSendingCaution =>
      'Mit Vorsicht verwenden: Server wird nicht benachrichtigt';

  @override
  String get reminderSettings => 'Erinnerungseinstellungen';

  @override
  String get appCanSendNotifications =>
      'App kann Systembenachrichtigungen senden';

  @override
  String get requiredForReminderAlerts => 'Erforderlich für Erinnerungsalarme';

  @override
  String get enable => 'Aktivieren';

  @override
  String get permissionCheckNotSupported =>
      'Berechtigungsprüfung wird auf dieser Plattform nicht unterstützt. Bitte testen Sie manuell.';

  @override
  String get testNotification => 'Test-Benachrichtigung';

  @override
  String get notificationsDisabledMessage =>
      'Benachrichtigungen sind deaktiviert. Bitte aktivieren Sie diese in den Systemeinstellungen, um Erinnerungen zu erhalten.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get applicationLogs => 'Anwendungsprotokolle';

  @override
  String get refreshReload => 'Aktualisieren/Neu laden';

  @override
  String get toggleAutoScroll => 'Auto-Scroll umschalten';

  @override
  String get refreshDevices => 'Geräte aktualisieren';

  @override
  String get scanBluetooth => 'Bluetooth scannen';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get downloadRemoCard => 'RemoCard herunterladen';

  @override
  String get remoCardAndroidApp => 'Android-App für Fernbedienungen';

  @override
  String get resentSuccessfully => 'Erfolgreich erneut gesendet';

  @override
  String get resendFailed => 'Erneutes Senden fehlgeschlagen';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'Seq';

  @override
  String get date => 'Datum';

  @override
  String errorWithDetails(String error) {
    return 'Fehler: $error';
  }

  @override
  String exportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get sasAccreditation => 'SAS-Akkreditierung';

  @override
  String get firmwareVersion => 'Firmware-Version';

  @override
  String get beeSimFirmwareAction => 'BeeSIM-Firmware aktualisieren';

  @override
  String get beeSimFirmwareTitle => 'BeeSIM-Firmware-Update';

  @override
  String get beeSimFirmwareWarning =>
      'Ein BeeSIM-Firmware-Update ist verfügbar. Halten Sie die Karte mit Strom versorgt, Bluetooth verbunden und die App geöffnet, bis der Vorgang abgeschlossen ist. Ein Abbruch des Updates kann die Karte vorübergehend unbrauchbar machen.';

  @override
  String get beeSimFirmwareConfirm => 'Firmware aktualisieren';

  @override
  String get platformSupport => 'PLATTFORMSUPPORT';

  @override
  String get rspVersion => 'RSP-Version';

  @override
  String get bppVersion => 'BPP-Version';

  @override
  String get gpVersion => 'GlobalPlatform-Version';

  @override
  String get certInfrastructure => 'ZERTIFIKATSINFRASTRUKTUR';

  @override
  String get configuredAddresses => 'KONFIGURIERTE ADRESSEN';

  @override
  String get defaultSmdpAddress => 'Standard-SM-DP+';

  @override
  String get rootDsAddress => 'Root-SM-DS';

  @override
  String get euiccSignCi => 'eUICC-Signatur-CI';

  @override
  String get euiccVerifyCi => 'eUICC-Verifizierungs-CI';

  @override
  String get none => 'Keine';

  @override
  String keysCount(int count) {
    return '$count Schlüssel';
  }

  @override
  String get state => 'Status';

  @override
  String get profileClass => 'Klasse';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'EUICC-SPEZIFIKATIONEN';

  @override
  String get sending => 'Wird gesendet...';

  @override
  String get failedToSaveTags => 'Speichern der Tags fehlgeschlagen';

  @override
  String get note => 'Notiz';

  @override
  String get notificationDetails => 'Benachrichtigungsdetails';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get status => 'Status';

  @override
  String get sent => 'Gesendet';

  @override
  String get pending => 'Ausstehend';

  @override
  String get notifTypeInstall => 'Installation';

  @override
  String get notifTypeDelete => 'Löschen';

  @override
  String get notifTypeEnable => 'Aktivieren';

  @override
  String get notifTypeDisable => 'Deaktivieren';

  @override
  String get notifTypeRpmEnable => 'RPM aktivieren';

  @override
  String get notifTypeRpmDisable => 'RPM deaktivieren';

  @override
  String get notifTypeRpmDelete => 'RPM löschen';

  @override
  String get notifTypeLoadRpm => 'RPM laden';

  @override
  String confirmDeleteNotification(int seq) {
    return 'Sind Sie sicher, dass Sie die Benachrichtigung #$seq löschen möchten?';
  }

  @override
  String get notificationRemoved => 'Benachrichtigung entfernt';

  @override
  String failedToRemove(String error) {
    return 'Entfernen fehlgeschlagen: $error';
  }

  @override
  String get curlCopied => 'cURL-Befehl in Zwischenablage extrahiert';

  @override
  String failedToGenerateCurl(String error) {
    return 'Erzeugen von cURL fehlgeschlagen: $error';
  }

  @override
  String get noNotificationAddress =>
      'Keine Benachrichtigungsadresse verfügbar';

  @override
  String get sendingNotification => 'Benachrichtigung wird gesendet...';

  @override
  String get notifSentSuccessfully => 'Benachrichtigung erfolgreich gesendet';

  @override
  String get failedToSendNotification =>
      'Senden der Benachrichtigung fehlgeschlagen';

  @override
  String errorSendingNotification(String error) {
    return 'Fehler beim Senden der Benachrichtigung: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count ausstehend';
  }

  @override
  String get currentReader => 'Aktuelles Lesegerät';

  @override
  String get errorLoadingNotifications =>
      'Fehler beim Laden der Benachrichtigungen';

  @override
  String get allCaughtUp => 'Alles auf dem neuesten Stand';

  @override
  String get sequence => 'Sequenz';

  @override
  String get operation => 'Vorgang';

  @override
  String get profileNameLabel => 'Profilname';

  @override
  String get failedToSend => 'Senden fehlgeschlagen';

  @override
  String get onCard => 'Auf Karte';

  @override
  String get sendNotification => 'Benachrichtigung senden';

  @override
  String get deleteNotification => 'Benachrichtigung löschen';

  @override
  String get noNotifications => 'Keine Benachrichtigungen';

  @override
  String get batchDownloadTitle => 'Batch-Download';

  @override
  String get batchDownloadHint =>
      'Mehrere LPA-Codes hier einfügen (einer pro Zeile, max. 20)';

  @override
  String foundLpaCodes(int count) {
    return '$count LPA-Codes gefunden';
  }

  @override
  String get startBatch => 'Batch starten';

  @override
  String get noLpaCodesFound => 'Keine gültigen LPA-Codes gefunden';

  @override
  String get insufficientSpaceStoppingBatch =>
      'Nicht genügend Speicherplatz. Batch-Download wird beendet.';

  @override
  String get exportCsv => 'Als CSV exportieren';

  @override
  String get exportedSuccessfully => 'Erfolgreich exportiert';

  @override
  String get exportResults => 'Ergebnisse exportieren';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'Bestätigungscode';

  @override
  String get size => 'Größe';

  @override
  String get message => 'Nachricht';

  @override
  String get remainingSpace => 'Verbleibender Speicherplatz';

  @override
  String get stopBatch => 'Stapel stoppen';

  @override
  String get stopping => 'Wird beendet...';

  @override
  String get remove => 'Entfernen';

  @override
  String get updateAvailable => 'Update verfügbar';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'Eine neue Version von $appName ist verfügbar (v$version b$build). Möchten Sie jetzt aktualisieren?';
  }

  @override
  String get updateAction => 'Aktualisieren';

  @override
  String get later => 'Später';

  @override
  String get changelog => 'Änderungsverlauf';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'Land';

  @override
  String get sortAscending => 'Aufsteigend';

  @override
  String get sortDescending => 'Absteigend';

  @override
  String get searchProfiles => 'Profile suchen...';

  @override
  String get noProfilesMatch => 'Keine Profile entsprechen deiner Suche.';

  @override
  String get sortDefault => 'Standard';

  @override
  String get sortNickname => 'Anzeigename';

  @override
  String get showProfileSearch => 'Profilsuche anzeigen';

  @override
  String get showProfileSearchSubtitle =>
      'Such- und Sortierleiste in Profilliste anzeigen';

  @override
  String get noReaderFound =>
      'Reader nicht gefunden. Bitte verbinde deinen eUICC Adapter.';

  @override
  String get readyToInstallProfile => 'Bereit zum Installieren des Profils.';

  @override
  String get downloadHere => 'Hier herunterladen';

  @override
  String get manage => 'Verwalten';

  @override
  String get buyCard => 'Karte';

  @override
  String get buyData => 'Daten';

  @override
  String get selectDevice => 'Gerät auswählen';

  @override
  String get selectReaderTitle => 'Karte wählen';

  @override
  String get authorizeSigning => 'Signieren autorisieren';

  @override
  String get signingDescription =>
      'Eine Website verlangt eine sichere Signatur von dieser eUICC.';

  @override
  String get smdpAddress => 'SM-DP+-Adresse';

  @override
  String get sign => 'Signieren';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Profile installiert',
      one: '1 Profil installiert',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'Geschätzte Download-Größe';

  @override
  String get phoneFormatInternationalOnly => 'nur E.164 Int\'l';

  @override
  String get phoneFormatInternationalAndMobile => 'Int. & Mobil';

  @override
  String get phoneFormatInternationalAndAll => 'Int. & National';

  @override
  String get phoneFormatOff => 'Deaktiviert';

  @override
  String get settings_item_unit_b => 'Bytes';

  @override
  String get settings_item_unit_kb => 'kB (1.000 Bytes)';

  @override
  String get settings_item_unit_kib => 'kiB (1.024 Bytes)';

  @override
  String get settings_item_unit_adaptive_si => 'B / KiB Adaptiv';

  @override
  String get settings_item_unit_adaptive_bi => 'B / KiB Adaptiv';

  @override
  String get insufficientStorageWarning =>
      'Unzureichender Speicherplatz für die Installation. Die Installation könnte fehlschlagen.';

  @override
  String get estimateProfileSize => 'Geschätzte Profilgröße';

  @override
  String get estimateProfileSizeSubtitle =>
      'Schätzung der Größe der Profil-Metadaten vor dem Download';

  @override
  String get customize => 'Anpassen';

  @override
  String get customizeDescription =>
      'Geben Sie einen neuen 6-stelligen Hex-Namen und ein Passwort für Ihren Writer an.';

  @override
  String get customizeSuccess =>
      'Writer angepasst. Bitte koppeln Sie das Gerät erneut.';

  @override
  String customizeFailed(String error) {
    return 'Writer konnte nicht angepasst werden: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle =>
      'Das Standardpasswort wird geändert';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'Dieses Gerät ist mit seinem Standardpasswort verbunden. Beim Umbenennen wird das Passwort auf $password gesetzt. Speichern Sie dieses Passwort, bevor Sie sich erneut verbinden.';
  }

  @override
  String get savedBleDevices => 'Zuvor verbundene BLE-Geräte';

  @override
  String get savedBleDevicesSubtitle =>
      'Auf diesem Gerät gespeicherte Gerätenamen und Passwörter anzeigen';

  @override
  String get savedBleDevicesDescription =>
      'Jeder Eintrag ist ein lokal gespeichertes NBLESim-Passwort. Standardpasswörter werden ebenfalls gespeichert.';

  @override
  String get noSavedBleDevices => 'Keine zuvor verbundenen BLE-Geräte.';

  @override
  String get deviceName => 'Gerätename';

  @override
  String get success => 'Abgeschlossen';

  @override
  String get devicePasswordHint => '6 Hex-Zeichen oder Passwort-String';

  @override
  String get sixHexChars => '6 Hex-Zeichen';

  @override
  String get database => 'Datenbank';

  @override
  String exportSuccess(String path) {
    return 'Datenbank wurde nach $path exportiert';
  }

  @override
  String get importDatabase => 'Datenbank importieren';

  @override
  String get importDatabaseSubtitle =>
      'Datensätze aus einer anderen Datenbankdatei zusammenführen';

  @override
  String get importDatabaseDialogTitle =>
      'Zu importierende Datenbankdatei auswählen';

  @override
  String get importDatabaseTitle => 'Datenbank importieren';

  @override
  String get importDatabaseContent =>
      'Dadurch werden Zeilen aus der ausgewählten Datenbank in Ihre aktuelle Datenbank übernommen. Vorhandene Zeilen mit denselben Schlüsseln werden überschrieben. Fortfahren?';

  @override
  String get import => 'Importieren';

  @override
  String get importSuccess => 'Datenbank erfolgreich importiert';

  @override
  String importFailed(String error) {
    return 'Datenbank konnte nicht importiert werden: $error';
  }

  @override
  String get resetDatabase => 'Datenbanken zurücksetzen';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle =>
      'Alle Anwendungsdaten löschen und neu starten';

  @override
  String get resetDatabaseTitle => 'Anwendungsdatenbank zurücksetzen';

  @override
  String get resetDatabaseContent =>
      'Alle lokal gespeicherten Daten, Konfigurationen und Logs werden jetzt gelöscht. Die Anwendung wird geschlossen. Möchtest du wirklich fortfahren?';

  @override
  String get deleteDatabase => 'Datenbank löschen';

  @override
  String resetFailed(String error) {
    return 'Fehler beim Zurücksetzen der Datenbank: $error';
  }

  @override
  String get deviceImei => 'Geräte-IMEI (TAC)';

  @override
  String get deviceImeiSubtitle => 'Für Profil-Downloads verwendet';

  @override
  String get editDeviceImei => 'Geräte-IMEI bearbeiten';

  @override
  String get editDeviceImeiInfo =>
      'Geben Sie einen 8-stelligen TAC oder eine 15-stellige IMEI ein. Standard-TAC: 35383741.';

  @override
  String get imeiDigits => 'IMEI (Zahlen)';

  @override
  String get importAction => 'Importieren';

  @override
  String get transferTitle => 'eSIM übertragen';

  @override
  String get transferAction => 'Auf dieses Gerät übertragen';

  @override
  String get transferCheckingEligibility => 'Berechtigung wird geprüft…';

  @override
  String get transferReadingSource => 'Quell-SIM wird gelesen…';

  @override
  String get transferContactingCarrier => 'Anbieter wird kontaktiert…';

  @override
  String get transferIneligibleReader =>
      'Dieses Profil kann mit diesem Leser nicht übertragen werden. Die Authentifizierung der Quell-SIM (EAP-AKA) ist hier nicht erreichbar.';

  @override
  String get transferNoEntitlement =>
      'Für dieses Profil wurde keine Übertragungskonfiguration des Anbieters gefunden. Sie können den Entitlement-Server manuell eingeben.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'Quellanbieter: $carrier';
  }

  @override
  String get transferConfirmTitle => 'Dieses Abonnement übertragen?';

  @override
  String get transferConfirmBody =>
      'Der Anbieter stellt dieses Abonnement erneut auf dieser eUICC aus. Das Quellprofil wird im Rahmen der Übertragung möglicherweise gelöscht.';

  @override
  String get transferStart => 'Übertragung starten';

  @override
  String get transferDownloadingProfile =>
      'Übertragenes Profil wird heruntergeladen…';

  @override
  String get transferDeleteSourceTitle => 'Quellprofil löschen';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'Der Anbieter verlangt, dass das Quellprofil $iccid vor der Aktivierung gelöscht wird. Jetzt löschen?';
  }

  @override
  String get transferDeleteSourceConfirm => 'Löschen und fortfahren';

  @override
  String get transferUserInputSubmit => 'Absenden';

  @override
  String get transferAccept => 'Annehmen';

  @override
  String get transferReject => 'Ablehnen';

  @override
  String get transferPendingActivation =>
      'Der Anbieter aktiviert dieses Abonnement noch. Es wird in Kürze abgeschlossen; Sie können dieses Fenster schließen und später erneut nachsehen.';

  @override
  String get transferDismissed => 'Der Anbieter hat die Übertragung abgelehnt.';

  @override
  String get transferDelayedDownload =>
      'Der Anbieter stellt das Profil in Kürze bereit. Geben Sie nach der Installation die installierte ICCID ein, um den Vorgang abzuschließen.';

  @override
  String get transferInstalledIccid => 'Installierte ICCID';

  @override
  String get transferSuccess => 'Übertragung abgeschlossen';

  @override
  String transferFailed(String error) {
    return 'Übertragung fehlgeschlagen: $error';
  }

  @override
  String get transferManualServerTitle => 'Entitlement-Server (erweitert)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'Quellprofil wird vorbereitet…';

  @override
  String get transferSwitchSourceTitle => 'Dieses Profil zuerst aktivieren?';

  @override
  String get transferSwitchSourceBody =>
      'Für die Übertragung muss dieses Profil zuerst aktiviert werden. Bei manchen Karten sperren die Zugriffsregeln eines Profils diese App, sobald es aktiv ist. Wechseln Sie in diesem Fall mit dem SIM-Toolkit zurück zum vorherigen Profil, um wieder Zugriff zu erhalten.';

  @override
  String get transferSwitchSourceConfirm => 'Aktivieren und fortfahren';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'Möglicherweise hat die App nach dem Aktivieren dieses Profils den Zugriff auf die Karte verloren, da dessen Zugriffsregeln diese App sperren können. Wechseln Sie mit dem SIM-Toolkit zurück zum vorherigen Profil und öffnen Sie die App erneut.\n\n$error';
  }

  @override
  String get transferClose => 'Schließen';

  @override
  String get transferContinue => 'Fortfahren';

  @override
  String get transferSmdsDiscovering => 'Profile werden über SM-DS gesucht…';

  @override
  String get transferSmdsNoProfiles =>
      'Über die SM-DS-Suche wurden keine ausstehenden Profile gefunden.';

  @override
  String get transferSelectProfile => 'Wählen Sie ein Profil zum Herunterladen';

  @override
  String get discoverProfiles =>
      'eSIMs suchen, die für diese Karte bereitliegen (SM-DS)';

  @override
  String get discoveringProfiles => 'Profile werden gesucht…';

  @override
  String get discoveryNoProfiles =>
      'Für diese Karte liegt keine eSIM bereit. Vielleicht haben Sie von Ihrem Anbieter stattdessen einen QR-Code oder einen Aktivierungscode erhalten.';

  @override
  String get transferSmdsServerTitle => 'SM-DS-Server';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId auf $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Bitte warten Sie, bis der aktuelle Vorgang abgeschlossen ist.';

  @override
  String get qrtrReaderTitle => 'Qualcomm-Modem (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Hardwarenahes Modemprotokoll von Qualcomm (erfordert Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'Durch die SELinux-Richtlinie dieser Firmware blockiert: Über ADB gestartetes Shizuku darf den Modembus nicht öffnen. Für QRTR muss Shizuku auf diesem Gerät mit Root gestartet werden.';

  @override
  String get voWifiCallHistory => 'Anrufliste';

  @override
  String get voWifiRefreshCallHistory => 'Anrufliste aktualisieren';

  @override
  String get voWifiKeypad => 'Ziffernblock';

  @override
  String get voWifiAllCalls => 'Alle Anrufe';

  @override
  String get voWifiMissed => 'Verpasst';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'Anrufliste konnte nicht geladen werden. Zum Wiederholen nach unten ziehen.';

  @override
  String get voWifiNoCallHistoryYet => 'Noch keine Anrufe';

  @override
  String get voWifiCompleted => 'Abgeschlossen';

  @override
  String get voWifiInCall => 'Im Gespräch';

  @override
  String get voWifiFailed => 'Fehlgeschlagen';

  @override
  String get voWifiDeclinedBusy => 'Abgelehnt / besetzt';

  @override
  String get voWifiNotAnswered => 'Nicht angenommen';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Unterbrochen · Endstatus unbekannt';

  @override
  String get voWifiConnecting => 'Verbindung wird hergestellt';

  @override
  String get voWifiIncoming => 'Eingehend';

  @override
  String get voWifiOutgoing => 'Ausgehend';

  @override
  String get voWifiUnknownCaller => 'Unbekannter Anrufer';

  @override
  String get voWifiDuration => 'Dauer';

  @override
  String get voWifiUseNumberInDialer => 'Nummer im Wählfeld verwenden';

  @override
  String get voWifiFilterMessages => 'Nachrichten filtern';

  @override
  String get voWifiAll => 'Alle';

  @override
  String get voWifiInbox => 'Eingang';

  @override
  String get voWifiSent => 'Gesendet';

  @override
  String get voWifiUnhideToSearch => 'Zum Suchen einblenden';

  @override
  String get voWifiSearch => 'Suchen';

  @override
  String get voWifiNewMessage => 'Neue Nachricht';

  @override
  String get voWifiMessages => 'Nachrichten';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'Nachrichten konnten nicht geladen werden. Zum Wiederholen nach unten ziehen.';

  @override
  String get voWifiNoConversations => 'Keine Unterhaltungen';

  @override
  String get voWifiNoReceivedMessagesYet =>
      'Noch keine empfangenen Nachrichten';

  @override
  String get voWifiNoSentMessagesYet => 'Noch keine gesendeten Nachrichten';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Verbinden Sie WLAN-Anrufe und lassen Sie die App im Vordergrund, um Anrufe und SMS zu empfangen.';

  @override
  String get voWifiMessageHidden => 'Nachricht ausgeblendet';

  @override
  String get voWifiYesterday => 'Gestern';

  @override
  String get voWifiConversations => 'Unterhaltungen';

  @override
  String get voWifiReply => 'Antworten';

  @override
  String get voWifiReceived => 'Empfangen';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Übermittelt, Zustellung unbestätigt';

  @override
  String get voWifiSubmitting => 'Wird übermittelt';

  @override
  String get voWifiRecents => 'Letzte';

  @override
  String get voWifiCall => 'Anrufen';

  @override
  String get voWifiDeleteDigit => 'Ziffer löschen';

  @override
  String get voWifiIdle => 'Inaktiv';

  @override
  String get voWifiCalling => 'Anruf läuft';

  @override
  String get voWifiRinging => 'Klingelt';

  @override
  String get voWifiIncomingCall => 'Eingehender Anruf';

  @override
  String get voWifiEndingCall => 'Anruf wird beendet';

  @override
  String get voWifiCallEnded => 'Anruf beendet';

  @override
  String get voWifiDeclined => 'Abgelehnt';

  @override
  String get voWifiBusy => 'Besetzt';

  @override
  String get voWifiSubmitted => 'Übermittelt';

  @override
  String get voWifiWiFiCalling => 'WLAN-Anrufe';

  @override
  String get voWifiDial => 'Wählen';

  @override
  String get voWifiBack => 'Zurück';

  @override
  String get voWifiConnectionSettings => 'Verbindungseinstellungen';

  @override
  String get voWifiConnectionOverview => 'Verbindungsübersicht';

  @override
  String get voWifiOverview => 'Übersicht';

  @override
  String get voWifiRecentCalls => 'Letzte Anrufe';

  @override
  String get voWifiIncomingOutgoingAndMissed =>
      'Eingehend, ausgehend und verpasst';

  @override
  String get voWifiGroupedBySIMAndNumber => 'Nach SIM und Nummer gruppiert';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'USB-CCID-Smartcard-Lesegerät';

  @override
  String get voWifiBluetoothSIMReader => 'Bluetooth-SIM-Lesegerät';

  @override
  String get voWifiMyNumber => 'Meine Nummer';

  @override
  String get voWifiCopied => 'Kopiert';

  @override
  String get voWifiCopyMyNumber => 'Meine Nummer kopieren';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'Der Netzbetreiber hat keine Telefonnummer übermittelt';

  @override
  String get voWifiConnectionDetails => 'Verbindungsdetails';

  @override
  String get voWifiStoppingWiFiCalling => 'WLAN-Anrufe werden beendet…';

  @override
  String get voWifiPleaseWait => 'Bitte warten…';

  @override
  String get voWifiStopWiFiCalling => 'WLAN-Anrufe beenden';

  @override
  String get voWifiConnect => 'Verbinden';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Netzbetreibereinstellungen werden von der aktiven SIM ermittelt';

  @override
  String get voWifiEPDGHostOptional => 'ePDG-Host (optional)';

  @override
  String get voWifiProxyURLOptional => 'Proxy-URL (optional)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 bezeichnet dieses iPhone, nicht Ihren Mac. Um einen Proxy auf Ihrem Mac zu nutzen, geben Sie dessen LAN-Adresse ein.';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (optional)';

  @override
  String get voWifiSipBridge => 'SIP-Brücke';

  @override
  String get voWifiSipBridgeDescription =>
      'Anrufe dieser SIM über Ihren eigenen SIP-Server tätigen und annehmen';

  @override
  String get voWifiSipServer => 'SIP-Server';

  @override
  String get voWifiSipTransport => 'Übertragung';

  @override
  String get voWifiSipUserName => 'Benutzername';

  @override
  String get voWifiSipAuthUserOptional => 'Authentifizierungsname (optional)';

  @override
  String get voWifiSipPassword => 'Passwort';

  @override
  String get voWifiSipForwardTo =>
      'Nebenstelle, die bei eingehenden Anrufen klingelt (optional)';

  @override
  String get voWifiSipAllowOutgoing => 'SIP-Server darf über diese SIM anrufen';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'Jeder, der über Ihren SIP-Server telefonieren kann, kann dann auf Kosten dieser SIM anrufen. Notrufe werden nicht unterstützt.';

  @override
  String get voWifiSipBridgeNote =>
      'Lassen Sie die App geöffnet und das Lesegerät verbunden. Der Bildschirm bleibt an, und iOS beendet die Brücke, wenn die App im Hintergrund ist. Der Gesprächston zwischen diesem iPhone und dem SIP-Server ist nicht verschlüsselt.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting =>
      'Verbindung zum SIP-Server wird hergestellt…';

  @override
  String get voWifiSipRegistered => 'Mit dem SIP-Server verbunden';

  @override
  String get voWifiSipCallBridged => 'Dieser Anruf läuft über Ihren SIP-Server';

  @override
  String get voWifiSipServerInvalid =>
      'SIP-Server muss ein Hostname oder Host:Port sein';

  @override
  String get voWifiSipUserNameInvalid =>
      'SIP-Benutzername fehlt oder ist ungültig';

  @override
  String get voWifiSipForwardToInvalid => 'Die SIP-Nebenstelle ist ungültig';

  @override
  String get voWifiSipCredentialsRefused =>
      'Der SIP-Server hat Benutzername oder Passwort abgelehnt';

  @override
  String get voWifiSipServerNotResolved =>
      'Der Name des SIP-Servers konnte nicht aufgelöst werden';

  @override
  String get voWifiSipCertificateNotTrusted =>
      'Das Zertifikat des SIP-Servers ist nicht vertrauenswürdig';

  @override
  String get voWifiSipServerDidNotAnswer =>
      'Der SIP-Server hat nicht geantwortet';

  @override
  String get voWifiSipCouldNotSavePassword =>
      'Das SIP-Passwort konnte nicht gespeichert werden';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Beenden Sie WLAN-Anrufe, bevor Sie Profile verwalten oder das Lesegerät wechseln.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Anrufe verwenden die Anrufanzeige des iPhone. SMS über das Lesegerät werden getrennt von Apple Nachrichten gespeichert. iOS kann eine inaktive Verbindung im Hintergrund oder bei gesperrtem Gerät anhalten. Beim Zurückkehren in den Vordergrund oder bei einem Netzwechsel wird die Verbindung geprüft und bei Bedarf neu aufgebaut; neue Anrufe und SMS warten so lange. Wenn Sie die App erzwungen beenden, endet die Sitzung. Verbinden Sie sich danach manuell neu.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => 'Telefonnummer';

  @override
  String get voWifiCountryCodeAndNumber => '+ Landesvorwahl und Nummer';

  @override
  String get voWifiHideKeyboard => 'Tastatur ausblenden';

  @override
  String get voWifiCalls => 'Anrufe';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Bereit für eingehende Anrufe · Annehmen/Ablehnen über das System';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'WLAN-Anrufe verbinden, um Anrufe zu empfangen';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'Anrufliste konnte auf diesem Gerät nicht gespeichert werden';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Eingehende, ausgehende und verpasste Anrufe';

  @override
  String get voWifiAllMessages => 'Alle Nachrichten';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'Ihre letzten Nachrichten über das Lesegerät erscheinen hier.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Auf diesem Gerät gespeichert. Bei übermittelten Nachrichten ist die Zustellung nicht bestätigt.';

  @override
  String get voWifiMessage => 'Nachricht';

  @override
  String get voWifiWriteAMessage => 'Nachricht schreiben…';

  @override
  String get voWifiSending => 'Wird gesendet…';

  @override
  String get voWifiSendSMS => 'SMS senden';

  @override
  String get voWifiTo => 'An';

  @override
  String get voWifiFrom => 'Von';

  @override
  String get voWifiAudioConnected => 'Audio verbunden';

  @override
  String get voWifiAnswer => 'Annehmen';

  @override
  String get voWifiDecline => 'Ablehnen';

  @override
  String get voWifiHangUp => 'Auflegen';

  @override
  String get voWifiReader => 'Lesegerät';

  @override
  String get voWifiReady => 'Bereit';

  @override
  String get voWifiComplete => 'abgeschlossen';

  @override
  String get voWifiFailed2 => 'fehlgeschlagen';

  @override
  String get voWifiInProgress => 'läuft';

  @override
  String get voWifiWaiting => 'wartet';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Verbindungsfortschritt der WLAN-Anrufe';

  @override
  String get voWifiCheckingConnection => 'Verbindung wird geprüft…';

  @override
  String get voWifiReadingTheActiveSIM => 'Aktive SIM wird gelesen…';

  @override
  String get voWifiPreparingEPDGNetworkPath =>
      'ePDG-Netzwerkpfad wird vorbereitet…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'Warten auf die erste ePDG-Antwort…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'Warten auf die Authentifizierung durch den Netzbetreiber…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Identitätsanfrage des Netzbetreibers wird beantwortet…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'SIM-AKA-Authentifizierung wird verarbeitet…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'Warten auf das Authentifizierungsergebnis des Netzbetreibers…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Authentifizierter Tunnel wird bestätigt…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Verschlüsselter Tunnel wird vorbereitet…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Verbindung zum ePDG des Netzbetreibers wird hergestellt…';

  @override
  String get voWifiRegisteringWithIMS => 'Registrierung bei IMS…';

  @override
  String get voWifiIMSRegistered => 'Bei IMS registriert';

  @override
  String get voWifiWaitingForIMSRegistration =>
      'Warten auf die IMS-Registrierung…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Verbindung unterbrochen; neuer Versuch…';

  @override
  String get voWifiConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'Sitzung beendet, während die App im Hintergrund war';

  @override
  String get voWifiDisconnected => 'Getrennt';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Bereit zum Verbinden mit der aktiven SIM';

  @override
  String get voWifiShowSensitiveInformation =>
      'Vertrauliche Informationen anzeigen';

  @override
  String get voWifiHideSensitiveInformation =>
      'Vertrauliche Informationen ausblenden';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'Die Aktion konnte nicht abgeschlossen werden. Versuchen Sie es erneut.';

  @override
  String get voWifiSpeaker => 'Lautsprecher';

  @override
  String get voWifiMute => 'Stumm';

  @override
  String get voWifiHideKeypad => 'Ziffernblock ausblenden';

  @override
  String get voWifiEndCall => 'Anruf beenden';

  @override
  String get voWifiDeleteRecords => 'Einträge löschen?';

  @override
  String get voWifiCancel => 'Abbrechen';

  @override
  String get voWifiDelete => 'Löschen';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'Einträge konnten nicht aktualisiert werden. Versuchen Sie es erneut.';

  @override
  String get voWifiDone => 'Fertig';

  @override
  String get voWifiEdit => 'Bearbeiten';

  @override
  String get voWifiDeselectAll => 'Auswahl aufheben';

  @override
  String get voWifiSelectAll => 'Alle auswählen';

  @override
  String get voWifiDeleteSelected => 'Ausgewählte löschen';

  @override
  String get voWifiRead => 'Gelesen';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'Die $count ausgewählten Einträge von diesem Gerät löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count Einträge ausgewählt';
  }

  @override
  String get voWifiIMEIMustContain15Digits =>
      'Die IMEI muss 15 Ziffern enthalten';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'Die IMEI muss 15 Ziffern und eine gültige Prüfziffer haben';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'Einstellungen für WLAN-Anrufe konnten nicht gespeichert werden';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'Das native Modul für WLAN-Anrufe ist in diesem Build nicht verfügbar';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit hat die Transaktion abgelehnt, da die App den VoIP-Hintergrundmodus benötigt.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Eine Sitzung für WLAN-Anrufe ist bereits aktiv';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'Dieses Lesegerät unterstützt keine WLAN-Anrufe';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Verbinden Sie dieses Lesegerät unter „Verwalten“, bevor Sie WLAN-Anrufe starten';

  @override
  String get voWifiTheSIMReaderDisconnected =>
      'Die Verbindung zum SIM-Lesegerät wurde getrennt';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'Die aktive SIM hat keine IMSI geliefert';

  @override
  String get voWifiWiFiCallingIsNotReady => 'WLAN-Anrufe sind nicht bereit';

  @override
  String get voWifiIMSMessagingIsNotRegistered =>
      'IMS-Nachrichten sind nicht registriert';

  @override
  String get voWifiSIMSessionChanged => 'SIM-Sitzung geändert';

  @override
  String get voWifiSIMSessionHasEnded => 'SIM-Sitzung beendet';

  @override
  String get voWifiSIMSessionWasCancelled => 'SIM-Sitzung wurde abgebrochen.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'Eingehende SMS konnte auf diesem Gerät nicht gespeichert werden';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'Zum Telefonieren ist die Mikrofonberechtigung erforderlich.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Öffnen Sie die App, um VoWiFi zu verbinden.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Beenden Sie die aktuelle VoWiFi-Sitzung, bevor Sie eine Verbindung herstellen.';

  @override
  String get voWifiConnectionCancelled => 'Verbindung abgebrochen.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'Das SIM-Lesegerät hat nicht innerhalb von 30 Sekunden geantwortet.';

  @override
  String get voWifiNewWiFiSMS => 'Neue SMS über WLAN';

  @override
  String get voWifiOpenToReadYourMessage =>
      'Öffnen Sie die App, um Ihre Nachricht zu lesen.';

  @override
  String get voWifiReaderInUse =>
      'WLAN-Anrufe verwenden das Lesegerät. Beenden Sie sie, bevor Sie Profile verwalten.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'Der aktuelle Verbindungsstatus konnte nicht bestätigt werden';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'SIM-Befehlslänge kann nicht korrigiert werden';

  @override
  String get voWifiIncompleteSIMResponse => 'Unvollständige SIM-Antwort';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Ungültiger SIM-Befehlsstapel';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Ungültige Größe des SIM-Befehlsstapels';

  @override
  String get voWifiInvalidSIMCommandEncoding =>
      'Ungültige Kodierung des SIM-Befehls';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Ungültige Antwort der WLAN-Anrufe';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'Ungültige Segmente der eingehenden SMS';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'SIM-Antwort überschreitet die Größenbegrenzung';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'Das SIM-Lesegerät hat sich nicht wieder verbunden. Bitte versuchen Sie es erneut.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'Die Verbindung zum SIM-Lesegerät wurde getrennt. Verbinden Sie es erneut und versuchen Sie WLAN-Anrufe noch einmal.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'Das native Modul hat einen Fehler gemeldet';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Zu viele Fortsetzungen der SIM-Antwort';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Unbekannter Rückruf der WLAN-Anrufe';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Sitzungen',
      one: '1 aktive Sitzung',
      zero: 'Keine aktiven Sitzungen',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'Alle trennen';

  @override
  String get voWifiNoActiveSessions => 'Keine aktiven VoWiFi-Sitzungen';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'Laden Sie eine SIM über die Geräteseite in VoWiFi.';

  @override
  String get voWifiLoadCurrentSim => 'Aktuelle SIM in VoWiFi laden';

  @override
  String get voWifiSessions => 'Sitzungen';

  @override
  String get voWifiMessagesSubtitle =>
      'Nachrichten dieser SIM mit Zustellmeldungen vom Netz.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'Keine Nachrichten für $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nummern',
      one: '1 Nummer',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'Dienst-SMS des Netzbetreibers';

  @override
  String get voWifiBinaryPayloadHidden => 'Binärinhalt ausgeblendet';

  @override
  String get voWifiTapSenderToReply =>
      'Zum Antworten auf einen Absender tippen';

  @override
  String get voWifiRecipient => 'Empfänger';

  @override
  String voWifiRecipientFormat(String example) {
    return 'Verwenden Sie die vollständige Nummer mit + und Landesvorwahl, z. B. $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'Geben Sie die vollständige Nummer mit + und Landesvorwahl ein, z. B. $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'Absendernummer auswählen';

  @override
  String get voWifiSelectSendingNumberHint => 'Telefonnummern stehen zuerst.';

  @override
  String get voWifiConnected => 'Verbunden';

  @override
  String get voWifiRegistered => 'Registriert';

  @override
  String get voWifiError => 'Fehler';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'Bereit für SMS über $reader · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'Nachricht vom Netz angenommen.';

  @override
  String get voWifiSubmissionFailed =>
      'Die Nachricht konnte nicht gesendet werden.';

  @override
  String get voWifiSubmitReportReceived =>
      'Übermittlungsbericht des Netzbetreibers erhalten.';

  @override
  String get voWifiUpdate => 'Aktualisierung';

  @override
  String get voWifiDeliveryUpdate => 'Zustellmeldung';

  @override
  String voWifiToRecipient(String number) {
    return 'An $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'SIM-Status $status';
  }

  @override
  String get adbBridgeTitle => 'Über den Computer verbinden';

  @override
  String get adbBridgeSubtitle =>
      'Zugriff auf die Karte über eine einmalige ADB-Sitzung – ohne Root, ohne Shizuku';

  @override
  String get adbBridgeDescription =>
      'Um einen Kanal zur Karte zu öffnen, ist ein Aufrufer nötig, dem das System vertraut. Das ist diese App nicht, der Shell-Benutzer aber schon, und ein Computer kann über ADB ein Hilfsprogramm als Shell starten.\n\nSchließen Sie das Telefon an, aktivieren Sie USB-Debugging, öffnen Sie die Verbindung, kopieren Sie den Befehl und führen Sie ihn auf dem Computer aus, solange der Timer läuft. Lassen Sie das Terminal geöffnet – beim Schließen endet die Sitzung. Verbinden Sie sich nach einem Neustart oder App-Update erneut.';

  @override
  String get adbBridgeStart => 'Verbindung starten';

  @override
  String get adbBridgeRestart => 'Verbindung erneut starten';

  @override
  String get adbBridgeDisconnect => 'Trennen';

  @override
  String get adbBridgeCopy => 'ADB-Befehl kopieren';

  @override
  String get adbBridgeCopied => 'Befehl kopiert';

  @override
  String get adbBridgeConnected => 'Verbunden';

  @override
  String get adbBridgeWaiting => 'Warten auf den Computer…';

  @override
  String get adbBridgeDisconnected => 'Nicht verbunden';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Führen Sie den Befehl innerhalb von $seconds s aus.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (Direktzugriff)';

  @override
  String get seHalReaderSubtitle =>
      'SIM-Karten und integrierte eSIMs über die Secure Element HAL (erfordert Shizuku)';

  @override
  String get seHalAdvancedSettings => 'Erweiterte SE-HAL-Einstellungen';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: Kanal 1 ausleihen';
  }

  @override
  String get seHalBorrowHint =>
      'Aus: Es wird ein neuer Kanal geöffnet. Nur einschalten, wenn auf Kanal 1 bereits ISD-R ausgewählt ist.';

  @override
  String get seHalBorrowTitle => 'Kanal 1 ausleihen?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'Nur einschalten, wenn auf Kanal 1 von SIM$slot gerade ISD-R ausgewählt ist; Befehle an eine andere Anwendung können unvorhersehbare Folgen haben. Schalten Sie dies nach einem Kartenwechsel wieder aus.';
  }

  @override
  String get seHalBorrowConfirm => 'Ausleihen';

  @override
  String get seHalDownloadTitle => 'SE HAL: experimenteller Download';

  @override
  String get seHalInstallWarning =>
      'Das Profil wird installiert, vorhandene bleiben erhalten. Verwenden Sie keine andere LPA und entfernen Sie die SIM nicht, bis der Vorgang abgeschlossen ist. Falls er fehlschlägt, prüfen Sie die Profilliste, bevor Sie den Aktivierungscode erneut verwenden.';

  @override
  String get seHalPreviewWarning =>
      'Die Vorschau kommuniziert mit dem Server und der Karte, installiert aber nichts; vor der Installation werden Sie erneut gefragt. Verwenden Sie währenddessen keine andere LPA.';

  @override
  String get seHalAcceptInstall => 'Installieren';

  @override
  String get seHalContinuePreview => 'Weiter zur Vorschau';

  @override
  String get seHalDownloadUnusedQr => 'Herunterladen (nur unbenutzter QR-Code)';

  @override
  String get seHalReturnToEnable =>
      'Zum Aktivieren zu den Profilen zurückkehren';

  @override
  String get seHalSwitchTitle => 'SE HAL: Profil aktivieren';

  @override
  String get seHalDisableTitle => 'SE HAL: Profil deaktivieren';

  @override
  String get seHalEnableWarning =>
      'Das derzeit aktive Profil wird deaktiviert, und die Verbindung kann kurz abbrechen. Ist das Ergebnis unklar, starten Sie das Gerät neu und prüfen Sie es, bevor Sie es erneut versuchen.';

  @override
  String get seHalDisableWarning =>
      'Anrufe und Daten über dieses Profil werden beendet. Ist das Ergebnis unklar, starten Sie das Gerät neu und prüfen Sie es, bevor Sie es erneut versuchen.';

  @override
  String get seHalAcceptSwitch => 'Aktivieren';

  @override
  String get seHalAcceptDisable => 'Deaktivieren';

  @override
  String get seHalStateChanged =>
      'Profilstatus geändert. Starten Sie das Gerät neu, falls die Verbindung nicht wiederhergestellt wird.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nDas Ergebnis ist unbekannt. Aktualisieren Sie, um den Profilstatus zu prüfen, bevor Sie es erneut versuchen.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: Die Installation konnte nicht bestätigt werden. Prüfen Sie die Profilliste, bevor Sie den Aktivierungscode erneut verwenden.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'Das Löschen konnte nicht bestätigt werden: $error\nAktualisieren Sie die Profilliste, um dies zu prüfen.';
  }

  @override
  String get pluginEsimCcRewards => 'eSIM.cc-Prämien';

  @override
  String get pluginEsimCcPortal => 'eSIM.cc-Portal';

  @override
  String get pluginEsimGgProfile => 'eSIM.gg-Profil';

  @override
  String get pluginEsimGgPortal => 'eSIM.gg-Portal';

  @override
  String get pluginEsimGgWelcome => 'Willkommen im eSIM.gg-Portal';

  @override
  String get pluginVisitWebsite => 'Website besuchen';

  @override
  String get omapiEuiccDetectedTitle => 'Diese eUICC verfügbar halten';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Wenn Sie diesen SIM-/eSIM-Slot in den Android-Systemeinstellungen deaktivieren, erkennt OMAPI ihn möglicherweise nicht mehr. Aktivieren oder wechseln Sie Profile stattdessen in dieser App. Ist der Slot bereits deaktiviert, aktivieren Sie ihn in den Systemeinstellungen wieder und aktualisieren Sie die Leserliste.';

  @override
  String get deleteNotificationHistoryEntry =>
      'Lokalen Verlaufseintrag löschen';

  @override
  String get sendErrorReport => 'Bericht senden';

  @override
  String get sendErrorReportTitle => 'Fehlerbericht senden?';

  @override
  String get sendErrorReportMessage =>
      'Der Fehler, Ihr Gerätemodell und das aktuelle Protokoll der App werden zur Prüfung an die Entwickler gesendet. Das Protokoll kann die EID Ihrer eSIM und die ICCIDs der Profile enthalten.';

  @override
  String errorReportSent(String reference) {
    return 'Bericht gesendet. Referenz: $reference';
  }

  @override
  String get errorReportFailed =>
      'Der Bericht konnte nicht gesendet werden. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get linklanPasswordHint =>
      '6-stelliges Kartenpasswort (Standard: die letzten sechs Ziffern der EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'Die SIM wurde beim Profilwechsel neu geladen, und das Ergebnis konnte nicht ausgelesen werden. Der Wechsel ist möglicherweise bereits erfolgt; aktualisieren Sie die Profilliste, bevor Sie es erneut versuchen.';

  @override
  String get scanQrCodeButton => 'QR-Code scannen';

  @override
  String get chooseQrPicture => 'Bild auswählen';

  @override
  String get pasteActivationCode => 'Code einfügen';

  @override
  String get enterServerDetails => 'Angaben manuell eingeben';

  @override
  String get notAnEsimCode =>
      'Dieser QR-Code gehört nicht zu einer eSIM. Suchen Sie den Code Ihres Mobilfunkanbieters.';

  @override
  String get clearServerOid => 'Server-ID entfernen';

  @override
  String get usePresetServer => 'Laut meinem Anbieter ist kein Code nötig';

  @override
  String usePresetServerSubtitle(String server) {
    return 'Auf $server, dem auf dieser Karte gespeicherten Server, nach einer eSIM suchen.';
  }

  @override
  String get restrictionsTitle => 'Einschränkungen dieses Anbieters';

  @override
  String get restrictionCannotDisable =>
      'Einmal eingeschaltet, kann diese eSIM nicht mehr ausgeschaltet werden. Sie können dann auf dieser Karte nicht zu einer anderen eSIM wechseln.';

  @override
  String get restrictionCannotDelete =>
      'Diese eSIM kann nicht von der Karte gelöscht werden.';

  @override
  String get restrictionsAccept =>
      'Ich verstehe das und möchte diese eSIM trotzdem';

  @override
  String get restrictionsAcceptFirst =>
      'Akzeptieren Sie zuerst die Einschränkungen des Anbieters';

  @override
  String get restrictionsNotAllowed =>
      'Diese eSIM hat Einschränkungen, die Ihre Karte diesem Anbieter nicht erlaubt. Sie kann daher nicht installiert werden. Bitten Sie Ihren Anbieter um eine eSIM ohne diese Einschränkungen.';

  @override
  String get serverIdentityMismatch =>
      'Der antwortende Server ist nicht der in Ihrem Aktivierungscode genannte. Es wurde nichts heruntergeladen. Klären Sie den Code mit Ihrem Anbieter.';

  @override
  String get downloadDeclined =>
      'Sie haben die Einschränkungen des Anbieters nicht akzeptiert, daher wurde die eSIM nicht hinzugefügt.';

  @override
  String get technicalDetails => 'Technische Details';

  @override
  String get copyDetails => 'Details kopieren';

  @override
  String get copiedToClipboardShort => 'Kopiert';

  @override
  String get errorCodeRefused =>
      'Ihr Anbieter hat diesen Code nicht akzeptiert. Er wurde möglicherweise bereits verwendet, ist abgelaufen oder falsch eingegeben. Bitten Sie Ihren Anbieter um einen neuen.';

  @override
  String get errorNothingWaiting =>
      'Auf diesem Server liegt keine eSIM für diese Karte bereit. Bitten Sie Ihren Anbieter um einen QR-Code oder einen Aktivierungscode.';

  @override
  String get errorWrongCard =>
      'Diese eSIM ist für eine andere Karte reserviert. Bitten Sie Ihren Anbieter, sie für diese Karte auszustellen.';

  @override
  String get errorConfirmationCodeWrong =>
      'Der Bestätigungscode ist falsch. Klären Sie ihn mit Ihrem Anbieter und versuchen Sie es erneut.';

  @override
  String get errorTooManyTries =>
      'Dieser Code wurde zu oft versucht und funktioniert nicht mehr. Bitten Sie Ihren Anbieter um einen neuen.';

  @override
  String get errorCodeExpired =>
      'Dieser Code ist abgelaufen. Bitten Sie Ihren Anbieter um einen neuen.';

  @override
  String get errorNotReleased =>
      'Ihr Anbieter hat diese eSIM noch nicht freigegeben. Versuchen Sie es später erneut oder wenden Sie sich an ihn.';

  @override
  String get errorCardNotAccepted =>
      'Ihr Anbieter akzeptiert diese Art von Karte nicht. Fragen Sie ihn, ob er herausnehmbare eSIM-Karten unterstützt.';

  @override
  String get errorProviderRefused =>
      'Der Server Ihres Anbieters hat die Anfrage abgelehnt. Versuchen Sie es später erneut oder wenden Sie sich an Ihren Anbieter.';

  @override
  String get errorProviderUnreachable =>
      'Der Server Ihres Anbieters ist nicht erreichbar. Prüfen Sie Ihre Internetverbindung und versuchen Sie es erneut.';

  @override
  String get errorCardFull =>
      'Auf der Karte ist nicht genug Speicherplatz. Löschen Sie eine eSIM, die Sie nicht mehr benötigen, und versuchen Sie es erneut.';

  @override
  String get errorAlreadyInstalled => 'Diese eSIM ist bereits auf der Karte.';

  @override
  String get errorInstallInterrupted =>
      'Die Installation wurde unterbrochen. Lassen Sie die Karte verbunden und versuchen Sie es erneut.';

  @override
  String get errorSomethingWrong =>
      'Etwas ist schiefgelaufen. Versuchen Sie es erneut.';

  @override
  String get networkCode => 'Netzcode';

  @override
  String get cardInformation => 'Karteninformationen';

  @override
  String get noCardReplugHint =>
      'Falls Sie die Karte gewechselt haben und sie nicht gefunden wird, ziehen Sie das Lesegerät ab und schließen Sie es wieder an.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, ein- oder ausschalten';
  }

  @override
  String get identifiersShowAll => 'Alle anzeigen';

  @override
  String get identifiersMask => 'Wie konfiguriert maskieren';

  @override
  String get identifiersHideAll => 'Alle ausblenden';

  @override
  String get redactionTitle => 'Schwärzung';

  @override
  String get redactionSubtitle =>
      'Festlegen, was die App auf dem Bildschirm zeigt';

  @override
  String get redactionIdentifiers => 'Kennungen';

  @override
  String redactionFirst(int count) {
    return 'Erste $count';
  }

  @override
  String redactionMiddle(int count) {
    return 'Mittlere $count';
  }

  @override
  String redactionLast(int count) {
    return 'Letzte $count';
  }

  @override
  String get redactionProfileContent => 'Profilinhalt';

  @override
  String get redactionFakeProfile => 'Falsches Profil';

  @override
  String get redactionUseFakeProfile => 'Falsches lokales Profil verwenden';

  @override
  String get redactionNone => 'Keine Schwärzung';

  @override
  String get redactionNickname => 'Spitzname';

  @override
  String get redactionPhoneNumbers => 'Telefonnummern schwärzen';

  @override
  String get redactionHideNickname => 'Spitznamen nicht anzeigen';

  @override
  String get redactionCarrier => 'Anbieter schwärzen';

  @override
  String get redactionCountryOnly => 'Nur Land anzeigen';

  @override
  String get redactionTags => 'Tags';

  @override
  String get redactionHideTags => 'Tags ausblenden';

  @override
  String get redactionIcon => 'Icon';

  @override
  String get redactionHideIcon => 'Icon ausblenden';

  @override
  String get redactionRandomIcon => 'Zufälliges Icon verwenden';

  @override
  String get cloudSubtitle =>
      'Helfen Sie, Kompatibilität und Größenvorhersage zu verbessern';

  @override
  String get cloudStatistics => 'Erfassung von Statistiken';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud erfasst anonymisierte Installationsstatistiken, um Profilgrößen und Kompatibilitätsprobleme besser vorherzusagen. Es werden nur Installationsdaten ohne persönliche Informationen erfasst. Ist dies ausgeschaltet, steht die Größenvorhersage nicht zur Verfügung.';

  @override
  String get cloudEnable => 'Nekoko Cloud aktivieren';

  @override
  String get cloudEnableSubtitle => 'Zur Verbesserung der Datenbank beitragen';

  @override
  String get cloudEstimateSize => 'Profilgröße schätzen';

  @override
  String get cloudEstimateSizeSubtitle =>
      'Speicherbedarf installierter Profile vorhersagen';

  @override
  String get clearIconCache => 'Icon-Cache leeren';

  @override
  String get clearIconCacheSubtitle =>
      'Alle zwischengespeicherten Anbieter-Icons entfernen';

  @override
  String get clearIconCacheConfirmation =>
      'Alle zwischengespeicherten Anbieter-Icons werden entfernt. Bei Bedarf werden sie erneut heruntergeladen.';

  @override
  String get clearAction => 'Leeren';

  @override
  String get iconCacheCleared => 'Icon-Cache geleert';

  @override
  String iconCacheClearFailed(String error) {
    return 'Icon-Cache konnte nicht geleert werden: $error';
  }

  @override
  String get notificationPermission => 'Benachrichtigungsberechtigung';

  @override
  String get defaultPasswordSaved => 'Standardpasswort gespeichert';

  @override
  String get databaseFileNotFound => 'Datenbankdatei nicht gefunden.';

  @override
  String get databaseFolderNotFound => 'Datenbankordner nicht gefunden.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'Datenbankordner konnte nicht geöffnet werden: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'Tags konnten nicht geladen werden: $error';
  }

  @override
  String get toggleTorch => 'Licht ein- oder ausschalten';

  @override
  String get resetToDefault => 'Auf Standard zurücksetzen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get deleteReminder => 'Erinnerung löschen';

  @override
  String get readerWebBluetooth => 'Über Ihren Browser';

  @override
  String get readerBluetooth => 'Kabelloses Kartenlesegerät';

  @override
  String get readerUsbConnect => 'USB-Lesegerät verbinden';

  @override
  String get readerUsbConnectSubtitle => 'Über Ihren Browser (SCRP-Lesegeräte)';

  @override
  String get readerExtensionSubtitle => 'Für andere USB-Kartenlesegeräte';

  @override
  String get readerRemoteSubtitle =>
      'Ein Kartenlesegerät an einem anderen Gerät';

  @override
  String get errorBluetoothLost =>
      'Das Bluetooth-Kartenlesegerät antwortet nicht. Schalten Sie es ein, halten Sie es in der Nähe und versuchen Sie es erneut.';

  @override
  String get copyAddress => 'Adresse kopieren';

  @override
  String get showOrHidePassword => 'Passwort ein- oder ausblenden';

  @override
  String get addAidTooltip => 'AID hinzufügen';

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
