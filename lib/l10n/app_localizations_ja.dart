// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => '接続中...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiLiveOn => 'LIVE オン';

  @override
  String get sayHello => 'こんにちはと言って会話を始めましょう';

  @override
  String get establishingConnection => '安全な接続を確立中';

  @override
  String get connectingToGemini => 'Live APIに接続中...';

  @override
  String get tapToInitialize => 'タップして開始';

  @override
  String get startRealtime => 'リアルタイムマルチモーダルAIを開始';

  @override
  String get connectBtn => '接続';

  @override
  String get listenBtn => '聞く';

  @override
  String get settings => '設定';

  @override
  String get save => '保存';

  @override
  String get stop => '停止';

  @override
  String get connections => '接続';

  @override
  String get getFreeApiKey => '無料のGemini APIキーを取得';

  @override
  String get apiKey => 'APIキー';

  @override
  String get saveApiKey => 'APIキーを保存';

  @override
  String get apiKeySaved => 'APIキーを保存しました';

  @override
  String get apiEndpoint => 'APIエンドポイント';

  @override
  String get endpointUrl => 'エンドポイントURL';

  @override
  String get availableModules => '利用可能なモジュール';

  @override
  String get selectModule => 'モジュールを選択';

  @override
  String get unableToOpenBrowser => '選択したリンクのブラウザを開けませんでした。';

  @override
  String get support => 'サポート';

  @override
  String get sendFeedback => 'フィードバックを送信';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsOfService => '利用規約';

  @override
  String get language => '言語';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get close => '閉じる';

  @override
  String get streamingMetrics => 'ストリーミング指標';

  @override
  String get languageAndSupport => '言語とサポート';

  @override
  String get saveAllSettings => 'すべての設定を保存';

  @override
  String get allSettingsSaved => 'すべての接続設定を保存しました！';

  @override
  String get micChunkAccumulation => 'マイクチャンク蓄積';

  @override
  String get immediateLowestLatency => '即時（最低レイテンシ）';

  @override
  String nxBatch(int n) {
    return '$n× バッチ';
  }

  @override
  String get hintInstantSend => '1 = 即時送信';

  @override
  String get hintMaxBatch => '8 = 最大バッチ';

  @override
  String get sendAudioOnlyWhenSoundDetected => '音を検出したときのみ音声を送信';

  @override
  String get savesBandwidth => '帯域幅を節約します。';

  @override
  String get silenceHoldTime => '無音保持時間';

  @override
  String get streamAfterSilenceHint => '音が止まってから送信を続ける秒数';

  @override
  String get soundDetection => 'サウンド検出';
}
