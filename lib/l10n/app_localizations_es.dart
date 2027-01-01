// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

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
  String get addBluetoothReader => 'Añadir lector Bluetooth';

  @override
  String get bluetoothSetupFailed =>
      'No se pudo configurar el lector Bluetooth. Comprueba que Bluetooth está activado y que el lector está cerca, e inténtalo de nuevo.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get displaySettings => 'Ajustes de pantalla';

  @override
  String get appearance => 'Apariencia';

  @override
  String get appearanceSubtitle =>
      'Personalizar tema, diseño y preferencias de pantalla';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get themeStyle => 'Estilo del tema';

  @override
  String get themeStyleSubtitle => 'Elegir entre estilo personalizado y MD3';

  @override
  String get customDesign => 'Estilo Nekoko';

  @override
  String get stockMD3 => 'MD3 estándar';

  @override
  String get waterfallLayout => 'Diseño de cascada';

  @override
  String get waterfallLayoutSubtitle =>
      'Usar el estilo Masonry en pantallas anchas';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma del sistema';

  @override
  String get general => 'General';

  @override
  String get ui => 'Interfaz';

  @override
  String get autoLoadProfiles => 'Cargar perfiles automáticamente';

  @override
  String get autoLoadProfilesSubtitle =>
      'Cargar perfiles al seleccionar lector';

  @override
  String get loadProfileIcons => 'Cargar iconos de perfil';

  @override
  String get loadProfileIconsSubtitle =>
      'Obtener iconos de la eUICC (más lento)';

  @override
  String get useNekokoIcons => 'Usar iconos de Nekoko Cloud';

  @override
  String get useNekokoIconsSubtitle => 'Obtener logos de operador de Nekoko';

  @override
  String get forceDeviceDropdown => 'Forzar menú desplegable';

  @override
  String get forceDeviceDropdownSubtitle =>
      'Usar siempre lista para elegir dispositivo';

  @override
  String get sizeDisplayUnit => 'Unidad de visualización de tamaño';

  @override
  String get sizeDisplayUnitSubtitle => 'Formato de unidad para almacenamiento';

  @override
  String get phoneFormat => 'Formato de número de teléfono';

  @override
  String get phoneFormatSubtitle => 'Formato para mostrar números';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get notificationSettings => 'Ajustes de notificación';

  @override
  String get notificationSettingsSubtitle =>
      'Configurar procesamiento automático y eliminación';

  @override
  String get notificationHistory => 'Historial de notificaciones';

  @override
  String get notificationHistorySubtitle =>
      'Buscar, administrar y reenviar notificaciones';

  @override
  String get tagsAndReminders => 'Etiquetas y Recordatorios';

  @override
  String get tagManager => 'Gestor de etiquetas';

  @override
  String get tagManagerSubtitle => 'Crear y editar etiquetas de perfil';

  @override
  String get tagReminders => 'Recordatorios de etiquetas';

  @override
  String get tagRemindersSubtitle =>
      'Notificaciones programadas basadas en etiquetas';

  @override
  String get manageTagsAndReminders => 'Gestionar etiquetas y recordatorios';

  @override
  String get manageTagsAndRemindersSubtitle =>
      'Configurar etiquetas, permisos y alertas de prueba';

  @override
  String get viewScheduledReminders => 'Ver recordatorios programados';

  @override
  String get viewScheduledRemindersSubtitle =>
      'Gestionar notificaciones próximas';

  @override
  String get connectivity => 'Conectividad';

  @override
  String get remoteReaders => 'Lectores remotos';

  @override
  String get remoteReadersSubtitle =>
      'Configure las aplicaciones complementarias RemoCard';

  @override
  String get enableBle => 'Conector Bluetooth';

  @override
  String get enableBleSubtitle =>
      'Habilitar el escaneo y la conexión a lectores Bluetooth';

  @override
  String get enableCcid => 'Conector USB CCID';

  @override
  String get enableCcidSubtitle =>
      'Habilitar lectores de tarjetas inteligentes USB (CCID)';

  @override
  String get enableOmapi => 'Conector OMAPI';

  @override
  String get enableOmapiSubtitle =>
      'Habilitar el acceso eUICC integrado a través de OMAPI';

  @override
  String get enableTmapi => 'Conector Telephony API';

  @override
  String get enableTmapiSubtitle =>
      'Habilitar el acceso privilegiado a través de la API Telephony API';

  @override
  String get readerTypes => 'Tipos de Lector';

  @override
  String get readerTypesSubtitle =>
      'Administrar tipos de lector habilitados (CCID, Bluetooth, Remoto, etc.)';

  @override
  String get enabledReaderTypes => 'Tipos de Lector Habilitados';

  @override
  String get enabledReaderTypesSubtitle =>
      'Controlar qué tipos de lectores están disponibles en la aplicación';

  @override
  String get remoteReaderSettings => 'Configuración de Lectores Remotos';

  @override
  String get remoteReaderSettingsSubtitle =>
      'Configurar servidores y conexiones de lectores remotos';

  @override
  String get ccidReaderTitle => 'CCID (USB/PC/SC)';

  @override
  String get ccidReaderSubtitle =>
      'Lectores de tarjetas inteligentes USB y dispositivos PC/SC';

  @override
  String get phoenixReaderTitle => 'Lector serie Phoenix';

  @override
  String get phoenixReaderSubtitle =>
      'Lectores RS-232 Phoenix/Smartmouse en un puerto COM (PL2303, CH340)';

  @override
  String get bluetoothReaderTitle => 'Bluetooth';

  @override
  String get bluetoothReaderSubtitle =>
      'Lectores y escritores de tarjetas inteligentes Bluetooth LE';

  @override
  String get remoteReadersTitle => 'Lectores Remotos';

  @override
  String get remoteReadersConnectorSubtitle =>
      'Lectores de tarjetas inteligentes remotos conectados a la red';

  @override
  String get omapiReaderTitle => 'OMAPI';

  @override
  String get omapiReaderSubtitle =>
      'Ranuras de tarjeta SIM integradas a través de Open Mobile API';

  @override
  String get tmapiReaderTitle => 'API de telefonía';

  @override
  String get tmapiReaderSubtitle => 'eSIM integrada a través de Telephony API';

  @override
  String get remoteServerConfiguration => 'Configuración del Servidor Remoto';

  @override
  String get remoteServerConfigurationSubtitle =>
      'Administrar servidores de lectores remotos y configuración de conexión';

  @override
  String get enableBrowser => 'Habilitar Navegador';

  @override
  String get enableBrowserSubtitle =>
      'Mostrar pestañas de navegador adicionales como Tienda, Compra o Ayuda';

  @override
  String get transport => 'Transporte';

  @override
  String get disableRefreshFlags => 'Desactivar indicadores de actualización';

  @override
  String get disableRefreshFlagsSubtitle => 'No se aplica a lectores externos';

  @override
  String get apduMaxSegmentSize => 'Tamaño máx. segmento APDU';

  @override
  String get apduMaxSegmentSizeSubtitle =>
      'Tamaño máximo de datos por bloque APDU';

  @override
  String get ensureSingleChannel => 'Garantizar un solo canal';

  @override
  String get ensureSingleChannelSubtitle =>
      'Cerrar los demás canales lógicos antes de abrir uno nuevo';

  @override
  String get analytics => 'Análisis y servicios en la nube';

  @override
  String get nekokoCloud => 'Nekoko Cloud';

  @override
  String get nekokoCloudSubtitle => 'Analizar datos de instalación';

  @override
  String get developer => 'Desarrollador';

  @override
  String get developerMode => 'Modo desarrollador';

  @override
  String get developerModeSubtitle =>
      'Habilitar funciones avanzadas de depuración';

  @override
  String get exportDatabase => 'Exportar base de datos';

  @override
  String get exportDatabaseSubtitle => 'Guardar copia de base de datos local';

  @override
  String get openDatabaseFolder => 'Abrir carpeta de base de datos';

  @override
  String get openDatabaseFolderSubtitle =>
      'Abrir carpeta que contiene el archivo DB';

  @override
  String get decodeAsn1 => 'Decodificar registros ASN.1 (Lento)';

  @override
  String get decodeAsn1Subtitle => 'Impacta fuertemente el rendimiento';

  @override
  String get viewAppLogs => 'Ver registros de la app';

  @override
  String get viewAppLogsSubtitle => 'Ver registros recopilados';

  @override
  String get about => 'Acerca de';

  @override
  String get version => 'Versión';

  @override
  String get build => 'Compilación';

  @override
  String get checkUpdates => 'Buscar actualizaciones';

  @override
  String get checkUpdatesSubtitle => 'Buscar versiones nuevas al iniciar';

  @override
  String get licenses => 'Licencias de código abierto';

  @override
  String get licensesSubtitle =>
      'Información de licencia de las bibliotecas de código abierto utilizadas';

  @override
  String get noUpdatesFound => 'No se encontraron actualizaciones';

  @override
  String get profilesTitle => 'Perfiles';

  @override
  String get switchEstkSlot => 'Cambiar ranura eSTK';

  @override
  String get notificationsButton => 'Notificaciones';

  @override
  String get downloadProfile => 'Añadir una eSIM';

  @override
  String get reconnect => 'Reconectar';

  @override
  String get bluetoothNotConnected => 'Bluetooth No Conectado';

  @override
  String get bluetoothNotConnectedSubtitle =>
      'Asegúrese de que el Bluetooth esté activado y el dispositivo esté cerca. Toque conectar para comenzar a usar este dispositivo.';

  @override
  String get bluetoothConnectionFailed => 'Error de Conexión Bluetooth';

  @override
  String bluetoothConnectionFailedSubtitle(Object error) {
    return 'No se pudo conectar al dispositivo Bluetooth.\n\n$error';
  }

  @override
  String get removeDevice => 'Eliminar Dispositivo';

  @override
  String get retryConnection => 'Conectar conexión';

  @override
  String get remoteConnectionFailed => 'Error conexión lector remoto';

  @override
  String remoteConnectionFailedMessage(Object error) {
    return 'Asegúrese de que el servidor remoto esté funcionando y sea accesible.\n\n$error';
  }

  @override
  String get errorBluetoothTimeout =>
      'Se agotó el tiempo de espera de la operación Bluetooth. Inténtelo de nuevo.';

  @override
  String get errorOmapiSecurity =>
      'Se rechazó el acceso a la tarjeta. Es posible que la tarjeta no permita que esta app la gestione.';

  @override
  String get errorApplicationNotFound =>
      'Esto no parece una tarjeta eSIM. Las tarjetas SIM normales no pueden contener eSIM.';

  @override
  String get changeSettings => 'Cambiar ajustes';

  @override
  String get connectCompatibleReader => 'Conecta tu tarjeta eSIM';

  @override
  String get connectReaderMessageBle =>
      'Puede escanear dispositivos Bluetooth si tiene una eUICC compatible.';

  @override
  String get connectReaderMessageNoBle =>
      'Asegúrese de que su lector CCID esté conectado al ordenador.';

  @override
  String get downloadSmartCardExtension => 'Descargar extensión Smart Card';

  @override
  String get smartCardExtensionMessage =>
      'La extensión es necesaria para acceder a lectores USB CCID en este navegador.';

  @override
  String get scanForBluetooth => 'Escanear Bluetooth';

  @override
  String get connectRemote => 'Conectar remoto';

  @override
  String get noCardDetected => 'No se detectó tarjeta';

  @override
  String get noCardDetectedMessage =>
      'No se encontró eUICC compatible o activa en esta ranura.';

  @override
  String get noDataLoaded => 'No conectado';

  @override
  String get loadProfiles => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get disconnecting => 'Desconectando...';

  @override
  String get profilesEmpty => 'Sin perfiles en la tarjeta';

  @override
  String get profilesEmptyMessage => 'Esta tarjeta eUICC está vacía.';

  @override
  String get renameProfile => 'Renombrar perfil';

  @override
  String get nickname => 'Apodo';

  @override
  String get enterProfileNickname => 'Introducir apodo del perfil';

  @override
  String get profileNicknameNote =>
      'Nota: Las etiquetas se gestionan por separado en el menú \'Gestor de etiquetas\'.';

  @override
  String get useProfileIcon => 'Usar icono del perfil';

  @override
  String get useProfileIconSubtitle => 'Icono de la tarjeta eSIM';

  @override
  String get removeCustomIcon => 'Eliminar icono personalizado';

  @override
  String get noRemoteIcon => 'No hay icono remoto para este operador';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'Aceptar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get refresh => 'Actualizar';

  @override
  String get initializing => 'Inicializando...';

  @override
  String get refreshingProfiles => 'Actualizando perfiles...';

  @override
  String get retrievingEid => 'Recuperando EID e información...';

  @override
  String get updatingProfile => 'Actualizando perfil...';

  @override
  String get manageIsdR => 'Gestionar AID ISD-R';

  @override
  String get manageIsdRSubtitle =>
      'Configurar ID de aplicación predeterminados para eUICC';

  @override
  String get transportFailed => 'Fallo de transporte';

  @override
  String get remoteTransportFailedMessage =>
      'Conectado al servidor remoto, pero el comando falló. Esto suele significar que el dispositivo remoto está momentáneamente ocupado o desconectado de la tarjeta. ¿Desea reintentar?';

  @override
  String get retry => 'Reintentar';

  @override
  String get scanningForReaders => 'Buscando lectores...';

  @override
  String get switchedEstkSlot => 'Ranura eSTK cambiada';

  @override
  String get scanningForUnresponsiveDevices =>
      'Buscando dispositivos que no responden...';

  @override
  String get resettingConnection => 'Restableciendo conexión...';

  @override
  String get connectingToReader => 'Conectando al lector...';

  @override
  String get waitingForBluetooth => 'Esperando a que se active Bluetooth...';

  @override
  String get connectingOverBluetooth => 'Conectando por Bluetooth...';

  @override
  String connectingOverBluetoothAttempt(int attempt, int total) {
    return 'Conectando por Bluetooth (intento $attempt de $total)...';
  }

  @override
  String get discoveringReaderServices =>
      'Buscando los servicios del lector...';

  @override
  String get settingUpBluetoothLink => 'Configurando el enlace Bluetooth...';

  @override
  String get authenticatingWithReader => 'Autenticando con el lector...';

  @override
  String get initializingReader => 'Inicializando el lector...';

  @override
  String get switchingReaderToEuiccMode =>
      'Cambiando el lector al modo eUICC...';

  @override
  String get waitingForReaderRestart =>
      'Esperando a que se reinicie el lector...';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get retrievingProfiles => 'Recuperando perfiles...';

  @override
  String get savingProfileMetadata => 'Guardando metadatos del perfil...';

  @override
  String get enablingProfile => 'Activando perfil...';

  @override
  String get disablingProfile => 'Desactivando perfil...';

  @override
  String get deleteProfile => 'Eliminar perfil';

  @override
  String deleteProfileConfirmation(Object profileName) {
    return '¿Seguro que quieres eliminar el perfil $profileName?\nEsta acción no se puede deshacer. La mayoría de los códigos QR solo funcionan una vez, así que quizá necesites uno nuevo de tu operador.';
  }

  @override
  String get deletingProfile => 'Eliminando perfil...';

  @override
  String get deleting => 'Eliminando...';

  @override
  String get dataUsage => 'Uso de datos';

  @override
  String get details => 'Detalles';

  @override
  String get rename => 'Renombrar';

  @override
  String get changeIcon => 'Cambiar icono';

  @override
  String get manageTags => 'Gestionar etiquetas';

  @override
  String get copyIccid => 'Copiar ICCID';

  @override
  String get notificationProcessingError =>
      'No se pueden realizar operaciones mientras se procesan las notificaciones';

  @override
  String get operationInProgressError =>
      'Operación en curso, espere un momento';

  @override
  String iccidCopied(Object iccid) {
    return 'ICCID copiado: $iccid';
  }

  @override
  String get operationRestricted => 'Operación restringida';

  @override
  String get notificationProcessingDownloadError =>
      'Las notificaciones aún se están procesando. Espere hasta que se completen antes de descargar nuevos perfiles.';

  @override
  String get operational => 'Operacional';

  @override
  String get test => 'Prueba';

  @override
  String get provisioning => 'Aprovisionamiento';

  @override
  String get profileDetails => 'Detalles del perfil';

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
      'Información del eUICC para esta ranura de perfil.';

  @override
  String get enabled => 'Activado';

  @override
  String get disabled => 'Desactivado';

  @override
  String get tagsManagedSeparately =>
      'Nota: Las etiquetas se gestionan por separado a través del menú \'Gestionar etiquetas\'.';

  @override
  String get changeProfileIcon => 'Cambiar icono del perfil';

  @override
  String get selectFromGallery => 'Seleccionar de la galería';

  @override
  String get nekokoOperatorIcon => 'Icono de operador Nekoko';

  @override
  String get iconFromEsim => 'Icono de la tarjeta eSIM';

  @override
  String updateIconFailed(Object error) {
    return 'Error al actualizar el icono: $error';
  }

  @override
  String get failedToReadImage => 'Error al leer el archivo de imagen';

  @override
  String get failedToProcessImage => 'Error al procesar la imagen';

  @override
  String get customIconSet => 'Icono personalizado establecido con éxito';

  @override
  String get noMccMnc => 'No hay MCC/MNC disponible para este perfil';

  @override
  String get fetchingRemoteIcon => 'Obteniendo icono remoto...';

  @override
  String get remoteIconSaved =>
      'Icono remoto guardado como icono personalizado';

  @override
  String fetchRemoteIconFailed(Object error) {
    return 'Error al obtener el icono remoto: $error';
  }

  @override
  String get noProfileIcon => 'No hay icono de perfil disponible';

  @override
  String get profileIconSaved =>
      'Icono de perfil guardado como icono personalizado';

  @override
  String get customIconRemoved => 'Icono personalizado eliminado';

  @override
  String get failed => 'Falló';

  @override
  String euiccError(Object action) {
    return 'El eUICC devolvió un error al intentar $action el perfil.';
  }

  @override
  String get dismiss => 'Descartar';

  @override
  String get dataPlan => 'Plan de datos';

  @override
  String get used => 'usado';

  @override
  String get total => 'total';

  @override
  String expires(Object date) {
    return 'Expira el: $date';
  }

  @override
  String get close => 'Cerrar';

  @override
  String get server => 'Servidor';

  @override
  String get switchFailed => 'Fallo al cambiar';

  @override
  String get deviceRefreshFailed => 'Fallo al actualizar el dispositivo';

  @override
  String get euiccOptions => 'Opciones eUICC';

  @override
  String get euiccInfo => 'Información eUICC';

  @override
  String get hideEid => 'Ocultar EID';

  @override
  String get showEid => 'Mostrar EID';

  @override
  String get copyEid => 'Copiar EID';

  @override
  String get eidCopied => 'EID copiado al portapapeles';

  @override
  String get connectRemotes => 'Conectar remotos';

  @override
  String get configureRemotes => 'Configurar remotos';

  @override
  String get connectingToRemoteReaders =>
      'Conectando a lectores remotos en segundo plano...';

  @override
  String get noRemoteReadersFound => 'No se encontraron lectores remotos';

  @override
  String connectedRemoteReaders(Object count) {
    return 'Conectado $count lector(es) remoto(s)';
  }

  @override
  String failedToConnectRemoteReaders(Object error) {
    return 'Error al conectar lectores remotos: $error';
  }

  @override
  String get remoteReaderPassword => 'Contraseña del lector remoto';

  @override
  String get remoteReaderPasswordSubtitle =>
      'Este lector remoto requiere una contraseña.';

  @override
  String get password => 'Contraseña';

  @override
  String get deleteConnection => 'Eliminar conexión';

  @override
  String get connect => 'Conectar';

  @override
  String get remoteReaderConnectionFailed =>
      'Error de conexión del lector remoto';

  @override
  String remoteReaderConnectionFailedSubtitle(Object error) {
    return 'Asegúrese de que el servidor remoto esté funcionando y sea accesible.\n\n$error';
  }

  @override
  String get connectReader => 'Conecte un lector compatible para comenzar.';

  @override
  String get connectReaderSubtitleBle =>
      '¿Usas un lector de tarjetas Bluetooth? Enciéndelo, mantenlo cerca y búscalo. ¿Usas un lector USB? Introduce la tarjeta y conéctalo.';

  @override
  String get connectReaderSubtitleCcid =>
      'Introduce tu tarjeta eSIM en un lector de tarjetas USB y conecta el lector.';

  @override
  String get connectReaderSubtitlePhoenix =>
      'Comprueba que tu lector Phoenix (serie) está conectado y actívalo en Ajustes → Tipos de Lector.';

  @override
  String get connectReaderSubtitleDesktop =>
      'Comprueba que tu lector CCID está conectado. ¿Usas un lector serie Phoenix? Actívalo en Ajustes → Tipos de Lector.';

  @override
  String get downloadExtension => 'Descargar extensión de Smart Card';

  @override
  String get downloadExtensionSubtitle =>
      'La extensión es necesaria para acceder a lectores USB CCID en este navegador.';

  @override
  String get cardUnsupported => 'Tarjeta no compatible';

  @override
  String get cardUnsupportedSubtitle =>
      'Puede que sea una tarjeta SIM normal, que no puede contener eSIM, o una tarjeta que este lector no puede usar. Si otra app está usando la tarjeta, ciérrala e inténtalo de nuevo.';

  @override
  String get omapiWelcome =>
      '¡Buenas noticias! Su dispositivo tiene soporte OMAPI y es muy probable que sea compatible con tarjetas extraíbles.';

  @override
  String get supportedDevices => 'Dispositivos compatibles';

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
  String get aboutAram => 'Acerca de ARA-M';

  @override
  String get accessDenied => 'Acceso denegado';

  @override
  String get accessDeniedSubtitle =>
      'El fabricante de la tarjeta decide qué apps pueden gestionarla, y esta no está en la lista. Aun así, la tarjeta podría funcionar en un lector externo.';

  @override
  String get noCardDetectedSubtitle =>
      'Introduce tu tarjeta eSIM y toca Actualizar.';

  @override
  String get noProfilesInstalled => 'Aún no hay ninguna eSIM en esta tarjeta';

  @override
  String get noProfilesInstalledSubtitle =>
      'Tu tarjeta funciona. Añade la eSIM que te dio tu operador móvil como código QR o código de activación.';

  @override
  String get cardRefreshingTitle => 'La tarjeta se está actualizando';

  @override
  String get cardRefreshingMessage =>
      'La tarjeta está actualizando su estado. No se puede obtener la lista de perfiles en este momento. Espere unos segundos e inténtelo de nuevo.';

  @override
  String get useRemoteIcon => 'Usar icono remoto';

  @override
  String get bleDisconnectedTitle => 'Conexión Bluetooth perdida';

  @override
  String get bleDisconnectedMessage =>
      'Se perdió repentinamente la conexión con el lector de tarjetas. Asegúrese de que esté cerca y encendido.';

  @override
  String get cardStuckRefreshingMessage =>
      'Cambio de estado del perfil en curso: si se bloquea, vuelva a insertar manualmente la tarjeta SIM.';

  @override
  String get cardNeedsReplugTitle => 'Vuelva a insertar la tarjeta SIM';

  @override
  String get cardNeedsReplugMessage =>
      'Ahora mismo no se puede gestionar la tarjeta. Sácala, vuelve a introducirla e inténtalo de nuevo.';

  @override
  String get activationCodeTitle => 'Tu código de activación';

  @override
  String get activationCodeSubtitle =>
      'Tu operador móvil te da un código QR o un código de activación. Usa el que tengas.';

  @override
  String get fullActivationCodeLabel => 'Código de activación';

  @override
  String get fullActivationCodeHint => 'LPA:1\$smdp.io\$MATCHING-ID';

  @override
  String get pasteFromClipboardTooltip => 'Pegar desde el portapapeles';

  @override
  String get selectFromGalleryTooltip => 'Seleccionar de la galería';

  @override
  String get scanQrCodeTooltip => 'Escanear código QR';

  @override
  String get smdpAddressLabel => 'Dirección SM-DP+';

  @override
  String get smdpAddressHint => 'smdp.io';

  @override
  String get matchingIdLabel => 'ID de coincidencia';

  @override
  String get matchingIdHint => 'ABC-123';

  @override
  String get smdpOidLabel => 'OID SM-DP+';

  @override
  String get confirmationCodeLabel => 'Código de confirmación';

  @override
  String get confirmationCodeHint => 'Ingrese código de confirmación';

  @override
  String get continueButton => 'Continuar';

  @override
  String get invalidLpaClipboard =>
      'El texto copiado no contiene ningún código de activación. Los códigos de activación empiezan por LPA:1\$.';

  @override
  String get invalidFqdnFormat =>
      'Introduce un nombre de servidor, como smdp.io';

  @override
  String get invalidMatchingIdChars =>
      'El ID de coincidencia contiene caracteres no válidos';

  @override
  String get invalidOidFormat => 'Formato OID no válido (p. ej., 1.2.840...)';

  @override
  String get activationCodeRequired =>
      'Introduce primero tu código de activación';

  @override
  String get invalidLpaFormatGeneric =>
      'Esto no es un código de activación de eSIM. Empiezan por LPA:1\$.';

  @override
  String get smdpAddressRequired => 'La dirección SM-DP+ es obligatoria';

  @override
  String get loadingNotifications => 'Cargando notificaciones...';

  @override
  String get vowifi => 'VoWiFi';

  @override
  String get vowifiSubtitle =>
      'Experimental; requiere un lector externo compatible';

  @override
  String get vowifiDisclaimerTitle => '¿Activar VoWiFi experimental?';

  @override
  String get vowifiDisclaimerBody =>
      'VoWiFi es experimental. Se comunica directamente con su operador de red móvil y solo funciona con un lector SIM/eSIM externo compatible que admita APDU sin procesar. La compatibilidad con operadores y lectores puede variar.';

  @override
  String get vowifiAutoRenewTitle => 'Renovar sesiones automáticamente';

  @override
  String get vowifiAutoRenewSubtitle =>
      'Renueva las sesiones a las que les queda menos del 10 % del tiempo, cambiando de perfil y autenticando cuando sea necesario.';

  @override
  String get vowifiAutoRenewEnabled => 'Renovación automática activada';

  @override
  String get vowifiAutoRenewDue => 'Renovación pendiente (<10 % restante)';

  @override
  String get processing => 'Procesando...';

  @override
  String get analyzingImage => 'Analizando imagen...';

  @override
  String get noQrFoundInImage => 'No se encontró ningún código QR en la imagen';

  @override
  String get invalidAcInImage => 'Código de activación no válido en la imagen';

  @override
  String get invalidAcFormatDetailed =>
      'Formato de código de activación no válido. Debe comenzar con LPA:1\$...';

  @override
  String get downloadProfileTitle => 'Añadir una eSIM';

  @override
  String get connectingToEuicc => 'Conectando con la tarjeta...';

  @override
  String get gettingChallenge => 'Leyendo la tarjeta...';

  @override
  String get authenticatingWithSmdp => 'Contactando con tu operador...';

  @override
  String get verifyingSignatures => 'Comprobando la identidad del operador...';

  @override
  String get retrievingMetadata => 'Buscando tu eSIM...';

  @override
  String get preparingDownload => 'Preparando descarga...';

  @override
  String get preparingEuicc => 'Preparando la tarjeta...';

  @override
  String get fetchingProfilePackage => 'Descargando la eSIM...';

  @override
  String installing(Object sent, Object total) {
    return 'Instalando. Mantén la tarjeta conectada.\n$sent / $total bytes';
  }

  @override
  String get finalizing => 'Finalizando...';

  @override
  String get profileInstalledSuccessfully => '¡Perfil instalado con éxito!';

  @override
  String get provider => 'Proveedor';

  @override
  String get iccid => 'ICCID';

  @override
  String get plmn => 'PLMN';

  @override
  String get storage => 'Almacenamiento';

  @override
  String get free => 'Libre';

  @override
  String get nvram => 'NVRAM';

  @override
  String get exportCertificates => 'Exportar certificados';

  @override
  String get euiccCert => 'Cert. eUICC';

  @override
  String get eumCert => 'Cert. EUM';

  @override
  String get enterConfirmationCode =>
      'Ingrese el código requerido por su operador';

  @override
  String get confirmationCodeRequired =>
      'El código de confirmación es obligatorio';

  @override
  String get download => 'Descargar';

  @override
  String get installationSuccessful => 'eSIM añadida';

  @override
  String get installationSuccessMessage =>
      'Ya está en tu tarjeta. Actívala para empezar a usarla.';

  @override
  String get consumed => 'Consumido';

  @override
  String get enableProfileNow => 'Activarla ahora';

  @override
  String get done => 'Hecho';

  @override
  String get profileEnabledSuccessfully => 'Perfil activado con éxito';

  @override
  String get enterNewProfileName =>
      'Ingrese un nuevo nombre para este perfil para ayudarlo a identificarlo más fácilmente.';

  @override
  String get profileName => 'Nombre del perfil';

  @override
  String get profileNameHint => 'ej. Viaje de trabajo';

  @override
  String get profileRenamedSuccessfully => 'Perfil renombrado con éxito';

  @override
  String get downloadFailed => 'No se añadió la eSIM';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get savedSuccessfully => 'Guardado con éxito';

  @override
  String get saveCertificate => 'Guardar certificado';

  @override
  String get searchingForReaders => 'Buscando lectores...';

  @override
  String get initializationError => 'Error de inicialización';

  @override
  String get noReadersFound => 'No se encontraron lectores';

  @override
  String get noReadersFoundMessage =>
      'Inserte un lector compatible o busque dispositivos BLE para gestionar sus perfiles eSIM.';

  @override
  String get scanBle => 'Buscar por BLE';

  @override
  String get reminderDetails => 'Detalles del recordatorio';

  @override
  String get profileNotFound => 'Perfil no encontrado';

  @override
  String get resending => 'Reenviando...';

  @override
  String get noAddressInNotification =>
      'No hay dirección en los datos de la notificación';

  @override
  String get sentSuccessfully => 'Enviado correctamente';

  @override
  String get sendFailed => 'Error al enviar';

  @override
  String get copiedCurl => 'Comando cURL copiado al portapapeles';

  @override
  String get noAddressToExport => 'No hay dirección para exportar';

  @override
  String get noHistoryAvailable => 'No hay historial disponible';

  @override
  String get searchByIccid => 'Buscar por ICCID...';

  @override
  String get resendNotification => 'Reenviar notificación';

  @override
  String get exportAsCurl => 'Exportar como cURL';

  @override
  String get viewDetails => 'Ver detalles';

  @override
  String get deleteEntry => 'Eliminar entrada';

  @override
  String activeReminders(int count) {
    return '$count recordatorios activos';
  }

  @override
  String get noScheduledReminders => 'No hay recordatorios programados';

  @override
  String get remindersAppearWhen =>
      'Los recordatorios aparecen cuando añade etiquetas de fecha a los perfiles.';

  @override
  String activeTagsCount(int count) {
    return '$count etiquetas activas en todos los perfiles';
  }

  @override
  String get searchTagsOrProfiles => 'Buscar etiquetas o perfiles...';

  @override
  String get noTagsFound => 'No se encontraron etiquetas';

  @override
  String get addTagsFromProfileMenu =>
      'Añada etiquetas a sus perfiles desde el menú de edición para verlas aquí.';

  @override
  String get expired => 'Caducado';

  @override
  String daysLeft(int count) {
    return '$count d restantes';
  }

  @override
  String hoursLeft(int count) {
    return '$count h restantes';
  }

  @override
  String get expiresSoon => 'Caduca pronto';

  @override
  String get soon => 'pronto';

  @override
  String get activeTags => 'Etiquetas activas';

  @override
  String get addNewTag => 'Añadir etiqueta';

  @override
  String get noTagsAssigned => 'No hay etiquetas asignadas a este perfil';

  @override
  String get textTagHint => 'Etiqueta de texto (p. ej. Trabajo, Viaje)';

  @override
  String get addDateExpiryTag => 'Añadir etiqueta de fecha/caducidad';

  @override
  String get addNoteOptional => 'Añadir nota (opcional)';

  @override
  String get add => 'Añadir';

  @override
  String get noteHint => 'p. ej. Caducidad, 10 GB, etc.';

  @override
  String get invalidHexString => 'Cadena hexadecimal no válida';

  @override
  String get resetToDefaults => 'Restablecer valores predeterminados';

  @override
  String get resetToDefaultsSuccess => 'Valores predeterminados restablecidos';

  @override
  String get addAidHex => 'Añadir AID (hex)';

  @override
  String get manageAutoNotif =>
      'Gestionar el procesamiento automático de notificaciones';

  @override
  String get automaticProcessing => 'PROCESAMIENTO AUTOMÁTICO';

  @override
  String get notifProcessingInfo =>
      'Procesar las notificaciones facilita la sincronización entre su eUICC y el servidor SM-DP+ (operador). Eliminar las notificaciones enviadas mantiene limpio el almacenamiento de la tarjeta.';

  @override
  String get enabling => 'Activación';

  @override
  String get afterEnabling => 'Tras activar un perfil';

  @override
  String get disabling => 'Desactivación';

  @override
  String get afterDisabling => 'Tras desactivar un perfil';

  @override
  String get installation => 'Instalación';

  @override
  String get afterDownload => 'Tras descargar un perfil';

  @override
  String get deletion => 'Eliminación';

  @override
  String get afterDeletion => 'Tras eliminar un perfil';

  @override
  String get autoSend => 'Envío automático';

  @override
  String get autoSendSubtitle => 'Enviar al servidor automáticamente';

  @override
  String get autoRemove => 'Eliminación automática';

  @override
  String get autoRemoveSubtitle => 'Eliminar de la tarjeta tras el envío';

  @override
  String get removeWithoutSending => 'Eliminar sin enviar';

  @override
  String get removeWithoutSendingSubtitle =>
      'Úselo con precaución: no se notificará al servidor';

  @override
  String get permissionsActive => 'Permisos activos';

  @override
  String get permissionsRequired => 'Permisos necesarios';

  @override
  String get appCanSendNotif =>
      'La aplicación puede enviar notificaciones del sistema';

  @override
  String get requiredForReminders =>
      'Necesario para las alertas de recordatorio';

  @override
  String get unsupportedPlatformCheck =>
      'La comprobación de permisos no es compatible con esta plataforma. Realice una prueba manual.';

  @override
  String get couldNotVerifyStatus =>
      'No se pudo verificar el estado. Consulte los Ajustes manualmente.';

  @override
  String get testNotificationTitle => 'Notificación de prueba';

  @override
  String get seconds => 'segundos';

  @override
  String get startTest => 'Iniciar prueba';

  @override
  String get sendingNotif => 'Enviando...';

  @override
  String get hostIpLabel => 'Nombre de host / IP';

  @override
  String get portLabel => 'Puerto';

  @override
  String get passwordOptionalLabel => 'Contraseña (opcional)';

  @override
  String get configuredServers => 'Servidores configurados';

  @override
  String get secureHttps => 'Seguro (HTTPS)';

  @override
  String get insecureHttp => 'No seguro (HTTP)';

  @override
  String get urlCopied => 'URL copiada';

  @override
  String get serverAddedSuccessfully => 'Servidor añadido correctamente';

  @override
  String get authFailedCheckPassword =>
      'Error de autenticación. Compruebe la contraseña.';

  @override
  String get addNewServer => 'Añadir servidor';

  @override
  String get autoLoadRemotes => 'Cargar dispositivos remotos automáticamente';

  @override
  String get autoLoadRemotesSubtitle =>
      'Conectarse automáticamente a los servidores configurados al iniciar la aplicación';

  @override
  String get getRemoCardGitHub => 'Obtener RemoCard en GitHub';

  @override
  String get instructions => 'Instrucciones:';

  @override
  String get instruction1 =>
      '1. Instale la aplicación RemoCard en sus dispositivos Android.';

  @override
  String get instruction2 =>
      '2. Inicie el servidor en cada aplicación RemoCard.';

  @override
  String get instruction3 => '3. Introduzca aquí las direcciones IP.';

  @override
  String get instruction4 =>
      '4. Todas las ranuras SIM remotas aparecerán en la lista de dispositivos.';

  @override
  String get appLogsCopied => 'Registros copiados al portapapeles';

  @override
  String get aramInfoTitle => 'Información de ARA-M';

  @override
  String get aramInfoSubtitle => 'Detalles del Access Rule Applet';

  @override
  String get whatIsAram => '¿Qué es ARA-M?';

  @override
  String get aramDescription =>
      'El Access Rule Applet (ARA-M) es un mecanismo presente en las eUICC (eSIM) y las tarjetas SIM que define qué aplicaciones pueden gestionar perfiles o realizar operaciones de bajo nivel. Si el hash de la aplicación no está en la lista de permitidos ARA-M de la tarjeta, el sistema Android bloqueará el acceso y se producirá un error de «Acceso denegado».';

  @override
  String get appCertHashes => 'Hashes del certificado de la aplicación';

  @override
  String get aramHashInstruction =>
      'Para conceder acceso a esta aplicación, puede que tenga que añadir el siguiente hash de certificado SHA-1 a las reglas ARA-M de su tarjeta. Este hash es exclusivo del certificado de su versión actual de la aplicación.';

  @override
  String get aramSigningHistoryInstruction =>
      'Para garantizar la compatibilidad entre versiones de Android, añada todos los hashes de certificado SHA-1 siguientes a las reglas ARA-M de su tarjeta. Tras cambiar la clave de firma, distintas versiones de Android pueden comprobar certificados diferentes del historial de firma verificado.';

  @override
  String get certSha1Hash => 'Hash SHA-1 del certificado';

  @override
  String get unavailable => 'No disponible';

  @override
  String get troubleshooting => 'Solución de problemas';

  @override
  String get troubleStep1 =>
      'Asegúrese de estar usando el lector de tarjetas correcto.';

  @override
  String get troubleStep2 =>
      'Si usa una tarjeta física, compruebe si es una tarjeta de prueba o de producción (las de producción suelen bloquear ARA-M).';

  @override
  String get troubleStep3 =>
      'Los hashes anteriores dependen de si usa la versión Debug, Regular o Privileged (Magisk) de la aplicación.';

  @override
  String get troubleStep4 =>
      'Considere usar la versión Privileged (Magisk), que puede eludir algunas restricciones de las API de Android.';

  @override
  String get hashCopied => 'Hash copiado al portapapeles';

  @override
  String get aidCopied => 'AID copiado al portapapeles';

  @override
  String get lastSeen => 'Última detección';

  @override
  String get unknownProvider => 'Proveedor desconocido';

  @override
  String get unknownProfile => 'Perfil Desconocido';

  @override
  String get tags => 'Etiquetas';

  @override
  String get noTags => 'Sin etiquetas';

  @override
  String records(int count) {
    return '$count registros';
  }

  @override
  String get bytes => 'bytes';

  @override
  String get responseCode => 'Código de respuesta';

  @override
  String get responseBody => 'Cuerpo de la respuesta';

  @override
  String get type => 'Tipo';

  @override
  String profileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perfiles',
      one: '1 perfil',
    );
    return '$_temp0';
  }

  @override
  String get isdrAids => 'AID de ISD-R';

  @override
  String get configureDefaultAids =>
      'Configurar los identificadores de aplicación predeterminados';

  @override
  String get addAidHexHint => 'Añadir AID (hex)';

  @override
  String get notificationProcessing => 'Notificaciones';

  @override
  String get manageAutoNotification =>
      'Gestionar el procesamiento automático de notificaciones';

  @override
  String get notificationProcessingHelp =>
      'Procesar las notificaciones facilita la sincronización entre su eUICC y el servidor SM-DP+ (operador). Eliminar las notificaciones enviadas mantiene limpio el almacenamiento de la tarjeta.';

  @override
  String get notificationProcessingTimings => 'Momentos de procesamiento';

  @override
  String get notificationProcessingTimingsHelp =>
      'Elija cuándo se ejecuta el procesamiento automático de notificaciones. Algunos momentos críticos para la seguridad solo pueden desactivarse con el modo de desarrollador activado.';

  @override
  String get afterEnablingProfile => 'Tras activar un perfil';

  @override
  String get afterDisablingProfile => 'Tras desactivar un perfil';

  @override
  String get afterProfileDownload => 'Tras descargar un perfil';

  @override
  String get afterProfileDeletion => 'Tras eliminar un perfil';

  @override
  String get initialLoad => 'Carga inicial';

  @override
  String get processNotificationsOnInitialLoad =>
      'Procesar las notificaciones cuando termine la carga de perfiles';

  @override
  String get afterSwitchingProfile => 'Tras cambiar de perfil';

  @override
  String get processNotificationsAfterSwitchingProfile =>
      'Procesar las notificaciones tras activar o desactivar un perfil';

  @override
  String get beforeProfileDownload => 'Antes de descargar un perfil';

  @override
  String get processNotificationsBeforeProfileDownload =>
      'Procesar las notificaciones antes de iniciar la descarga de un perfil';

  @override
  String get afterProfileInstalled => 'Tras instalar un perfil';

  @override
  String get processNotificationsAfterProfileInstalled =>
      'Procesar las notificaciones después de instalar un perfil';

  @override
  String get processNotificationsAfterProfileDeletion =>
      'Procesar las notificaciones después de eliminar un perfil';

  @override
  String get developerModeRequiredToDisableTiming =>
      'Active el modo de desarrollador para desactivar este momento.';

  @override
  String get sendToServerAutomatically => 'Enviar al servidor automáticamente';

  @override
  String get removeFromCardAfterSending =>
      'Eliminar de la tarjeta tras el envío';

  @override
  String get removeWithoutSendingCaution =>
      'Úselo con precaución: no se notificará al servidor';

  @override
  String get reminderSettings => 'Ajustes de recordatorios';

  @override
  String get appCanSendNotifications =>
      'La aplicación puede enviar notificaciones del sistema';

  @override
  String get requiredForReminderAlerts =>
      'Necesario para las alertas de recordatorio';

  @override
  String get enable => 'Activar';

  @override
  String get permissionCheckNotSupported =>
      'La comprobación de permisos no es compatible con esta plataforma. Realice una prueba manual.';

  @override
  String get testNotification => 'Notificación de prueba';

  @override
  String get notificationsDisabledMessage =>
      'Las notificaciones están desactivadas. Actívelas en los ajustes del sistema para recibir recordatorios.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get applicationLogs => 'Registros de la aplicación';

  @override
  String get refreshReload => 'Actualizar/Recargar';

  @override
  String get toggleAutoScroll =>
      'Activar/desactivar el desplazamiento automático';

  @override
  String get refreshDevices => 'Actualizar dispositivos';

  @override
  String get scanBluetooth => 'Buscar por Bluetooth';

  @override
  String get lessThan1Kb => '< 1 KB';

  @override
  String get connectionFailed => 'Conexión fallida';

  @override
  String get downloadRemoCard => 'Descargar RemoCard';

  @override
  String get remoCardAndroidApp => 'Aplicación Android para controles remotos';

  @override
  String get resentSuccessfully => 'Reenviado con éxito';

  @override
  String get resendFailed => 'Error al reenviar';

  @override
  String get eid => 'EID';

  @override
  String get seq => 'Secuencia';

  @override
  String get date => 'Fecha';

  @override
  String errorWithDetails(String error) {
    return 'Error: $error';
  }

  @override
  String exportFailed(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get sasAccreditation => 'Acreditación SAS';

  @override
  String get firmwareVersion => 'Versión del firmware';

  @override
  String get beeSimFirmwareAction => 'Actualizar el firmware de BeeSIM';

  @override
  String get beeSimFirmwareTitle => 'Actualización del firmware de BeeSIM';

  @override
  String get beeSimFirmwareWarning =>
      'Hay disponible una actualización del firmware de BeeSIM. Mantenga la tarjeta alimentada, el Bluetooth conectado y la aplicación abierta hasta que termine. Interrumpir la actualización puede dejar la tarjeta temporalmente inutilizable.';

  @override
  String get beeSimFirmwareConfirm => 'Actualizar firmware';

  @override
  String get platformSupport => 'SOPORTE DE PLATAFORMA';

  @override
  String get rspVersion => 'Versión RSP';

  @override
  String get bppVersion => 'Versión BPP';

  @override
  String get gpVersion => 'Versión GlobalPlatform';

  @override
  String get certInfrastructure => 'INFRAESTRUCTURA DE CERTIFICADOS';

  @override
  String get configuredAddresses => 'DIRECCIONES CONFIGURADAS';

  @override
  String get defaultSmdpAddress => 'SM-DP+ predeterminado';

  @override
  String get rootDsAddress => 'SM-DS raíz';

  @override
  String get euiccSignCi => 'CI de firma eUICC';

  @override
  String get euiccVerifyCi => 'CI de verificación eUICC';

  @override
  String get none => 'Ninguno';

  @override
  String keysCount(int count) {
    return '$count clave(s)';
  }

  @override
  String get state => 'Estado';

  @override
  String get profileClass => 'Clase';

  @override
  String get aid => 'AID';

  @override
  String get euiccSpecifications => 'ESPECIFICACIONES EUICC';

  @override
  String get sending => 'Enviando...';

  @override
  String get failedToSaveTags => 'No se pudieron guardar las etiquetas';

  @override
  String get note => 'Nota';

  @override
  String get notificationDetails => 'Detalles de la notificación';

  @override
  String get unknown => 'Desconocido';

  @override
  String get status => 'Estado';

  @override
  String get sent => 'Enviado';

  @override
  String get pending => 'Pendiente';

  @override
  String get notifTypeInstall => 'Instalar';

  @override
  String get notifTypeDelete => 'Eliminar';

  @override
  String get notifTypeEnable => 'Habilitar';

  @override
  String get notifTypeDisable => 'Deshabilitar';

  @override
  String get notifTypeRpmEnable => 'RPM Habilitar';

  @override
  String get notifTypeRpmDisable => 'RPM Deshabilitar';

  @override
  String get notifTypeRpmDelete => 'RPM Eliminar';

  @override
  String get notifTypeLoadRpm => 'Cargar RPM';

  @override
  String confirmDeleteNotification(int seq) {
    return '¿Está seguro de que desea eliminar la notificación #$seq?';
  }

  @override
  String get notificationRemoved => 'Notificación eliminada';

  @override
  String failedToRemove(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get curlCopied => 'Comando cURL copiado al portapapeles';

  @override
  String failedToGenerateCurl(String error) {
    return 'Error al generar cURL: $error';
  }

  @override
  String get noNotificationAddress =>
      'No hay dirección de notificación disponible';

  @override
  String get sendingNotification => 'Enviando notificación...';

  @override
  String get notifSentSuccessfully => 'Notificación enviada con éxito';

  @override
  String get failedToSendNotification => 'Error al enviar la notificación';

  @override
  String errorSendingNotification(String error) {
    return 'Error enviando notificación: $error';
  }

  @override
  String pendingCount(int count) {
    return '$count pendientes';
  }

  @override
  String get currentReader => 'Lector Actual';

  @override
  String get errorLoadingNotifications => 'Error cargando notificaciones';

  @override
  String get allCaughtUp => 'Estás al día';

  @override
  String get sequence => 'Secuencia';

  @override
  String get operation => 'Operación';

  @override
  String get profileNameLabel => 'Nombre del Perfil';

  @override
  String get failedToSend => 'Fallo al enviar';

  @override
  String get onCard => 'En tarjeta';

  @override
  String get sendNotification => 'Enviar notificación';

  @override
  String get deleteNotification => 'Eliminar notificación';

  @override
  String get noNotifications => 'No hay notificaciones';

  @override
  String get batchDownloadTitle => 'Descarga por lotes';

  @override
  String get batchDownloadHint =>
      'Pegue aquí varios códigos LPA (uno por línea, máximo 20)';

  @override
  String foundLpaCodes(int count) {
    return '$count códigos LPA encontrados';
  }

  @override
  String get startBatch => 'Iniciar lote';

  @override
  String get noLpaCodesFound => 'No se encontraron códigos LPA válidos';

  @override
  String get insufficientSpaceStoppingBatch =>
      'Espacio insuficiente. Se detiene la descarga por lotes.';

  @override
  String get exportCsv => 'Exportar a CSV';

  @override
  String get exportedSuccessfully => 'Exportado correctamente';

  @override
  String get exportResults => 'Exportar resultados';

  @override
  String get lpa => 'LPA';

  @override
  String get smdp => 'SM-DP+';

  @override
  String get confirmationCode => 'Código de confirmación';

  @override
  String get size => 'Tamaño';

  @override
  String get message => 'Mensaje';

  @override
  String get remainingSpace => 'Espacio restante';

  @override
  String get stopBatch => 'Detener lote';

  @override
  String get stopping => 'Deteniendo...';

  @override
  String get remove => 'Eliminar';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String updateAvailableSubtitle(String appName, String version, String build) {
    return 'Hay una nueva versión de $appName disponible (v$version b$build). ¿Desea actualizar ahora?';
  }

  @override
  String get updateAction => 'Actualizar';

  @override
  String get later => 'Más tarde';

  @override
  String get changelog => 'Registro de cambios';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get sortIccid => 'ICCID';

  @override
  String get sortCountry => 'País';

  @override
  String get sortAscending => 'Ascendente';

  @override
  String get sortDescending => 'Descendente';

  @override
  String get searchProfiles => 'Buscar perfiles...';

  @override
  String get noProfilesMatch => 'Ningún perfil coincide con su búsqueda.';

  @override
  String get sortDefault => 'Predeterminado';

  @override
  String get sortNickname => 'Apodo';

  @override
  String get showProfileSearch => 'Mostrar la búsqueda de perfiles';

  @override
  String get showProfileSearchSubtitle =>
      'Mostrar la barra de búsqueda y orden en la lista de perfiles';

  @override
  String get noReaderFound =>
      'No se encontró ningún lector. Conecte su adaptador eUICC.';

  @override
  String get readyToInstallProfile => 'Listo para instalar el perfil.';

  @override
  String get downloadHere => 'Descargar aquí';

  @override
  String get manage => 'Gestionar';

  @override
  String get buyCard => 'Tarjeta';

  @override
  String get buyData => 'Datos';

  @override
  String get selectDevice => 'Seleccionar dispositivo';

  @override
  String get selectReaderTitle => 'Seleccionar tarjeta';

  @override
  String get authorizeSigning => 'Autorizar la firma';

  @override
  String get signingDescription =>
      'Un sitio web está solicitando una firma segura a su eUICC.';

  @override
  String get smdpAddress => 'Dirección SM-DP+';

  @override
  String get sign => 'Firmar';

  @override
  String profilesInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perfiles instalados',
      one: '1 perfil instalado',
    );
    return '$_temp0';
  }

  @override
  String get estimatedDownloadSize => 'Tamaño de descarga estimado';

  @override
  String get phoneFormatInternationalOnly => 'Solo E.164 int.';

  @override
  String get phoneFormatInternationalAndMobile => 'Int. y móvil';

  @override
  String get phoneFormatInternationalAndAll => 'Int. y nacional';

  @override
  String get phoneFormatOff => 'Desactivado';

  @override
  String get settings_item_unit_b => 'Bytes';

  @override
  String get settings_item_unit_kb => 'kB (1000 bytes)';

  @override
  String get settings_item_unit_kib => 'kiB (1024 bytes)';

  @override
  String get settings_item_unit_adaptive_si => 'B / kB adaptativo';

  @override
  String get settings_item_unit_adaptive_bi => 'B / kiB adaptativo';

  @override
  String get insufficientStorageWarning =>
      'Espacio de almacenamiento insuficiente para la instalación. La instalación podría fallar.';

  @override
  String get estimateProfileSize => 'Estimar el tamaño del perfil';

  @override
  String get estimateProfileSizeSubtitle =>
      'Estimar el tamaño de los metadatos del perfil antes de la descarga';

  @override
  String get customize => 'Personalizar';

  @override
  String get customizeDescription =>
      'Especifique un nuevo nombre hexadecimal de 6 caracteres y una contraseña para su lector.';

  @override
  String get customizeSuccess =>
      'Lector personalizado. Vuelva a emparejar el dispositivo.';

  @override
  String customizeFailed(String error) {
    return 'No se pudo personalizar el lector: $error';
  }

  @override
  String get defaultPasswordWillChangeTitle =>
      'La contraseña predeterminada cambiará';

  @override
  String defaultPasswordWillChangeMessage(String password) {
    return 'Este dispositivo está conectado con su contraseña predeterminada. Al cambiarle el nombre, la contraseña pasará a ser $password. Guarde esta contraseña antes de volver a conectarse.';
  }

  @override
  String get savedBleDevices => 'Dispositivos BLE conectados anteriormente';

  @override
  String get savedBleDevicesSubtitle =>
      'Ver los nombres y contraseñas de dispositivos guardados en este dispositivo';

  @override
  String get savedBleDevicesDescription =>
      'Cada entrada es una contraseña NBLESim guardada localmente. Las contraseñas predeterminadas también se guardan.';

  @override
  String get noSavedBleDevices =>
      'No hay dispositivos BLE conectados anteriormente.';

  @override
  String get deviceName => 'Nombre del dispositivo';

  @override
  String get success => 'Correcto';

  @override
  String get devicePasswordHint => '6 caracteres hex o contraseña';

  @override
  String get sixHexChars => '6 caracteres hex';

  @override
  String get database => 'Base de datos';

  @override
  String exportSuccess(String path) {
    return 'Base de datos exportada a $path';
  }

  @override
  String get importDatabase => 'Importar base de datos';

  @override
  String get importDatabaseSubtitle =>
      'Combinar entradas de otro archivo de base de datos';

  @override
  String get importDatabaseDialogTitle =>
      'Seleccione el archivo de base de datos que desea importar';

  @override
  String get importDatabaseTitle => 'Importar base de datos';

  @override
  String get importDatabaseContent =>
      'Se combinarán las entradas de la base de datos seleccionada con su base de datos actual. Las entradas existentes con las mismas claves se sobrescribirán. ¿Desea continuar?';

  @override
  String get import => 'Importar';

  @override
  String get importSuccess => 'Base de datos importada correctamente';

  @override
  String importFailed(String error) {
    return 'No se pudo importar la base de datos: $error';
  }

  @override
  String get resetDatabase => 'Restablecer la base de datos';

  @override
  String get resetDatabaseIncomplete =>
      'Couldn’t clear all local data. Unlock your device and try again.';

  @override
  String get resetDatabaseSubtitle =>
      'Borrar todos los datos de la aplicación y reiniciar';

  @override
  String get resetDatabaseTitle =>
      'Restablecer la base de datos de la aplicación';

  @override
  String get resetDatabaseContent =>
      'Se eliminarán por completo todos los datos, configuraciones y registros almacenados localmente. La aplicación se cerrará. ¿Desea continuar?';

  @override
  String get deleteDatabase => 'Eliminar la base de datos';

  @override
  String resetFailed(String error) {
    return 'No se pudo restablecer la base de datos: $error';
  }

  @override
  String get deviceImei => 'TAC del dispositivo';

  @override
  String get deviceImeiSubtitle => 'Se usa para las descargas de perfiles';

  @override
  String get editDeviceImei => 'Editar el TAC del dispositivo';

  @override
  String get editDeviceImeiInfo =>
      'Introduzca un TAC de 8 dígitos o un IMEI de 15 dígitos. TAC predeterminado: 35383741.';

  @override
  String get imeiDigits => 'Dígitos del TAC o del IMEI';

  @override
  String get importAction => 'Importar';

  @override
  String get transferTitle => 'Transferir eSIM';

  @override
  String get transferAction => 'Transferir a este dispositivo';

  @override
  String get transferCheckingEligibility => 'Comprobando la elegibilidad…';

  @override
  String get transferReadingSource => 'Leyendo la SIM de origen…';

  @override
  String get transferContactingCarrier => 'Contactando con el operador…';

  @override
  String get transferIneligibleReader =>
      'Este perfil no se puede transferir con este lector. La autenticación de la SIM de origen (EAP-AKA) no es accesible aquí.';

  @override
  String get transferNoEntitlement =>
      'No se encontró ninguna configuración de transferencia del operador para este perfil. Puede introducir el servidor de entitlement manualmente.';

  @override
  String transferSourceCarrier(String carrier) {
    return 'Operador de origen: $carrier';
  }

  @override
  String get transferConfirmTitle => '¿Transferir esta suscripción?';

  @override
  String get transferConfirmBody =>
      'El operador volverá a emitir esta suscripción en esta eUICC. Es posible que el perfil de origen se elimine como parte de la transferencia.';

  @override
  String get transferStart => 'Iniciar la transferencia';

  @override
  String get transferDownloadingProfile => 'Descargando el perfil transferido…';

  @override
  String get transferDeleteSourceTitle => 'Eliminar el perfil de origen';

  @override
  String transferDeleteSourceBody(String iccid) {
    return 'El operador exige que se elimine el perfil de origen $iccid antes de la activación. ¿Desea eliminarlo ahora?';
  }

  @override
  String get transferDeleteSourceConfirm => 'Eliminar y continuar';

  @override
  String get transferUserInputSubmit => 'Enviar';

  @override
  String get transferAccept => 'Aceptar';

  @override
  String get transferReject => 'Rechazar';

  @override
  String get transferPendingActivation =>
      'El operador todavía está activando esta suscripción. Terminará en breve; puede cerrar esta ventana y comprobarlo más tarde.';

  @override
  String get transferDismissed => 'El operador rechazó la transferencia.';

  @override
  String get transferDelayedDownload =>
      'El operador entregará el perfil en breve. Una vez que lo haya instalado, introduzca el ICCID instalado para finalizar.';

  @override
  String get transferInstalledIccid => 'ICCID instalado';

  @override
  String get transferSuccess => 'Transferencia completada';

  @override
  String transferFailed(String error) {
    return 'Error en la transferencia: $error';
  }

  @override
  String get transferManualServerTitle => 'Servidor de entitlement (avanzado)';

  @override
  String get transferManualServerHint => 'https://entitlement.example.com';

  @override
  String get transferEnablingSource => 'Preparando el perfil de origen…';

  @override
  String get transferSwitchSourceTitle => '¿Activar primero este perfil?';

  @override
  String get transferSwitchSourceBody =>
      'Para la transferencia hay que activar primero este perfil. En algunas tarjetas, las reglas de acceso de un perfil bloquean esta app cuando está activado. Si ocurre, vuelve a tu perfil anterior con SIM Toolkit para recuperar el acceso.';

  @override
  String get transferSwitchSourceConfirm => 'Activar y continuar';

  @override
  String transferSwitchSourceLostAccess(String error) {
    return 'Es posible que la app haya perdido el acceso a la tarjeta tras activar este perfil, porque sus reglas de acceso pueden bloquearla. Vuelve a tu perfil anterior con SIM Toolkit y abre de nuevo la app.\n\n$error';
  }

  @override
  String get transferClose => 'Cerrar';

  @override
  String get transferContinue => 'Continuar';

  @override
  String get transferSmdsDiscovering => 'Detectando perfiles mediante SM-DS…';

  @override
  String get transferSmdsNoProfiles =>
      'No se encontraron perfiles pendientes mediante la detección SM-DS.';

  @override
  String get transferSelectProfile => 'Seleccione un perfil para descargar';

  @override
  String get discoverProfiles =>
      'Buscar eSIM en espera para esta tarjeta (SM-DS)';

  @override
  String get discoveringProfiles => 'Detectando perfiles…';

  @override
  String get discoveryNoProfiles =>
      'No hay ninguna eSIM en espera para esta tarjeta. Puede que tu operador te haya dado un código QR o un código de activación.';

  @override
  String get transferSmdsServerTitle => 'Servidor SM-DS';

  @override
  String transferProfileOnServer(String eventId, String address) {
    return '$eventId en $address';
  }

  @override
  String get downloadBusyCannotLeave =>
      'Espera a que termine la operación actual.';

  @override
  String get qrtrReaderTitle => 'Módem Qualcomm (QRTR)';

  @override
  String get qrtrReaderSubtitle =>
      'Protocolo de bajo nivel del módem de Qualcomm (requiere Shizuku)';

  @override
  String get qrtrReaderSocketDenied =>
      'Bloqueado por la política SELinux de este firmware: Shizuku iniciado mediante ADB no puede abrir el bus del módem. QRTR necesita que Shizuku se inicie con root en este dispositivo.';

  @override
  String get voWifiCallHistory => 'Historial de llamadas';

  @override
  String get voWifiRefreshCallHistory => 'Actualizar historial de llamadas';

  @override
  String get voWifiKeypad => 'Teclado';

  @override
  String get voWifiAllCalls => 'Todas las llamadas';

  @override
  String get voWifiMissed => 'Perdidas';

  @override
  String get voWifiCouldNotLoadCallHistoryPullDownToRetry =>
      'No se pudo cargar el historial de llamadas. Desliza hacia abajo para reintentar.';

  @override
  String get voWifiNoCallHistoryYet => 'Aún no hay llamadas';

  @override
  String get voWifiCompleted => 'Completada';

  @override
  String get voWifiInCall => 'En llamada';

  @override
  String get voWifiFailed => 'Error';

  @override
  String get voWifiDeclinedBusy => 'Rechazada / ocupado';

  @override
  String get voWifiNotAnswered => 'Sin respuesta';

  @override
  String get voWifiInterruptedFinalStateUnknown =>
      'Interrumpida · estado final desconocido';

  @override
  String get voWifiConnecting => 'Conectando';

  @override
  String get voWifiIncoming => 'Entrante';

  @override
  String get voWifiOutgoing => 'Saliente';

  @override
  String get voWifiUnknownCaller => 'Llamante desconocido';

  @override
  String get voWifiDuration => 'Duración';

  @override
  String get voWifiUseNumberInDialer => 'Usar número en el marcador';

  @override
  String get voWifiFilterMessages => 'Filtrar mensajes';

  @override
  String get voWifiAll => 'Todos';

  @override
  String get voWifiInbox => 'Recibidos';

  @override
  String get voWifiSent => 'Enviado';

  @override
  String get voWifiUnhideToSearch => 'Mostrar para buscar';

  @override
  String get voWifiSearch => 'Buscar';

  @override
  String get voWifiNewMessage => 'Nuevo mensaje';

  @override
  String get voWifiMessages => 'Mensajes';

  @override
  String get voWifiCouldNotLoadMessagesPullDownToRetry =>
      'No se pudieron cargar los mensajes. Desliza hacia abajo para reintentar.';

  @override
  String get voWifiNoConversations => 'No hay conversaciones';

  @override
  String get voWifiNoReceivedMessagesYet => 'Aún no hay mensajes recibidos';

  @override
  String get voWifiNoSentMessagesYet => 'Aún no hay mensajes enviados';

  @override
  String get voWifiConnectWiFiCallingAndKeepTheAppIn =>
      'Conecta las llamadas Wi-Fi y mantén la app en primer plano para recibir llamadas y SMS.';

  @override
  String get voWifiMessageHidden => 'Mensaje oculto';

  @override
  String get voWifiYesterday => 'Ayer';

  @override
  String get voWifiConversations => 'Conversaciones';

  @override
  String get voWifiReply => 'Responder';

  @override
  String get voWifiReceived => 'Recibido';

  @override
  String get voWifiSubmittedDeliveryUnconfirmed =>
      'Enviado a la red, entrega sin confirmar';

  @override
  String get voWifiSubmitting => 'Enviando a la red';

  @override
  String get voWifiRecents => 'Recientes';

  @override
  String get voWifiCall => 'Llamar';

  @override
  String get voWifiDeleteDigit => 'Borrar dígito';

  @override
  String get voWifiIdle => 'Inactivo';

  @override
  String get voWifiCalling => 'Llamando';

  @override
  String get voWifiRinging => 'Sonando';

  @override
  String get voWifiIncomingCall => 'Llamada entrante';

  @override
  String get voWifiEndingCall => 'Finalizando llamada';

  @override
  String get voWifiCallEnded => 'Llamada finalizada';

  @override
  String get voWifiDeclined => 'Rechazada';

  @override
  String get voWifiBusy => 'Ocupado';

  @override
  String get voWifiSubmitted => 'Enviado a la red';

  @override
  String get voWifiWiFiCalling => 'Llamadas Wi-Fi';

  @override
  String get voWifiDial => 'Marcar';

  @override
  String get voWifiBack => 'Atrás';

  @override
  String get voWifiConnectionSettings => 'Ajustes de conexión';

  @override
  String get voWifiConnectionOverview => 'Resumen de la conexión';

  @override
  String get voWifiOverview => 'Resumen';

  @override
  String get voWifiRecentCalls => 'Llamadas recientes';

  @override
  String get voWifiIncomingOutgoingAndMissed =>
      'Entrantes, salientes y perdidas';

  @override
  String get voWifiGroupedBySIMAndNumber => 'Agrupados por SIM y número';

  @override
  String get voWifiUSBCCIDSmartCardReader =>
      'Lector de tarjetas inteligentes USB CCID';

  @override
  String get voWifiBluetoothSIMReader => 'Lector SIM Bluetooth';

  @override
  String get voWifiMyNumber => 'Mi número';

  @override
  String get voWifiCopied => 'Copiado';

  @override
  String get voWifiCopyMyNumber => 'Copiar mi número';

  @override
  String get voWifiTheCarrierHasNotSuppliedAPhoneNumber =>
      'El operador no ha facilitado un número de teléfono';

  @override
  String get voWifiConnectionDetails => 'Detalles de la conexión';

  @override
  String get voWifiStoppingWiFiCalling => 'Deteniendo las llamadas Wi-Fi…';

  @override
  String get voWifiPleaseWait => 'Espera…';

  @override
  String get voWifiStopWiFiCalling => 'Detener las llamadas Wi-Fi';

  @override
  String get voWifiConnect => 'Conectar';

  @override
  String get voWifiCarrierSettingsAreDetectedFromTheActiveSIM =>
      'Los ajustes del operador se detectan a partir de la SIM activa';

  @override
  String get voWifiEPDGHostOptional => 'Host ePDG (opcional)';

  @override
  String get voWifiProxyURLOptional => 'URL del proxy (opcional)';

  @override
  String get voWifi127001RefersToThisIPhoneNot =>
      '127.0.0.1 se refiere a este iPhone, no a tu Mac. Para usar un proxy en tu Mac, introduce su dirección LAN.';

  @override
  String get voWifiProxyLoopbackAndroid =>
      '127.0.0.1 refers to this phone, not your computer. To use a proxy on your computer, enter its LAN address.';

  @override
  String get voWifiIMEIOptional => 'IMEI (opcional)';

  @override
  String get voWifiSipBridge => 'Puente SIP';

  @override
  String get voWifiSipBridgeDescription =>
      'Haz y recibe las llamadas de esta SIM desde tu propio servidor SIP';

  @override
  String get voWifiSipServer => 'Servidor SIP';

  @override
  String get voWifiSipTransport => 'Transporte';

  @override
  String get voWifiSipUserName => 'Nombre de usuario';

  @override
  String get voWifiSipAuthUserOptional => 'Nombre de autenticación (opcional)';

  @override
  String get voWifiSipPassword => 'Contraseña';

  @override
  String get voWifiSipForwardTo =>
      'Extensión que suena con las llamadas entrantes (opcional)';

  @override
  String get voWifiSipAllowOutgoing =>
      'Permitir que el servidor SIP llame con esta SIM';

  @override
  String get voWifiSipAllowOutgoingWarning =>
      'Cualquiera que pueda llamar desde tu servidor SIP podrá llamar a cargo de esta SIM. No se admiten llamadas de emergencia.';

  @override
  String get voWifiSipBridgeNote =>
      'Mantén la app abierta con el lector conectado. La pantalla permanece encendida e iOS detiene el puente cuando la app pasa a segundo plano. El audio entre este iPhone y el servidor SIP no está cifrado.';

  @override
  String get voWifiSipBridgeNoteAndroid =>
      'Keep the app open with the reader connected. The screen stays on, and Android can stop the bridge when the app is in the background. Call audio between this phone and the SIP server is not encrypted.';

  @override
  String get voWifiSipConnecting => 'Conectando con el servidor SIP…';

  @override
  String get voWifiSipRegistered => 'Conectado al servidor SIP';

  @override
  String get voWifiSipCallBridged => 'Esta llamada está en tu servidor SIP';

  @override
  String get voWifiSipServerInvalid =>
      'El servidor SIP debe ser un nombre de host o host:puerto';

  @override
  String get voWifiSipUserNameInvalid =>
      'Falta el nombre de usuario SIP o no es válido';

  @override
  String get voWifiSipForwardToInvalid =>
      'La extensión SIP que debe sonar no es válida';

  @override
  String get voWifiSipCredentialsRefused =>
      'El servidor SIP rechazó el nombre de usuario o la contraseña';

  @override
  String get voWifiSipServerNotResolved =>
      'No se pudo resolver el nombre del servidor SIP';

  @override
  String get voWifiSipCertificateNotTrusted =>
      'El certificado del servidor SIP no es de confianza';

  @override
  String get voWifiSipServerDidNotAnswer => 'El servidor SIP no respondió';

  @override
  String get voWifiSipCouldNotSavePassword =>
      'No se pudo guardar la contraseña SIP';

  @override
  String get voWifiStopWiFiCallingBeforeManagingProfilesOrChanging =>
      'Detén las llamadas Wi-Fi antes de gestionar perfiles o cambiar de lector.';

  @override
  String get voWifiCallsUseTheIPhoneSystemCallScreenReaderSMS =>
      'Las llamadas usan la pantalla de llamada del iPhone. Los SMS del lector se guardan aparte de Mensajes de Apple. iOS puede pausar una conexión inactiva en segundo plano o con el dispositivo bloqueado. Al volver al primer plano o cambiar de red, se comprueba la conexión y se restablece si hace falta; las llamadas y SMS nuevos esperan a esa comprobación. Forzar el cierre termina la sesión, así que vuelve a conectar manualmente al abrir la app.';

  @override
  String get voWifiCallsNoteAndroid =>
      'Keep the app open to receive calls and during a call: Android turns the microphone off, and can pause the connection, when the app is in the background. Reader SMS is stored in this app, not in Messages. Returning to the app or changing networks checks the connection.';

  @override
  String get voWifiPhoneNumber => 'Número de teléfono';

  @override
  String get voWifiCountryCodeAndNumber => '+ código de país y número';

  @override
  String get voWifiHideKeyboard => 'Ocultar teclado';

  @override
  String get voWifiCalls => 'Llamadas';

  @override
  String get voWifiReadyForIncomingCallsSystemAnswerDecline =>
      'Listo para llamadas entrantes · Responder / Rechazar del sistema';

  @override
  String get voWifiReadyForIncomingCallsAndroid =>
      'Ready for incoming calls while the app is open';

  @override
  String get voWifiConnectWiFiCallingToReceiveCalls =>
      'Conecta las llamadas Wi-Fi para recibir llamadas';

  @override
  String get voWifiCallHistoryCouldNotBeSavedOnThisDevice =>
      'No se pudo guardar el historial de llamadas en este dispositivo';

  @override
  String get voWifiIncomingOutgoingAndMissedCalls =>
      'Llamadas entrantes, salientes y perdidas';

  @override
  String get voWifiAllMessages => 'Todos los mensajes';

  @override
  String get voWifiYourRecentReaderMessagesWillAppearHere =>
      'Tus mensajes recientes del lector aparecerán aquí.';

  @override
  String get voWifiStoredOnThisDeviceSubmittedMessagesAreNotConfirmed =>
      'Guardados en este dispositivo. La entrega de los mensajes enviados a la red no está confirmada.';

  @override
  String get voWifiMessage => 'Mensaje';

  @override
  String get voWifiWriteAMessage => 'Escribe un mensaje…';

  @override
  String get voWifiSending => 'Enviando…';

  @override
  String get voWifiSendSMS => 'Enviar SMS';

  @override
  String get voWifiTo => 'Para';

  @override
  String get voWifiFrom => 'De';

  @override
  String get voWifiAudioConnected => 'Audio conectado';

  @override
  String get voWifiAnswer => 'Responder';

  @override
  String get voWifiDecline => 'Rechazar';

  @override
  String get voWifiHangUp => 'Colgar';

  @override
  String get voWifiReader => 'Lector';

  @override
  String get voWifiReady => 'Listo';

  @override
  String get voWifiComplete => 'completado';

  @override
  String get voWifiFailed2 => 'con error';

  @override
  String get voWifiInProgress => 'en curso';

  @override
  String get voWifiWaiting => 'en espera';

  @override
  String get voWifiWiFiCallingConnectionProgress =>
      'Progreso de la conexión de llamadas Wi-Fi';

  @override
  String get voWifiCheckingConnection => 'Comprobando la conexión…';

  @override
  String get voWifiReadingTheActiveSIM => 'Leyendo la SIM activa…';

  @override
  String get voWifiPreparingEPDGNetworkPath =>
      'Preparando la ruta de red ePDG…';

  @override
  String get voWifiWaitingForTheFirstEPDGResponse =>
      'Esperando la primera respuesta del ePDG…';

  @override
  String get voWifiWaitingForCarrierAuthentication =>
      'Esperando la autenticación del operador…';

  @override
  String get voWifiRespondingToCarrierIdentityRequest =>
      'Respondiendo a la solicitud de identidad del operador…';

  @override
  String get voWifiProcessingSIMAKAAuthentication =>
      'Procesando la autenticación SIM AKA…';

  @override
  String get voWifiWaitingForCarrierAuthenticationResult =>
      'Esperando el resultado de la autenticación del operador…';

  @override
  String get voWifiConfirmingTheAuthenticatedTunnel =>
      'Confirmando el túnel autenticado…';

  @override
  String get voWifiPreparingTheEncryptedTunnel =>
      'Preparando el túnel cifrado…';

  @override
  String get voWifiConnectingToTheCarrierEPDG =>
      'Conectando con el ePDG del operador…';

  @override
  String get voWifiRegisteringWithIMS => 'Registrando en IMS…';

  @override
  String get voWifiIMSRegistered => 'Registrado en IMS';

  @override
  String get voWifiWaitingForIMSRegistration => 'Esperando el registro en IMS…';

  @override
  String get voWifiConnectionInterruptedRetrying =>
      'Conexión interrumpida; reintentando…';

  @override
  String get voWifiConnectionFailed => 'Error de conexión';

  @override
  String get voWifiSessionStoppedWhileTheAppWasInTheBackground =>
      'La sesión se detuvo mientras la app estaba en segundo plano';

  @override
  String get voWifiDisconnected => 'Desconectado';

  @override
  String get voWifiReadyToConnectWithTheActiveSIM =>
      'Listo para conectar con la SIM activa';

  @override
  String get voWifiShowSensitiveInformation => 'Mostrar información sensible';

  @override
  String get voWifiHideSensitiveInformation => 'Ocultar información sensible';

  @override
  String get voWifiTheActionCouldNotBeCompletedTryAgain =>
      'No se pudo completar la acción. Inténtalo de nuevo.';

  @override
  String get voWifiSpeaker => 'Altavoz';

  @override
  String get voWifiMute => 'Silenciar';

  @override
  String get voWifiHideKeypad => 'Ocultar teclado numérico';

  @override
  String get voWifiEndCall => 'Finalizar llamada';

  @override
  String get voWifiDeleteRecords => '¿Eliminar registros?';

  @override
  String get voWifiCancel => 'Cancelar';

  @override
  String get voWifiDelete => 'Eliminar';

  @override
  String get voWifiCouldNotUpdateRecordsTryAgain =>
      'No se pudieron actualizar los registros. Inténtalo de nuevo.';

  @override
  String get voWifiDone => 'Listo';

  @override
  String get voWifiEdit => 'Editar';

  @override
  String get voWifiDeselectAll => 'Deseleccionar todo';

  @override
  String get voWifiSelectAll => 'Seleccionar todo';

  @override
  String get voWifiDeleteSelected => 'Eliminar selección';

  @override
  String get voWifiRead => 'Leído';

  @override
  String voWifiDeleteRecordCount(int count) {
    return '¿Eliminar de este dispositivo los $count registros seleccionados? Esta acción no se puede deshacer.';
  }

  @override
  String voWifiSelectedRecordCount(int count) {
    return '$count registros seleccionados';
  }

  @override
  String get voWifiIMEIMustContain15Digits => 'El IMEI debe tener 15 dígitos';

  @override
  String get voWifiIMEIMustHave15DigitsAndAValidCheck =>
      'El IMEI debe tener 15 dígitos y un dígito de control válido';

  @override
  String get voWifiCouldNotSaveWiFiCallingSettings =>
      'No se pudieron guardar los ajustes de llamadas Wi-Fi';

  @override
  String get voWifiTheNativeWiFiCallingEngineIsUnavailableIn =>
      'El motor nativo de llamadas Wi-Fi no está disponible en esta compilación';

  @override
  String get voWifiCallKitRejectedTheTransactionBecauseTheAppNeedsThe =>
      'CallKit rechazó la transacción porque la app necesita el modo VoIP en segundo plano.';

  @override
  String get voWifiAWiFiCallingSessionIsAlreadyActive =>
      'Ya hay una sesión de llamadas Wi-Fi activa';

  @override
  String get voWifiThisReaderDoesNotSupportWiFiCalling =>
      'Este lector no admite llamadas Wi-Fi';

  @override
  String get voWifiConnectThisReaderInManageBeforeStartingWiFi =>
      'Conecta este lector en Gestionar antes de iniciar las llamadas Wi-Fi';

  @override
  String get voWifiTheSIMReaderDisconnected => 'El lector SIM se desconectó';

  @override
  String get voWifiTheActiveSIMDidNotProvideAnIMSI =>
      'La SIM activa no proporcionó un IMSI';

  @override
  String get voWifiWiFiCallingIsNotReady =>
      'Las llamadas Wi-Fi no están listas';

  @override
  String get voWifiIMSMessagingIsNotRegistered =>
      'La mensajería IMS no está registrada';

  @override
  String get voWifiSIMSessionChanged => 'La sesión de la SIM cambió';

  @override
  String get voWifiSIMSessionHasEnded => 'La sesión de la SIM ha terminado';

  @override
  String get voWifiSIMSessionWasCancelled => 'Se canceló la sesión de la SIM.';

  @override
  String get voWifiIncomingSMSCouldNotBeSavedOnThisDevice =>
      'No se pudo guardar el SMS entrante en este dispositivo';

  @override
  String get voWifiMicrophonePermissionIsRequiredToMakeACall =>
      'Se necesita permiso del micrófono para llamar.';

  @override
  String get voWifiOpenTheAppToConnectVoWiFi =>
      'Abre la app para conectar VoWiFi.';

  @override
  String get voWifiStopTheCurrentVoWiFiSessionBeforeConnecting =>
      'Detén la sesión VoWiFi actual antes de conectar.';

  @override
  String get voWifiConnectionCancelled => 'Conexión cancelada.';

  @override
  String get voWifiTheSIMReaderDidNotAnswerWithin30Seconds =>
      'El lector SIM no respondió en 30 segundos.';

  @override
  String get voWifiNewWiFiSMS => 'Nuevo SMS por Wi-Fi';

  @override
  String get voWifiOpenToReadYourMessage => 'Abre la app para leer tu mensaje.';

  @override
  String get voWifiReaderInUse =>
      'Las llamadas Wi-Fi están usando el lector. Detenlas antes de gestionar perfiles.';

  @override
  String get voWifiCouldNotConfirmConnectionState =>
      'No se pudo confirmar el estado actual de la conexión';

  @override
  String get voWifiCannotCorrectSIMCommandLength =>
      'No se puede corregir la longitud del comando SIM';

  @override
  String get voWifiIncompleteSIMResponse => 'Respuesta de la SIM incompleta';

  @override
  String get voWifiInvalidSIMCommandBatch => 'Lote de comandos SIM no válido';

  @override
  String get voWifiInvalidSIMCommandBatchSize =>
      'Tamaño del lote de comandos SIM no válido';

  @override
  String get voWifiInvalidSIMCommandEncoding =>
      'Codificación del comando SIM no válida';

  @override
  String get voWifiInvalidWiFiCallingResponse =>
      'Respuesta de llamadas Wi-Fi no válida';

  @override
  String get voWifiInvalidIncomingSMSSegments =>
      'Segmentos del SMS entrante no válidos';

  @override
  String get voWifiSIMResponseExceedsSizeLimit =>
      'La respuesta de la SIM supera el tamaño máximo';

  @override
  String get voWifiTheSIMReaderDidNotReconnectPleaseRetry =>
      'El lector SIM no se volvió a conectar. Inténtalo de nuevo.';

  @override
  String get voWifiTheSIMReaderDisconnectedReconnectItAndTryWi =>
      'El lector SIM se desconectó. Vuelve a conectarlo e intenta de nuevo las llamadas Wi-Fi.';

  @override
  String get voWifiTheNativeEngineReportedAnError =>
      'El motor nativo notificó un error';

  @override
  String get voWifiTooManySIMResponseContinuations =>
      'Demasiadas continuaciones en la respuesta de la SIM';

  @override
  String get voWifiUnknownWiFiCallingCallback =>
      'Retorno desconocido de llamadas Wi-Fi';

  @override
  String voWifiActiveSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones activas',
      one: '1 sesión activa',
      zero: 'No hay sesiones activas',
    );
    return '$_temp0';
  }

  @override
  String get voWifiDisconnectAll => 'Desconectar todo';

  @override
  String get voWifiNoActiveSessions => 'No hay sesiones VoWiFi activas';

  @override
  String get voWifiLoadSimFromDevicePage =>
      'Carga una SIM en VoWiFi desde la página del dispositivo.';

  @override
  String get voWifiLoadCurrentSim => 'Cargar la SIM actual en VoWiFi';

  @override
  String get voWifiSessions => 'Sesiones';

  @override
  String get voWifiMessagesSubtitle =>
      'Mensajes de esta SIM, con avisos de entrega de la red.';

  @override
  String voWifiNoMessagesFor(String number) {
    return 'No hay mensajes para $number';
  }

  @override
  String voWifiIdentityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count números',
      one: '1 número',
    );
    return '$_temp0';
  }

  @override
  String get voWifiCarrierServiceSms => 'SMS de servicio del operador';

  @override
  String get voWifiBinaryPayloadHidden => 'Contenido binario oculto';

  @override
  String get voWifiTapSenderToReply => 'Toca un remitente para responder';

  @override
  String get voWifiRecipient => 'Destinatario';

  @override
  String voWifiRecipientFormat(String example) {
    return 'Usa el número completo con + y código de país, como $example.';
  }

  @override
  String voWifiRecipientInvalid(String example) {
    return 'Introduce el número completo con + y código de país, como $example';
  }

  @override
  String get voWifiSelectSendingNumber => 'Elige el número desde el que enviar';

  @override
  String get voWifiSelectSendingNumberHint =>
      'Los números de teléfono aparecen primero.';

  @override
  String get voWifiConnected => 'Conectado';

  @override
  String get voWifiRegistered => 'Registrado';

  @override
  String get voWifiError => 'Error';

  @override
  String voWifiSessionSummary(String reader, String iccid) {
    return 'Listo para SMS mediante $reader · ICCID $iccid';
  }

  @override
  String get voWifiAcceptedByNetwork => 'La red aceptó el mensaje.';

  @override
  String get voWifiSubmissionFailed => 'No se pudo enviar el mensaje.';

  @override
  String get voWifiSubmitReportReceived =>
      'Informe de envío del operador recibido.';

  @override
  String get voWifiUpdate => 'Actualización';

  @override
  String get voWifiDeliveryUpdate => 'Aviso de entrega';

  @override
  String voWifiToRecipient(String number) {
    return 'Para $number';
  }

  @override
  String voWifiSimStatus(String status) {
    return 'Estado de la SIM $status';
  }

  @override
  String get adbBridgeTitle => 'Conectar mediante un ordenador';

  @override
  String get adbBridgeSubtitle =>
      'Accede a la tarjeta con una sesión ADB puntual, sin root ni Shizuku';

  @override
  String get adbBridgeDescription =>
      'Para abrir un canal con la tarjeta hace falta un proceso en el que confíe el sistema, y la app no lo es. El usuario shell sí, y un ordenador puede iniciar un asistente como shell mediante ADB.\n\nCon el teléfono conectado y la depuración USB activada, abre la conexión, copia el comando y ejecútalo en el ordenador mientras corre el temporizador. Mantén abierto ese terminal: si lo cierras, termina la sesión. Vuelve a conectar tras reiniciar o actualizar la app.';

  @override
  String get adbBridgeStart => 'Iniciar conexión';

  @override
  String get adbBridgeRestart => 'Iniciar conexión de nuevo';

  @override
  String get adbBridgeDisconnect => 'Desconectar';

  @override
  String get adbBridgeCopy => 'Copiar comando ADB';

  @override
  String get adbBridgeCopied => 'Comando copiado';

  @override
  String get adbBridgeConnected => 'Conectado';

  @override
  String get adbBridgeWaiting => 'Esperando al ordenador…';

  @override
  String get adbBridgeDisconnected => 'Sin conexión';

  @override
  String adbBridgeWindow(int seconds) {
    return 'Ejecuta el comando en menos de $seconds s.';
  }

  @override
  String get seHalReaderTitle => 'SE HAL (acceso directo)';

  @override
  String get seHalReaderSubtitle =>
      'Tarjetas SIM y eSIM integradas mediante la HAL de Secure Element (requiere Shizuku)';

  @override
  String get seHalAdvancedSettings => 'Ajustes avanzados de SE HAL';

  @override
  String seHalBorrowSlot(int slot) {
    return 'SIM$slot: tomar prestado el canal 1';
  }

  @override
  String get seHalBorrowHint =>
      'Desactivado, se abre un canal nuevo. Actívalo solo si el canal 1 ya tiene seleccionado ISD-R.';

  @override
  String get seHalBorrowTitle => '¿Tomar prestado el canal 1?';

  @override
  String seHalBorrowWarning(int slot) {
    return 'Actívalo solo si el canal 1 de SIM$slot tiene seleccionado ISD-R en este momento; los comandos enviados a otra aplicación pueden tener efectos imprevisibles. Desactívalo después de cambiar la tarjeta.';
  }

  @override
  String get seHalBorrowConfirm => 'Tomar prestado';

  @override
  String get seHalDownloadTitle => 'SE HAL: descarga experimental';

  @override
  String get seHalInstallWarning =>
      'Se instala el perfil y se conservan los existentes. No uses otra LPA ni retires la SIM hasta que termine. Si falla, comprueba la lista de perfiles antes de volver a usar el código de activación.';

  @override
  String get seHalPreviewWarning =>
      'La vista previa se comunica con el servidor y la tarjeta, pero no instala nada; se te pedirá confirmación antes de instalar. No uses otra LPA mientras tanto.';

  @override
  String get seHalAcceptInstall => 'Instalar';

  @override
  String get seHalContinuePreview => 'Continuar a la vista previa';

  @override
  String get seHalDownloadUnusedQr => 'Descargar (solo QR sin usar)';

  @override
  String get seHalReturnToEnable => 'Volver a los perfiles para activar';

  @override
  String get seHalSwitchTitle => 'SE HAL: activar perfil';

  @override
  String get seHalDisableTitle => 'SE HAL: desactivar perfil';

  @override
  String get seHalEnableWarning =>
      'Se desactivará el perfil activo y la conexión puede cortarse un momento. Si el resultado no está claro, reinicia el dispositivo y compruébalo antes de volver a intentarlo.';

  @override
  String get seHalDisableWarning =>
      'Se detendrán las llamadas y los datos de este perfil. Si el resultado no está claro, reinicia el dispositivo y compruébalo antes de volver a intentarlo.';

  @override
  String get seHalAcceptSwitch => 'Activar';

  @override
  String get seHalAcceptDisable => 'Desactivar';

  @override
  String get seHalStateChanged =>
      'El estado del perfil cambió. Reinicia el dispositivo si no se recupera la conexión.';

  @override
  String seHalStateUnknown(String error) {
    return 'SE HAL: $error\nEl resultado es desconocido. Actualiza para comprobar el estado del perfil antes de volver a intentarlo.';
  }

  @override
  String get seHalInstallNotVerified =>
      'SE HAL: no se pudo confirmar la instalación. Comprueba la lista de perfiles antes de volver a usar el código de activación.';

  @override
  String seHalDeleteUnknown(String error) {
    return 'No se pudo confirmar la eliminación: $error\nActualiza la lista de perfiles para comprobarlo.';
  }

  @override
  String get pluginEsimCcRewards => 'Recompensas de eSIM.cc';

  @override
  String get pluginEsimCcPortal => 'Portal de eSIM.cc';

  @override
  String get pluginEsimGgProfile => 'Perfil de eSIM.gg';

  @override
  String get pluginEsimGgPortal => 'Portal de eSIM.gg';

  @override
  String get pluginEsimGgWelcome =>
      'Te damos la bienvenida al portal de eSIM.gg';

  @override
  String get pluginVisitWebsite => 'Visitar el sitio web';

  @override
  String get omapiEuiccDetectedTitle => 'Mantén disponible esta eUICC';

  @override
  String get omapiEuiccSystemDisableWarning =>
      'Si desactivas esta ranura SIM/eSIM en los ajustes del sistema Android, OMAPI podría dejar de detectarla. Activa o cambia los perfiles desde esta app. Si la ranura ya está desactivada, vuelve a activarla en los ajustes del sistema y actualiza la lista de lectores.';

  @override
  String get deleteNotificationHistoryEntry =>
      'Eliminar entrada del historial local';

  @override
  String get sendErrorReport => 'Enviar informe';

  @override
  String get sendErrorReportTitle => '¿Enviar informe de error?';

  @override
  String get sendErrorReportMessage =>
      'Se envían el error, el modelo de tu dispositivo y el registro reciente de la app a los desarrolladores para que lo revisen. El registro puede incluir el EID de tu eSIM y los ICCID de los perfiles.';

  @override
  String errorReportSent(String reference) {
    return 'Informe enviado. Referencia: $reference';
  }

  @override
  String get errorReportFailed =>
      'No se pudo enviar el informe. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get linklanPasswordHint =>
      'Contraseña de la tarjeta de 6 dígitos (por defecto: los seis últimos dígitos del EID)';

  @override
  String get omapiSwitchOutcomeUnknown =>
      'La SIM se recargó durante el cambio de perfil y no se pudo leer el resultado. Puede que el cambio ya se haya aplicado; actualiza la lista de perfiles antes de volver a intentarlo.';

  @override
  String get scanQrCodeButton => 'Escanear código QR';

  @override
  String get chooseQrPicture => 'Elegir una imagen';

  @override
  String get pasteActivationCode => 'Pegar código';

  @override
  String get enterServerDetails => 'Introducir los datos a mano';

  @override
  String get notAnEsimCode =>
      'Ese código QR no es de una eSIM. Busca el de tu operador móvil.';

  @override
  String get clearServerOid => 'Quitar el ID del servidor';

  @override
  String get usePresetServer => 'Mi operador dijo que no hace falta código';

  @override
  String usePresetServerSubtitle(String server) {
    return 'Busca una eSIM en $server, el servidor guardado en esta tarjeta.';
  }

  @override
  String get restrictionsTitle => 'Límites impuestos por este operador';

  @override
  String get restrictionCannotDisable =>
      'Una vez activada, esta eSIM no se puede desactivar. No podrás cambiar a otra eSIM en esta tarjeta.';

  @override
  String get restrictionCannotDelete =>
      'Esta eSIM no se puede eliminar de la tarjeta.';

  @override
  String get restrictionsAccept => 'Lo entiendo y quiero esta eSIM igualmente';

  @override
  String get restrictionsAcceptFirst =>
      'Acepta primero los límites del operador';

  @override
  String get restrictionsNotAllowed =>
      'Esta eSIM incluye límites que tu tarjeta no permite imponer a este operador, así que no se puede instalar. Pide a tu operador una eSIM sin ellos.';

  @override
  String get serverIdentityMismatch =>
      'El servidor que respondió no es el que figura en tu código de activación. No se descargó nada. Comprueba el código con tu operador.';

  @override
  String get downloadDeclined =>
      'No aceptaste los límites del operador, así que no se añadió la eSIM.';

  @override
  String get technicalDetails => 'Detalles técnicos';

  @override
  String get copyDetails => 'Copiar detalles';

  @override
  String get copiedToClipboardShort => 'Copiado';

  @override
  String get errorCodeRefused =>
      'Tu operador no aceptó este código. Puede que ya se haya usado, haya caducado o esté mal escrito. Pide uno nuevo a tu operador.';

  @override
  String get errorNothingWaiting =>
      'Ese servidor no tiene ninguna eSIM en espera para esta tarjeta. Pide a tu operador un código QR o un código de activación.';

  @override
  String get errorWrongCard =>
      'Esta eSIM está reservada para otra tarjeta. Pide a tu operador que la emita para esta.';

  @override
  String get errorConfirmationCodeWrong =>
      'El código de confirmación no es correcto. Compruébalo con tu operador e inténtalo de nuevo.';

  @override
  String get errorTooManyTries =>
      'Este código se ha probado demasiadas veces y ya no funciona. Pide uno nuevo a tu operador.';

  @override
  String get errorCodeExpired =>
      'Este código ha caducado. Pide uno nuevo a tu operador.';

  @override
  String get errorNotReleased =>
      'Tu operador aún no ha publicado esta eSIM. Inténtalo más tarde o ponte en contacto con él.';

  @override
  String get errorCardNotAccepted =>
      'Tu operador no acepta este tipo de tarjeta. Pregúntale si admite tarjetas eSIM extraíbles.';

  @override
  String get errorProviderRefused =>
      'El servidor de tu operador rechazó la solicitud. Inténtalo más tarde o ponte en contacto con tu operador.';

  @override
  String get errorProviderUnreachable =>
      'No se pudo contactar con el servidor de tu operador. Comprueba tu conexión a internet e inténtalo de nuevo.';

  @override
  String get errorCardFull =>
      'No hay suficiente espacio en la tarjeta. Elimina una eSIM que ya no necesites e inténtalo de nuevo.';

  @override
  String get errorAlreadyInstalled => 'Esta eSIM ya está en la tarjeta.';

  @override
  String get errorInstallInterrupted =>
      'Se interrumpió la instalación. Mantén la tarjeta conectada e inténtalo de nuevo.';

  @override
  String get errorSomethingWrong => 'Algo ha fallado. Inténtalo de nuevo.';

  @override
  String get networkCode => 'Código de red';

  @override
  String get cardInformation => 'Información de la tarjeta';

  @override
  String get noCardReplugHint =>
      'Si cambiaste la tarjeta y no se detecta, desconecta el lector y vuelve a conectarlo.';

  @override
  String profileSwitchLabel(String name) {
    return '$name, activar o desactivar';
  }

  @override
  String get identifiersShowAll => 'Mostrar todo';

  @override
  String get identifiersMask => 'Ocultar según la configuración';

  @override
  String get identifiersHideAll => 'Ocultar todo';

  @override
  String get redactionTitle => 'Ocultación de datos';

  @override
  String get redactionSubtitle => 'Controla lo que la app muestra en pantalla';

  @override
  String get redactionIdentifiers => 'Identificadores';

  @override
  String redactionFirst(int count) {
    return 'Primeros $count';
  }

  @override
  String redactionMiddle(int count) {
    return '$count centrales';
  }

  @override
  String redactionLast(int count) {
    return 'Últimos $count';
  }

  @override
  String get redactionProfileContent => 'Contenido del perfil';

  @override
  String get redactionFakeProfile => 'Perfil falso';

  @override
  String get redactionUseFakeProfile => 'Usar un perfil local falso';

  @override
  String get redactionNone => 'Sin ocultación';

  @override
  String get redactionNickname => 'Apodo';

  @override
  String get redactionPhoneNumbers => 'Ocultar números de teléfono';

  @override
  String get redactionHideNickname => 'No mostrar el apodo';

  @override
  String get redactionCarrier => 'Ocultar el operador';

  @override
  String get redactionCountryOnly => 'Mostrar solo el país';

  @override
  String get redactionTags => 'Etiquetas';

  @override
  String get redactionHideTags => 'Ocultar etiquetas';

  @override
  String get redactionIcon => 'Icono';

  @override
  String get redactionHideIcon => 'Ocultar icono';

  @override
  String get redactionRandomIcon => 'Usar un icono aleatorio';

  @override
  String get cloudSubtitle =>
      'Ayuda a mejorar la compatibilidad y la predicción de tamaño';

  @override
  String get cloudStatistics => 'Recopilación de estadísticas';

  @override
  String get cloudExplanation =>
      'Nekoko Cloud recopila estadísticas de instalación anonimizadas para predecir mejor el tamaño de los perfiles y los problemas de compatibilidad. Solo se recopilan datos de instalación, sin información personal. La predicción de tamaño no está disponible si se desactiva.';

  @override
  String get cloudEnable => 'Activar Nekoko Cloud';

  @override
  String get cloudEnableSubtitle => 'Contribuye a mejorar la base de datos';

  @override
  String get cloudEstimateSize => 'Estimar el tamaño del perfil';

  @override
  String get cloudEstimateSizeSubtitle =>
      'Predecir el espacio que ocupan los perfiles instalados';

  @override
  String get clearIconCache => 'Borrar caché de iconos';

  @override
  String get clearIconCacheSubtitle =>
      'Eliminar todos los iconos de operador en caché';

  @override
  String get clearIconCacheConfirmation =>
      'Se eliminarán todos los iconos de operador en caché. Se volverán a descargar cuando hagan falta.';

  @override
  String get clearAction => 'Borrar';

  @override
  String get iconCacheCleared => 'Caché de iconos borrada';

  @override
  String iconCacheClearFailed(String error) {
    return 'No se pudo borrar la caché de iconos: $error';
  }

  @override
  String get notificationPermission => 'Permiso de notificaciones';

  @override
  String get defaultPasswordSaved => 'Contraseña predeterminada guardada';

  @override
  String get databaseFileNotFound =>
      'No se encontró el archivo de la base de datos.';

  @override
  String get databaseFolderNotFound =>
      'No se encontró la carpeta de la base de datos.';

  @override
  String databaseFolderOpenFailed(String error) {
    return 'No se pudo abrir la carpeta de la base de datos: $error';
  }

  @override
  String tagsLoadFailed(String error) {
    return 'No se pudieron cargar las etiquetas: $error';
  }

  @override
  String get toggleTorch => 'Encender o apagar la luz';

  @override
  String get resetToDefault => 'Restablecer valor predeterminado';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get deleteReminder => 'Eliminar recordatorio';

  @override
  String get readerWebBluetooth => 'A través de tu navegador';

  @override
  String get readerBluetooth => 'Lector de tarjetas inalámbrico';

  @override
  String get readerUsbConnect => 'Conectar lector USB';

  @override
  String get readerUsbConnectSubtitle =>
      'A través de tu navegador (lectores SCRP)';

  @override
  String get readerExtensionSubtitle => 'Para otros lectores de tarjetas USB';

  @override
  String get readerRemoteSubtitle =>
      'Un lector de tarjetas en otro dispositivo';

  @override
  String get errorBluetoothLost =>
      'El lector de tarjetas Bluetooth no responde. Enciéndelo, mantenlo cerca e inténtalo de nuevo.';

  @override
  String get copyAddress => 'Copiar dirección';

  @override
  String get showOrHidePassword => 'Mostrar u ocultar la contraseña';

  @override
  String get addAidTooltip => 'Añadir AID';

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
