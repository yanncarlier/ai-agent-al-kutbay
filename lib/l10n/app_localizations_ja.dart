// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Al-kutbay';

  @override
  String get proBadge => 'PRO';

  @override
  String get geminiLiveActive => 'LIVE ACTIVE';

  @override
  String get connecting => '接続中...';

  @override
  String get standbyMode => 'STANDBY';

  @override
  String get geminiIsWatching => '監視中';

  @override
  String get visionReady => 'ビジョン準備完了';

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
  String get talkBtn => '話す';

  @override
  String get frontBtn => '前面';

  @override
  String get backBtn => '背面';

  @override
  String get settings => '設定';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get back => '戻る';

  @override
  String get refresh => '更新';

  @override
  String get delete => '削除';

  @override
  String get stop => '停止';

  @override
  String get play => '再生';

  @override
  String get deleteVoiceLog => '音声ログを削除しますか？';

  @override
  String get voiceLogDeleted => '音声ログが削除されました';

  @override
  String get couldNotDeleteVoiceLog => '音声ログを削除できませんでした';

  @override
  String get userVoice => 'ユーザーの音声';

  @override
  String get agentVoice => 'エージェントの音声';

  @override
  String get voiceRecording => '音声録音';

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
  String get loadModules => 'モジュールを読み込む';

  @override
  String get modulesLoaded => 'エンドポイントからモジュールが読み込まれました。';

  @override
  String get availableModules => '利用可能なモジュール';

  @override
  String get selectModule => 'モジュールを選択';

  @override
  String get subscription => 'サブスクリプション';

  @override
  String get subscriptionStatus => 'サブスクリプション状況';

  @override
  String get active => '有効';

  @override
  String get inactive => '無効';

  @override
  String get restorePurchase => '購入を復元';

  @override
  String get manageSubscription => 'サブスクリプションを管理';

  @override
  String get subscriptionRefreshed => 'サブスクリプション状況が更新されました。';

  @override
  String get purchaseRestored => '購入が正常に復元されました。';

  @override
  String get noPurchaseFound => '有効な購入が見つかりません。';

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
  String get view => '表示';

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
  String get soundDetection => 'サウンド検出';
}
