// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'CONECTANDO...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => 'OBSERVANDO';

  @override
  String get visionReady => 'VISIÓN LISTA';

  @override
  String get geminiLiveOn => 'LIVE ESTÁ ACTIVADO';

  @override
  String get sayHello => 'Di hola para empezar a hablar';

  @override
  String get establishingConnection => 'ESTABLECIENDO CONEXIÓN SEGURA';

  @override
  String get connectingToGemini => 'Conectando con Live API...';

  @override
  String get tapToInitialize => 'TOCA PARA INICIAR';

  @override
  String get startRealtime => 'Inicia tu IA multimodal en tiempo real';

  @override
  String get connectBtn => 'CONECTAR';

  @override
  String get listenBtn => 'ESCUCHAR';

  @override
  String get talkBtn => 'HABLAR';

  @override
  String get frontBtn => 'FRONTAL';

  @override
  String get backBtn => 'TRASERA';

  @override
  String get settings => 'Ajustes';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get back => 'Volver';

  @override
  String get refresh => 'Actualizar';

  @override
  String get delete => 'Eliminar';

  @override
  String get stop => 'Detener';

  @override
  String get play => 'Reproducir';

  @override
  String get deleteVoiceLog => '¿Eliminar registro de voz?';

  @override
  String get voiceLogDeleted => 'Registro de voz eliminado';

  @override
  String get couldNotDeleteVoiceLog => 'No se pudo eliminar el registro de voz';

  @override
  String get userVoice => 'Voz del usuario';

  @override
  String get agentVoice => 'Voz del agente';

  @override
  String get voiceRecording => 'Grabación de voz';

  @override
  String get connections => 'Conexiones';

  @override
  String get getFreeApiKey => 'Obtener una clave API gratuita de Gemini';

  @override
  String get apiKey => 'Clave API';

  @override
  String get saveApiKey => 'Guardar clave de API';

  @override
  String get apiKeySaved => 'Clave de API guardada correctamente';

  @override
  String get apiEndpoint => 'Punto de acceso API';

  @override
  String get endpointUrl => 'URL del punto de acceso';

  @override
  String get loadModules => 'Cargar módulos';

  @override
  String get modulesLoaded => 'Módulos cargados desde el punto de acceso.';

  @override
  String get availableModules => 'Módulos disponibles';

  @override
  String get selectModule => 'Seleccionar módulo';

  @override
  String get subscription => 'Suscripción';

  @override
  String get subscriptionStatus => 'Estado de la suscripción';

  @override
  String get active => 'Activa';

  @override
  String get inactive => 'Inactiva';

  @override
  String get restorePurchase => 'Restaurar compra';

  @override
  String get manageSubscription => 'Administrar suscripción';

  @override
  String get subscriptionRefreshed => 'Estado de suscripción actualizado.';

  @override
  String get purchaseRestored => 'Compra restaurada exitosamente.';

  @override
  String get noPurchaseFound => 'No se encontró compra activa.';

  @override
  String get unableToOpenBrowser =>
      'No se pudo abrir el navegador para el enlace seleccionado.';

  @override
  String get support => 'Soporte';

  @override
  String get sendFeedback => 'Enviar comentarios';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Términos de servicio';

  @override
  String get language => 'Idioma';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get view => 'Ver';

  @override
  String get close => 'Cerrar';

  @override
  String get streamingMetrics => 'Métricas de transmisión';

  @override
  String get languageAndSupport => 'Idioma y soporte';

  @override
  String get saveAllSettings => 'Guardar toda la configuración';

  @override
  String get allSettingsSaved => '¡Configuración de conexión guardada!';

  @override
  String get micChunkAccumulation => 'Acumulación de fragmentos de micrófono';

  @override
  String get immediateLowestLatency => 'Inmediato (latencia mínima)';

  @override
  String nxBatch(int n) {
    return 'Lote de $n×';
  }

  @override
  String get hintInstantSend => '1 = envío instantáneo';

  @override
  String get hintMaxBatch => '8 = lote máximo';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'Enviar audio solo cuando se detecte sonido';

  @override
  String get savesBandwidth => 'Ahorra ancho de banda.';

  @override
  String get soundDetection => 'Detección de sonido';
}
