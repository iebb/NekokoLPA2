// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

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
  String get addBluetoothReader => 'Ajouter un lecteur Bluetooth';

  @override
  String get bluetoothSetupFailed =>
      'Impossible de configurer le lecteur Bluetooth. Vérifiez que le Bluetooth est activé et que le lecteur est à proximité, puis réessayez.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get displaySettings => 'Paramètres d\'affichage';

  @override
  String get appearance => 'Apparence';

  @override
  String get appearanceSubtitle =>
      'Personnaliser le thème, la mise en page et les préférences d\'affichage';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get themeStyle => 'Style de thème';

  @override
  String get themeStyleSubtitle => 'Choisir entre le style personnalisé et MD3';

  @override
  String get customDesign => 'Style Nekoko';

  @override
  String get stockMD3 => 'MD3 standard';

  @override
  String get waterfallLayout => 'Disposition en cascade';

  @override
  String get waterfallLayoutSubtitle =>
      'Utiliser le style Masonry sur les écrans larges';

  @override
  String get system => 'Système';

  @override
  String get light => 'Clair';

  @override
  String get dark => 'Sombre';

  @override
  String get language => 'Langue';

  @override
  String get systemLanguage => 'Langue du système';

  @override
  String get general => 'Général';

  @override
  String get ui => 'Interface';

  @override
  String get autoLoadProfiles => 'Charger automatiquement les profils';

  @override
  String get autoLoadProfilesSubtitle =>
      'Charger les profils lors de la sélection du lecteur';

  @override
  String get loadProfileIcons => 'Charger les icônes de profil';

  @override
  String get loadProfileIconsSubtitle =>
      'Récupérer les icônes depuis l\'eUICC (plus lent)';

  @override
  String get useNekokoIcons => 'Utiliser les icônes Nekoko Cloud';

  @override
  String get useNekokoIconsSubtitle =>
      'Récupérer les logos opérateurs depuis Nekoko';

  @override
  String get forceDeviceDropdown => 'Forcer la liste déroulante';

  @override
  String get forceDeviceDropdownSubtitle =>
      'Toujours utiliser une liste pour choisir l\'appareil';

  @override
  String get sizeDisplayUnit => 'Unité d\'affichage de taille';

  @override
  String get sizeDisplayUnitSubtitle => 'Format d\'unité pour le stockage';

  @override
  String get phoneFormat => 'Format de numéro de téléphone';

  @override
  String get phoneFormatSubtitle => 'Format d\'affichage des numéros';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationSettings => 'Paramètres de notification';

  @override
  String get notificationSettingsSubtitle =>
      'Configurer le traitement automatique et la suppression';

  @override
  String get notificationHistory => 'Historique des notifications';

  @override
  String get notificationHistorySubtitle =>
      'Rechercher, gérer et renvoyer les notifications';

  @override
  String get tagsAndReminders => 'Tags et Rappels';

  @override
  String get tagManager => 'Gestionnaire de tags';

  @override
  String get tagManagerSubtitle => 'Créer et modifier des tags de profil';

  @override
  String get tagReminders => 'Rappels de tags';

  @override
  String get tagRemindersSubtitle => 'Notifications basées sur les dates';

  @override
  String get manageTagsAndReminders => 'Gérer les tags et rappels';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'Configurer les tags, permissions et alertes de test';

  @override
  String get viewScheduledReminders => 'Voir les rappels programmés';

  @override
  String get viewScheduledRemindersSubtitle =>
      'Gérer vos notifications à venir';

  @override
  String get connectivity => 'Connectivité';

  @override
  String get remoteReaders => 'Lecteurs distants';

  @override
  String get remoteReadersSubtitle =>
      'Configurer les applications compagnon RemoCard';

  @override
  String get enableBle => 'Connecteur Bluetooth';

  @override
  String get enableBleSubtitle =>
      'Activer le scan et la connexion aux lecteurs Bluetooth';

  @override
  String get enableCcid => 'Connecteur USB CCID';

  @override
  String get enableCcidSubtitle =>
      'Activer les lecteurs de cartes à puce USB (CCID)';

  @override
  String get enableOmapi => 'Connecteur OMAPI';

  @override
  String get enableOmapiSubtitle => 'Activer l\'accès eUICC intégré via OMAPI';

  @override
  String get enableTmapi => 'Connecteur Telephony API';

  @override
  String get enableTmapiSubtitle =>
      'Activer l\'accès privilégié via l\'API Telephony API';

  @override
  String get readerTypes => 'Types de Lecteur';

  @override
  String get readerTypesSubtitle =>
      'Gérer les types de lecteurs activés (CCID, Bluetooth, Distant, etc.)';

  @override
  String get enabledReaderTypes => 'Types de Lecteur Activés';

  @override
  String get enabledReaderTypesSubtitle =>
      'Contrôler quels types de lecteurs sont disponibles dans l\'application';

  @override
  String get remoteReaderSettings => 'Paramètres des Lecteurs Distants';

  @override
  String get remoteReaderSettingsSubtitle =>
      'Configurer les serveurs et connexions de lecteurs distants';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle =>
      'Lecteurs de cartes à puce USB et périphériques PC/SC';

  @override
  String get phoenixReaderTitle => 'Lecteur série Phoenix';

  @override
  String get phoenixReaderSubtitle =>
      'Lecteurs RS-232 Phoenix/Smartmouse sur un port COM (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle =>
      'Lecteurs et graveurs de cartes à puce Bluetooth LE';

  @override
  String get remoteReadersTitle => 'Lecteurs Distants';

  @override
  String get remoteReadersConnectorSubtitle =>
      'Lecteurs de cartes à puce distants connectés au réseau';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'Emplacements de carte SIM intégrés via Open Mobile API';

  @override
  String get tmapiReaderTitle => 'API Telephony';

  @override
  String get tmapiReaderSubtitle => 'eSIM intégrée via Telephony API';

  @override
  String get remoteServerConfiguration => 'Configuration du Serveur Distant';

  @override
  String get remoteServerConfigurationSubtitle =>
      'Gérer les serveurs de lecteurs distants et les paramètres de connexion';

  @override
  String get enableBrowser => 'Activer le Navigateur';

  @override
  String get enableBrowserSubtitle =>
      'Afficher des onglets de navigateur supplémentaires comme Boutique, Achat ou Aide';

  @override
  String get transport => 'Transport';

  @override
  String get disableRefreshFlags =>
      'Désactiver les indicateurs de rafraîchissement';

  @override
  String get disableRefreshFlagsSubtitle =>
      'Ne s\'applique pas aux lecteurs externes';

  @override
  String get apduMaxSegmentSize => 'Taille max segment APDU';

  @override
  String get apduMaxSegmentSizeSubtitle =>
      'Taille maximale de données par bloc APDU';

  @override
  String get ensureSingleChannel => 'Garantir un canal unique';

  @override
  String get ensureSingleChannelSubtitle =>
      'Fermer les autres canaux logiques avant d\'en ouvrir un nouveau';

  @override
  String get analytics => 'Analytique et services cloud';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle => 'Analyser les données d\'installation';

  @override
  String get developer => 'Développeur';

  @override
  String get developerMode => 'Mode développeur';

  @override
  String get developerModeSubtitle =>
      'Activer les fonctionnalités de débogage avancées';

  @override
  String get exportDatabase => 'Exporter la base de données';

  @override
  String get exportDatabaseSubtitle =>
      'Sauvegarder une copie de la base locale';

  @override
  String get openDatabaseFolder => 'Ouvrir le dossier de la base de données';

  @override
  String get openDatabaseFolderSubtitle =>
      'Ouvrir le dossier contenant le fichier DB';

  @override
  String get decodeAsn1 => 'Décoder les logs ASN.1 (Lent)';

  @override
  String get decodeAsn1Subtitle => 'Impacte fortement les performances';

  @override
  String get viewAppLogs => 'Voir les logs de l\'application';

  @override
  String get viewAppLogsSubtitle => 'Voir les journaux collectés';

  @override
  String get about => 'À propos';

  @override
  String get version => 'Version';

  @override
  String get build => 'Build';

  @override
  String get checkUpdates => 'Vérifier les mises à jour';

  @override
  String get checkUpdatesSubtitle =>
      'Vérifier automatiquement les nouvelles versions au démarrage';

  @override
  String get licenses => 'Licences open source';

  @override
  String get licensesSubtitle =>
      'Informations de licence des bibliothèques open source utilisées';

  @override
  String get noUpdatesFound => 'Aucune mise à jour trouvée';

  @override
  String get profilesTitle => 'Profils';

  @override
  String get switchEstkSlot => 'Changer slot eSTK';

  @override
  String get notificationsButton => 'Notifications';

  @override
  String get downloadProfile => 'Ajouter une eSIM';

  @override
  String get reconnect => 'Reconnecter';

  @override
  String get bluetoothNotConnected => 'Bluetooth Non Connecté';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Assurez-vous que le Bluetooth est activé et que l\'appareil est à proximité. Appuyez sur connecter pour commencer à utiliser cet appareil.';

  @override
  String get bluetoothConnectionFailed => 'Échec de Connexion Bluetooth';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'Impossible de se connecter à l\'appareil Bluetooth.\n\n$error';
  }

  @override
  String get removeDevice => 'Supprimer l\'appareil';

  @override
  String get retryConnection => 'Se connecter';

  @override
  String get remoteConnectionFailed => 'Échec connexion lecteur distant';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'Assurez-vous que le serveur distant fonctionne et est accessible.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout =>
      'Délai d\'attente Bluetooth dépassé. Veuillez réessayer.';

  @override
  String get errorOmapiSecurity =>
      'L\'accès à la carte a été refusé. La carte n\'autorise peut-être pas cette application à la gérer.';

  @override
  String get errorApplicationNotFound =>
      'Cela ne ressemble pas à une carte eSIM. Les cartes SIM ordinaires ne peuvent pas contenir d\'eSIM.';

  @override
  String get changeSettings => 'Changer les paramètres';

  @override
  String get connectCompatibleReader => 'Connectez votre carte eSIM';

  @override
  String get connectReaderMessageBle =>
      'Vous pouvez aussi scanner les appareils Bluetooth si vous avez un eUICC compatible Bluetooth.';

  @override
  String get connectReaderMessageNoBle =>
      'Assurez-vous que votre lecteur CCID est connecté à l\'ordinateur.';

  @override
  String get downloadSmartCardExtension =>
      'Télécharger l\'extension Smart Card';

  @override
  String get smartCardExtensionMessage =>
      'L\'extension est requise pour accéder aux lecteurs USB CCID dans ce navigateur.';

  @override
  String get scanForBluetooth => 'Scanner Bluetooth';

  @override
  String get connectRemote => 'Connexion distante';

  @override
  String get noCardDetected => 'Aucune carte détectée';

  @override
  String get noCardDetectedMessage =>
      'Aucun eUICC supporté ou actif trouvé dans cet emplacement.';

  @override
  String get noDataLoaded => 'Non connecté';

  @override
  String get loadProfiles => 'Connecter';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get disconnecting => 'Déconnexion...';

  @override
  String get profilesEmpty => 'Aucun profil sur la carte';

  @override
  String get profilesEmptyMessage => 'Cette carte eUICC est vide.';

  @override
  String get renameProfile => 'Renommer le profil';

  @override
  String get nickname => 'Surnom';

  @override
  String get enterProfileNickname => 'Entrer un surnom';

  @override
  String get profileNicknameNote =>
      'Note : Les tags sont gérés séparément via le menu \'Gestionnaire de tags\'.';

  @override
  String get useProfileIcon => 'Utiliser l\'icône du profil';

  @override
  String get useProfileIconSubtitle => 'Icône de la carte eSIM';

  @override
  String get removeCustomIcon => 'Supprimer l\'icône personnalisée';

  @override
  String get noRemoteIcon => 'Pas d\'icône distante pour cet opérateur';

  @override
  String get cancel => 'Annuler';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get refresh => 'Actualiser';

  @override
  String get initializing => 'Initialisation...';

  @override
  String get refreshingProfiles => 'Actualisation des profils...';

  @override
  String get retrievingEid => 'Récupération EID et infos...';

  @override
  String get updatingProfile => 'Mise à jour du profil...';

  @override
  String get manageIsdR => 'Gérer les AID ISD-R';

  @override
  String get manageIsdRSubtitle =>
      'Configurer les ID d\'application par défaut pour l\'eUICC';

  @override
  String get transportFailed => 'Échec du transport';

  @override
  String get remoteTransportFailedMessage =>
      'Connecté au serveur distant, mais la commande a échoué. Cela signifie généralement que l\'appareil distant est momentanément occupé ou déconnecté de la carte. Souhaitez-vous réessayer ?';

  @override
  String get retry => 'Réessayer';

  @override
  String get scanningForReaders => 'Recherche de lecteurs...';

  @override
  String get switchedEstkSlot => 'Slot eSTK changé';

  @override
  String get scanningForUnresponsiveDevices =>
      'Recherche d\'appareils qui ne répondent pas...';

  @override
  String get resettingConnection => 'Réinitialisation de la connexion...';

  @override
  String get connectingToReader => 'Connexion au lecteur...';

  @override
  String get waitingForBluetooth =>
      'En attente de l\'activation du Bluetooth...';

  @override
  String get connectingOverBluetooth => 'Connexion par Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Connexion par Bluetooth (tentative $attempt sur $total)...';
  }

  @override
  String get discoveringReaderServices =>
      'Recherche des services du lecteur...';

  @override
  String get settingUpBluetoothLink =>
      'Configuration de la liaison Bluetooth...';

  @override
  String get authenticatingWithReader =>
      'Authentification auprès du lecteur...';

  @override
  String get initializingReader => 'Initialisation du lecteur...';

  @override
  String get switchingReaderToEuiccMode =>
      'Passage du lecteur en mode eUICC...';

  @override
  String get waitingForReaderRestart =>
      'En attente du redémarrage du lecteur...';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get retrievingProfiles => 'Récupération des profils...';

  @override
  String get savingProfileMetadata =>
      'Enregistrement des métadonnées du profil...';

  @override
  String get enablingProfile => 'Activation du profil...';

  @override
  String get disablingProfile => 'Désactivation du profil...';

  @override
  String get deleteProfile => 'Supprimer le profil';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return 'Voulez-vous vraiment supprimer le profil $profileName ?\nCette action est irréversible. La plupart des QR codes ne fonctionnent qu\'une fois, il vous en faudra peut-être un nouveau de votre opérateur.';
  }

  @override
  String get deletingProfile => 'Suppression du profil...';

  @override
  String get deleting => 'Suppression...';

  @override
  String get dataUsage => 'Consommation de données';

  @override
  String get details => 'Détails';

  @override
  String get rename => 'Renommer';

  @override
  String get changeIcon => 'Changer l\'icône';

  @override
  String get manageTags => 'Gérer les tags';

  @override
  String get copyIccid => 'Copier l\'ICCID';

  @override
  String get notificationProcessingError =>
      'Impossible d\'effectuer des opérations pendant le traitement des notifications';

  @override
  String get operationInProgressError =>
      'Opération en cours, veuillez patienter';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID copié : $iccid';
  }

  @override
  String get operationRestricted => 'Opération restreinte';

  @override
  String get notificationProcessingDownloadError =>
      'Les notifications sont toujours en cours de traitement. Veuillez attendre la fin du traitement avant de télécharger de nouveaux profils.';

  @override
  String get operational => 'Opérationnel';

  @override
  String get test => 'Test';

  @override
  String get provisioning => 'Provisionnement';

  @override
  String get profileDetails => 'Détails du profil';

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
      'Informations de l\'eUICC pour cet emplacement de profil.';

  @override
  String get enabled => 'Activé';

  @override
  String get disabled => 'Désactivé';

  @override
  String get tagsManagedSeparately =>
      'Note : Les tags sont gérés séparément via le menu \'Gérer les tags\'.';

  @override
  String get changeProfileIcon => 'Changer l\'icône du profil';

  @override
  String get selectFromGallery => 'Sélectionner dans la galerie';

  @override
  String get nekokoOperatorIcon => 'Icône opérateur Nekoko';

  @override
  String get iconFromEsim => 'Icône de la carte eSIM';

  @override
  String updateIconFailed(Object error) {
    return 'Échec de la mise à jour de l\'icône : $error';
  }

  @override
  String get failedToReadImage => 'Échec de la lecture du fichier image';

  @override
  String get failedToProcessImage => 'Échec du traitement de l\'image';

  @override
  String get customIconSet => 'Icône personnalisée définie avec succès';

  @override
  String get noMccMnc => 'Aucun MCC/MNC disponible pour ce profil';

  @override
  String get fetchingRemoteIcon => 'Récupération de l\'icône distante...';

  @override
  String get remoteIconSaved =>
      'Icône distante enregistrée comme icône personnalisée';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'Échec de la récupération de l\'icône distante : $error';
  }

  @override
  String get noProfileIcon => 'Aucune icône de profil disponible';

  @override
  String get profileIconSaved =>
      'Icône de profil enregistrée comme icône personnalisée';

  @override
  String get customIconRemoved => 'Icône personnalisée supprimée';

  @override
  String get failed => 'Échoué';

  @override
  String euiccError(Object action) {
    return 'L\'eUICC a renvoyé une erreur lors de la tentative de $action du profil.';
  }

  @override
  String get dismiss => 'Ignorer';

  @override
  String get dataPlan => 'Forfait de données';

  @override
  String get used => 'utilisé';

  @override
  String get total => 'total';

  @override
  String expires(Object date) {
    return 'Expire le : $date';
  }

  @override
  String get close => 'Fermer';

  @override
  String get server => 'Serveur';

  @override
  String get switchFailed => 'Le changement a échoué';

  @override
  String get deviceRefreshFailed => 'L\'actualisation de l\'appareil a échoué';

  @override
  String get euiccOptions => 'Options eUICC';

  @override
  String get euiccInfo => 'Infos eUICC';

  @override
  String get hideEid => 'Masquer l\'EID';

  @override
  String get showEid => 'Afficher l\'EID';

  @override
  String get copyEid => 'Copier l\'EID';

  @override
  String get eidCopied => 'EID copié dans le presse-papiers';

  @override
  String get connectRemotes => 'Connecter serveurs distants';

  @override
  String get configureRemotes => 'Configurer serveurs distants';

  @override
  String get connectingToRemoteReaders =>
      'Connexion aux lecteurs distants en arrière-plan...';

  @override
  String get noRemoteReadersFound => 'Aucun lecteur distant trouvé';

  @override
  String connectedRemoteReaders(Object count) {
    return '$count lecteur(s) distant(s) connecté(s)';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'Échec de la connexion aux lecteurs distants : $error';
  }

  @override
  String get remoteReaderPassword => 'Mot de passe du lecteur distant';

  @override
  String get remoteReaderPasswordSubtitle =>
      'Ce lecteur distant nécessite un mot de passe.';

  @override
  String get password => 'Mot de passe';

  @override
  String get deleteConnection => 'Supprimer la connexion';

  @override
  String get connect => 'Connecter';

  @override
  String get remoteReaderConnectionFailed =>
      'Échec de connexion du lecteur distant';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'Assurez-vous que le serveur distant fonctionne et est accessible.\n\n$error';
  }

  @override
  String get connectReader => 'Connectez un lecteur compatible pour commencer.';

  @override
  String get connectReaderSubtitleBle =>
      'Vous utilisez un lecteur de cartes Bluetooth ? Allumez-le, gardez-le à proximité et lancez la recherche. Vous utilisez un lecteur USB ? Insérez-y la carte et branchez-le.';

  @override
  String get connectReaderSubtitleCcid =>
      'Insérez votre carte eSIM dans un lecteur de cartes USB, puis branchez le lecteur.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Vérifiez que votre lecteur Phoenix (série) est branché et activez-le dans Paramètres → Types de Lecteur.';

  @override
  String get connectReaderSubtitleDesktop =>
      'Vérifiez que votre lecteur CCID est connecté. Vous utilisez un lecteur série Phoenix ? Activez-le dans Paramètres → Types de Lecteur.';

  @override
  String get downloadExtension => 'Télécharger l\'extension Smart Card';

  @override
  String get downloadExtensionSubtitle =>
      'L\'extension est requise pour accéder aux lecteurs USB CCID dans ce navigateur.';

  @override
  String get cardUnsupported => 'Carte non supportée';

  @override
  String get cardUnsupportedSubtitle =>
      'Il s\'agit peut-être d\'une carte SIM ordinaire, qui ne peut pas contenir d\'eSIM, ou d\'une carte que ce lecteur ne peut pas utiliser. Si une autre application utilise la carte, fermez-la et réessayez.';

  @override
  String get omapiWelcome =>
      'Bonne nouvelle — votre appareil supporte l\'OMAPI et est très probablement compatible avec les cartes eUICC amovibles !';

  @override
  String get supportedDevices => 'Appareils supportés';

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
  String get aboutAram => 'À propos d\'ARA-M';

  @override
  String get accessDenied => 'Accès refusé';

  @override
  String get accessDeniedSubtitle =>
      'Le fabricant de la carte choisit les applications autorisées à la gérer, et celle-ci ne figure pas sur la liste. La carte peut néanmoins fonctionner dans un lecteur externe.';

  @override
  String get noCardDetectedSubtitle =>
      'Insérez votre carte eSIM, puis touchez Actualiser.';

  @override
  String get noProfilesInstalled =>
      'Aucune eSIM sur cette carte pour l\'instant';

  @override
  String get noProfilesInstalledSubtitle =>
      'Votre carte fonctionne. Ajoutez l\'eSIM que votre opérateur mobile vous a fournie sous forme de QR code ou de code d\'activation.';

  @override
  String get cardRefreshingTitle => 'Actualisation de la carte';

  @override
  String get cardRefreshingMessage =>
      'La carte met actuellement à jour son état. La liste des profils ne peut pas être récupérée pour le moment. Veuillez patienter quelques secondes, puis réessayer.';

  @override
  String get useRemoteIcon => 'Utiliser l\'icône distante';

  @override
  String get bleDisconnectedTitle => 'Connexion Bluetooth perdue';

  @override
  String get bleDisconnectedMessage =>
      'La connexion au lecteur de carte a été brusquement perdue. Assurez-vous qu\'il est à proximité et allumé.';

  @override
  String get cardStuckRefreshingMessage =>
      'Changement d\'état du profil en cours - réinsérez manuellement la carte SIM si cela bloque.';

  @override
  String get cardNeedsReplugTitle => 'Réinsérez la carte SIM';

  @override
  String get cardNeedsReplugMessage =>
      'La carte ne peut pas être gérée pour le moment. Retirez-la, réinsérez-la, puis réessayez.';

  @override
  String get activationCodeTitle => 'Votre code d\'activation';

  @override
  String get activationCodeSubtitle =>
      'Votre opérateur mobile vous fournit un QR code ou un code d\'activation. Utilisez celui que vous avez.';

  @override
  String get fullActivationCodeLabel => 'Code d\'activation';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'Coller depuis le presse-papiers';

  @override
  String get selectFromGalleryTooltip => 'Sélectionner dans la galerie';

  @override
  String get scanQrCodeTooltip => 'Scanner le QR code';

  @override
  String get smdpAddressLabel => 'Adresse SM-DP+';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'ID de correspondance';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'OID SM-DP+';

  @override
  String get confirmationCodeLabel => 'Code de confirmation';

  @override
  String get confirmationCodeHint => 'Entrez le code secret';

  @override
  String get continueButton => 'Continuer';

  @override
  String get invalidLpaClipboard =>
      'Le texte copié ne contient pas de code d\'activation. Les codes d\'activation commencent par LPA:1\$.';

  @override
  String get invalidFqdnFormat =>
      'Saisissez un nom de serveur, par exemple smdp.io';

  @override
  String get invalidMatchingIdChars =>
      'L\'ID de correspondance contient des caractères invalides';

  @override
  String get invalidOidFormat => 'Format OID invalide (ex: 1.2.840...)';

  @override
  String get activationCodeRequired =>
      'Saisissez d\'abord votre code d\'activation';

  @override
  String get invalidLpaFormatGeneric =>
      'Ce n\'est pas un code d\'activation eSIM. Ils commencent par LPA:1\$.';

  @override
  String get smdpAddressRequired => 'L\'adresse SM-DP+ est requise';

  @override
  String get loadingNotifications => 'Chargement des notifications...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle =>
      'Expérimental ; nécessite un lecteur externe compatible';

  @override
  String get vowifiDisclaimerTitle => 'Activer la VoWiFi expérimentale ?';

  @override
  String get vowifiDisclaimerBody =>
      'La VoWiFi est expérimentale. Elle communique directement avec votre opérateur mobile et ne fonctionne qu\'avec un lecteur SIM/eSIM externe compatible prenant en charge les APDU brutes. La compatibilité des opérateurs et des lecteurs peut varier.';

  @override
  String get vowifiAutoRenewTitle => 'Renouveler automatiquement les sessions';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Renouvelle les sessions dont il reste moins de 10 % du temps, en changeant de profil et en s\'authentifiant si nécessaire.';

  @override
  String get vowifiAutoRenewEnabled => 'Renouvellement automatique activé';

  @override
  String get vowifiAutoRenewDue =>
      'Renouvellement à effectuer (<10 % restants)';

  @override
  String get processing => 'Traitement...';

  @override
  String get analyzingImage => 'Analyse de l\'image...';

  @override
  String get noQrFoundInImage => 'Aucun QR code trouvé dans l\'image';

  @override
  String get invalidAcInImage => 'Code d\'activation invalide dans l\'image';

  @override
  String get invalidAcFormatDetailed =>
      'Format de code d\'activation invalide. Doit commencer par LPA:1\$...';

  @override
  String get downloadProfileTitle => 'Ajouter une eSIM';

  @override
  String get connectingToEuicc => 'Connexion à la carte...';

  @override
  String get gettingChallenge => 'Lecture de la carte...';

  @override
  String get authenticatingWithSmdp => 'Contact avec votre opérateur...';

  @override
  String get verifyingSignatures =>
      'Vérification de l\'identité de l\'opérateur...';

  @override
  String get retrievingMetadata => 'Recherche de votre eSIM...';

  @override
  String get preparingDownload => 'Préparation du téléchargement...';

  @override
  String get preparingEuicc => 'Préparation de la carte...';

  @override
  String get fetchingProfilePackage => 'Téléchargement de l\'eSIM...';

  @override
  String installing(Object sent, Object total) {
    return 'Installation en cours. Gardez la carte connectée.\n$sent / $total octets';
  }

  @override
  String get finalizing => 'Finalisation...';

  @override
  String get profileInstalledSuccessfully => 'Profil installé avec succès !';

  @override
  String get provider => 'Fournisseur';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'Stockage';

  @override
  String get free => 'Libre';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'Exporter les certificats';

  @override
  String get euiccCert => 'Cert. eUICC';

  @override
  String get eumCert => 'Cert. EUM';

  @override
  String get enterConfirmationCode =>
      'Entrez le code requis par votre opérateur';

  @override
  String get confirmationCodeRequired => 'Le code de confirmation est requis';

  @override
  String get download => 'Télécharger';

  @override
  String get installationSuccessful => 'eSIM ajoutée';

  @override
  String get installationSuccessMessage =>
      'Elle est sur votre carte. Activez-la pour commencer à l\'utiliser.';

  @override
  String get consumed => 'Consommé';

  @override
  String get enableProfileNow => 'L\'activer maintenant';

  @override
  String get done => 'Terminé';

  @override
  String get profileEnabledSuccessfully => 'Profil activé avec succès';

  @override
  String get enterNewProfileName =>
      'Entrez un nouveau nom pour ce profil pour vous aider à l\'identifier plus facilement.';

  @override
  String get profileName => 'Nom du profil';

  @override
  String get profileNameHint => 'ex: Voyage';

  @override
  String get profileRenamedSuccessfully => 'Profil renommé avec succès';

  @override
  String get downloadFailed => 'L\'eSIM n\'a pas été ajoutée';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get savedSuccessfully => 'Enregistré avec succès';

  @override
  String get saveCertificate => 'Enregistrer le certificat';

  @override
  String get searchingForReaders => 'Recherche de lecteurs...';

  @override
  String get initializationError => 'Erreur d\'initialisation';

  @override
  String get noReadersFound => 'Aucun lecteur trouvé';

  @override
  String get noReadersFoundMessage =>
      'Insérez un lecteur compatible ou recherchez des appareils BLE pour gérer vos profils eSIM.';

  @override
  String get scanBle => 'Rechercher en BLE';

  @override
  String get reminderDetails => 'Détails du rappel';

  @override
  String get profileNotFound => 'Profil introuvable';

  @override
  String get resending => 'Renvoi...';

  @override
  String get noAddressInNotification =>
      'Aucune adresse dans les données de notification';

  @override
  String get sentSuccessfully => 'Envoyé avec succès';

  @override
  String get sendFailed => 'Échec de l\'envoi';

  @override
  String get copiedCurl => 'Commande cURL copiée dans le presse-papiers';

  @override
  String get noAddressToExport => 'Aucune adresse à exporter';

  @override
  String get noHistoryAvailable => 'Aucun historique disponible';

  @override
  String get searchByIccid => 'Rechercher par ICCID...';

  @override
  String get resendNotification => 'Renvoyer la notification';

  @override
  String get exportAsCurl => 'Exporter en cURL';

  @override
  String get viewDetails => 'Voir les détails';

  @override
  String get deleteEntry => 'Supprimer l\'entrée';

  @override
  String activeReminders(int count) {
    return '$count rappels actifs';
  }

  @override
  String get noScheduledReminders => 'Aucun rappel programmé';

  @override
  String get remindersAppearWhen =>
      'Les rappels apparaissent lorsque vous ajoutez des tags de date aux profils.';

  @override
  String activeTagsCount(int count) {
    return '$count tags actifs sur tous les profils';
  }

  @override
  String get searchTagsOrProfiles => 'Rechercher des tags ou des profils...';

  @override
  String get noTagsFound => 'Aucun tag trouvé';

  @override
  String get addTagsFromProfileMenu =>
      'Ajoutez des tags à vos profils depuis le menu d\'édition pour les voir ici.';

  @override
  String get expired => 'Expiré';

  @override
  String daysLeft(int count) {
    return '$count j restants';
  }

  @override
  String hoursLeft(int count) {
    return '$count h restantes';
  }

  @override
  String get expiresSoon => 'Expire bientôt';

  @override
  String get soon => 'bientôt';

  @override
  String get activeTags => 'Tags actifs';

  @override
  String get addNewTag => 'Ajouter un tag';

  @override
  String get noTagsAssigned => 'Aucun tag attribué à ce profil';

  @override
  String get textTagHint => 'Tag texte (ex. Travail, Voyage)';

  @override
  String get addDateExpiryTag => 'Ajouter un tag de date/expiration';

  @override
  String get addNoteOptional => 'Ajouter une note (facultatif)';

  @override
  String get add => 'Ajouter';

  @override
  String get noteHint => 'ex. Expiration, 10 Go, etc.';

  @override
  String get invalidHexString => 'Chaîne hexadécimale invalide';

  @override
  String get resetToDefaults => 'Réinitialiser les valeurs par défaut';

  @override
  String get resetToDefaultsSuccess => 'Valeurs par défaut restaurées';

  @override
  String get addAidHex => 'Ajouter un AID (hex)';

  @override
  String get manageAutoNotif =>
      'Gérer le traitement automatique des notifications';

  @override
  String get automaticProcessing => 'TRAITEMENT AUTOMATIQUE';

  @override
  String get notifProcessingInfo =>
      'Le traitement des notifications facilite la synchronisation entre votre eUICC et le serveur SM-DP+ (opérateur). Supprimer les notifications envoyées permet de garder le stockage de votre carte propre.';

  @override
  String get enabling => 'Activation';

  @override
  String get afterEnabling => 'Après l\'activation d\'un profil';

  @override
  String get disabling => 'Désactivation';

  @override
  String get afterDisabling => 'Après la désactivation d\'un profil';

  @override
  String get installation => 'Installation';

  @override
  String get afterDownload => 'Après le téléchargement d\'un profil';

  @override
  String get deletion => 'Suppression';

  @override
  String get afterDeletion => 'Après la suppression d\'un profil';

  @override
  String get autoSend => 'Envoi automatique';

  @override
  String get autoSendSubtitle => 'Envoyer automatiquement au serveur';

  @override
  String get autoRemove => 'Suppression automatique';

  @override
  String get autoRemoveSubtitle => 'Supprimer de la carte après l\'envoi';

  @override
  String get removeWithoutSending => 'Supprimer sans envoyer';

  @override
  String get removeWithoutSendingSubtitle =>
      'À utiliser avec précaution : le serveur ne sera pas notifié';

  @override
  String get permissionsActive => 'Permissions actives';

  @override
  String get permissionsRequired => 'Permissions requises';

  @override
  String get appCanSendNotif =>
      'L\'application peut envoyer des notifications système';

  @override
  String get requiredForReminders => 'Nécessaire pour les alertes de rappel';

  @override
  String get unsupportedPlatformCheck =>
      'La vérification des permissions n\'est pas prise en charge sur cette plateforme. Veuillez effectuer un test manuel.';

  @override
  String get couldNotVerifyStatus =>
      'Impossible de vérifier l\'état. Veuillez consulter les Paramètres manuellement.';

  @override
  String get testNotificationTitle => 'Notification de test';

  @override
  String get seconds => 'secondes';

  @override
  String get startTest => 'Démarrer le test';

  @override
  String get sendingNotif => 'Envoi...';

  @override
  String get hostIpLabel => 'Nom d\'hôte / IP';

  @override
  String get portLabel => 'Port';

  @override
  String get passwordOptionalLabel => 'Mot de passe (facultatif)';

  @override
  String get configuredServers => 'Serveurs configurés';

  @override
  String get secureHttps => 'Sécurisé (HTTPS)';

  @override
  String get insecureHttp => 'Non sécurisé (HTTP)';

  @override
  String get urlCopied => 'URL copiée';

  @override
  String get serverAddedSuccessfully => 'Serveur ajouté avec succès';

  @override
  String get authFailedCheckPassword =>
      'Échec de l\'authentification. Vérifiez le mot de passe.';

  @override
  String get addNewServer => 'Ajouter un serveur';

  @override
  String get autoLoadRemotes =>
      'Charger automatiquement les appareils distants';

  @override
  String get autoLoadRemotesSubtitle =>
      'Se connecter automatiquement aux serveurs configurés au démarrage de l\'application';

  @override
  String get getRemoCardGitHub => 'Obtenir RemoCard sur GitHub';

  @override
  String get instructions => 'Instructions :';

  @override
  String get instruction1 =>
      '1. Installez l\'application RemoCard sur vos appareils Android.';

  @override
  String get instruction2 =>
      '2. Démarrez le serveur dans chaque application RemoCard.';

  @override
  String get instruction3 => '3. Saisissez les adresses IP ici.';

  @override
  String get instruction4 =>
      '4. Tous les emplacements SIM distants apparaîtront dans la liste des appareils.';

  @override
  String get appLogsCopied => 'Journaux copiés dans le presse-papiers';

  @override
  String get aramInfoTitle => 'Informations ARA-M';

  @override
  String get aramInfoSubtitle => 'Détails de l\'Access Rule Applet';

  @override
  String get whatIsAram => 'Qu\'est-ce que l\'ARA-M ?';

  @override
  String get aramDescription =>
      'L\'Access Rule Applet (ARA-M) est un mécanisme présent sur les eUICC (eSIM) et les cartes SIM qui définit quelles applications sont autorisées à gérer des profils ou à effectuer des opérations de bas niveau. Si l\'empreinte de l\'application ne figure pas dans la liste d\'autorisation ARA-M de la carte, le système Android bloquera l\'accès, ce qui provoquera une erreur « Accès refusé ».';

  @override
  String get appCertHashes => 'Empreintes du certificat de l\'application';

  @override
  String get aramHashInstruction =>
      'Pour accorder l\'accès à cette application, vous devrez peut-être ajouter l\'empreinte de certificat SHA-1 suivante aux règles ARA-M de votre carte. Cette empreinte est propre au certificat de votre version actuelle de l\'application.';

  @override
  String get aramSigningHistoryInstruction =>
      'Pour assurer la compatibilité entre les versions d\'Android, ajoutez toutes les empreintes de certificat SHA-1 ci-dessous aux règles ARA-M de votre carte. Après un changement de clé de signature, différentes versions d\'Android peuvent vérifier différents certificats issus de l\'historique de signature vérifié.';

  @override
  String get certSha1Hash => 'Empreinte SHA-1 du certificat';

  @override
  String get unavailable => 'Indisponible';

  @override
  String get troubleshooting => 'Dépannage';

  @override
  String get troubleStep1 =>
      'Assurez-vous d\'utiliser le bon lecteur de carte.';

  @override
  String get troubleStep2 =>
      'Si vous utilisez une carte physique, vérifiez s\'il s\'agit d\'une carte de test ou d\'une carte de production (les cartes de production verrouillent souvent l\'ARA-M).';

  @override
  String get troubleStep3 =>
      'Les empreintes ci-dessus dépendent de la version de l\'application utilisée : Debug, Regular ou Privileged (Magisk).';

  @override
  String get troubleStep4 =>
      'Envisagez d\'utiliser la version Privileged (Magisk), qui peut contourner certaines restrictions des API Android.';

  @override
  String get hashCopied => 'Empreinte copiée dans le presse-papiers';

  @override
  String get aidCopied => 'AID copié dans le presse-papiers';

  @override
  String get lastSeen => 'Dernière détection';

  @override
  String get unknownProvider => 'Fournisseur inconnu';

  @override
  String get unknownProfile => 'Profil inconnu';

  @override
  String get tags => 'Tags';

  @override
  String get noTags => 'Aucun tag';

  @override
  String records(int count) {
    return '$count enregistrements';
  }

  @override
  String get bytes => 'octets';

  @override
  String get responseCode => 'Code de réponse';

  @override
  String get responseBody => 'Corps de la réponse';

  @override
  String get type => 'Type';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profils',
      one: '1 profil',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'AID ISD-R';

  @override
  String get configureDefaultAids =>
      'Configurer les identifiants d\'application par défaut';

  @override
  String get addAidHexHint => 'Ajouter un AID (hex)';

  @override
  String get notificationProcessing => 'Notifications';

  @override
  String get manageAutoNotification =>
      'Gérer le traitement automatique des notifications';

  @override
  String get notificationProcessingHelp =>
      'Le traitement des notifications facilite la synchronisation entre votre eUICC et le serveur SM-DP+ (opérateur). Supprimer les notifications envoyées permet de garder le stockage de votre carte propre.';

  @override
  String get notificationProcessingTimings => 'Moments de traitement';

  @override
  String get notificationProcessingTimingsHelp =>
      'Choisissez quand le traitement automatique des notifications s\'exécute. Certains moments critiques pour la sécurité ne peuvent être désactivés que lorsque le mode développeur est activé.';

  @override
  String get afterEnablingProfile => 'Après l\'activation d\'un profil';

  @override
  String get afterDisablingProfile => 'Après la désactivation d\'un profil';

  @override
  String get afterProfileDownload => 'Après le téléchargement d\'un profil';

  @override
  String get afterProfileDeletion => 'Après la suppression d\'un profil';

  @override
  String get initialLoad => 'Chargement initial';

  @override
  String get processNotificationsOnInitialLoad =>
      'Traiter les notifications une fois le chargement des profils terminé';

  @override
  String get afterSwitchingProfile => 'Après un changement de profil';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'Traiter les notifications après l\'activation ou la désactivation d\'un profil';

  @override
  String get beforeProfileDownload => 'Avant le téléchargement d\'un profil';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'Traiter les notifications avant de démarrer le téléchargement d\'un profil';

  @override
  String get afterProfileInstalled => 'Après l\'installation d\'un profil';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'Traiter les notifications après l\'installation d\'un profil';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'Traiter les notifications après la suppression d\'un profil';

  @override
  String get developerModeRequiredToDisableTiming =>
      'Activez le mode développeur pour désactiver ce moment.';

  @override
  String get sendToServerAutomatically => 'Envoyer automatiquement au serveur';

  @override
  String get removeFromCardAfterSending =>
      'Supprimer de la carte après l\'envoi';

  @override
  String get removeWithoutSendingCaution =>
      'À utiliser avec précaution : le serveur ne sera pas notifié';

  @override
  String get reminderSettings => 'Paramètres des rappels';

  @override
  String get appCanSendNotifications =>
      'L\'application peut envoyer des notifications système';

  @override
  String get requiredForReminderAlerts =>
      'Nécessaire pour les alertes de rappel';

  @override
  String get enable => 'Activer';

  @override
  String get permissionCheckNotSupported =>
      'La vérification des permissions n\'est pas prise en charge sur cette plateforme. Veuillez effectuer un test manuel.';

  @override
  String get testNotification => 'Notification de test';

  @override
  String get notificationsDisabledMessage =>
      'Les notifications sont désactivées. Activez-les dans les paramètres système pour recevoir des rappels.';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get applicationLogs => 'Journaux de l\'application';

  @override
  String get refreshReload => 'Actualiser/Recharger';

  @override
  String get toggleAutoScroll => 'Activer/désactiver le défilement automatique';

  @override
  String get refreshDevices => 'Actualiser les appareils';

  @override
  String get scanBluetooth => 'Rechercher en Bluetooth';

  @override
  String get lessThan1Kb => '< 1 Ko';

  @override
  String get connectionFailed => 'Échec de la connexion';

  @override
  String get downloadRemoCard => 'Télécharger RemoCard';

  @override
  String get remoCardAndroidApp => 'Application Android pour télécommandes';

  @override
  String get resentSuccessfully => 'Renvoyé avec succès';

  @override
  String get resendFailed => 'Échec du renvoi';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'Séquence';

  @override
  String get date => 'Date';

  @override
  String errorWithDetails(String error) {
    return 'Erreur : $error';
  }

  @override
  String exportFailed(String error) {
    return 'Échec de l\'exportation : $error';
  }

  @override
  String get sasAccreditation => 'Accréditation SAS';

  @override
  String get firmwareVersion => 'Version du micrologiciel';

  @override
  String get beeSimFirmwareAction => 'Mettre à jour le firmware BeeSIM';

  @override
  String get beeSimFirmwareTitle => 'Mise à jour du firmware BeeSIM';

  @override
  String get beeSimFirmwareWarning =>
      'Une mise à jour du firmware BeeSIM est disponible. Gardez la carte alimentée, le Bluetooth connecté et l\'application ouverte jusqu\'à la fin de l\'opération. Interrompre la mise à jour peut rendre la carte temporairement inutilisable.';

  @override
  String get beeSimFirmwareConfirm => 'Mettre à jour le firmware';

  @override
  String get platformSupport => 'SUPPORT DE PLATEFORME';

  @override
  String get rspVersion => 'Version RSP';

  @override
  String get bppVersion => 'Version BPP';

  @override
  String get gpVersion => 'Version GlobalPlatform';

  @override
  String get certInfrastructure => 'INFRASTRUCTURE DE CERTIFICATS';

  @override
  String get configuredAddresses => 'ADRESSES CONFIGURÉES';

  @override
  String get defaultSmdpAddress => 'SM-DP+ par défaut';

  @override
  String get rootDsAddress => 'SM-DS racine';

  @override
  String get euiccSignCi => 'CI de signature eUICC';

  @override
  String get euiccVerifyCi => 'CI de vérification eUICC';

  @override
  String get none => 'Aucun';

  @override
  String keysCount(int count) {
    return '$count clé(s)';
  }

  @override
  String get state => 'État';

  @override
  String get profileClass => 'Classe';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'SPÉCIFICATIONS EUICC';

  @override
  String get sending => 'Envoi...';

  @override
  String get failedToSaveTags => 'Échec de l\'enregistrement des tags';

  @override
  String get note => 'Note';

  @override
  String get notificationDetails => 'Détails de la notification';

  @override
  String get unknown => 'Inconnu';

  @override
  String get status => 'État';

  @override
  String get sent => 'Envoyé';

  @override
  String get pending => 'En attente';

  @override
  String get notifTypeInstall => 'Installer';

  @override
  String get notifTypeDelete => 'Supprimer';

  @override
  String get notifTypeEnable => 'Activer';

  @override
  String get notifTypeDisable => 'Désactiver';

  @override
  String get notifTypeRpmEnable => 'RPM Activer';

  @override
  String get notifTypeRpmDisable => 'RPM Désactiver';

  @override
  String get notifTypeRpmDelete => 'RPM Supprimer';

  @override
  String get notifTypeLoadRpm => 'Charger RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return 'Voulez-vous vraiment supprimer la notification #$seq ?';
  }

  @override
  String get notificationRemoved => 'Notification supprimée';

  @override
  String failedToRemove(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get curlCopied => 'Commande cURL copiée dans le presse-papiers';

  @override
  String failedToGenerateCurl(String error) {
    return 'Échec de la génération de cURL : $error';
  }

  @override
  String get noNotificationAddress =>
      'Aucune adresse de notification disponible';

  @override
  String get sendingNotification => 'Envoi de la notification...';

  @override
  String get notifSentSuccessfully => 'Notification envoyée avec succès';

  @override
  String get failedToSendNotification => 'Échec de l\'envoi de la notification';

  @override
  String errorSendingNotification(String error) {
    return 'Erreur lors de l\'envoi de la notification : $error';
  }

  @override
  String pendingCount(int count) {
    return '$count en attente';
  }

  @override
  String get currentReader => 'Lecteur actuel';

  @override
  String get errorLoadingNotifications =>
      'Erreur lors du chargement des notifications';

  @override
  String get allCaughtUp => 'Vous êtes à jour';

  @override
  String get sequence => 'Séquence';

  @override
  String get operation => 'Opération';

  @override
  String get profileNameLabel => 'Nom du profil';

  @override
  String get failedToSend => 'Échec de l\'envoi';

  @override
  String get onCard => 'Sur la carte';

  @override
  String get sendNotification => 'Envoyer la notification';

  @override
  String get deleteNotification => 'Supprimer la notification';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get batchDownloadTitle => 'Téléchargement par lot';

  @override
  String get batchDownloadHint =>
      'Collez plusieurs codes LPA ici (un par ligne, 20 maximum)';

  @override
  String foundLpaCodes(int count) {
    return '$count codes LPA trouvés';
  }

  @override
  String get startBatch => 'Démarrer le lot';

  @override
  String get noLpaCodesFound => 'Aucun code LPA valide trouvé';

  @override
  String get insufficientSpaceStoppingBatch =>
      'Espace insuffisant. Arrêt du téléchargement par lot.';

  @override
  String get exportCsv => 'Exporter en CSV';

  @override
  String get exportedSuccessfully => 'Exporté avec succès';

  @override
  String get exportResults => 'Exporter les résultats';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'Code de confirmation';

  @override
  String get size => 'Taille';

  @override
  String get message => 'Message';

  @override
  String get remainingSpace => 'Espace restant';

  @override
  String get stopBatch => 'Arrêter le lot';

  @override
  String get stopping => 'Arrêt...';

  @override
  String get remove => 'Supprimer';

  @override
  String get updateAvailable => 'Mise à jour disponible';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'Une nouvelle version de $appName est disponible (v$version b$build). Voulez-vous la mettre à jour maintenant ?';
  }

  @override
  String get updateAction => 'Mettre à jour';

  @override
  String get later => 'Plus tard';

  @override
  String get changelog => 'Journal des modifications';

  @override
  String get sortBy => 'Trier par';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'Pays';

  @override
  String get sortAscending => 'Croissant';

  @override
  String get sortDescending => 'Décroissant';

  @override
  String get searchProfiles => 'Rechercher des profils...';

  @override
  String get noProfilesMatch => 'Aucun profil ne correspond à votre recherche.';

  @override
  String get sortDefault => 'Par défaut';

  @override
  String get sortNickname => 'Surnom';

  @override
  String get showProfileSearch => 'Afficher la recherche de profils';

  @override
  String get showProfileSearchSubtitle =>
      'Afficher la barre de recherche et de tri dans la liste des profils';

  @override
  String get noReaderFound =>
      'Aucun lecteur trouvé. Veuillez connecter votre adaptateur eUICC.';

  @override
  String get readyToInstallProfile => 'Prêt à installer le profil.';

  @override
  String get downloadHere => 'Télécharger ici';

  @override
  String get manage => 'Gérer';

  @override
  String get buyCard => 'Carte';

  @override
  String get buyData => 'Données';

  @override
  String get selectDevice => 'Sélectionner un appareil';

  @override
  String get selectReaderTitle => 'Sélectionner une carte';

  @override
  String get authorizeSigning => 'Autoriser la signature';

  @override
  String get signingDescription =>
      'Un site web demande une signature sécurisée à votre eUICC.';

  @override
  String get smdpAddress => 'Adresse SM-DP+';

  @override
  String get sign => 'Signer';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profils installés',
      one: '1 profil installé',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'Taille de téléchargement estimée';

  @override
  String get phoneFormatInternationalOnly => 'E.164 int. uniquement';

  @override
  String get phoneFormatInternationalAndMobile => 'Int. et mobile';

  @override
  String get phoneFormatInternationalAndAll => 'Int. et national';

  @override
  String get phoneFormatOff => 'Désactivé';

  @override
  String get settings_item_unit_b => 'Octets';

  @override
  String get settings_item_unit_kb => 'ko (1 000 octets)';

  @override
  String get settings_item_unit_kib => 'kio (1 024 octets)';

  @override
  String get settings_item_unit_adaptive_si => 'o / ko adaptatif';

  @override
  String get settings_item_unit_adaptive_bi => 'o / kio adaptatif';

  @override
  String get insufficientStorageWarning =>
      'Espace de stockage insuffisant pour l\'installation. Celle-ci risque d\'échouer.';

  @override
  String get estimateProfileSize => 'Estimer la taille du profil';

  @override
  String get estimateProfileSizeSubtitle =>
      'Estimer la taille des métadonnées du profil avant le téléchargement';

  @override
  String get customize => 'Personnaliser';

  @override
  String get customizeDescription =>
      'Indiquez un nouveau nom hexadécimal de 6 caractères et un mot de passe pour votre lecteur.';

  @override
  String get customizeSuccess =>
      'Lecteur personnalisé. Veuillez ré-appairer l\'appareil.';

  @override
  String customizeFailed(String error) {
    return 'Échec de la personnalisation du lecteur : $error';
  }

  @override
  String get defaultPasswordWillChangeTitle =>
      'Le mot de passe par défaut va changer';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'Cet appareil est connecté avec son mot de passe par défaut. Le renommer définira le mot de passe sur $password. Enregistrez ce mot de passe avant de vous reconnecter.';
  }

  @override
  String get savedBleDevices => 'Appareils BLE déjà connectés';

  @override
  String get savedBleDevicesSubtitle =>
      'Afficher les noms et mots de passe des appareils enregistrés sur cet appareil';

  @override
  String get savedBleDevicesDescription =>
      'Chaque entrée correspond à un mot de passe NBLESim enregistré localement. Les mots de passe par défaut sont également enregistrés.';

  @override
  String get noSavedBleDevices => 'Aucun appareil BLE déjà connecté.';

  @override
  String get deviceName => 'Nom de l\'appareil';

  @override
  String get success => 'Succès';

  @override
  String get devicePasswordHint => '6 caractères hex ou mot de passe';

  @override
  String get sixHexChars => '6 caractères hex';

  @override
  String get database => 'Base de données';

  @override
  String exportSuccess(String path) {
    return 'Base de données exportée vers $path';
  }

  @override
  String get importDatabase => 'Importer la base de données';

  @override
  String get importDatabaseSubtitle =>
      'Fusionner les entrées d\'un autre fichier de base de données';

  @override
  String get importDatabaseDialogTitle =>
      'Sélectionnez le fichier de base de données à importer';

  @override
  String get importDatabaseTitle => 'Importer la base de données';

  @override
  String get importDatabaseContent =>
      'Les entrées de la base sélectionnée seront fusionnées avec votre base actuelle. Les entrées existantes ayant les mêmes clés seront écrasées. Continuer ?';

  @override
  String get import => 'Importer';

  @override
  String get importSuccess => 'Base de données importée avec succès';

  @override
  String importFailed(String error) {
    return 'Échec de l\'importation de la base de données : $error';
  }

  @override
  String get resetDatabase => 'Réinitialiser la base de données';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle =>
      'Effacer toutes les données de l\'application et redémarrer';

  @override
  String get resetDatabaseTitle =>
      'Réinitialiser la base de données de l\'application';

  @override
  String get resetDatabaseContent =>
      'Cette action supprimera définitivement toutes les données, configurations et journaux stockés localement. L\'application se fermera. Voulez-vous continuer ?';

  @override
  String get deleteDatabase => 'Supprimer la base de données';

  @override
  String resetFailed(String error) {
    return 'Échec de la réinitialisation de la base de données : $error';
  }

  @override
  String get deviceImei => 'TAC de l\'appareil';

  @override
  String get deviceImeiSubtitle =>
      'Utilisé pour les téléchargements de profils';

  @override
  String get editDeviceImei => 'Modifier le TAC de l\'appareil';

  @override
  String get editDeviceImeiInfo =>
      'Saisissez un TAC à 8 chiffres ou un IMEI à 15 chiffres. TAC par défaut : 35383741.';

  @override
  String get imeiDigits => 'Chiffres du TAC ou de l\'IMEI';

  @override
  String get importAction => 'Importer';

  @override
  String get transferTitle => 'Transférer l\'eSIM';

  @override
  String get transferAction => 'Transférer vers cet appareil';

  @override
  String get transferCheckingEligibility => 'Vérification de l\'éligibilité…';

  @override
  String get transferReadingSource => 'Lecture de la SIM source…';

  @override
  String get transferContactingCarrier => 'Contact de l\'opérateur…';

  @override
  String get transferIneligibleReader =>
      'Ce profil ne peut pas être transféré avec ce lecteur. L\'authentification de la SIM source (EAP-AKA) n\'est pas accessible ici.';

  @override
  String get transferNoEntitlement =>
      'Aucune configuration de transfert de l\'opérateur n\'a été trouvée pour ce profil. Vous pouvez saisir le serveur d\'entitlement manuellement.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'Opérateur source : $carrier';
  }

  @override
  String get transferConfirmTitle => 'Transférer cet abonnement ?';

  @override
  String get transferConfirmBody =>
      'L\'opérateur réémettra cet abonnement sur cette eUICC. Le profil source pourra être supprimé dans le cadre du transfert.';

  @override
  String get transferStart => 'Démarrer le transfert';

  @override
  String get transferDownloadingProfile =>
      'Téléchargement du profil transféré…';

  @override
  String get transferDeleteSourceTitle => 'Supprimer le profil source';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'L\'opérateur exige la suppression du profil source $iccid avant l\'activation. Le supprimer maintenant ?';
  }

  @override
  String get transferDeleteSourceConfirm => 'Supprimer et continuer';

  @override
  String get transferUserInputSubmit => 'Valider';

  @override
  String get transferAccept => 'Accepter';

  @override
  String get transferReject => 'Refuser';

  @override
  String get transferPendingActivation =>
      'L\'opérateur active encore cet abonnement. L\'opération se terminera sous peu ; vous pouvez fermer cette fenêtre et vérifier plus tard.';

  @override
  String get transferDismissed => 'L\'opérateur a rejeté le transfert.';

  @override
  String get transferDelayedDownload =>
      'L\'opérateur livrera le profil sous peu. Une fois que vous l\'aurez installé, saisissez l\'ICCID installé pour terminer.';

  @override
  String get transferInstalledIccid => 'ICCID installé';

  @override
  String get transferSuccess => 'Transfert terminé';

  @override
  String transferFailed(String error) {
    return 'Échec du transfert : $error';
  }

  @override
  String get transferManualServerTitle => 'Serveur d\'entitlement (avancé)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'Préparation du profil source…';

  @override
  String get transferSwitchSourceTitle => 'Activer d\'abord ce profil ?';

  @override
  String get transferSwitchSourceBody =>
      'Le transfert nécessite d\'abord l\'activation de ce profil. Sur certaines cartes, les règles d\'accès d\'un profil bloquent cette application une fois celui-ci activé. Si cela se produit, revenez à votre profil précédent avec SIM Toolkit pour retrouver l\'accès.';

  @override
  String get transferSwitchSourceConfirm => 'Activer et continuer';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'L\'application a peut-être perdu l\'accès à la carte après l\'activation de ce profil, car ses règles d\'accès peuvent la bloquer. Revenez à votre profil précédent avec SIM Toolkit, puis rouvrez l\'application.\n\n$error';
  }

  @override
  String get transferClose => 'Fermer';

  @override
  String get transferContinue => 'Continuer';

  @override
  String get transferSmdsDiscovering => 'Découverte des profils via SM-DS…';

  @override
  String get transferSmdsNoProfiles =>
      'Aucun profil en attente n\'a été trouvé via la découverte SM-DS.';

  @override
  String get transferSelectProfile => 'Sélectionnez un profil à télécharger';

  @override
  String get discoverProfiles =>
      'Rechercher les eSIM en attente pour cette carte (SM-DS)';

  @override
  String get discoveringProfiles => 'Découverte des profils…';

  @override
  String get discoveryNoProfiles =>
      'Aucune eSIM n\'est en attente pour cette carte. Votre opérateur vous a peut-être fourni un QR code ou un code d\'activation à la place.';

  @override
  String get transferSmdsServerTitle => 'Serveur SM-DS';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId sur $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Veuillez attendre la fin de l\'opération en cours.';

  @override
  String get qrtrReaderTitle => 'Modem Qualcomm (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Protocole modem bas niveau de Qualcomm (nécessite Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'Bloqué par la politique SELinux de ce firmware : Shizuku démarré via ADB ne peut pas ouvrir le bus du modem. QRTR nécessite que Shizuku soit démarré en root sur cet appareil.';

  @override
  String get voWifiCallHistory => 'Historique des appels';

  @override
  String get voWifiRefreshCallHistory => 'Actualiser l\'historique des appels';

  @override
  String get voWifiKeypad => 'Clavier';

  @override
  String get voWifiAllCalls => 'Tous les appels';

  @override
  String get voWifiMissed => 'Manqués';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'Impossible de charger l\'historique des appels. Tirez vers le bas pour réessayer.';

  @override
  String get voWifiNoCallHistoryYet => 'Aucun appel pour l\'instant';

  @override
  String get voWifiCompleted => 'Terminé';

  @override
  String get voWifiInCall => 'En communication';

  @override
  String get voWifiFailed => 'Échec';

  @override
  String get voWifiDeclinedBusy => 'Refusé / occupé';

  @override
  String get voWifiNotAnswered => 'Sans réponse';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Interrompu · état final inconnu';

  @override
  String get voWifiConnecting => 'Connexion en cours';

  @override
  String get voWifiIncoming => 'Entrant';

  @override
  String get voWifiOutgoing => 'Sortant';

  @override
  String get voWifiUnknownCaller => 'Appelant inconnu';

  @override
  String get voWifiDuration => 'Durée';

  @override
  String get voWifiUseNumberInDialer => 'Utiliser le numéro dans le clavier';

  @override
  String get voWifiFilterMessages => 'Filtrer les messages';

  @override
  String get voWifiAll => 'Tous';

  @override
  String get voWifiInbox => 'Réception';

  @override
  String get voWifiSent => 'Envoyé';

  @override
  String get voWifiUnhideToSearch => 'Afficher pour rechercher';

  @override
  String get voWifiSearch => 'Rechercher';

  @override
  String get voWifiNewMessage => 'Nouveau message';

  @override
  String get voWifiMessages => 'Messages';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'Impossible de charger les messages. Tirez vers le bas pour réessayer.';

  @override
  String get voWifiNoConversations => 'Aucune conversation';

  @override
  String get voWifiNoReceivedMessagesYet =>
      'Aucun message reçu pour l\'instant';

  @override
  String get voWifiNoSentMessagesYet => 'Aucun message envoyé pour l\'instant';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Connectez les appels Wi-Fi et gardez l\'application au premier plan pour recevoir les appels et les SMS.';

  @override
  String get voWifiMessageHidden => 'Message masqué';

  @override
  String get voWifiYesterday => 'Hier';

  @override
  String get voWifiConversations => 'Conversations';

  @override
  String get voWifiReply => 'Répondre';

  @override
  String get voWifiReceived => 'Reçu';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Transmis, remise non confirmée';

  @override
  String get voWifiSubmitting => 'Transmission';

  @override
  String get voWifiRecents => 'Récents';

  @override
  String get voWifiCall => 'Appeler';

  @override
  String get voWifiDeleteDigit => 'Effacer un chiffre';

  @override
  String get voWifiIdle => 'Inactif';

  @override
  String get voWifiCalling => 'Appel en cours';

  @override
  String get voWifiRinging => 'Sonnerie';

  @override
  String get voWifiIncomingCall => 'Appel entrant';

  @override
  String get voWifiEndingCall => 'Fin de l\'appel…';

  @override
  String get voWifiCallEnded => 'Appel terminé';

  @override
  String get voWifiDeclined => 'Refusé';

  @override
  String get voWifiBusy => 'Occupé';

  @override
  String get voWifiSubmitted => 'Transmis';

  @override
  String get voWifiWiFiCalling => 'Appels Wi-Fi';

  @override
  String get voWifiDial => 'Composer';

  @override
  String get voWifiBack => 'Retour';

  @override
  String get voWifiConnectionSettings => 'Paramètres de connexion';

  @override
  String get voWifiConnectionOverview => 'Aperçu de la connexion';

  @override
  String get voWifiOverview => 'Aperçu';

  @override
  String get voWifiRecentCalls => 'Appels récents';

  @override
  String get voWifiIncomingOutgoingAndMissed => 'Entrants, sortants et manqués';

  @override
  String get voWifiGroupedBySIMAndNumber => 'Regroupés par SIM et numéro';

  @override
  String get voWifiUSBCCIDSmartCardReader =>
      'Lecteur de cartes à puce USB CCID';

  @override
  String get voWifiBluetoothSIMReader => 'Lecteur SIM Bluetooth';

  @override
  String get voWifiMyNumber => 'Mon numéro';

  @override
  String get voWifiCopied => 'Copié';

  @override
  String get voWifiCopyMyNumber => 'Copier mon numéro';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'L\'opérateur n\'a pas fourni de numéro de téléphone';

  @override
  String get voWifiConnectionDetails => 'Détails de la connexion';

  @override
  String get voWifiStoppingWiFiCalling => 'Arrêt des appels Wi-Fi…';

  @override
  String get voWifiPleaseWait => 'Veuillez patienter…';

  @override
  String get voWifiStopWiFiCalling => 'Arrêter les appels Wi-Fi';

  @override
  String get voWifiConnect => 'Connecter';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Les paramètres de l\'opérateur sont détectés à partir de la SIM active';

  @override
  String get voWifiEPDGHostOptional => 'Hôte ePDG (facultatif)';

  @override
  String get voWifiProxyURLOptional => 'URL du proxy (facultatif)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 désigne cet iPhone, pas votre Mac. Pour utiliser un proxy sur votre Mac, saisissez son adresse LAN.';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (facultatif)';

  @override
  String get voWifiSipBridge => 'Passerelle SIP';

  @override
  String get voWifiSipBridgeDescription =>
      'Passer et recevoir les appels de cette SIM depuis votre propre serveur SIP';

  @override
  String get voWifiSipServer => 'Serveur SIP';

  @override
  String get voWifiSipTransport => 'Transport';

  @override
  String get voWifiSipUserName => 'Nom d\'utilisateur';

  @override
  String get voWifiSipAuthUserOptional =>
      'Nom d\'authentification (facultatif)';

  @override
  String get voWifiSipPassword => 'Mot de passe';

  @override
  String get voWifiSipForwardTo =>
      'Poste à faire sonner pour les appels entrants (facultatif)';

  @override
  String get voWifiSipAllowOutgoing =>
      'Autoriser le serveur SIP à appeler avec cette SIM';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'Toute personne pouvant appeler depuis votre serveur SIP pourra alors appeler aux frais de cette SIM. Les appels d\'urgence ne sont pas pris en charge.';

  @override
  String get voWifiSipBridgeNote =>
      'Gardez l\'application ouverte et le lecteur connecté. L\'écran reste allumé, et iOS arrête la passerelle lorsque l\'application passe en arrière-plan. Le son des appels entre cet iPhone et le serveur SIP n\'est pas chiffré.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'Connexion au serveur SIP…';

  @override
  String get voWifiSipRegistered => 'Connecté au serveur SIP';

  @override
  String get voWifiSipCallBridged => 'Cet appel est sur votre serveur SIP';

  @override
  String get voWifiSipServerInvalid =>
      'Le serveur SIP doit être un nom d\'hôte ou hôte:port';

  @override
  String get voWifiSipUserNameInvalid =>
      'Le nom d\'utilisateur SIP est absent ou non valide';

  @override
  String get voWifiSipForwardToInvalid =>
      'Le poste SIP à faire sonner n\'est pas valide';

  @override
  String get voWifiSipCredentialsRefused =>
      'Le serveur SIP a refusé le nom d\'utilisateur ou le mot de passe';

  @override
  String get voWifiSipServerNotResolved =>
      'Le nom du serveur SIP n\'a pas pu être résolu';

  @override
  String get voWifiSipCertificateNotTrusted =>
      'Le certificat du serveur SIP n\'est pas approuvé';

  @override
  String get voWifiSipServerDidNotAnswer => 'Le serveur SIP n\'a pas répondu';

  @override
  String get voWifiSipCouldNotSavePassword =>
      'Impossible d\'enregistrer le mot de passe SIP';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Arrêtez les appels Wi-Fi avant de gérer les profils ou de changer de lecteur.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Les appels utilisent l\'écran d\'appel de l\'iPhone. Les SMS du lecteur sont stockés séparément de Messages d\'Apple. iOS peut suspendre une connexion inactive en arrière-plan ou après verrouillage. Au retour au premier plan ou lors d\'un changement de réseau, la connexion est vérifiée et rétablie si nécessaire ; les nouveaux appels et SMS attendent cette vérification. Forcer la fermeture met fin à la session : reconnectez-vous manuellement après la réouverture.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => 'Numéro de téléphone';

  @override
  String get voWifiCountryCodeAndNumber => '+ indicatif du pays et numéro';

  @override
  String get voWifiHideKeyboard => 'Masquer le clavier';

  @override
  String get voWifiCalls => 'Appels';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Prêt pour les appels entrants · Répondre / Refuser du système';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'Connectez les appels Wi-Fi pour recevoir des appels';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'L\'historique des appels n\'a pas pu être enregistré sur cet appareil';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Appels entrants, sortants et manqués';

  @override
  String get voWifiAllMessages => 'Tous les messages';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'Vos messages récents du lecteur apparaîtront ici.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Stockés sur cet appareil. La remise des messages transmis n\'est pas confirmée.';

  @override
  String get voWifiMessage => 'Message';

  @override
  String get voWifiWriteAMessage => 'Écrire un message…';

  @override
  String get voWifiSending => 'Envoi…';

  @override
  String get voWifiSendSMS => 'Envoyer un SMS';

  @override
  String get voWifiTo => 'À';

  @override
  String get voWifiFrom => 'De';

  @override
  String get voWifiAudioConnected => 'Audio connecté';

  @override
  String get voWifiAnswer => 'Répondre';

  @override
  String get voWifiDecline => 'Refuser';

  @override
  String get voWifiHangUp => 'Raccrocher';

  @override
  String get voWifiReader => 'Lecteur';

  @override
  String get voWifiReady => 'Prêt';

  @override
  String get voWifiComplete => 'terminé';

  @override
  String get voWifiFailed2 => 'échec';

  @override
  String get voWifiInProgress => 'en cours';

  @override
  String get voWifiWaiting => 'en attente';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Progression de la connexion des appels Wi-Fi';

  @override
  String get voWifiCheckingConnection => 'Vérification de la connexion…';

  @override
  String get voWifiReadingTheActiveSIM => 'Lecture de la SIM active…';

  @override
  String get voWifiPreparingEPDGNetworkPath =>
      'Préparation du chemin réseau ePDG…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'En attente de la première réponse ePDG…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'En attente de l\'authentification de l\'opérateur…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Réponse à la demande d\'identité de l\'opérateur…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'Traitement de l\'authentification SIM AKA…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'En attente du résultat de l\'authentification de l\'opérateur…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Confirmation du tunnel authentifié…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Préparation du tunnel chiffré…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Connexion à l\'ePDG de l\'opérateur…';

  @override
  String get voWifiRegisteringWithIMS => 'Enregistrement auprès de l\'IMS…';

  @override
  String get voWifiIMSRegistered => 'Enregistré auprès de l\'IMS';

  @override
  String get voWifiWaitingForIMSRegistration =>
      'En attente de l\'enregistrement IMS…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Connexion interrompue ; nouvelle tentative…';

  @override
  String get voWifiConnectionFailed => 'Échec de la connexion';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'Session arrêtée pendant que l\'application était en arrière-plan';

  @override
  String get voWifiDisconnected => 'Déconnecté';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Prêt à se connecter avec la SIM active';

  @override
  String get voWifiShowSensitiveInformation =>
      'Afficher les informations sensibles';

  @override
  String get voWifiHideSensitiveInformation =>
      'Masquer les informations sensibles';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'L\'action n\'a pas pu être effectuée. Réessayez.';

  @override
  String get voWifiSpeaker => 'Haut-parleur';

  @override
  String get voWifiMute => 'Muet';

  @override
  String get voWifiHideKeypad => 'Masquer le clavier numérique';

  @override
  String get voWifiEndCall => 'Terminer l\'appel';

  @override
  String get voWifiDeleteRecords => 'Supprimer les entrées ?';

  @override
  String get voWifiCancel => 'Annuler';

  @override
  String get voWifiDelete => 'Supprimer';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'Impossible de mettre à jour les entrées. Réessayez.';

  @override
  String get voWifiDone => 'Terminé';

  @override
  String get voWifiEdit => 'Modifier';

  @override
  String get voWifiDeselectAll => 'Tout désélectionner';

  @override
  String get voWifiSelectAll => 'Tout sélectionner';

  @override
  String get voWifiDeleteSelected => 'Supprimer la sélection';

  @override
  String get voWifiRead => 'Lu';

  @override
  String voWifiDeleteRecordCount(int count) {
    return 'Supprimer les $count entrées sélectionnées de cet appareil ? Cette action est irréversible.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count entrées sélectionnées';
  }

  @override
  String get voWifiIMEIMustContain15Digits =>
      'L\'IMEI doit contenir 15 chiffres';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'L\'IMEI doit comporter 15 chiffres et un chiffre de contrôle valide';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'Impossible d\'enregistrer les paramètres des appels Wi-Fi';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'Le moteur natif d\'appels Wi-Fi n\'est pas disponible dans cette version';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit a rejeté la transaction, car l\'application a besoin du mode VoIP en arrière-plan.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Une session d\'appels Wi-Fi est déjà active';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'Ce lecteur ne prend pas en charge les appels Wi-Fi';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Connectez ce lecteur dans Gérer avant de lancer les appels Wi-Fi';

  @override
  String get voWifiTheSIMReaderDisconnected =>
      'Le lecteur SIM s\'est déconnecté';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'La SIM active n\'a pas fourni d\'IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady =>
      'Les appels Wi-Fi ne sont pas prêts';

  @override
  String get voWifiIMSMessagingIsNotRegistered =>
      'La messagerie IMS n\'est pas enregistrée';

  @override
  String get voWifiSIMSessionChanged => 'La session SIM a changé';

  @override
  String get voWifiSIMSessionHasEnded => 'La session SIM est terminée';

  @override
  String get voWifiSIMSessionWasCancelled => 'La session SIM a été annulée.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'Le SMS entrant n\'a pas pu être enregistré sur cet appareil';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'L\'autorisation du microphone est nécessaire pour passer un appel.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Ouvrez l\'application pour connecter VoWiFi.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Arrêtez la session VoWiFi en cours avant de vous connecter.';

  @override
  String get voWifiConnectionCancelled => 'Connexion annulée.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'Le lecteur SIM n\'a pas répondu dans les 30 secondes.';

  @override
  String get voWifiNewWiFiSMS => 'Nouveau SMS Wi-Fi';

  @override
  String get voWifiOpenToReadYourMessage =>
      'Ouvrez l\'application pour lire votre message.';

  @override
  String get voWifiReaderInUse =>
      'Les appels Wi-Fi utilisent le lecteur. Arrêtez-les avant de gérer les profils.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'Impossible de confirmer l\'état actuel de la connexion';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'Impossible de corriger la longueur de la commande SIM';

  @override
  String get voWifiIncompleteSIMResponse => 'Réponse SIM incomplète';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Lot de commandes SIM non valide';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Taille du lot de commandes SIM non valide';

  @override
  String get voWifiInvalidSIMCommandEncoding =>
      'Encodage de la commande SIM non valide';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Réponse d\'appels Wi-Fi non valide';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'Segments du SMS entrant non valides';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'La réponse SIM dépasse la taille maximale';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'Le lecteur SIM ne s\'est pas reconnecté. Veuillez réessayer.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'Le lecteur SIM s\'est déconnecté. Reconnectez-le et réessayez les appels Wi-Fi.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'Le moteur natif a signalé une erreur';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Trop de suites dans la réponse SIM';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Rappel d\'appels Wi-Fi inconnu';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions actives',
      one: '1 session active',
      zero: 'Aucune session active',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'Tout déconnecter';

  @override
  String get voWifiNoActiveSessions => 'Aucune session VoWiFi active';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'Chargez une SIM dans VoWiFi depuis la page de l\'appareil.';

  @override
  String get voWifiLoadCurrentSim => 'Charger la SIM actuelle dans VoWiFi';

  @override
  String get voWifiSessions => 'Sessions';

  @override
  String get voWifiMessagesSubtitle =>
      'Messages de cette SIM, avec les accusés de remise du réseau.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'Aucun message pour $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numéros',
      one: '1 numéro',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'SMS de service de l\'opérateur';

  @override
  String get voWifiBinaryPayloadHidden => 'Contenu binaire masqué';

  @override
  String get voWifiTapSenderToReply => 'Touchez un expéditeur pour répondre';

  @override
  String get voWifiRecipient => 'Destinataire';

  @override
  String voWifiRecipientFormat(String example) {
    return 'Utilisez le numéro complet avec + et l\'indicatif du pays, par exemple $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'Saisissez le numéro complet avec + et l\'indicatif du pays, par exemple $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'Choisir le numéro d\'envoi';

  @override
  String get voWifiSelectSendingNumberHint =>
      'Les numéros de téléphone sont affichés en premier.';

  @override
  String get voWifiConnected => 'Connecté';

  @override
  String get voWifiRegistered => 'Enregistré';

  @override
  String get voWifiError => 'Erreur';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'Prêt pour les SMS via $reader · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'Message accepté par le réseau.';

  @override
  String get voWifiSubmissionFailed => 'Le message n\'a pas pu être envoyé.';

  @override
  String get voWifiSubmitReportReceived =>
      'Rapport de transmission de l\'opérateur reçu.';

  @override
  String get voWifiUpdate => 'Mise à jour';

  @override
  String get voWifiDeliveryUpdate => 'Suivi de remise';

  @override
  String voWifiToRecipient(String number) {
    return 'À $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'État de la SIM $status';
  }

  @override
  String get adbBridgeTitle => 'Connecter via un ordinateur';

  @override
  String get adbBridgeSubtitle =>
      'Accéder à la carte via une session ADB ponctuelle — sans root ni Shizuku';

  @override
  String get adbBridgeDescription =>
      'Pour ouvrir un canal vers la carte, il faut un appelant auquel le système fait confiance, ce que l\'application n\'est pas. L\'utilisateur shell l\'est, et un ordinateur peut lancer un assistant en tant que shell via ADB.\n\nTéléphone branché et débogage USB activé, ouvrez la connexion, copiez la commande et exécutez-la sur l\'ordinateur pendant le décompte. Gardez ce terminal ouvert — le fermer met fin à la session. Reconnectez-vous après un redémarrage ou une mise à jour de l\'application.';

  @override
  String get adbBridgeStart => 'Démarrer la connexion';

  @override
  String get adbBridgeRestart => 'Redémarrer la connexion';

  @override
  String get adbBridgeDisconnect => 'Déconnecter';

  @override
  String get adbBridgeCopy => 'Copier la commande ADB';

  @override
  String get adbBridgeCopied => 'Commande copiée';

  @override
  String get adbBridgeConnected => 'Connecté';

  @override
  String get adbBridgeWaiting => 'En attente de l\'ordinateur…';

  @override
  String get adbBridgeDisconnected => 'Non connecté';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Exécutez la commande dans les $seconds s.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (accès direct)';

  @override
  String get seHalReaderSubtitle =>
      'Cartes SIM et eSIM intégrées via la HAL Secure Element (nécessite Shizuku)';

  @override
  String get seHalAdvancedSettings => 'Paramètres avancés SE HAL';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot : emprunter le canal 1';
  }

  @override
  String get seHalBorrowHint =>
      'Désactivé, un nouveau canal est ouvert. N\'activez que si ISD-R est déjà sélectionné sur le canal 1.';

  @override
  String get seHalBorrowTitle => 'Emprunter le canal 1 ?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'N\'activez cette option que si ISD-R est actuellement sélectionné sur le canal 1 de SIM$slot ; des commandes envoyées à une autre application peuvent avoir des effets imprévisibles. Désactivez-la après un changement de carte.';
  }

  @override
  String get seHalBorrowConfirm => 'Emprunter';

  @override
  String get seHalDownloadTitle => 'SE HAL : téléchargement expérimental';

  @override
  String get seHalInstallWarning =>
      'Cette opération installe le profil et conserve les profils existants. N\'utilisez pas d\'autre LPA et ne retirez pas la SIM avant la fin. En cas d\'échec, vérifiez la liste des profils avant de réutiliser le code d\'activation.';

  @override
  String get seHalPreviewWarning =>
      'L\'aperçu communique avec le serveur et la carte mais n\'installe rien ; une nouvelle confirmation est demandée avant l\'installation. N\'utilisez pas d\'autre LPA pendant ce temps.';

  @override
  String get seHalAcceptInstall => 'Installer';

  @override
  String get seHalContinuePreview => 'Continuer vers l\'aperçu';

  @override
  String get seHalDownloadUnusedQr => 'Télécharger (QR non utilisé uniquement)';

  @override
  String get seHalReturnToEnable => 'Revenir aux profils pour activer';

  @override
  String get seHalSwitchTitle => 'SE HAL : activer le profil';

  @override
  String get seHalDisableTitle => 'SE HAL : désactiver le profil';

  @override
  String get seHalEnableWarning =>
      'Le profil actuellement actif sera désactivé et la connexion peut être brièvement interrompue. Si le résultat n\'est pas clair, redémarrez l\'appareil et vérifiez avant de réessayer.';

  @override
  String get seHalDisableWarning =>
      'Les appels et les données de ce profil seront interrompus. Si le résultat n\'est pas clair, redémarrez l\'appareil et vérifiez avant de réessayer.';

  @override
  String get seHalAcceptSwitch => 'Activer';

  @override
  String get seHalAcceptDisable => 'Désactiver';

  @override
  String get seHalStateChanged =>
      'L\'état du profil a changé. Redémarrez l\'appareil si la connexion ne revient pas.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL : $error\nLe résultat est inconnu. Actualisez pour vérifier l\'état du profil avant de réessayer.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL : l\'installation n\'a pas pu être confirmée. Vérifiez la liste des profils avant de réutiliser le code d\'activation.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'La suppression n\'a pas pu être confirmée : $error\nActualisez la liste des profils pour vérifier.';
  }

  @override
  String get pluginEsimCcRewards => 'Récompenses eSIM.cc';

  @override
  String get pluginEsimCcPortal => 'Portail eSIM.cc';

  @override
  String get pluginEsimGgProfile => 'Profil eSIM.gg';

  @override
  String get pluginEsimGgPortal => 'Portail eSIM.gg';

  @override
  String get pluginEsimGgWelcome => 'Bienvenue sur le portail eSIM.gg';

  @override
  String get pluginVisitWebsite => 'Visiter le site web';

  @override
  String get omapiEuiccDetectedTitle => 'Garder cette eUICC disponible';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Désactiver cet emplacement SIM/eSIM dans les paramètres système d\'Android peut empêcher OMAPI de le détecter. Activez ou changez plutôt de profil dans cette application. Si l\'emplacement est déjà désactivé, réactivez-le dans les paramètres système et actualisez la liste des lecteurs.';

  @override
  String get deleteNotificationHistoryEntry =>
      'Supprimer l\'entrée de l\'historique local';

  @override
  String get sendErrorReport => 'Envoyer le rapport';

  @override
  String get sendErrorReportTitle => 'Envoyer un rapport d\'erreur ?';

  @override
  String get sendErrorReportMessage =>
      'L\'erreur, le modèle de votre appareil et le journal récent de l\'application sont envoyés aux développeurs pour examen. Le journal peut contenir l\'EID de votre eSIM et les ICCID des profils.';

  @override
  String errorReportSent(String reference) {
    return 'Rapport envoyé. Référence : $reference';
  }

  @override
  String get errorReportFailed =>
      'Impossible d\'envoyer le rapport. Vérifiez votre connexion et réessayez.';

  @override
  String get linklanPasswordHint =>
      'Mot de passe de la carte à 6 chiffres (par défaut : les six derniers chiffres de l\'EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'La SIM s\'est rechargée pendant le changement de profil et le résultat n\'a pas pu être lu. Le changement a peut-être déjà pris effet ; actualisez la liste des profils avant de réessayer.';

  @override
  String get scanQrCodeButton => 'Scanner un QR code';

  @override
  String get chooseQrPicture => 'Choisir une image';

  @override
  String get pasteActivationCode => 'Coller le code';

  @override
  String get enterServerDetails => 'Saisir les informations à la main';

  @override
  String get notAnEsimCode =>
      'Ce QR code ne correspond pas à une eSIM. Cherchez celui de votre opérateur mobile.';

  @override
  String get clearServerOid => 'Supprimer l\'ID du serveur';

  @override
  String get usePresetServer =>
      'Mon opérateur a dit qu\'aucun code n\'est nécessaire';

  @override
  String usePresetServerSubtitle(String server) {
    return 'Rechercher une eSIM sur $server, le serveur enregistré sur cette carte.';
  }

  @override
  String get restrictionsTitle => 'Restrictions fixées par cet opérateur';

  @override
  String get restrictionCannotDisable =>
      'Une fois activée, cette eSIM ne peut plus être désactivée. Vous ne pourrez pas passer à une autre eSIM sur cette carte.';

  @override
  String get restrictionCannotDelete =>
      'Cette eSIM ne peut pas être supprimée de la carte.';

  @override
  String get restrictionsAccept =>
      'J\'ai compris et je veux quand même cette eSIM';

  @override
  String get restrictionsAcceptFirst =>
      'Acceptez d\'abord les restrictions de l\'opérateur';

  @override
  String get restrictionsNotAllowed =>
      'Cette eSIM comporte des restrictions que votre carte n\'autorise pas cet opérateur à fixer ; elle ne peut donc pas être installée. Demandez à votre opérateur une eSIM sans ces restrictions.';

  @override
  String get serverIdentityMismatch =>
      'Le serveur qui a répondu n\'est pas celui indiqué dans votre code d\'activation. Rien n\'a été téléchargé. Vérifiez le code auprès de votre opérateur.';

  @override
  String get downloadDeclined =>
      'Vous n\'avez pas accepté les restrictions de l\'opérateur, l\'eSIM n\'a donc pas été ajoutée.';

  @override
  String get technicalDetails => 'Détails techniques';

  @override
  String get copyDetails => 'Copier les détails';

  @override
  String get copiedToClipboardShort => 'Copié';

  @override
  String get errorCodeRefused =>
      'Votre opérateur n\'a pas accepté ce code. Il a peut-être déjà été utilisé, expiré ou mal saisi. Demandez-en un nouveau à votre opérateur.';

  @override
  String get errorNothingWaiting =>
      'Ce serveur n\'a aucune eSIM en attente pour cette carte. Demandez un QR code ou un code d\'activation à votre opérateur.';

  @override
  String get errorWrongCard =>
      'Cette eSIM est réservée à une autre carte. Demandez à votre opérateur de l\'émettre pour celle-ci.';

  @override
  String get errorConfirmationCodeWrong =>
      'Le code de confirmation est incorrect. Vérifiez-le auprès de votre opérateur et réessayez.';

  @override
  String get errorTooManyTries =>
      'Ce code a été essayé trop de fois et ne fonctionne plus. Demandez-en un nouveau à votre opérateur.';

  @override
  String get errorCodeExpired =>
      'Ce code a expiré. Demandez-en un nouveau à votre opérateur.';

  @override
  String get errorNotReleased =>
      'Votre opérateur n\'a pas encore mis cette eSIM à disposition. Réessayez plus tard ou contactez-le.';

  @override
  String get errorCardNotAccepted =>
      'Votre opérateur n\'accepte pas ce type de carte. Demandez-lui s\'il prend en charge les cartes eSIM amovibles.';

  @override
  String get errorProviderRefused =>
      'Le serveur de votre opérateur a refusé la demande. Réessayez plus tard ou contactez votre opérateur.';

  @override
  String get errorProviderUnreachable =>
      'Impossible de joindre le serveur de votre opérateur. Vérifiez votre connexion Internet et réessayez.';

  @override
  String get errorCardFull =>
      'Il n\'y a pas assez d\'espace sur la carte. Supprimez une eSIM dont vous n\'avez plus besoin, puis réessayez.';

  @override
  String get errorAlreadyInstalled => 'Cette eSIM est déjà sur la carte.';

  @override
  String get errorInstallInterrupted =>
      'L\'installation a été interrompue. Gardez la carte connectée et réessayez.';

  @override
  String get errorSomethingWrong => 'Une erreur s\'est produite. Réessayez.';

  @override
  String get networkCode => 'Code réseau';

  @override
  String get cardInformation => 'Informations sur la carte';

  @override
  String get noCardReplugHint =>
      'Si vous avez changé de carte et qu\'elle n\'est pas détectée, débranchez le lecteur puis rebranchez-le.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, activer ou désactiver';
  }

  @override
  String get identifiersShowAll => 'Tout afficher';

  @override
  String get identifiersMask => 'Masquer selon la configuration';

  @override
  String get identifiersHideAll => 'Tout masquer';

  @override
  String get redactionTitle => 'Masquage';

  @override
  String get redactionSubtitle =>
      'Contrôler ce que l\'application affiche à l\'écran';

  @override
  String get redactionIdentifiers => 'Identifiants';

  @override
  String redactionFirst(int count) {
    return '$count premiers';
  }

  @override
  String redactionMiddle(int count) {
    return '$count du milieu';
  }

  @override
  String redactionLast(int count) {
    return '$count derniers';
  }

  @override
  String get redactionProfileContent => 'Contenu du profil';

  @override
  String get redactionFakeProfile => 'Faux profil';

  @override
  String get redactionUseFakeProfile => 'Utiliser un faux profil local';

  @override
  String get redactionNone => 'Aucun masquage';

  @override
  String get redactionNickname => 'Surnom';

  @override
  String get redactionPhoneNumbers => 'Masquer les numéros de téléphone';

  @override
  String get redactionHideNickname => 'Ne pas afficher le surnom';

  @override
  String get redactionCarrier => 'Masquer l\'opérateur';

  @override
  String get redactionCountryOnly => 'Afficher uniquement le pays';

  @override
  String get redactionTags => 'Tags';

  @override
  String get redactionHideTags => 'Masquer les tags';

  @override
  String get redactionIcon => 'Icône';

  @override
  String get redactionHideIcon => 'Masquer l\'icône';

  @override
  String get redactionRandomIcon => 'Utiliser une icône aléatoire';

  @override
  String get cloudSubtitle =>
      'Aider à améliorer la compatibilité et l\'estimation des tailles';

  @override
  String get cloudStatistics => 'Collecte de statistiques';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud collecte des statistiques d\'installation anonymisées pour mieux prévoir la taille des profils et les problèmes de compatibilité. Seules les données d\'installation sont collectées, sans information personnelle. L\'estimation des tailles n\'est pas disponible lorsque cette option est désactivée.';

  @override
  String get cloudEnable => 'Activer Nekoko Cloud';

  @override
  String get cloudEnableSubtitle =>
      'Contribuer à l\'amélioration de la base de données';

  @override
  String get cloudEstimateSize => 'Estimer la taille des profils';

  @override
  String get cloudEstimateSizeSubtitle =>
      'Prévoir l\'espace utilisé par les profils installés';

  @override
  String get clearIconCache => 'Vider le cache des icônes';

  @override
  String get clearIconCacheSubtitle =>
      'Supprimer toutes les icônes d\'opérateurs en cache';

  @override
  String get clearIconCacheConfirmation =>
      'Toutes les icônes d\'opérateurs en cache seront supprimées. Elles seront à nouveau téléchargées si nécessaire.';

  @override
  String get clearAction => 'Vider';

  @override
  String get iconCacheCleared => 'Cache des icônes vidé';

  @override
  String iconCacheClearFailed(String error) {
    return 'Impossible de vider le cache des icônes : $error';
  }

  @override
  String get notificationPermission => 'Autorisation de notification';

  @override
  String get defaultPasswordSaved => 'Mot de passe par défaut enregistré';

  @override
  String get databaseFileNotFound => 'Fichier de base de données introuvable.';

  @override
  String get databaseFolderNotFound =>
      'Dossier de base de données introuvable.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'Impossible d\'ouvrir le dossier de base de données : $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'Impossible de charger les tags : $error';
  }

  @override
  String get toggleTorch => 'Allumer ou éteindre la lampe';

  @override
  String get resetToDefault => 'Rétablir la valeur par défaut';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get deleteReminder => 'Supprimer le rappel';

  @override
  String get readerWebBluetooth => 'Via votre navigateur';

  @override
  String get readerBluetooth => 'Lecteur de cartes sans fil';

  @override
  String get readerUsbConnect => 'Connecter un lecteur USB';

  @override
  String get readerUsbConnectSubtitle => 'Via votre navigateur (lecteurs SCRP)';

  @override
  String get readerExtensionSubtitle =>
      'Pour les autres lecteurs de cartes USB';

  @override
  String get readerRemoteSubtitle =>
      'Un lecteur de cartes sur un autre appareil';

  @override
  String get errorBluetoothLost =>
      'Le lecteur de cartes Bluetooth ne répond pas. Allumez-le, gardez-le à proximité et réessayez.';

  @override
  String get copyAddress => 'Copier l\'adresse';

  @override
  String get showOrHidePassword => 'Afficher ou masquer le mot de passe';

  @override
  String get addAidTooltip => 'Ajouter un AID';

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
