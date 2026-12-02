// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'CONECTANDO...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiLiveOn => 'LIVE ESTÁ LIGADO';

  @override
  String get sayHello => 'Diga olá para começar a falar';

  @override
  String get establishingConnection => 'ESTABELECENDO CONEXÃO SEGURA';

  @override
  String get connectingToGemini => 'Conectando à API Live...';

  @override
  String get tapToInitialize => 'TOQUE PARA INICIAR';

  @override
  String get startRealtime => 'Inicie sua IA multimodal em tempo real';

  @override
  String get connectBtn => 'CONECTAR';

  @override
  String get listenBtn => 'OUVIR';

  @override
  String get settings => 'Configurações';

  @override
  String get save => 'Salvar';

  @override
  String get stop => 'Parar';

  @override
  String get connections => 'Conexões';

  @override
  String get getFreeApiKey => 'Obter uma chave API Gemini gratuita';

  @override
  String get apiKey => 'Chave API';

  @override
  String get saveApiKey => 'Salvar chave de API';

  @override
  String get apiKeySaved => 'Chave de API salva com sucesso';

  @override
  String get apiEndpoint => 'Ponto de Acesso API';

  @override
  String get endpointUrl => 'URL do ponto de acesso';

  @override
  String get availableModules => 'Módulos Disponíveis';

  @override
  String get selectModule => 'Selecionar módulo';

  @override
  String get unableToOpenBrowser =>
      'Não foi possível abrir o navegador para o link selecionado.';

  @override
  String get support => 'Suporte';

  @override
  String get sendFeedback => 'Enviar Feedback';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get termsOfService => 'Termos de Serviço';

  @override
  String get language => 'Idioma';

  @override
  String get selectLanguage => 'Selecionar idioma';

  @override
  String get close => 'Fechar';

  @override
  String get streamingMetrics => 'Métricas de streaming';

  @override
  String get languageAndSupport => 'Idioma e suporte';

  @override
  String get saveAllSettings => 'Salvar todas as configurações';

  @override
  String get allSettingsSaved => 'Todas as configurações de conexão salvas!';

  @override
  String get micChunkAccumulation => 'Acumulação de blocos do microfone';

  @override
  String get immediateLowestLatency => 'Imediato (latência mínima)';

  @override
  String nxBatch(int n) {
    return 'Lote de $n×';
  }

  @override
  String get hintInstantSend => '1 = envio instantâneo';

  @override
  String get hintMaxBatch => '8 = lote máximo';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'Enviar áudio apenas quando som for detectado';

  @override
  String get savesBandwidth => 'Economiza largura de banda.';

  @override
  String get silenceHoldTime => 'Tempo de espera do silêncio';

  @override
  String get streamAfterSilenceHint =>
      'Segundos continuando o streaming após o som parar';

  @override
  String get soundDetection => 'Detecção de som';
}
