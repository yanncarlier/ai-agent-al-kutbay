// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => 'VERBINDEN...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => 'BEOBACHTET';

  @override
  String get visionReady => 'VISION BEREIT';

  @override
  String get geminiLiveOn => 'LIVE IST AN';

  @override
  String get sayHello => 'Sag Hallo, um das Gespräch zu starten';

  @override
  String get establishingConnection => 'SICHERE VERBINDUNG WIRD HERGESTELLT';

  @override
  String get connectingToGemini => 'Verbindung mit Live API...';

  @override
  String get tapToInitialize => 'TIPPEN ZUM STARTEN';

  @override
  String get startRealtime => 'Starten Sie Ihre multimodale KI in Echtzeit';

  @override
  String get connectBtn => 'VERBINDEN';

  @override
  String get listenBtn => 'HÖREN';

  @override
  String get talkBtn => 'SPRECHEN';

  @override
  String get frontBtn => 'VORNE';

  @override
  String get backBtn => 'HINTEN';

  @override
  String get settings => 'Einstellungen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get back => 'Zurück';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get delete => 'Löschen';

  @override
  String get stop => 'Stopp';

  @override
  String get play => 'Abspielen';

  @override
  String get deleteVoiceLog => 'Sprachprotokoll löschen?';

  @override
  String get voiceLogDeleted => 'Sprachprotokoll gelöscht';

  @override
  String get couldNotDeleteVoiceLog =>
      'Sprachprotokoll konnte nicht gelöscht werden';

  @override
  String get userVoice => 'Benutzerstimme';

  @override
  String get agentVoice => 'Agentenstimme';

  @override
  String get voiceRecording => 'Sprachaufnahme';

  @override
  String get connections => 'Verbindungen';

  @override
  String get getFreeApiKey => 'Kostenlosen Gemini API-Schlüssel erhalten';

  @override
  String get apiKey => 'API-Schlüssel';

  @override
  String get saveApiKey => 'API-Schlüssel speichern';

  @override
  String get apiKeySaved => 'API-Schlüssel erfolgreich gespeichert';

  @override
  String get apiEndpoint => 'API-Endpunkt';

  @override
  String get endpointUrl => 'Endpunkt-URL';

  @override
  String get loadModules => 'Module laden';

  @override
  String get modulesLoaded => 'Module vom Endpunkt geladen.';

  @override
  String get availableModules => 'Verfügbare Module';

  @override
  String get selectModule => 'Modul auswählen';

  @override
  String get subscription => 'Abonnement';

  @override
  String get subscriptionStatus => 'Abonnementstatus';

  @override
  String get active => 'Aktiv';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get restorePurchase => 'Kauf wiederherstellen';

  @override
  String get manageSubscription => 'Abonnement verwalten';

  @override
  String get subscriptionRefreshed => 'Abonnementstatus aktualisiert.';

  @override
  String get purchaseRestored => 'Kauf erfolgreich wiederhergestellt.';

  @override
  String get noPurchaseFound => 'Kein aktiver Kauf gefunden.';

  @override
  String get unableToOpenBrowser =>
      'Browser für den ausgewählten Link konnte nicht geöffnet werden.';

  @override
  String get support => 'Support';

  @override
  String get sendFeedback => 'Feedback senden';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get language => 'Sprache';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get view => 'Anzeigen';

  @override
  String get close => 'Schließen';

  @override
  String get streamingMetrics => 'Streaming-Metriken';

  @override
  String get languageAndSupport => 'Sprache & Support';

  @override
  String get saveAllSettings => 'Alle Einstellungen speichern';

  @override
  String get allSettingsSaved => 'Alle Verbindungseinstellungen gespeichert!';

  @override
  String get micChunkAccumulation => 'Mikrofon-Chunk-Akkumulation';

  @override
  String get immediateLowestLatency => 'Sofort (niedrigste Latenz)';

  @override
  String nxBatch(int n) {
    return '$n× Stapel';
  }

  @override
  String get hintInstantSend => '1 = Sofort senden';

  @override
  String get hintMaxBatch => '8 = Maximaler Stapel';

  @override
  String get sendAudioOnlyWhenSoundDetected =>
      'Audio nur bei erkanntem Ton senden';

  @override
  String get savesBandwidth => 'Spart Bandbreite.';

  @override
  String get soundDetection => 'Tonerkennung';
}
