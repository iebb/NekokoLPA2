// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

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
  String get addBluetoothReader => 'Aggiungi lettore Bluetooth';

  @override
  String get bluetoothSetupFailed =>
      'Impossibile configurare il lettore Bluetooth. Verifica che il Bluetooth sia attivo e che il lettore sia vicino, poi riprova.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get displaySettings => 'Impostazioni display';

  @override
  String get appearance => 'Aspetto';

  @override
  String get appearanceSubtitle =>
      'Personalizza tema, layout e preferenze di visualizzazione';

  @override
  String get darkMode => 'Modalità scura';

  @override
  String get themeStyle => 'Stile del tema';

  @override
  String get themeStyleSubtitle => 'Scegli tra stile personalizzato e MD3';

  @override
  String get customDesign => 'Stile Nekoko';

  @override
  String get stockMD3 => 'MD3 standard';

  @override
  String get waterfallLayout => 'Layout a cascata';

  @override
  String get waterfallLayoutSubtitle =>
      'Usa lo stile Masonry su schermi larghi';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Chiaro';

  @override
  String get dark => 'Scuro';

  @override
  String get language => 'Lingua';

  @override
  String get systemLanguage => 'Lingua di sistema';

  @override
  String get general => 'Generale';

  @override
  String get ui => 'Interfaccia';

  @override
  String get autoLoadProfiles => 'Carica automaticamente i profili';

  @override
  String get autoLoadProfilesSubtitle =>
      'Carica i profili quando è stato selezionato il lettore';

  @override
  String get loadProfileIcons => 'Icone profilo';

  @override
  String get loadProfileIconsSubtitle =>
      'Utilizza le icone dei profili da eUICC (può rallentare)';

  @override
  String get useNekokoIcons => 'Icone da Nekoko Cloud';

  @override
  String get useNekokoIconsSubtitle =>
      'Utilizza le icone operatore fornite da Nekoko Cloud';

  @override
  String get forceDeviceDropdown => 'Forza menu a tendina';

  @override
  String get forceDeviceDropdownSubtitle =>
      'Usa sempre il menu a tendina per i dispositivi';

  @override
  String get sizeDisplayUnit => 'Unità capacità';

  @override
  String get sizeDisplayUnitSubtitle =>
      'Formato visualizzazione capacità della memoria';

  @override
  String get phoneFormat => 'Formato numero di telefono';

  @override
  String get phoneFormatSubtitle =>
      'Formato di visualizzazione del numero di telefono';

  @override
  String get notifications => 'Notifiche';

  @override
  String get notificationSettings => 'Impostazioni notifiche';

  @override
  String get notificationSettingsSubtitle =>
      'Configura l\'elaborazione e la rimozione automatica';

  @override
  String get notificationHistory => 'Cronologia notifiche';

  @override
  String get notificationHistorySubtitle =>
      'Trova, gestisci e reinvia le notifiche inviate';

  @override
  String get tagsAndReminders => 'Tag e Promemoria';

  @override
  String get tagManager => 'Gestione Tag';

  @override
  String get tagManagerSubtitle => 'Crea e modifica i Tag dei profili';

  @override
  String get tagReminders => 'Promemoria Tag';

  @override
  String get tagRemindersSubtitle =>
      'Pianifica notifiche basate sulla data di scadenza dei Tag';

  @override
  String get manageTagsAndReminders => 'Gestisci Tag e Promemoria';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'Configura tag, permessi e avvisi di test';

  @override
  String get viewScheduledReminders => 'Visualizza promemoria pianificati';

  @override
  String get viewScheduledRemindersSubtitle =>
      'Gestisci le prossime notifiche basate sui tag';

  @override
  String get connectivity => 'Connettività';

  @override
  String get remoteReaders => 'Lettori remoti';

  @override
  String get remoteReadersSubtitle => 'Configura app companion RemoCard';

  @override
  String get enableBle => 'Connettore Bluetooth';

  @override
  String get enableBleSubtitle =>
      'Abilita la scansione e la connessione ai lettori Bluetooth';

  @override
  String get enableCcid => 'Connettore USB CCID';

  @override
  String get enableCcidSubtitle => 'Abilita i lettori di smart card USB (CCID)';

  @override
  String get enableOmapi => 'Connettore OMAPI';

  @override
  String get enableOmapiSubtitle =>
      'Abilita l\'accesso eUICC integrato tramite OMAPI';

  @override
  String get enableTmapi => 'Connettore Telephony API';

  @override
  String get enableTmapiSubtitle =>
      'Abilita l\'accesso privilegiato tramite Telephony API API';

  @override
  String get readerTypes => 'Tipi di Lettore';

  @override
  String get readerTypesSubtitle =>
      'Gestisci i tipi di lettori abilitati (CCID, Bluetooth, Remoto, ecc.)';

  @override
  String get enabledReaderTypes => 'Tipi di Lettore Abilitati';

  @override
  String get enabledReaderTypesSubtitle =>
      'Controlla quali tipi di lettori sono disponibili nell\'app';

  @override
  String get remoteReaderSettings => 'Impostazioni Lettori Remoti';

  @override
  String get remoteReaderSettingsSubtitle =>
      'Configura server e connessioni dei lettori remoti';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle =>
      'Lettori di smart card USB e dispositivi PC/SC';

  @override
  String get phoenixReaderTitle => 'Lettore seriale Phoenix';

  @override
  String get phoenixReaderSubtitle =>
      'Lettori RS-232 Phoenix/Smartmouse su una porta COM (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle =>
      'Lettori e scrittori di smart card Bluetooth LE';

  @override
  String get remoteReadersTitle => 'Lettori Remoti';

  @override
  String get remoteReadersConnectorSubtitle =>
      'Lettori di smart card remoti connessi alla rete';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'Slot per schede SIM integrati tramite Open Mobile API';

  @override
  String get tmapiReaderTitle => 'API Telephony';

  @override
  String get tmapiReaderSubtitle => 'eSIM integrata tramite Telephony API';

  @override
  String get remoteServerConfiguration => 'Configurazione Server Remoto';

  @override
  String get remoteServerConfigurationSubtitle =>
      'Gestisci server di lettori remoti e impostazioni di connessione';

  @override
  String get enableBrowser => 'Abilita Browser';

  @override
  String get enableBrowserSubtitle =>
      'Mostra schede del browser aggiuntive come Negozio, Acquisto o Aiuto';

  @override
  String get transport => 'Trasporto dati';

  @override
  String get disableRefreshFlags => 'Disabilita flag di aggiornamento';

  @override
  String get disableRefreshFlagsSubtitle =>
      'Questo non si applicherà ai lettori esterni';

  @override
  String get apduMaxSegmentSize => 'Segmentazione APDU';

  @override
  String get apduMaxSegmentSizeSubtitle =>
      'Dimensione massima dei dati per ogni blocco APDU';

  @override
  String get ensureSingleChannel => 'Garantisci un canale singolo';

  @override
  String get ensureSingleChannelSubtitle =>
      'Chiudi gli altri canali logici prima di aprirne uno nuovo';

  @override
  String get analytics => 'Analitica e servizio cloud';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle =>
      'Invia dati anonimi per migliorare le prestazioni del servizio';

  @override
  String get developer => 'Sviluppatore';

  @override
  String get developerMode => 'Modalità sviluppatore';

  @override
  String get developerModeSubtitle => 'Abilita funzionalità di debug avanzate';

  @override
  String get exportDatabase => 'Esporta database';

  @override
  String get exportDatabaseSubtitle => 'Crea un backup del database locale';

  @override
  String get openDatabaseFolder => 'Cartella database';

  @override
  String get openDatabaseFolderSubtitle =>
      'Apri la cartella contenente il file del database';

  @override
  String get decodeAsn1 => 'Decodifica Log ASN.1 (Lento)';

  @override
  String get decodeAsn1Subtitle => 'Impatta pesantemente sulle prestazioni';

  @override
  String get viewAppLogs => 'Visualizza Log App';

  @override
  String get viewAppLogsSubtitle =>
      'Visualizza i log raccolti dall\'applicazione ';

  @override
  String get about => 'Informazioni';

  @override
  String get version => 'Versione';

  @override
  String get build => 'Build';

  @override
  String get checkUpdates => 'Controlla aggiornamenti';

  @override
  String get checkUpdatesSubtitle =>
      'Controlla automaticamente le nuove versioni all\'avvio';

  @override
  String get licenses => 'Licenze open source';

  @override
  String get licensesSubtitle =>
      'Informazioni sulle licenze delle librerie open source utilizzate';

  @override
  String get noUpdatesFound => 'Nessun aggiornamento trovato';

  @override
  String get profilesTitle => 'Profili';

  @override
  String get switchEstkSlot => 'Cambia Slot eSTK';

  @override
  String get notificationsButton => 'Notifiche';

  @override
  String get downloadProfile => 'Aggiungi una eSIM';

  @override
  String get reconnect => 'Riconnetti';

  @override
  String get bluetoothNotConnected => 'Bluetooth non connesso';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Assicurati che il Bluetooth sia attivo e il dispositivo sia vicino. Tocca Connetti per iniziare.';

  @override
  String get bluetoothConnectionFailed => 'Connessione Bluetooth Fallita';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'Impossibile connettersi al dispositivo Bluetooth.\n\n$error';
  }

  @override
  String get removeDevice => 'Rimuovi Dispositivo';

  @override
  String get retryConnection => 'Connetti';

  @override
  String get remoteConnectionFailed => 'Connessione Lettore Remoto Fallita';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'Assicurati che il server remoto sia attivo e raggiungibile.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout => 'Operazione Bluetooth scaduta. Riprova.';

  @override
  String get errorOmapiSecurity =>
      'L\'accesso alla scheda è stato rifiutato. La scheda potrebbe non consentire a questa app di gestirla.';

  @override
  String get errorApplicationNotFound =>
      'Questa non sembra una scheda eSIM. Le normali schede SIM non possono contenere eSIM.';

  @override
  String get changeSettings => 'Cambia impostazioni';

  @override
  String get connectCompatibleReader => 'Collega la tua scheda eSIM';

  @override
  String get connectReaderMessageBle =>
      'Puoi anche cercare dispositivi Bluetooth compatibili se hai una eUICC abilitata al Bluetooth.';

  @override
  String get connectReaderMessageNoBle =>
      'Assicurati che il tuo lettore CCID sia collegato al computer.';

  @override
  String get downloadSmartCardExtension => 'Scarica estensione Smart Card';

  @override
  String get smartCardExtensionMessage =>
      'L\'estensione è necessaria per gestire i lettori USB CCID tramite browser.';

  @override
  String get scanForBluetooth => 'Scansione Bluetooth';

  @override
  String get connectRemote => 'Connetti in remoto';

  @override
  String get noCardDetected => 'Nessuna scheda rilevata';

  @override
  String get noCardDetectedMessage =>
      'Nessuna eUICC supportata o attiva in questo slot.';

  @override
  String get noDataLoaded => 'Non connesso';

  @override
  String get loadProfiles => 'Connetti';

  @override
  String get disconnect => 'Disconnetti';

  @override
  String get disconnecting => 'Disconnessione...';

  @override
  String get profilesEmpty => 'Nessun profilo';

  @override
  String get profilesEmptyMessage =>
      'Questa scheda eUICC non contiene profili installati.';

  @override
  String get renameProfile => 'Rinomina Profilo';

  @override
  String get nickname => 'Nome profilo';

  @override
  String get enterProfileNickname => 'Inserisci nome profilo';

  @override
  String get profileNicknameNote =>
      'Nota: I Tag sono gestiti separatamente tramite il menu \'Gestisci Tag\'.';

  @override
  String get useProfileIcon => 'Icona profilo';

  @override
  String get useProfileIconSubtitle => 'Usa l\'icona predefinita della eSIM';

  @override
  String get removeCustomIcon => 'Rimuovi icona personalizzata';

  @override
  String get noRemoteIcon =>
      'Nessuna icona sul cloud disponibile per questo operatore';

  @override
  String get cancel => 'Annulla';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get initializing => 'Inizializzazione...';

  @override
  String get refreshingProfiles => 'Aggiornamento profili...';

  @override
  String get retrievingEid => 'Recupero EID e Info...';

  @override
  String get updatingProfile => 'Aggiornamento profilo...';

  @override
  String get manageIsdR => 'Gestione AID ISD-R';

  @override
  String get manageIsdRSubtitle =>
      'Configura gli Application ID predefiniti per eUICC';

  @override
  String get transportFailed => 'Errore di trasporto';

  @override
  String get remoteTransportFailedMessage =>
      'Connesso al server, ma l\'invio del comando è fallito. Il dispositivo remoto potrebbe essere occupato o disconnesso dalla scheda. Riprovare?';

  @override
  String get retry => 'Riprova';

  @override
  String get scanningForReaders => 'Ricerca lettori...';

  @override
  String get switchedEstkSlot => 'Slot eSTK aggiornato';

  @override
  String get scanningForUnresponsiveDevices => 'Ricontrollo dispositivi...';

  @override
  String get resettingConnection => 'Ripristino connessione...';

  @override
  String get connectingToReader => 'Connessione al lettore...';

  @override
  String get waitingForBluetooth => 'In attesa che il Bluetooth si attivi...';

  @override
  String get connectingOverBluetooth => 'Connessione tramite Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Connessione tramite Bluetooth (tentativo $attempt di $total)...';
  }

  @override
  String get discoveringReaderServices => 'Ricerca dei servizi del lettore...';

  @override
  String get settingUpBluetoothLink =>
      'Configurazione del collegamento Bluetooth...';

  @override
  String get authenticatingWithReader => 'Autenticazione con il lettore...';

  @override
  String get initializingReader => 'Inizializzazione del lettore...';

  @override
  String get switchingReaderToEuiccMode =>
      'Passaggio del lettore alla modalità eUICC...';

  @override
  String get waitingForReaderRestart => 'In attesa del riavvio del lettore...';

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get retrievingProfiles => 'Recupero profili...';

  @override
  String get savingProfileMetadata => 'Salvataggio metadati profilo...';

  @override
  String get enablingProfile => 'Abilitazione profilo...';

  @override
  String get disablingProfile => 'Disabilitazione profilo...';

  @override
  String get deleteProfile => 'Elimina profilo';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'Vuoi davvero eliminare il profilo $profileName?\nL\'azione non può essere annullata. La maggior parte dei codici QR funziona una sola volta, quindi potrebbe servirti un nuovo codice dal tuo operatore.';
  }

  @override
  String get deletingProfile => 'Eliminazione profilo...';

  @override
  String get deleting => 'Eliminazione...';

  @override
  String get dataUsage => 'Utilizzo dati';

  @override
  String get details => 'Dettagli';

  @override
  String get rename => 'Rinomina';

  @override
  String get changeIcon => 'Cambia icona';

  @override
  String get manageTags => 'Gestisci Tag';

  @override
  String get copyIccid => 'Copia ICCID';

  @override
  String get notificationProcessingError =>
      'Impossibile eseguire operazioni durante l\'elaborazione delle notifiche';

  @override
  String get operationInProgressError => 'Operazione in corso, attendi';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID copiato: $iccid';
  }

  @override
  String get operationRestricted => 'Operazione limitata';

  @override
  String get notificationProcessingDownloadError =>
      'Le notifiche sono ancora in fase di elaborazione. Attendi il completamento prima di scaricare nuovi profili.';

  @override
  String get operational => 'Operativo';

  @override
  String get test => 'Test';

  @override
  String get provisioning => 'Provisioning';

  @override
  String get profileDetails => 'Dettagli profilo';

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
      'Informazioni dalla eUICC per questo slot profilo.';

  @override
  String get enabled => 'Abilitato';

  @override
  String get disabled => 'Disabilitato';

  @override
  String get tagsManagedSeparately =>
      'Nota: I tag sono gestiti separatamente tramite il menu \'Gestisci Tag\'.';

  @override
  String get changeProfileIcon => 'Cambia icona profilo';

  @override
  String get selectFromGallery => 'Seleziona dalla galleria';

  @override
  String get nekokoOperatorIcon => 'Icona operatore da Nekoko Cloud';

  @override
  String get iconFromEsim => 'Icona dalla scheda eSIM';

  @override
  String updateIconFailed(Object error) {
    return 'Impossibile aggiornare l\'icona: $error';
  }

  @override
  String get failedToReadImage => 'Impossibile leggere il file dell\'immagine';

  @override
  String get failedToProcessImage => 'Impossibile elaborare l\'immagine';

  @override
  String get customIconSet => 'Icona personalizzata impostata con successo';

  @override
  String get noMccMnc => 'Nessun MCC/MNC disponibile per questo profilo';

  @override
  String get fetchingRemoteIcon => 'Recupero icona da Nekoko Cloud...';

  @override
  String get remoteIconSaved =>
      'Icona da Nekoko Cloud salvata come icona personalizzata';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'Impossibile utilizzare l\'icona da Nekoko Cloud: $error';
  }

  @override
  String get noProfileIcon => 'Nessuna icona profilo disponibile';

  @override
  String get profileIconSaved =>
      'Icona profilo salvata come icona personalizzata';

  @override
  String get customIconRemoved => 'Icona personalizzata è stata rimossa';

  @override
  String get failed => 'Fallito';

  @override
  String euiccError(Object action) {
    return 'La eUICC ha restituito un errore durante il tentativo di $action il profilo.';
  }

  @override
  String get dismiss => 'Chiudi';

  @override
  String get dataPlan => 'Piano dati';

  @override
  String get used => 'usati';

  @override
  String get total => 'totali';

  @override
  String expires(Object date) {
    return 'Scadenza: $date';
  }

  @override
  String get close => 'Chiudi';

  @override
  String get server => 'Server';

  @override
  String get switchFailed => 'Cambio fallito';

  @override
  String get deviceRefreshFailed => 'Aggiornamento dispositivo fallito';

  @override
  String get euiccOptions => 'Opzioni eUICC';

  @override
  String get euiccInfo => 'Info eUICC';

  @override
  String get hideEid => 'Nascondi EID';

  @override
  String get showEid => 'Mostra EID';

  @override
  String get copyEid => 'Copia EID';

  @override
  String get eidCopied => 'EID copiato negli appunti';

  @override
  String get connectRemotes => 'Connetti lettore remoto';

  @override
  String get configureRemotes => 'Configura lettore remoto';

  @override
  String get connectingToRemoteReaders =>
      'Connessione ai lettori remoti in background...';

  @override
  String get noRemoteReadersFound => 'Nessun lettore remoto trovato';

  @override
  String connectedRemoteReaders(Object count) {
    return 'Connesso a $count lettori remoti';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'Impossibile connettersi al lettore remoto: $error';
  }

  @override
  String get remoteReaderPassword => 'Password lettore remoto';

  @override
  String get remoteReaderPasswordSubtitle =>
      'Questo lettore remoto richiede una password.';

  @override
  String get password => 'Password';

  @override
  String get deleteConnection => 'Elimina connessione';

  @override
  String get connect => 'Connetti';

  @override
  String get remoteReaderConnectionFailed =>
      'Connessione lettore remoto fallita';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'Assicurati che il server remoto sia attivo e accessibile.\n\n$error';
  }

  @override
  String get connectReader => 'Connetti un lettore compatibile per iniziare.';

  @override
  String get connectReaderSubtitleBle =>
      'Usi un lettore di schede Bluetooth? Accendilo, tienilo vicino e avvia la ricerca. Usi un lettore USB? Inserisci la scheda e collegalo.';

  @override
  String get connectReaderSubtitleCcid =>
      'Inserisci la scheda eSIM in un lettore di schede USB, poi collega il lettore.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Verifica che il lettore Phoenix (seriale) sia collegato e attivalo in Impostazioni → Tipi di Lettore.';

  @override
  String get connectReaderSubtitleDesktop =>
      'Verifica che il lettore CCID sia collegato. Usi un lettore seriale Phoenix? Attivalo in Impostazioni → Tipi di Lettore.';

  @override
  String get downloadExtension => 'Scarica Estensione Smart Card';

  @override
  String get downloadExtensionSubtitle =>
      'L\'estensione è richiesta per accedere ai lettori USB CCID in questo browser.';

  @override
  String get cardUnsupported => 'Scheda non supportata';

  @override
  String get cardUnsupportedSubtitle =>
      'Potrebbe essere una normale scheda SIM, che non può contenere eSIM, oppure una scheda che questo lettore non può usare. Se un\'altra app sta usando la scheda, chiudila e riprova.';

  @override
  String get omapiWelcome =>
      'Una buona notizia — il tuo dispositivo supporta OMAPI ed è molto probabilmente compatibile con le schede rimovibili!';

  @override
  String get supportedDevices => 'Dispositivi supportati';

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
  String get aboutAram => 'Informazioni su ARA-M';

  @override
  String get accessDenied => 'Accesso negato';

  @override
  String get accessDeniedSubtitle =>
      'Il produttore della scheda decide quali app possono gestirla e questa app non è nell\'elenco. La scheda potrebbe comunque funzionare in un lettore esterno.';

  @override
  String get noCardDetectedSubtitle =>
      'Inserisci la scheda eSIM, poi tocca Aggiorna.';

  @override
  String get noProfilesInstalled => 'Ancora nessuna eSIM su questa scheda';

  @override
  String get noProfilesInstalledSubtitle =>
      'La scheda funziona. Aggiungi la eSIM che il tuo operatore ti ha fornito come codice QR o codice di attivazione.';

  @override
  String get cardRefreshingTitle => 'Aggiornamento della carta in corso';

  @override
  String get cardRefreshingMessage =>
      'La carta sta aggiornando il proprio stato. Al momento non è possibile recuperare l\'elenco dei profili. Attendi qualche secondo e riprova.';

  @override
  String get useRemoteIcon => 'Usa icona remota';

  @override
  String get bleDisconnectedTitle => 'Connessione Bluetooth persa';

  @override
  String get bleDisconnectedMessage =>
      'La connessione al lettore di carte è stata persa improvvisamente. Assicurati che sia nelle vicinanze e acceso.';

  @override
  String get cardStuckRefreshingMessage =>
      'Cambio di stato del profilo in corso: se si blocca, prova a reinserire manualmente la SIM.';

  @override
  String get cardNeedsReplugTitle => 'Reinserisci la SIM';

  @override
  String get cardNeedsReplugMessage =>
      'Al momento la scheda non può essere gestita. Estraila, reinseriscila e riprova.';

  @override
  String get activationCodeTitle => 'Il tuo codice di attivazione';

  @override
  String get activationCodeSubtitle =>
      'Il tuo operatore ti fornisce un codice QR o un codice di attivazione. Usa quello che hai.';

  @override
  String get fullActivationCodeLabel => 'Codice di attivazione';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'Incolla dagli appunti';

  @override
  String get selectFromGalleryTooltip => 'Seleziona dalla galleria';

  @override
  String get scanQrCodeTooltip => 'Scansiona codice QR';

  @override
  String get smdpAddressLabel => 'Indirizzo SM-DP+';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'ID corrispondenza';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'OID SM-DP+';

  @override
  String get confirmationCodeLabel => 'Codice di conferma';

  @override
  String get confirmationCodeHint => 'Inserisci codice di conferma';

  @override
  String get continueButton => 'Continua';

  @override
  String get invalidLpaClipboard =>
      'Il testo copiato non contiene un codice di attivazione. I codici di attivazione iniziano con LPA:1\$.';

  @override
  String get invalidFqdnFormat =>
      'Inserisci il nome di un server, ad esempio smdp.io';

  @override
  String get invalidMatchingIdChars =>
      'Caratteri non validi nell\'ID corrispondenza';

  @override
  String get invalidOidFormat => 'Formato OID non valido (es. 1.2.840...)';

  @override
  String get activationCodeRequired =>
      'Inserisci prima il codice di attivazione';

  @override
  String get invalidLpaFormatGeneric =>
      'Questo non è un codice di attivazione eSIM. Iniziano con LPA:1\$.';

  @override
  String get smdpAddressRequired => 'L\'indirizzo SM-DP+ è richiesto';

  @override
  String get loadingNotifications => 'Caricamento notifiche...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle =>
      'Sperimentale; richiede un lettore esterno compatibile';

  @override
  String get vowifiDisclaimerTitle => 'Abilitare il VoWiFi sperimentale?';

  @override
  String get vowifiDisclaimerBody =>
      'Il VoWiFi è sperimentale. Comunica direttamente con il tuo operatore di rete mobile e funziona solo con un lettore SIM/eSIM esterno compatibile che supporti le APDU grezze. La compatibilità con operatori e lettori può variare.';

  @override
  String get vowifiAutoRenewTitle => 'Rinnova automaticamente le sessioni';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Rinnova le sessioni con meno del 10% di tempo residuo, cambiando profilo e autenticandosi quando serve.';

  @override
  String get vowifiAutoRenewEnabled => 'Rinnovo automatico attivo';

  @override
  String get vowifiAutoRenewDue => 'Rinnovo necessario (<10% rimanente)';

  @override
  String get processing => 'Elaborazione...';

  @override
  String get analyzingImage => 'Analisi immagine...';

  @override
  String get noQrFoundInImage => 'Nessun codice QR trovato nell\'immagine';

  @override
  String get invalidAcInImage =>
      'Il codice di attivazione trovato nell\'immagine non è valido.';

  @override
  String get invalidAcFormatDetailed =>
      'Formato codice di attivazione non è valido. Deve iniziare con LPA:1\$...';

  @override
  String get downloadProfileTitle => 'Aggiungi una eSIM';

  @override
  String get connectingToEuicc => 'Connessione alla scheda...';

  @override
  String get gettingChallenge => 'Lettura della scheda...';

  @override
  String get authenticatingWithSmdp => 'Contatto con il tuo operatore...';

  @override
  String get verifyingSignatures =>
      'Verifica dell\'identità dell\'operatore...';

  @override
  String get retrievingMetadata => 'Ricerca della tua eSIM...';

  @override
  String get preparingDownload => 'Preparazione download...';

  @override
  String get preparingEuicc => 'Preparazione della scheda...';

  @override
  String get fetchingProfilePackage => 'Download della eSIM...';

  @override
  String installing(Object sent, Object total) {
    return 'Installazione in corso. Tieni collegata la scheda.\n$sent / $total byte';
  }

  @override
  String get finalizing => 'Completamento...';

  @override
  String get profileInstalledSuccessfully => 'Profilo installato con successo!';

  @override
  String get provider => 'Operatore';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'Spazio totale';

  @override
  String get free => 'Spazio disponibile';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'Esporta certificati';

  @override
  String get euiccCert => 'Cert. eUICC';

  @override
  String get eumCert => 'Cert. EUM';

  @override
  String get enterConfirmationCode =>
      'Inserisci il codice richiesto dal tuo operatore';

  @override
  String get confirmationCodeRequired => 'Il codice di conferma è richiesto';

  @override
  String get download => 'Scarica';

  @override
  String get installationSuccessful => 'eSIM aggiunta';

  @override
  String get installationSuccessMessage =>
      'È sulla tua scheda. Attivala per iniziare a usarla.';

  @override
  String get consumed => 'Consumati';

  @override
  String get enableProfileNow => 'Attivala ora';

  @override
  String get done => 'Fatto';

  @override
  String get profileEnabledSuccessfully => 'Profilo abilitato con successo';

  @override
  String get enterNewProfileName =>
      'Inserisci un nome profilo per questo profilo per aiutarti a identificarlo più facilmente.';

  @override
  String get profileName => 'Nome profilo';

  @override
  String get profileNameHint => 'es. Viaggio Lavoro';

  @override
  String get profileRenamedSuccessfully =>
      'Il profilo è stato modificato con successo';

  @override
  String get downloadFailed => 'La eSIM non è stata aggiunta';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get savedSuccessfully => 'Salvato con successo';

  @override
  String get saveCertificate => 'Salva Certificato';

  @override
  String get searchingForReaders => 'Ricerca lettori...';

  @override
  String get initializationError => 'Errore di inizializzazione';

  @override
  String get noReadersFound => 'Nessun lettore trovato';

  @override
  String get noReadersFoundMessage =>
      'Inserisci un lettore compatibile o scansiona dispositivi BLE per gestire i tuoi profili eSIM.';

  @override
  String get scanBle => 'Scansione BLE';

  @override
  String get reminderDetails => 'Dettagli Promemoria';

  @override
  String get profileNotFound => 'Profilo non trovato';

  @override
  String get resending => 'Reinvio...';

  @override
  String get noAddressInNotification => 'Nessun indirizzo nei dati notifica';

  @override
  String get sentSuccessfully => 'Inviato con successo';

  @override
  String get sendFailed => 'Invio fallito';

  @override
  String get copiedCurl => 'Comando cURL copiato negli appunti';

  @override
  String get noAddressToExport => 'Nessun indirizzo da esportare';

  @override
  String get noHistoryAvailable => 'Nessuna cronologia disponibile';

  @override
  String get searchByIccid => 'Cerca per ICCID...';

  @override
  String get resendNotification => 'Reinvia notifica';

  @override
  String get exportAsCurl => 'Esporta come cURL';

  @override
  String get viewDetails => 'Visualizza dettagli';

  @override
  String get deleteEntry => 'Elimina voce';

  @override
  String activeReminders(int count) {
    return '$count promemoria attivi';
  }

  @override
  String get noScheduledReminders => 'Nessun promemoria pianificato';

  @override
  String get remindersAppearWhen =>
      'I promemoria appaiono quando aggiungi tag data ai profili.';

  @override
  String activeTagsCount(int count) {
    return '$count tag attivi su tutti i profili';
  }

  @override
  String get searchTagsOrProfiles => 'Cerca tag o profili...';

  @override
  String get noTagsFound => 'Nessun tag trovato';

  @override
  String get addTagsFromProfileMenu =>
      'Aggiungi tag ai tuoi profili dal menu di modifica profilo per vederli qui.';

  @override
  String get expired => 'Scaduto';

  @override
  String daysLeft(int count) {
    return '$count gg rimasti';
  }

  @override
  String hoursLeft(int count) {
    return '$count ore rimaste';
  }

  @override
  String get expiresSoon => 'Scade a breve';

  @override
  String get soon => 'presto';

  @override
  String get activeTags => 'Tag attivi';

  @override
  String get addNewTag => 'Aggiungi nuovo Tag';

  @override
  String get noTagsAssigned => 'Nessun tag assegnato a questo profilo';

  @override
  String get textTagHint => 'Tag di testo (es. Lavoro, Viaggi)';

  @override
  String get addDateExpiryTag => 'Aggiungi Tag data/scadenza';

  @override
  String get addNoteOptional => 'Aggiungi nota (Opzionale)';

  @override
  String get add => 'Aggiungi';

  @override
  String get noteHint => 'es. Scadenza, 10GB, ecc.';

  @override
  String get invalidHexString => 'Stringa Esadecimale non valida';

  @override
  String get resetToDefaults => 'Ripristina predefiniti';

  @override
  String get resetToDefaultsSuccess => 'Ripristinato ai valori predefiniti';

  @override
  String get addAidHex => 'Aggiungi AID (Hex)';

  @override
  String get manageAutoNotif => 'Gestisci elaborazione automatica notifiche';

  @override
  String get automaticProcessing => 'ELABORAZIONE AUTOMATICA';

  @override
  String get notifProcessingInfo =>
      'L\'elaborazione delle notifiche aiuta la sincronizzazione tra la tua eUICC e il server SM-DP+ (operatore). Rimuovere le notifiche inviate mantiene pulita la memoria della scheda.';

  @override
  String get enabling => 'Abilitazione';

  @override
  String get afterEnabling => 'Dopo abilitazione profilo';

  @override
  String get disabling => 'Disabilitazione';

  @override
  String get afterDisabling => 'Dopo disabilitazione profilo';

  @override
  String get installation => 'Installazione';

  @override
  String get afterDownload => 'Dopo aver scaricato il profilo';

  @override
  String get deletion => 'Eliminazione';

  @override
  String get afterDeletion => 'Dopo eliminazione profilo';

  @override
  String get autoSend => 'Invio Automatico';

  @override
  String get autoSendSubtitle => 'Invia al server automaticamente';

  @override
  String get autoRemove => 'Rimozione Automatica';

  @override
  String get autoRemoveSubtitle => 'Elimina dalla scheda dopo l\'invio';

  @override
  String get removeWithoutSending => 'Rimuovi senza inviare';

  @override
  String get removeWithoutSendingSubtitle =>
      'Usare con cautela: il server non sarà notificato';

  @override
  String get permissionsActive => 'Permessi attivi';

  @override
  String get permissionsRequired => 'Permessi richiesti';

  @override
  String get appCanSendNotif => 'L\'app può inviare notifiche di sistema';

  @override
  String get requiredForReminders => 'Richiesto per gli avvisi promemoria';

  @override
  String get unsupportedPlatformCheck =>
      'Il controllo dei permessi non è supportato su questa piattaforma. Eseguire test manuali.';

  @override
  String get couldNotVerifyStatus =>
      'Impossibile verificare lo stato. Controllare le impostazioni manualmente.';

  @override
  String get testNotificationTitle => 'Notifica di test';

  @override
  String get seconds => 'secondi';

  @override
  String get startTest => 'Inizia test';

  @override
  String get sendingNotif => 'Invio...';

  @override
  String get hostIpLabel => 'Nome host / IP';

  @override
  String get portLabel => 'Porta';

  @override
  String get passwordOptionalLabel => 'Password (Opzionale)';

  @override
  String get configuredServers => 'Server configurati';

  @override
  String get secureHttps => 'Sicuro (HTTPS)';

  @override
  String get insecureHttp => 'Non sicuro (HTTP)';

  @override
  String get urlCopied => 'URL copiato';

  @override
  String get serverAddedSuccessfully => 'Server aggiunto con successo';

  @override
  String get authFailedCheckPassword =>
      'Autenticazione fallita. Controlla la password.';

  @override
  String get addNewServer => 'Aggiungi nuovo server';

  @override
  String get autoLoadRemotes => 'Caricamento automatico dispositivi remoti';

  @override
  String get autoLoadRemotesSubtitle =>
      'Connettiti automaticamente verso i server all\'avvio dell\'app';

  @override
  String get getRemoCardGitHub => 'Ottieni RemoCard da GitHub';

  @override
  String get instructions => 'Istruzioni:';

  @override
  String get instruction1 =>
      '1. Installa l\'app RemoCard sui tuoi dispositivi Android.';

  @override
  String get instruction2 => '2. Avvia il server in ogni app RemoCard.';

  @override
  String get instruction3 => '3. Inserisci gli indirizzi IP qui.';

  @override
  String get instruction4 =>
      '4. Tutti gli slot SIM remoti appariranno nella lista dispositivi.';

  @override
  String get appLogsCopied => 'Log copiati negli appunti';

  @override
  String get aramInfoTitle => 'Informazioni ARA-M';

  @override
  String get aramInfoSubtitle => 'Dettagli Access Rule Applet';

  @override
  String get whatIsAram => 'Cos\'è ARA-M?';

  @override
  String get aramDescription =>
      'Access Rule Applet (ARA-M) è un meccanismo su eUICC (eSIM) e schede SIM che definisce quali applicazioni sono autorizzate a gestire i profili o eseguire operazioni di basso livello. Se l\'hash dell\'app non è presente nella lista ARA-M consentita della scheda, il sistema Android bloccherà l\'accesso, restituendo un errore \'Accesso Negato\'.';

  @override
  String get appCertHashes => 'Hash Certificati App';

  @override
  String get aramHashInstruction =>
      'Per concedere l\'accesso a questa app, potrebbe essere necessario aggiungere il seguente hash certificato SHA-1 alle regole ARA-M della tua scheda. Questo hash è unico per il certificato della tua build attuale dell\'app.';

  @override
  String get aramSigningHistoryInstruction =>
      'Per garantire la compatibilità tra le versioni di Android, aggiungi tutti gli hash dei certificati SHA-1 riportati di seguito alle regole ARA-M della tua carta. Dopo un cambio della chiave di firma, versioni diverse di Android potrebbero verificare certificati diversi presi dalla cronologia di firma verificata.';

  @override
  String get certSha1Hash => 'Hash Certificato SHA-1';

  @override
  String get unavailable => 'Non disponibile';

  @override
  String get troubleshooting => 'Risoluzione problemi';

  @override
  String get troubleStep1 =>
      'Assicurati di utilizzare il Lettore di Schede corretto.';

  @override
  String get troubleStep2 =>
      'Se usi una scheda fisica, controlla se è una scheda di test o una scheda di produzione (le schede di produzione spesso bloccano ARA-M).';

  @override
  String get troubleStep3 =>
      'Gli hash sopra dipendono dal fatto che tu usi la versione Debug, Regolare o Privilegiata (Magisk) dell\'app.';

  @override
  String get troubleStep4 =>
      'Considera l\'uso della build Privilegiata (Magisk) che può bypassare alcune restrizioni API di Android.';

  @override
  String get hashCopied => 'Hash copiato negli appunti';

  @override
  String get aidCopied => 'AID copiato negli appunti';

  @override
  String get lastSeen => 'Ultima attività';

  @override
  String get unknownProvider => 'Operatore sconosciuto';

  @override
  String get unknownProfile => 'Profilo sconosciuto';

  @override
  String get tags => 'Tag';

  @override
  String get noTags => 'Nessun Tag';

  @override
  String records(int count) {
    return '$count record';
  }

  @override
  String get bytes => 'byte';

  @override
  String get responseCode => 'Codice risposta';

  @override
  String get responseBody => 'Corpo risposta';

  @override
  String get type => 'Tipo';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profili',
      one: '1 profilo',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'AID ISD-R';

  @override
  String get configureDefaultAids => 'Configura Application ID predefiniti';

  @override
  String get addAidHexHint => 'Aggiungi AID (Hex)';

  @override
  String get notificationProcessing => 'Notifiche';

  @override
  String get manageAutoNotification =>
      'Gestisci elaborazione automatica notifiche';

  @override
  String get notificationProcessingHelp =>
      'L\'elaborazione delle notifiche aiuta la sincronizzazione tra la tua eUICC e il server SM-DP+ (operatore). Rimuovere le notifiche inviate mantiene pulita la memoria della scheda.';

  @override
  String get notificationProcessingTimings => 'Momenti di elaborazione';

  @override
  String get notificationProcessingTimingsHelp =>
      'Scegli quando viene eseguita l\'elaborazione automatica delle notifiche. Alcuni momenti critici per la sicurezza possono essere disattivati solo con la Modalità sviluppatore attiva.';

  @override
  String get afterEnablingProfile => 'Dopo abilitazione profilo';

  @override
  String get afterDisablingProfile => 'Dopo disabilitazione profilo';

  @override
  String get afterProfileDownload => 'Dopo aver scaricato il profilo';

  @override
  String get afterProfileDeletion => 'Dopo eliminazione profilo';

  @override
  String get initialLoad => 'Caricamento iniziale';

  @override
  String get processNotificationsOnInitialLoad =>
      'Elabora le notifiche al termine del caricamento dei profili';

  @override
  String get afterSwitchingProfile => 'Dopo il cambio di profilo';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'Elabora le notifiche dopo aver abilitato o disabilitato un profilo';

  @override
  String get beforeProfileDownload => 'Prima del download del profilo';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'Elabora le notifiche prima di avviare il download di un profilo';

  @override
  String get afterProfileInstalled => 'Dopo l\'installazione del profilo';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'Elabora le notifiche dopo l\'installazione di un profilo';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'Elabora le notifiche dopo l\'eliminazione di un profilo';

  @override
  String get developerModeRequiredToDisableTiming =>
      'Abilita la Modalità sviluppatore per disattivare questo momento.';

  @override
  String get sendToServerAutomatically => 'Invia al server automaticamente';

  @override
  String get removeFromCardAfterSending => 'Elimina dalla scheda dopo l\'invio';

  @override
  String get removeWithoutSendingCaution =>
      'Usare con cautela: il server non sarà notificato';

  @override
  String get reminderSettings => 'Impostazioni promemoria';

  @override
  String get appCanSendNotifications =>
      'L\'app può inviare notifiche di sistema';

  @override
  String get requiredForReminderAlerts => 'Richiesto per gli avvisi promemoria';

  @override
  String get enable => 'Abilita';

  @override
  String get permissionCheckNotSupported =>
      'Il controllo dei permessi non è supportato su questa piattaforma. Eseguire il test manualmente.';

  @override
  String get testNotification => 'Notifica di test';

  @override
  String get notificationsDisabledMessage =>
      'Le notifiche sono disabilitate. Abilitale nelle impostazioni di sistema per ricevere promemoria.';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get applicationLogs => 'Log applicazione';

  @override
  String get refreshReload => 'Aggiorna/Ricarica';

  @override
  String get toggleAutoScroll => 'Attiva/Disattiva scorrimento automatico';

  @override
  String get refreshDevices => 'Aggiorna dispositivi';

  @override
  String get scanBluetooth => 'Scansione Bluetooth';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => 'Connessione fallita';

  @override
  String get downloadRemoCard => 'Scarica RemoCard';

  @override
  String get remoCardAndroidApp => 'App Android per Controller Remoti';

  @override
  String get resentSuccessfully => 'Reinviato con successo';

  @override
  String get resendFailed => 'Reinvio fallito';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'Seq';

  @override
  String get date => 'Data';

  @override
  String errorWithDetails(String error) {
    return 'Errore: $error';
  }

  @override
  String exportFailed(String error) {
    return 'Esportazione fallita: $error';
  }

  @override
  String get sasAccreditation => 'Accreditamento SAS';

  @override
  String get firmwareVersion => 'Versione Firmware';

  @override
  String get beeSimFirmwareAction => 'Aggiorna il firmware BeeSIM';

  @override
  String get beeSimFirmwareTitle => 'Aggiornamento firmware BeeSIM';

  @override
  String get beeSimFirmwareWarning =>
      'È disponibile un aggiornamento del firmware BeeSIM. Mantieni la carta alimentata, il Bluetooth connesso e l\'app aperta fino al termine. Interrompere l\'aggiornamento potrebbe rendere la carta temporaneamente inutilizzabile.';

  @override
  String get beeSimFirmwareConfirm => 'Aggiorna firmware';

  @override
  String get platformSupport => 'SUPPORTO PIATTAFORMA';

  @override
  String get rspVersion => 'Versione RSP';

  @override
  String get bppVersion => 'Versione BPP';

  @override
  String get gpVersion => 'Versione GlobalPlatform';

  @override
  String get certInfrastructure => 'INFRASTRUTTURA CERTIFICATI';

  @override
  String get configuredAddresses => 'INDIRIZZI CONFIGURATI';

  @override
  String get defaultSmdpAddress => 'SM-DP+ predefinito';

  @override
  String get rootDsAddress => 'SM-DS radice';

  @override
  String get euiccSignCi => 'CI di firma eUICC';

  @override
  String get euiccVerifyCi => 'CI di verifica eUICC';

  @override
  String get none => 'Nessuno';

  @override
  String keysCount(int count) {
    return '$count chiavi';
  }

  @override
  String get state => 'Stato';

  @override
  String get profileClass => 'Classe';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'SPECIFICHE EUICC';

  @override
  String get sending => 'Invio...';

  @override
  String get failedToSaveTags => 'Salvataggio Tag fallito';

  @override
  String get note => 'Nota';

  @override
  String get notificationDetails => 'Dettagli notifica';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get status => 'Stato';

  @override
  String get sent => 'Inviato';

  @override
  String get pending => 'In attesa';

  @override
  String get notifTypeInstall => 'Installazione';

  @override
  String get notifTypeDelete => 'Eliminazione';

  @override
  String get notifTypeEnable => 'Abilitazione';

  @override
  String get notifTypeDisable => 'Disabilitazione';

  @override
  String get notifTypeRpmEnable => 'Abilitazione RPM';

  @override
  String get notifTypeRpmDisable => 'Disabilitazione RPM';

  @override
  String get notifTypeRpmDelete => 'Eliminazione RPM';

  @override
  String get notifTypeLoadRpm => 'Caricamento RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return 'Sei sicuro di voler eliminare la notifica #$seq?';
  }

  @override
  String get notificationRemoved => 'Notifica rimossa';

  @override
  String failedToRemove(String error) {
    return 'Rimozione fallita: $error';
  }

  @override
  String get curlCopied => 'Comando cURL estratto negli appunti';

  @override
  String failedToGenerateCurl(String error) {
    return 'Generazione cURL fallita: $error';
  }

  @override
  String get noNotificationAddress => 'Nessun indirizzo notifica disponibile';

  @override
  String get sendingNotification => 'Invio notifica...';

  @override
  String get notifSentSuccessfully => 'Notifica inviata con successo';

  @override
  String get failedToSendNotification => 'Invio notifica fallito';

  @override
  String errorSendingNotification(String error) {
    return 'Errore durante l\'invio della notifica: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count in attesa';
  }

  @override
  String get currentReader => 'Lettore attuale';

  @override
  String get errorLoadingNotifications => 'Errore caricamento notifiche';

  @override
  String get allCaughtUp => 'Non hai niente in sospeso';

  @override
  String get sequence => 'Sequenza';

  @override
  String get operation => 'Operazione';

  @override
  String get profileNameLabel => 'Nome profilo';

  @override
  String get failedToSend => 'Invio fallito';

  @override
  String get onCard => 'nella scheda';

  @override
  String get sendNotification => 'Invia notifica';

  @override
  String get deleteNotification => 'Elimina notifica';

  @override
  String get noNotifications => 'Nessuna notifica';

  @override
  String get batchDownloadTitle => 'Download multiplo';

  @override
  String get batchDownloadHint =>
      'Incolla qui più codici LPA (uno per riga, max 20)';

  @override
  String foundLpaCodes(int count) {
    return '$count codici LPA trovati';
  }

  @override
  String get startBatch => 'Avvia batch';

  @override
  String get noLpaCodesFound => 'Nessun codice LPA valido trovato';

  @override
  String get insufficientSpaceStoppingBatch =>
      'Spazio insufficiente. Interruzione del download batch.';

  @override
  String get exportCsv => 'Esporta in CSV';

  @override
  String get exportedSuccessfully => 'Esportato con successo';

  @override
  String get exportResults => 'Esporta risultati';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'Codice di conferma';

  @override
  String get size => 'Dimensione';

  @override
  String get message => 'Messaggio';

  @override
  String get remainingSpace => 'Spazio rimanente';

  @override
  String get stopBatch => 'Interrompi il lotto';

  @override
  String get stopping => 'Interruzione...';

  @override
  String get remove => 'Rimuovi';

  @override
  String get updateAvailable => 'Aggiornamento disponibile';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'È disponibile una nuova versione di $appName (v$version b$build). Vuoi aggiornare ora?';
  }

  @override
  String get updateAction => 'Aggiorna';

  @override
  String get later => 'Più tardi';

  @override
  String get changelog => 'Registro delle modifiche';

  @override
  String get sortBy => 'Ordina per';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'Paese';

  @override
  String get sortAscending => 'Crescente';

  @override
  String get sortDescending => 'Decrescente';

  @override
  String get searchProfiles => 'Cerca profili...';

  @override
  String get noProfilesMatch => 'Nessun profilo corrisponde alla tua ricerca.';

  @override
  String get sortDefault => 'Predefinito';

  @override
  String get sortNickname => 'Nome profilo';

  @override
  String get showProfileSearch => 'Mostra la ricerca dei profili';

  @override
  String get showProfileSearchSubtitle =>
      'Mostra la barra di ricerca e ordinamento nell\'elenco dei profili';

  @override
  String get noReaderFound =>
      'Nessun lettore trovato. Collega il tuo adattatore eUICC.';

  @override
  String get readyToInstallProfile => 'Pronto per installare il profilo.';

  @override
  String get downloadHere => 'Scarica qui';

  @override
  String get manage => 'Gestisci';

  @override
  String get buyCard => 'Acquista adattatore eUICC';

  @override
  String get buyData => 'Acquista piano dati';

  @override
  String get selectDevice => 'Seleziona dispositivo';

  @override
  String get selectReaderTitle => 'Seleziona carta';

  @override
  String get authorizeSigning => 'Autorizza la firma';

  @override
  String get signingDescription =>
      'Un sito web sta richiedendo una firma sicura alla tua eUICC.';

  @override
  String get smdpAddress => 'Indirizzo SM-DP+';

  @override
  String get sign => 'Firma';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profili installati',
      one: '1 profilo installato',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'Dimensione di download stimata';

  @override
  String get phoneFormatInternationalOnly => 'Solo E.164 int.';

  @override
  String get phoneFormatInternationalAndMobile => 'Int. e mobile';

  @override
  String get phoneFormatInternationalAndAll => 'Int. e nazionale';

  @override
  String get phoneFormatOff => 'Disattivato';

  @override
  String get settings_item_unit_b => 'Byte';

  @override
  String get settings_item_unit_kb => 'kB (1.000 byte)';

  @override
  String get settings_item_unit_kib => 'kiB (1.024 byte)';

  @override
  String get settings_item_unit_adaptive_si => 'B / kB adattivo';

  @override
  String get settings_item_unit_adaptive_bi => 'B / kiB adattivo';

  @override
  String get insufficientStorageWarning =>
      'Spazio di archiviazione insufficiente per l\'installazione. L\'installazione potrebbe fallire.';

  @override
  String get estimateProfileSize => 'Stima la dimensione del profilo';

  @override
  String get estimateProfileSizeSubtitle =>
      'Stima la dimensione dei metadati del profilo prima del download';

  @override
  String get customize => 'Personalizza';

  @override
  String get customizeDescription =>
      'Specifica un nuovo nome esadecimale di 6 caratteri e una password per il tuo lettore.';

  @override
  String get customizeSuccess =>
      'Lettore personalizzato. Riassocia il dispositivo.';

  @override
  String customizeFailed(String error) {
    return 'Impossibile personalizzare il lettore: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle =>
      'La password predefinita cambierà';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'Questo dispositivo è connesso con la sua password predefinita. Rinominandolo, la password diventerà $password. Salva questa password prima di riconnetterti.';
  }

  @override
  String get savedBleDevices => 'Dispositivi BLE connessi in precedenza';

  @override
  String get savedBleDevicesSubtitle =>
      'Visualizza i nomi e le password dei dispositivi salvati su questo dispositivo';

  @override
  String get savedBleDevicesDescription =>
      'Ogni voce è una password NBLESim salvata localmente. Vengono salvate anche le password predefinite.';

  @override
  String get noSavedBleDevices =>
      'Nessun dispositivo BLE connesso in precedenza.';

  @override
  String get deviceName => 'Nome dispositivo';

  @override
  String get success => 'Operazione riuscita';

  @override
  String get devicePasswordHint => '6 caratteri esadecimali o una password';

  @override
  String get sixHexChars => '6 caratteri esadecimali';

  @override
  String get database => 'Database';

  @override
  String exportSuccess(String path) {
    return 'Database esportato in $path';
  }

  @override
  String get importDatabase => 'Importa database';

  @override
  String get importDatabaseSubtitle =>
      'Unisci le righe da un altro file di database';

  @override
  String get importDatabaseDialogTitle =>
      'Seleziona il file di database da importare';

  @override
  String get importDatabaseTitle => 'Importa database';

  @override
  String get importDatabaseContent =>
      'Le righe del database selezionato verranno unite al tuo database attuale. Le righe esistenti con le stesse chiavi verranno sovrascritte. Vuoi continuare?';

  @override
  String get import => 'Importa';

  @override
  String get importSuccess => 'Database importato correttamente';

  @override
  String importFailed(String error) {
    return 'Impossibile importare il database: $error';
  }

  @override
  String get resetDatabase => 'Reimposta il database';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle =>
      'Cancella tutti i dati dell\'applicazione e riavvia';

  @override
  String get resetDatabaseTitle => 'Reimposta il database dell\'applicazione';

  @override
  String get resetDatabaseContent =>
      'Questa operazione eliminerà completamente tutti i dati, le configurazioni e i registri memorizzati localmente. L\'applicazione verrà chiusa. Vuoi procedere?';

  @override
  String get deleteDatabase => 'Elimina il database';

  @override
  String resetFailed(String error) {
    return 'Impossibile reimpostare il database: $error';
  }

  @override
  String get deviceImei => 'TAC del dispositivo';

  @override
  String get deviceImeiSubtitle => 'Usato per i download dei profili';

  @override
  String get editDeviceImei => 'Modifica il TAC del dispositivo';

  @override
  String get editDeviceImeiInfo =>
      'Inserisci un TAC di 8 cifre o un IMEI di 15 cifre. TAC predefinito: 35383741.';

  @override
  String get imeiDigits => 'Cifre del TAC o dell\'IMEI';

  @override
  String get importAction => 'Importa';

  @override
  String get transferTitle => 'Trasferisci eSIM';

  @override
  String get transferAction => 'Trasferisci su questo dispositivo';

  @override
  String get transferCheckingEligibility => 'Verifica dell\'idoneità…';

  @override
  String get transferReadingSource => 'Lettura della SIM di origine…';

  @override
  String get transferContactingCarrier => 'Contatto con l\'operatore…';

  @override
  String get transferIneligibleReader =>
      'Questo profilo non può essere trasferito con questo lettore. L\'autenticazione della SIM di origine (EAP-AKA) non è raggiungibile qui.';

  @override
  String get transferNoEntitlement =>
      'Non è stata trovata alcuna configurazione di trasferimento dell\'operatore per questo profilo. Puoi inserire manualmente il server entitlement.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'Operatore di origine: $carrier';
  }

  @override
  String get transferConfirmTitle => 'Trasferire questo abbonamento?';

  @override
  String get transferConfirmBody =>
      'L\'operatore riemetterà questo abbonamento su questa eUICC. Il profilo di origine potrebbe essere eliminato come parte del trasferimento.';

  @override
  String get transferStart => 'Avvia il trasferimento';

  @override
  String get transferDownloadingProfile => 'Download del profilo trasferito…';

  @override
  String get transferDeleteSourceTitle => 'Elimina il profilo di origine';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'L\'operatore richiede l\'eliminazione del profilo di origine $iccid prima dell\'attivazione. Vuoi eliminarlo ora?';
  }

  @override
  String get transferDeleteSourceConfirm => 'Elimina e continua';

  @override
  String get transferUserInputSubmit => 'Invia';

  @override
  String get transferAccept => 'Accetta';

  @override
  String get transferReject => 'Rifiuta';

  @override
  String get transferPendingActivation =>
      'L\'operatore sta ancora attivando questo abbonamento. Terminerà a breve; puoi chiudere questa finestra e ricontrollare più tardi.';

  @override
  String get transferDismissed => 'L\'operatore ha rifiutato il trasferimento.';

  @override
  String get transferDelayedDownload =>
      'L\'operatore consegnerà il profilo a breve. Una volta installato, inserisci l\'ICCID installato per completare.';

  @override
  String get transferInstalledIccid => 'ICCID installato';

  @override
  String get transferSuccess => 'Trasferimento completato';

  @override
  String transferFailed(String error) {
    return 'Trasferimento non riuscito: $error';
  }

  @override
  String get transferManualServerTitle => 'Server entitlement (avanzato)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'Preparazione del profilo di origine…';

  @override
  String get transferSwitchSourceTitle => 'Abilitare prima questo profilo?';

  @override
  String get transferSwitchSourceBody =>
      'Per il trasferimento bisogna prima abilitare questo profilo. Su alcune schede le regole di accesso di un profilo bloccano questa app quando è abilitato. In tal caso, torna al profilo precedente con SIM Toolkit per riottenere l\'accesso.';

  @override
  String get transferSwitchSourceConfirm => 'Abilita e continua';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'L\'app potrebbe aver perso l\'accesso alla scheda dopo l\'abilitazione di questo profilo, perché le sue regole di accesso possono bloccarla. Torna al profilo precedente con SIM Toolkit, poi riapri l\'app.\n\n$error';
  }

  @override
  String get transferClose => 'Chiudi';

  @override
  String get transferContinue => 'Continua';

  @override
  String get transferSmdsDiscovering => 'Ricerca dei profili tramite SM-DS…';

  @override
  String get transferSmdsNoProfiles =>
      'Nessun profilo in sospeso trovato tramite la ricerca SM-DS.';

  @override
  String get transferSelectProfile => 'Seleziona un profilo da scaricare';

  @override
  String get discoverProfiles =>
      'Cerca eSIM in attesa per questa scheda (SM-DS)';

  @override
  String get discoveringProfiles => 'Ricerca dei profili…';

  @override
  String get discoveryNoProfiles =>
      'Nessuna eSIM è in attesa per questa scheda. Il tuo operatore potrebbe averti dato un codice QR o un codice di attivazione.';

  @override
  String get transferSmdsServerTitle => 'Server SM-DS';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId su $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Attendi il termine dell\'operazione in corso.';

  @override
  String get qrtrReaderTitle => 'Modem Qualcomm (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Protocollo modem di basso livello di Qualcomm (richiede Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'Bloccato dalla policy SELinux di questo firmware: Shizuku avviato tramite ADB non può aprire il bus del modem. Su questo dispositivo QRTR richiede Shizuku avviato con root.';

  @override
  String get voWifiCallHistory => 'Cronologia chiamate';

  @override
  String get voWifiRefreshCallHistory => 'Aggiorna cronologia chiamate';

  @override
  String get voWifiKeypad => 'Tastierino';

  @override
  String get voWifiAllCalls => 'Tutte le chiamate';

  @override
  String get voWifiMissed => 'Perse';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'Impossibile caricare la cronologia chiamate. Trascina verso il basso per riprovare.';

  @override
  String get voWifiNoCallHistoryYet => 'Ancora nessuna chiamata';

  @override
  String get voWifiCompleted => 'Completata';

  @override
  String get voWifiInCall => 'In chiamata';

  @override
  String get voWifiFailed => 'Non riuscito';

  @override
  String get voWifiDeclinedBusy => 'Rifiutata / occupato';

  @override
  String get voWifiNotAnswered => 'Senza risposta';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Interrotta · stato finale sconosciuto';

  @override
  String get voWifiConnecting => 'Connessione in corso';

  @override
  String get voWifiIncoming => 'In arrivo';

  @override
  String get voWifiOutgoing => 'In uscita';

  @override
  String get voWifiUnknownCaller => 'Chiamante sconosciuto';

  @override
  String get voWifiDuration => 'Durata';

  @override
  String get voWifiUseNumberInDialer => 'Usa il numero nel tastierino';

  @override
  String get voWifiFilterMessages => 'Filtra messaggi';

  @override
  String get voWifiAll => 'Tutti';

  @override
  String get voWifiInbox => 'In arrivo';

  @override
  String get voWifiSent => 'Inviato';

  @override
  String get voWifiUnhideToSearch => 'Mostra per cercare';

  @override
  String get voWifiSearch => 'Cerca';

  @override
  String get voWifiNewMessage => 'Nuovo messaggio';

  @override
  String get voWifiMessages => 'Messaggi';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'Impossibile caricare i messaggi. Trascina verso il basso per riprovare.';

  @override
  String get voWifiNoConversations => 'Nessuna conversazione';

  @override
  String get voWifiNoReceivedMessagesYet => 'Ancora nessun messaggio ricevuto';

  @override
  String get voWifiNoSentMessagesYet => 'Ancora nessun messaggio inviato';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Connetti le chiamate Wi-Fi e tieni l\'app in primo piano per ricevere chiamate e SMS.';

  @override
  String get voWifiMessageHidden => 'Messaggio nascosto';

  @override
  String get voWifiYesterday => 'Ieri';

  @override
  String get voWifiConversations => 'Conversazioni';

  @override
  String get voWifiReply => 'Rispondi';

  @override
  String get voWifiReceived => 'Ricevuto';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Trasmesso, consegna non confermata';

  @override
  String get voWifiSubmitting => 'Trasmissione in corso';

  @override
  String get voWifiRecents => 'Recenti';

  @override
  String get voWifiCall => 'Chiama';

  @override
  String get voWifiDeleteDigit => 'Cancella cifra';

  @override
  String get voWifiIdle => 'Inattivo';

  @override
  String get voWifiCalling => 'Chiamata in corso';

  @override
  String get voWifiRinging => 'Squilla';

  @override
  String get voWifiIncomingCall => 'Chiamata in arrivo';

  @override
  String get voWifiEndingCall => 'Chiusura della chiamata';

  @override
  String get voWifiCallEnded => 'Chiamata terminata';

  @override
  String get voWifiDeclined => 'Rifiutata';

  @override
  String get voWifiBusy => 'Occupato';

  @override
  String get voWifiSubmitted => 'Trasmesso';

  @override
  String get voWifiWiFiCalling => 'Chiamate Wi-Fi';

  @override
  String get voWifiDial => 'Componi';

  @override
  String get voWifiBack => 'Indietro';

  @override
  String get voWifiConnectionSettings => 'Impostazioni di connessione';

  @override
  String get voWifiConnectionOverview => 'Panoramica della connessione';

  @override
  String get voWifiOverview => 'Panoramica';

  @override
  String get voWifiRecentCalls => 'Chiamate recenti';

  @override
  String get voWifiIncomingOutgoingAndMissed => 'In arrivo, in uscita e perse';

  @override
  String get voWifiGroupedBySIMAndNumber => 'Raggruppati per SIM e numero';

  @override
  String get voWifiUSBCCIDSmartCardReader => 'Lettore di smart card USB CCID';

  @override
  String get voWifiBluetoothSIMReader => 'Lettore SIM Bluetooth';

  @override
  String get voWifiMyNumber => 'Il mio numero';

  @override
  String get voWifiCopied => 'Copiato';

  @override
  String get voWifiCopyMyNumber => 'Copia il mio numero';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'L\'operatore non ha fornito un numero di telefono';

  @override
  String get voWifiConnectionDetails => 'Dettagli della connessione';

  @override
  String get voWifiStoppingWiFiCalling => 'Arresto delle chiamate Wi-Fi…';

  @override
  String get voWifiPleaseWait => 'Attendi…';

  @override
  String get voWifiStopWiFiCalling => 'Interrompi le chiamate Wi-Fi';

  @override
  String get voWifiConnect => 'Connetti';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Le impostazioni dell\'operatore vengono rilevate dalla SIM attiva';

  @override
  String get voWifiEPDGHostOptional => 'Host ePDG (facoltativo)';

  @override
  String get voWifiProxyURLOptional => 'URL del proxy (facoltativo)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 indica questo iPhone, non il tuo Mac. Per usare un proxy sul Mac, inserisci il suo indirizzo LAN.';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (facoltativo)';

  @override
  String get voWifiSipBridge => 'Bridge SIP';

  @override
  String get voWifiSipBridgeDescription =>
      'Effettua e ricevi le chiamate di questa SIM dal tuo server SIP';

  @override
  String get voWifiSipServer => 'Server SIP';

  @override
  String get voWifiSipTransport => 'Trasporto';

  @override
  String get voWifiSipUserName => 'Nome utente';

  @override
  String get voWifiSipAuthUserOptional =>
      'Nome di autenticazione (facoltativo)';

  @override
  String get voWifiSipPassword => 'Password';

  @override
  String get voWifiSipForwardTo =>
      'Interno da far squillare per le chiamate in arrivo (facoltativo)';

  @override
  String get voWifiSipAllowOutgoing =>
      'Consenti al server SIP di chiamare con questa SIM';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'Chiunque possa chiamare dal tuo server SIP potrà farlo a spese di questa SIM. Le chiamate di emergenza non sono supportate.';

  @override
  String get voWifiSipBridgeNote =>
      'Tieni l\'app aperta con il lettore collegato. Lo schermo resta acceso e iOS arresta il bridge quando l\'app è in background. L\'audio tra questo iPhone e il server SIP non è cifrato.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'Connessione al server SIP…';

  @override
  String get voWifiSipRegistered => 'Connesso al server SIP';

  @override
  String get voWifiSipCallBridged => 'Questa chiamata è sul tuo server SIP';

  @override
  String get voWifiSipServerInvalid =>
      'Il server SIP deve essere un nome host o host:porta';

  @override
  String get voWifiSipUserNameInvalid =>
      'Il nome utente SIP manca o non è valido';

  @override
  String get voWifiSipForwardToInvalid =>
      'L\'interno SIP da far squillare non è valido';

  @override
  String get voWifiSipCredentialsRefused =>
      'Il server SIP ha rifiutato il nome utente o la password';

  @override
  String get voWifiSipServerNotResolved =>
      'Impossibile risolvere il nome del server SIP';

  @override
  String get voWifiSipCertificateNotTrusted =>
      'Il certificato del server SIP non è attendibile';

  @override
  String get voWifiSipServerDidNotAnswer => 'Il server SIP non ha risposto';

  @override
  String get voWifiSipCouldNotSavePassword =>
      'Impossibile salvare la password SIP';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Interrompi le chiamate Wi-Fi prima di gestire i profili o cambiare lettore.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Le chiamate usano la schermata di chiamata dell\'iPhone. Gli SMS del lettore sono salvati separatamente da Messaggi di Apple. iOS può sospendere una connessione inattiva in background o a schermo bloccato. Tornando in primo piano o cambiando rete, la connessione viene verificata e ristabilita se necessario; nuove chiamate e SMS attendono la verifica. La chiusura forzata termina la sessione, quindi riconnettiti manualmente dopo la riapertura.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => 'Numero di telefono';

  @override
  String get voWifiCountryCodeAndNumber => '+ prefisso internazionale e numero';

  @override
  String get voWifiHideKeyboard => 'Nascondi tastiera';

  @override
  String get voWifiCalls => 'Chiamate';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Pronto per le chiamate in arrivo · Rispondi / Rifiuta di sistema';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'Connetti le chiamate Wi-Fi per ricevere chiamate';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'Impossibile salvare la cronologia chiamate su questo dispositivo';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Chiamate in arrivo, in uscita e perse';

  @override
  String get voWifiAllMessages => 'Tutti i messaggi';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'I messaggi recenti del lettore appariranno qui.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Salvati su questo dispositivo. La consegna dei messaggi trasmessi non è confermata.';

  @override
  String get voWifiMessage => 'Messaggio';

  @override
  String get voWifiWriteAMessage => 'Scrivi un messaggio…';

  @override
  String get voWifiSending => 'Invio in corso…';

  @override
  String get voWifiSendSMS => 'Invia SMS';

  @override
  String get voWifiTo => 'A';

  @override
  String get voWifiFrom => 'Da';

  @override
  String get voWifiAudioConnected => 'Audio connesso';

  @override
  String get voWifiAnswer => 'Rispondi';

  @override
  String get voWifiDecline => 'Rifiuta';

  @override
  String get voWifiHangUp => 'Riaggancia';

  @override
  String get voWifiReader => 'Lettore';

  @override
  String get voWifiReady => 'Pronto';

  @override
  String get voWifiComplete => 'completato';

  @override
  String get voWifiFailed2 => 'non riuscito';

  @override
  String get voWifiInProgress => 'in corso';

  @override
  String get voWifiWaiting => 'in attesa';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Avanzamento della connessione per le chiamate Wi-Fi';

  @override
  String get voWifiCheckingConnection => 'Verifica della connessione…';

  @override
  String get voWifiReadingTheActiveSIM => 'Lettura della SIM attiva…';

  @override
  String get voWifiPreparingEPDGNetworkPath =>
      'Preparazione del percorso di rete ePDG…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'In attesa della prima risposta ePDG…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'In attesa dell\'autenticazione dell\'operatore…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Risposta alla richiesta di identità dell\'operatore…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'Elaborazione dell\'autenticazione SIM AKA…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'In attesa del risultato dell\'autenticazione dell\'operatore…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Conferma del tunnel autenticato…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Preparazione del tunnel cifrato…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Connessione all\'ePDG dell\'operatore…';

  @override
  String get voWifiRegisteringWithIMS => 'Registrazione a IMS…';

  @override
  String get voWifiIMSRegistered => 'Registrato a IMS';

  @override
  String get voWifiWaitingForIMSRegistration =>
      'In attesa della registrazione IMS…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Connessione interrotta; nuovo tentativo…';

  @override
  String get voWifiConnectionFailed => 'Connessione non riuscita';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'Sessione interrotta mentre l\'app era in background';

  @override
  String get voWifiDisconnected => 'Disconnesso';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Pronto a connettersi con la SIM attiva';

  @override
  String get voWifiShowSensitiveInformation => 'Mostra informazioni sensibili';

  @override
  String get voWifiHideSensitiveInformation =>
      'Nascondi informazioni sensibili';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'Impossibile completare l\'azione. Riprova.';

  @override
  String get voWifiSpeaker => 'Altoparlante';

  @override
  String get voWifiMute => 'Muto';

  @override
  String get voWifiHideKeypad => 'Nascondi tastierino';

  @override
  String get voWifiEndCall => 'Termina chiamata';

  @override
  String get voWifiDeleteRecords => 'Eliminare le voci?';

  @override
  String get voWifiCancel => 'Annulla';

  @override
  String get voWifiDelete => 'Elimina';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'Impossibile aggiornare le voci. Riprova.';

  @override
  String get voWifiDone => 'Fine';

  @override
  String get voWifiEdit => 'Modifica';

  @override
  String get voWifiDeselectAll => 'Deseleziona tutto';

  @override
  String get voWifiSelectAll => 'Seleziona tutto';

  @override
  String get voWifiDeleteSelected => 'Elimina selezionati';

  @override
  String get voWifiRead => 'Letto';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'Eliminare da questo dispositivo le $count voci selezionate? L\'azione non può essere annullata.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count voci selezionate';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'L\'IMEI deve contenere 15 cifre';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'L\'IMEI deve avere 15 cifre e una cifra di controllo valida';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'Impossibile salvare le impostazioni delle chiamate Wi-Fi';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'Il motore nativo per le chiamate Wi-Fi non è disponibile in questa build';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit ha rifiutato la transazione perché l\'app necessita della modalità VoIP in background.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Una sessione di chiamate Wi-Fi è già attiva';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'Questo lettore non supporta le chiamate Wi-Fi';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Connetti questo lettore in Gestisci prima di avviare le chiamate Wi-Fi';

  @override
  String get voWifiTheSIMReaderDisconnected =>
      'Il lettore SIM si è disconnesso';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'La SIM attiva non ha fornito un IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady => 'Le chiamate Wi-Fi non sono pronte';

  @override
  String get voWifiIMSMessagingIsNotRegistered =>
      'La messaggistica IMS non è registrata';

  @override
  String get voWifiSIMSessionChanged => 'La sessione SIM è cambiata';

  @override
  String get voWifiSIMSessionHasEnded => 'La sessione SIM è terminata';

  @override
  String get voWifiSIMSessionWasCancelled =>
      'La sessione SIM è stata annullata.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'Impossibile salvare l\'SMS in arrivo su questo dispositivo';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'Per effettuare una chiamata serve l\'autorizzazione al microfono.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Apri l\'app per connettere VoWiFi.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Interrompi la sessione VoWiFi in corso prima di connetterti.';

  @override
  String get voWifiConnectionCancelled => 'Connessione annullata.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'Il lettore SIM non ha risposto entro 30 secondi.';

  @override
  String get voWifiNewWiFiSMS => 'Nuovo SMS via Wi-Fi';

  @override
  String get voWifiOpenToReadYourMessage =>
      'Apri l\'app per leggere il messaggio.';

  @override
  String get voWifiReaderInUse =>
      'Le chiamate Wi-Fi stanno usando il lettore. Interrompile prima di gestire i profili.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'Impossibile confermare lo stato attuale della connessione';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'Impossibile correggere la lunghezza del comando SIM';

  @override
  String get voWifiIncompleteSIMResponse => 'Risposta SIM incompleta';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Gruppo di comandi SIM non valido';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Dimensione del gruppo di comandi SIM non valida';

  @override
  String get voWifiInvalidSIMCommandEncoding =>
      'Codifica del comando SIM non valida';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Risposta delle chiamate Wi-Fi non valida';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'Segmenti dell\'SMS in arrivo non validi';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'La risposta SIM supera la dimensione massima';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'Il lettore SIM non si è riconnesso. Riprova.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'Il lettore SIM si è disconnesso. Ricollegalo e riprova le chiamate Wi-Fi.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'Il motore nativo ha segnalato un errore';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Troppe continuazioni nella risposta SIM';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Callback delle chiamate Wi-Fi sconosciuta';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessioni attive',
      one: '1 sessione attiva',
      zero: 'Nessuna sessione attiva',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'Disconnetti tutto';

  @override
  String get voWifiNoActiveSessions => 'Nessuna sessione VoWiFi attiva';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'Carica una SIM in VoWiFi dalla pagina del dispositivo.';

  @override
  String get voWifiLoadCurrentSim => 'Carica la SIM attuale in VoWiFi';

  @override
  String get voWifiSessions => 'Sessioni';

  @override
  String get voWifiMessagesSubtitle =>
      'Messaggi di questa SIM, con gli aggiornamenti di consegna dalla rete.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'Nessun messaggio per $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numeri',
      one: '1 numero',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'SMS di servizio dell\'operatore';

  @override
  String get voWifiBinaryPayloadHidden => 'Contenuto binario nascosto';

  @override
  String get voWifiTapSenderToReply => 'Tocca un mittente per rispondere';

  @override
  String get voWifiRecipient => 'Destinatario';

  @override
  String voWifiRecipientFormat(String example) {
    return 'Usa il numero completo con + e prefisso internazionale, ad esempio $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'Inserisci il numero completo con + e prefisso internazionale, ad esempio $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'Scegli il numero da cui inviare';

  @override
  String get voWifiSelectSendingNumberHint =>
      'I numeri di telefono sono elencati per primi.';

  @override
  String get voWifiConnected => 'Connesso';

  @override
  String get voWifiRegistered => 'Registrato';

  @override
  String get voWifiError => 'Errore';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'Pronto per gli SMS tramite $reader · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'Messaggio accettato dalla rete.';

  @override
  String get voWifiSubmissionFailed => 'Impossibile inviare il messaggio.';

  @override
  String get voWifiSubmitReportReceived =>
      'Rapporto di invio dell\'operatore ricevuto.';

  @override
  String get voWifiUpdate => 'Aggiornamento';

  @override
  String get voWifiDeliveryUpdate => 'Aggiornamento di consegna';

  @override
  String voWifiToRecipient(String number) {
    return 'A $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'Stato SIM $status';
  }

  @override
  String get adbBridgeTitle => 'Connetti tramite computer';

  @override
  String get adbBridgeSubtitle =>
      'Raggiungi la scheda con una sessione ADB una tantum, senza root né Shizuku';

  @override
  String get adbBridgeDescription =>
      'Per aprire un canale verso la scheda serve un processo di cui il sistema si fidi, e l\'app non lo è. L\'utente shell sì, e un computer può avviare un assistente come shell tramite ADB.\n\nCon il telefono collegato e il debug USB attivo, apri la connessione, copia il comando ed eseguilo sul computer mentre scorre il timer. Tieni aperto quel terminale: chiuderlo termina la sessione. Riconnettiti dopo un riavvio o un aggiornamento dell\'app.';

  @override
  String get adbBridgeStart => 'Avvia connessione';

  @override
  String get adbBridgeRestart => 'Avvia di nuovo la connessione';

  @override
  String get adbBridgeDisconnect => 'Disconnetti';

  @override
  String get adbBridgeCopy => 'Copia comando ADB';

  @override
  String get adbBridgeCopied => 'Comando copiato';

  @override
  String get adbBridgeConnected => 'Connesso';

  @override
  String get adbBridgeWaiting => 'In attesa del computer…';

  @override
  String get adbBridgeDisconnected => 'Non connesso';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Esegui il comando entro $seconds s.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (accesso diretto)';

  @override
  String get seHalReaderSubtitle =>
      'Schede SIM ed eSIM integrate tramite la HAL Secure Element (richiede Shizuku)';

  @override
  String get seHalAdvancedSettings => 'Impostazioni avanzate SE HAL';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: usa in prestito il canale 1';
  }

  @override
  String get seHalBorrowHint =>
      'Se disattivato, apre un nuovo canale. Attivalo solo se sul canale 1 è già selezionato ISD-R.';

  @override
  String get seHalBorrowTitle => 'Usare in prestito il canale 1?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'Attivalo solo se sul canale 1 di SIM$slot è selezionato ISD-R in questo momento; i comandi inviati a un\'altra applicazione possono avere effetti imprevedibili. Disattivalo dopo aver cambiato scheda.';
  }

  @override
  String get seHalBorrowConfirm => 'Usa in prestito';

  @override
  String get seHalDownloadTitle => 'SE HAL: download sperimentale';

  @override
  String get seHalInstallWarning =>
      'Il profilo viene installato e quelli esistenti vengono mantenuti. Non usare altre LPA e non rimuovere la SIM fino al termine. In caso di errore, controlla l\'elenco dei profili prima di riutilizzare il codice di attivazione.';

  @override
  String get seHalPreviewWarning =>
      'L\'anteprima comunica con il server e la scheda ma non installa nulla; ti verrà chiesta conferma prima dell\'installazione. Nel frattempo non usare altre LPA.';

  @override
  String get seHalAcceptInstall => 'Installa';

  @override
  String get seHalContinuePreview => 'Continua all\'anteprima';

  @override
  String get seHalDownloadUnusedQr => 'Scarica (solo QR non usato)';

  @override
  String get seHalReturnToEnable => 'Torna ai profili per abilitare';

  @override
  String get seHalSwitchTitle => 'SE HAL: abilita profilo';

  @override
  String get seHalDisableTitle => 'SE HAL: disabilita profilo';

  @override
  String get seHalEnableWarning =>
      'Il profilo attualmente abilitato verrà disabilitato e la connessione potrebbe interrompersi per un momento. Se il risultato non è chiaro, riavvia il dispositivo e controlla prima di riprovare.';

  @override
  String get seHalDisableWarning =>
      'Chiamate e dati di questo profilo si interromperanno. Se il risultato non è chiaro, riavvia il dispositivo e controlla prima di riprovare.';

  @override
  String get seHalAcceptSwitch => 'Abilita';

  @override
  String get seHalAcceptDisable => 'Disabilita';

  @override
  String get seHalStateChanged =>
      'Lo stato del profilo è cambiato. Riavvia il dispositivo se la connessione non torna.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nIl risultato è sconosciuto. Aggiorna per controllare lo stato del profilo prima di riprovare.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: impossibile confermare l\'installazione. Controlla l\'elenco dei profili prima di riutilizzare il codice di attivazione.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'Impossibile confermare l\'eliminazione: $error\nAggiorna l\'elenco dei profili per controllare.';
  }

  @override
  String get pluginEsimCcRewards => 'Premi eSIM.cc';

  @override
  String get pluginEsimCcPortal => 'Portale eSIM.cc';

  @override
  String get pluginEsimGgProfile => 'Profilo eSIM.gg';

  @override
  String get pluginEsimGgPortal => 'Portale eSIM.gg';

  @override
  String get pluginEsimGgWelcome => 'Ti diamo il benvenuto nel portale eSIM.gg';

  @override
  String get pluginVisitWebsite => 'Visita il sito web';

  @override
  String get omapiEuiccDetectedTitle => 'Mantieni disponibile questa eUICC';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Disattivando questo slot SIM/eSIM nelle impostazioni di sistema di Android, OMAPI potrebbe non rilevarlo più. Abilita o cambia i profili da questa app. Se lo slot è già disattivato, riattivalo nelle impostazioni di sistema e aggiorna l\'elenco dei lettori.';

  @override
  String get deleteNotificationHistoryEntry =>
      'Elimina voce della cronologia locale';

  @override
  String get sendErrorReport => 'Invia rapporto';

  @override
  String get sendErrorReportTitle => 'Inviare un rapporto di errore?';

  @override
  String get sendErrorReportMessage =>
      'L\'errore, il modello del dispositivo e il registro recente dell\'app vengono inviati agli sviluppatori per l\'analisi. Il registro può includere l\'EID della tua eSIM e gli ICCID dei profili.';

  @override
  String errorReportSent(String reference) {
    return 'Rapporto inviato. Riferimento: $reference';
  }

  @override
  String get errorReportFailed =>
      'Impossibile inviare il rapporto. Controlla la connessione e riprova.';

  @override
  String get linklanPasswordHint =>
      'Password della scheda a 6 cifre (predefinita: le ultime sei cifre dell\'EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'La SIM si è ricaricata durante il cambio di profilo e non è stato possibile leggere il risultato. Il cambio potrebbe essere già avvenuto; aggiorna l\'elenco dei profili prima di riprovare.';

  @override
  String get scanQrCodeButton => 'Scansiona codice QR';

  @override
  String get chooseQrPicture => 'Scegli un\'immagine';

  @override
  String get pasteActivationCode => 'Incolla codice';

  @override
  String get enterServerDetails => 'Inserisci i dati a mano';

  @override
  String get notAnEsimCode =>
      'Quel codice QR non è di una eSIM. Cerca quello del tuo operatore.';

  @override
  String get clearServerOid => 'Rimuovi l\'ID del server';

  @override
  String get usePresetServer =>
      'Il mio operatore ha detto che non serve un codice';

  @override
  String usePresetServerSubtitle(String server) {
    return 'Cerca una eSIM su $server, il server memorizzato su questa scheda.';
  }

  @override
  String get restrictionsTitle => 'Limiti imposti da questo operatore';

  @override
  String get restrictionCannotDisable =>
      'Una volta attivata, questa eSIM non può essere disattivata. Non potrai passare a un\'altra eSIM su questa scheda.';

  @override
  String get restrictionCannotDelete =>
      'Questa eSIM non può essere eliminata dalla scheda.';

  @override
  String get restrictionsAccept => 'Ho capito e voglio comunque questa eSIM';

  @override
  String get restrictionsAcceptFirst =>
      'Accetta prima i limiti dell\'operatore';

  @override
  String get restrictionsNotAllowed =>
      'Questa eSIM ha dei limiti che la tua scheda non consente a questo operatore di imporre, quindi non può essere installata. Chiedi al tuo operatore una eSIM senza questi limiti.';

  @override
  String get serverIdentityMismatch =>
      'Il server che ha risposto non è quello indicato nel codice di attivazione. Non è stato scaricato nulla. Verifica il codice con il tuo operatore.';

  @override
  String get downloadDeclined =>
      'Non hai accettato i limiti dell\'operatore, quindi la eSIM non è stata aggiunta.';

  @override
  String get technicalDetails => 'Dettagli tecnici';

  @override
  String get copyDetails => 'Copia dettagli';

  @override
  String get copiedToClipboardShort => 'Copiato';

  @override
  String get errorCodeRefused =>
      'Il tuo operatore non ha accettato questo codice. Potrebbe essere già stato usato, scaduto o digitato male. Chiedine uno nuovo al tuo operatore.';

  @override
  String get errorNothingWaiting =>
      'Quel server non ha eSIM in attesa per questa scheda. Chiedi al tuo operatore un codice QR o un codice di attivazione.';

  @override
  String get errorWrongCard =>
      'Questa eSIM è riservata a un\'altra scheda. Chiedi al tuo operatore di emetterla per questa.';

  @override
  String get errorConfirmationCodeWrong =>
      'Il codice di conferma è errato. Verificalo con il tuo operatore e riprova.';

  @override
  String get errorTooManyTries =>
      'Questo codice è stato provato troppe volte e non funziona più. Chiedine uno nuovo al tuo operatore.';

  @override
  String get errorCodeExpired =>
      'Questo codice è scaduto. Chiedine uno nuovo al tuo operatore.';

  @override
  String get errorNotReleased =>
      'Il tuo operatore non ha ancora reso disponibile questa eSIM. Riprova più tardi o contattalo.';

  @override
  String get errorCardNotAccepted =>
      'Il tuo operatore non accetta questo tipo di scheda. Chiedigli se supporta le schede eSIM rimovibili.';

  @override
  String get errorProviderRefused =>
      'Il server del tuo operatore ha rifiutato la richiesta. Riprova più tardi o contatta il tuo operatore.';

  @override
  String get errorProviderUnreachable =>
      'Impossibile raggiungere il server del tuo operatore. Controlla la connessione a Internet e riprova.';

  @override
  String get errorCardFull =>
      'Non c\'è abbastanza spazio sulla scheda. Elimina una eSIM che non ti serve più, poi riprova.';

  @override
  String get errorAlreadyInstalled => 'Questa eSIM è già sulla scheda.';

  @override
  String get errorInstallInterrupted =>
      'L\'installazione è stata interrotta. Tieni collegata la scheda e riprova.';

  @override
  String get errorSomethingWrong => 'Qualcosa è andato storto. Riprova.';

  @override
  String get networkCode => 'Codice di rete';

  @override
  String get cardInformation => 'Informazioni sulla scheda';

  @override
  String get noCardReplugHint =>
      'Se hai cambiato scheda e non viene rilevata, scollega il lettore e ricollegalo.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, attiva o disattiva';
  }

  @override
  String get identifiersShowAll => 'Mostra tutto';

  @override
  String get identifiersMask => 'Maschera come configurato';

  @override
  String get identifiersHideAll => 'Nascondi tutto';

  @override
  String get redactionTitle => 'Oscuramento';

  @override
  String get redactionSubtitle =>
      'Controlla ciò che l\'app mostra sullo schermo';

  @override
  String get redactionIdentifiers => 'Identificatori';

  @override
  String redactionFirst(int count) {
    return 'Primi $count';
  }

  @override
  String redactionMiddle(int count) {
    return '$count centrali';
  }

  @override
  String redactionLast(int count) {
    return 'Ultimi $count';
  }

  @override
  String get redactionProfileContent => 'Contenuto del profilo';

  @override
  String get redactionFakeProfile => 'Profilo fittizio';

  @override
  String get redactionUseFakeProfile => 'Usa un profilo locale fittizio';

  @override
  String get redactionNone => 'Nessun oscuramento';

  @override
  String get redactionNickname => 'Nome profilo';

  @override
  String get redactionPhoneNumbers => 'Oscura i numeri di telefono';

  @override
  String get redactionHideNickname => 'Non mostrare il nome profilo';

  @override
  String get redactionCarrier => 'Oscura l\'operatore';

  @override
  String get redactionCountryOnly => 'Mostra solo il Paese';

  @override
  String get redactionTags => 'Tag';

  @override
  String get redactionHideTags => 'Nascondi tag';

  @override
  String get redactionIcon => 'Icona';

  @override
  String get redactionHideIcon => 'Nascondi icona';

  @override
  String get redactionRandomIcon => 'Usa un\'icona casuale';

  @override
  String get cloudSubtitle =>
      'Aiuta a migliorare la compatibilità e la stima delle dimensioni';

  @override
  String get cloudStatistics => 'Raccolta di statistiche';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud raccoglie statistiche di installazione anonimizzate per prevedere meglio le dimensioni dei profili e i problemi di compatibilità. Vengono raccolti solo dati di installazione, senza informazioni personali. La stima delle dimensioni non è disponibile se questa opzione è disattivata.';

  @override
  String get cloudEnable => 'Abilita Nekoko Cloud';

  @override
  String get cloudEnableSubtitle => 'Contribuisci a migliorare il database';

  @override
  String get cloudEstimateSize => 'Stima dimensione profilo';

  @override
  String get cloudEstimateSizeSubtitle =>
      'Prevedi lo spazio usato dai profili installati';

  @override
  String get clearIconCache => 'Svuota cache icone';

  @override
  String get clearIconCacheSubtitle =>
      'Rimuovi tutte le icone degli operatori nella cache';

  @override
  String get clearIconCacheConfirmation =>
      'Verranno rimosse tutte le icone degli operatori nella cache. Saranno scaricate di nuovo quando servono.';

  @override
  String get clearAction => 'Svuota';

  @override
  String get iconCacheCleared => 'Cache icone svuotata';

  @override
  String iconCacheClearFailed(String error) {
    return 'Impossibile svuotare la cache icone: $error';
  }

  @override
  String get notificationPermission => 'Autorizzazione alle notifiche';

  @override
  String get defaultPasswordSaved => 'Password predefinita salvata';

  @override
  String get databaseFileNotFound => 'File del database non trovato.';

  @override
  String get databaseFolderNotFound => 'Cartella del database non trovata.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'Impossibile aprire la cartella del database: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'Impossibile caricare i tag: $error';
  }

  @override
  String get toggleTorch => 'Accendi o spegni la luce';

  @override
  String get resetToDefault => 'Ripristina predefinito';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get deleteReminder => 'Elimina promemoria';

  @override
  String get readerWebBluetooth => 'Tramite il browser';

  @override
  String get readerBluetooth => 'Lettore di schede wireless';

  @override
  String get readerUsbConnect => 'Connetti lettore USB';

  @override
  String get readerUsbConnectSubtitle => 'Tramite il browser (lettori SCRP)';

  @override
  String get readerExtensionSubtitle => 'Per altri lettori di schede USB';

  @override
  String get readerRemoteSubtitle =>
      'Un lettore di schede su un altro dispositivo';

  @override
  String get errorBluetoothLost =>
      'Il lettore di schede Bluetooth non risponde. Accendilo, tienilo vicino e riprova.';

  @override
  String get copyAddress => 'Copia indirizzo';

  @override
  String get showOrHidePassword => 'Mostra o nascondi la password';

  @override
  String get addAidTooltip => 'Aggiungi AID';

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
