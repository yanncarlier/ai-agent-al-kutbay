// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'CONNEXION...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiLiveOn => 'LIVE EST ACTIVÉ';

  @override
  String get sayHello => 'Dites bonjour pour commencer à parler';

  @override
  String get establishingConnection =>
      'ÉTABLISSEMENT DE LA CONNEXION SÉCURISÉE';

  @override
  String get connectingToGemini => 'Connexion à l\'API Live...';

  @override
  String get tapToInitialize => 'TOUCHEZ POUR INITIALISER';

  @override
  String get startRealtime => 'Lancez votre IA multimodale en temps réel';

  @override
  String get connectBtn => 'CONNECTER';

  @override
  String get listenBtn => 'ÉCOUTER';

  @override
  String get settings => 'Paramètres';

  @override
  String get save => 'Enregistrer';

  @override
  String get stop => 'Arrêter';

  @override
  String get connections => 'Connexions';

  @override
  String get getFreeApiKey => 'Obtenir une clé API Gemini gratuite';

  @override
  String get apiKey => 'Clé API';

  @override
  String get saveApiKey => 'Enregistrer la clé API';

  @override
  String get apiKeySaved => 'Clé API enregistrée avec succès';

  @override
  String get apiEndpoint => 'Point d\'accès API';

  @override
  String get endpointUrl => 'URL du point d\'accès';

  @override
  String get availableModules => 'Modules disponibles';

  @override
  String get selectModule => 'Sélectionner un module';

  @override
  String get unableToOpenBrowser =>
      'Impossible d\'ouvrir le navigateur pour le lien sélectionné.';

  @override
  String get support => 'Assistance';

  @override
  String get sendFeedback => 'Envoyer des commentaires';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get language => 'Langue';

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String get close => 'Fermer';

  @override
  String get streamingMetrics => 'Métriques de streaming';

  @override
  String get languageAndSupport => 'Langue et assistance';

  @override
  String get saveAllSettings => 'Enregistrer tous les paramètres';

  @override
  String get allSettingsSaved => 'Paramètres de connexion enregistrés !';

  @override
  String get micChunkAccumulation => 'Accumulation de segments de micro';

  @override
  String get immediateLowestLatency => 'Immédiat (latence minimale)';

  @override
  String nxBatch(int n) {
    return 'Lot de $n×';
  }

  @override
  String get hintInstantSend => '1 = envoi instantané';

  @override
  String get hintMaxBatch => '8 = lot maximum';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'N\'envoyer l\'audio que lorsqu\'un son est détecté';

  @override
  String get savesBandwidth => 'Économise la bande passante.';

  @override
  String get silenceHoldTime => 'Durée de maintien en silence';

  @override
  String get streamAfterSilenceHint =>
      'Secondes de streaming après la fin du son';

  @override
  String get soundDetection => 'Détection du son';
}
