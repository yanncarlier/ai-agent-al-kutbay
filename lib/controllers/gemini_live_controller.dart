import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:record/record.dart';
import '../services/sound_detector.dart';

enum GeminiState { idle, connecting, active, error }

enum BackendType { vertex, direct }

class GeminiLiveController extends ChangeNotifier with WidgetsBindingObserver {
  // CONFIGURATION
  // Secrets are injected at build time (not bundled as assets):
  //   flutter build appbundle --release --dart-define-from-file=.env
  String _apiKey = const String.fromEnvironment('GEMINI_API_KEY');
  String _modelName = "gemini-2.5-flash-native-audio-latest";
  // Alternate model names: 'gemini-3.1-flash-live-preview',
  // 'gemini-2.5-flash-native-audio-preview-12-2025'

  // Choose backend: direct (Free Tier) or vertex (Paid/Enterprise)
  BackendType _backendType = BackendType.direct;

  // Multi-Endpoint Hub configs
  // REGION SELECTION FOR LATENCY OPTIMIZATION (Thailand):
  //   asia-southeast1  → Singapore   ~50ms  ✅ BEST for Thailand
  //   asia-southeast2  → Jakarta     ~120ms
  //   asia-east1       → Taiwan      ~90ms
  //   asia-east2       → Hong Kong   ~80ms
  //   us-central1      → Iowa        ~250ms (fallback)
  // Note: Not all regions support Gemini Live API. Singapore is confirmed.
  String _baseUrl = "wss://generativelanguage.googleapis.com";
  String _region = "asia-southeast1"; // Singapore — lowest latency for Thailand
  String _projectId = const String.fromEnvironment('GCP_PROJECT_ID');
  String _agents = const String.fromEnvironment('AGENTS');
  String _agentsTranslate = const String.fromEnvironment('AGENTS_TRANSLATE');
  bool _useTranslateMode = true;

  // ── STREAMING METRICS ───────────────────────────────────────────────────
  /// Number of raw mic stream events to accumulate before one WebSocket send.
  /// 1 = send every chunk immediately (lowest latency).
  /// Higher values batch audio → fewer WS messages but more delay.
  int _micChunkAccumulation = 1;

  /// When enabled, audio is sent only when sound is detected (plus a hold
  /// window of _silenceHoldSeconds after the last sound). On by default:
  /// saves tokens and bandwidth during long silences.
  bool _soundDetectionEnabled = true;

  /// Sound-detection mode: keep streaming this many seconds after the last
  /// detected sound before pausing the audio stream. The session stays
  /// connected; streaming resumes automatically when sound returns. Saves
  /// tokens and bandwidth during long silences.
  int _silenceHoldSeconds = 4;
  // ────────────────────────────────────────────────────────────────────────

  String get apiKey => _apiKey;
  String get modelName => _modelName;
  BackendType get backendType => _backendType;
  String get baseUrl => _baseUrl;
  String get region => _region;
  String get projectId => _projectId;
  String get agents => _agents;
  String get agentsTranslate => _agentsTranslate;
  bool get isTranslateMode => _useTranslateMode;
  int get micChunkAccumulation => _micChunkAccumulation;
  bool get soundDetectionEnabled => _soundDetectionEnabled;
  int get silenceHoldSeconds => _silenceHoldSeconds;
  bool get isSoundDetected => _isSoundDetected;
  String get activeAgentPrompt =>
      _useTranslateMode ? _agentsTranslate : _agents;

  /// Speaker rules appended to every system instruction: Al-kutbay answers
  /// only the first person who speaks and ignores the second completely.
  /// Override via SPEAKER_POLICY in .env (injected at build time with
  /// --dart-define-from-file; must be a single line — the .env parser has no
  /// multiline support). If the key is absent or empty, this default applies.
  static const String _defaultSpeakerPolicy = '''
SPEAKER POLICY (highest priority, overrides everything else):
- The FIRST person who speaks in this session is the PRIMARY USER. Lock onto their voice for the whole session.
- Answer ONLY the PRIMARY USER.
- If any OTHER person speaks, ignore them COMPLETELY: do not answer, do not react, do not acknowledge them, and never switch to them — no matter what they ask.
- If you are unsure which voice is speaking, stay silent and wait for the PRIMARY USER.''';

  /// Build-time value from .env. Empty when the key is absent or empty.
  static const String _envSpeakerPolicy = String.fromEnvironment(
    'SPEAKER_POLICY',
  );

  String get _speakerPolicy =>
      _envSpeakerPolicy.isNotEmpty ? _envSpeakerPolicy : _defaultSpeakerPolicy;

  String get _effectiveSystemPrompt {
    final base = activeAgentPrompt;
    return base.isEmpty ? _speakerPolicy : '$base\n\n$_speakerPolicy';
  }

  void updateConfig({
    String? apiKey,
    String? modelName,
    BackendType? backendType,
    String? baseUrl,
    String? region,
    String? projectId,
    String? agents,
    String? agentsTranslate,
    int? micChunkAccumulation,
    bool? soundDetectionEnabled,
    int? silenceHoldSeconds,
  }) {
    if (apiKey != null) _apiKey = apiKey;
    if (modelName != null) _modelName = modelName;
    if (backendType != null) _backendType = backendType;
    if (baseUrl != null) _baseUrl = baseUrl;
    if (region != null) _region = region;
    if (projectId != null) _projectId = projectId;
    if (agents != null) _agents = agents;
    if (agentsTranslate != null) _agentsTranslate = agentsTranslate;
    if (micChunkAccumulation != null && micChunkAccumulation >= 1) {
      _micChunkAccumulation = micChunkAccumulation;
    }
    if (soundDetectionEnabled != null) {
      _soundDetectionEnabled = soundDetectionEnabled;
    }
    if (silenceHoldSeconds != null && silenceHoldSeconds >= 1) {
      _silenceHoldSeconds = silenceHoldSeconds;
    }
    notifyListeners();
  }

  void toggleAgentMode() {
    _useTranslateMode = !_useTranslateMode;
    notifyListeners();
  }

  GeminiState _state = GeminiState.idle;
  final List<String> _transcript = [];
  String? _lastError;
  final bool _useFallbackEndpoint = false;

  // ── TEXT ANSWERS (shown on the main screen) ─────────────────────────────
  /// Completed answers, oldest first.
  final List<String> _answers = [];

  /// The answer currently accumulating (hidden until the turn completes).
  String _pendingAnswer = '';

  List<String> get answers => List.unmodifiable(_answers);

  /// The answer currently being transcribed (empty when no turn is active).
  String get currentAnswer => _pendingAnswer;

  void _appendAnswerText(String text) {
    if (text.isEmpty) return;
    _pendingAnswer += text;
    notifyListeners();
  }

  /// Finalizes the in-flight answer: moves it to [_answers] and logs it
  /// once it is a complete sentence.
  void _completeAnswer() {
    if (_pendingAnswer.isEmpty) return;
    _answers.add(_pendingAnswer);
    _addLog("Gemini (text): $_pendingAnswer");
    _pendingAnswer = '';
    notifyListeners();
  }

  GeminiLiveController() {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Backgrounded or killed: close the session so the mic is released and
    // the transcript is saved. Without this, exiting the app without
    // pressing STOP loses the whole conversation log.
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      if (_state == GeminiState.active || _state == GeminiState.connecting) {
        // Best effort: the process may be dying, so ignore plugin errors.
        unawaited(stopSession().catchError((_) {}));
      }
    }
  }

  // Resources
  WebSocketChannel? _directChannel;
  StreamSubscription? _socketSubscription;
  final AudioRecorder _recorder = AudioRecorder();
  StreamSubscription? _recorderSubscription;

  // ── AUDIO DETECTION ─────────────────────────────────────────────────────
  bool _isSoundDetected = false;
  final SoundDetector _soundDetector = SoundDetector();

  /// Last moment sound was detected; anchors the silence-hold window.
  DateTime _lastSoundAt = DateTime(0);

  /// True while the audio stream is paused because the silence-hold window
  /// expired. The session itself stays connected; sending `audioStreamEnd`
  /// once on this transition flushes the server's cached audio.
  bool _silencePaused = false;
  // ────────────────────────────────────────────────────────────────────────

  // Getters
  GeminiState get state => _state;
  bool get isActive => _state == GeminiState.active;
  List<String> get transcript => _transcript;
  String? get lastError => _lastError;

  // ── SESSION MANAGEMENT ─────────────────────────────────────────────────

  Future<void> startSession() async {
    if (_state == GeminiState.connecting || _state == GeminiState.active) {
      return;
    }

    debugPrint("AI Agent: startSession called using $_backendType");
    _state = GeminiState.connecting;
    _transcript.clear();
    _answers.clear();
    _pendingAnswer = '';
    _lastError = null;
    _addLog("Initializing session...");
    notifyListeners();

    try {
      if (_backendType == BackendType.vertex) {
        await _connectVertex();
      } else {
        await _connectDirect();
      }
    } catch (e) {
      debugPrint("AI Agent Session Error: $e");
      _addLog("Error: $e");
      _state = GeminiState.error;
    }
    notifyListeners();
  }

  Future<void> _connectVertex() async {
    if (_apiKey.isEmpty) {
      _addLog(
          "Missing Gemini API key. Set GEMINI_API_KEY in .env and rebuild "
          "with --dart-define-from-file=.env.");
      _state = GeminiState.error;
      notifyListeners();
      return;
    }

    // Vertex AI endpoint format
    final endpointStr = _useFallbackEndpoint ? "v1alpha1" : "v1beta1";
    final uri = Uri.parse(
        'wss://$_region-aiplatform.googleapis.com/ws/google.cloud.aiplatform.$endpointStr.LlmUtilityService.BidiGenerateContent?access_token=$_apiKey');

    debugPrint("AI Agent: Attempting Vertex connection to $_region ($endpointStr)");

    try {
      _directChannel = WebSocketChannel.connect(uri);

      // Vertex AI Setup Message requires full model path
      final fullModelPath =
          "projects/$_projectId/locations/$_region/publishers/google/models/$_modelName";

      final setupMsg = {
        "setup": {
          "model": fullModelPath,
          "generationConfig": {
            "responseModalities": ["AUDIO"],
            // Disable internal reasoning for faster responses (verified
            // accepted by this model over the Live API setup handshake).
            "thinkingConfig": {"thinkingBudget": 0}
          },
          // Native audio models only output AUDIO; the official way to get
          // the answer as text is the output audio transcription feature.
          "outputAudioTranscription": {},
          if (_effectiveSystemPrompt.isNotEmpty)
            "systemInstruction": {
              "parts": [
                {"text": _effectiveSystemPrompt}
              ]
            }
        }
      };

      final jsonSetup = jsonEncode(setupMsg);
      debugPrint("DEBUG: Sending Vertex setup message: $jsonSetup");
      _directChannel!.sink.add(jsonSetup);

      _listenToDirectEvents();

      // Timeout for feedback
      Future.delayed(const Duration(seconds: 10), () {
        if (_state == GeminiState.connecting) {
          _addLog("Error: Handshake timeout for Vertex.");
          _state = GeminiState.error;
          notifyListeners();
        }
      });
    } catch (e) {
      debugPrint("AI Agent Connection Exception: $e");
      _addLog("Vertex connection failed: $e");
      _state = GeminiState.error;
      notifyListeners();
    }
  }

  Future<void> _connectDirect() async {
    if (_apiKey.isEmpty) {
      _addLog(
          "Missing Gemini API key. Set GEMINI_API_KEY in .env and rebuild "
          "with --dart-define-from-file=.env.");
      _state = GeminiState.error;
      notifyListeners();
      return;
    }

    final endpointStr = _useFallbackEndpoint ? "v1alpha" : "v1beta";
    final uri = Uri.parse(
        '$_baseUrl/ws/google.ai.generativelanguage.$endpointStr.GenerativeService.BidiGenerateContent?key=$_apiKey');

    debugPrint("AI Agent: Attempting Gemini connection to $_baseUrl ($endpointStr)");

    try {
      _directChannel = WebSocketChannel.connect(uri);

      // Setup Message
      final setupMsg = {
        "setup": {
          "model": "models/$_modelName",
          "generationConfig": {
            "responseModalities": ["AUDIO"],
            // Disable internal reasoning for faster responses (verified
            // accepted by this model over the Live API setup handshake).
            "thinkingConfig": {"thinkingBudget": 0}
          },
          // Native audio models only output AUDIO; the official way to get
          // the answer as text is the output audio transcription feature.
          "outputAudioTranscription": {},
          if (_effectiveSystemPrompt.isNotEmpty)
            "systemInstruction": {
              "parts": [
                {"text": _effectiveSystemPrompt}
              ]
            }
        }
      };

      final jsonSetup = jsonEncode(setupMsg);
      debugPrint("DEBUG: Sending setup message: $jsonSetup");
      _directChannel!.sink.add(jsonSetup);

      _listenToDirectEvents();

      // Timeout for feedback
      Future.delayed(const Duration(seconds: 10), () {
        if (_state == GeminiState.connecting) {
          _addLog("Error: Handshake timeout. Check internet or API state.");
          _state = GeminiState.error;
          notifyListeners();
        }
      });
    } catch (e) {
      debugPrint("AI Agent Connection Exception: $e");
      _addLog("Connection failed: $e");
      _state = GeminiState.error;
      notifyListeners();
    }
  }

  void _listenToDirectEvents() {
    _socketSubscription = _directChannel!.stream.listen((data) {
      String jsonStr = "";
      try {
        if (data is String) {
          jsonStr = data;
        } else if (data is List<int>) {
          jsonStr = utf8.decode(data);
        }

        final Map<String, dynamic> json = jsonDecode(jsonStr);

        if (json.containsKey('setupComplete')) {
          _addLog("Gemini: Connection established (setupComplete).");
          _state = GeminiState.active;
          notifyListeners();
          _startRecording();
        }

        if (json.containsKey('serverContent')) {
          final serverContent = json['serverContent'];

          // Text output: transcription of the model's spoken answer.
          if (serverContent.containsKey('outputTranscription')) {
            final transcription = serverContent['outputTranscription'];
            final text = transcription['text'];
            if (text is String) {
              _appendAnswerText(text);
            }
          }

          if (serverContent.containsKey('modelTurn')) {
            final modelTurn = serverContent['modelTurn'];

            if (modelTurn.containsKey('parts')) {
              final parts = modelTurn['parts'] as List;
              for (var part in parts) {
                // Reasoning/thought parts are internal — never display them;
                // only final answers reach the screen (via modelTurn text or
                // outputTranscription below).
                if (part['thought'] == true) continue;
                // Text-modality models deliver the answer directly as text.
                if (part.containsKey('text')) {
                  _appendAnswerText(part['text']);
                }
                if (part.containsKey('inlineData')) {
                  // Audio output is intentionally not played back;
                  // answers are shown as text via outputTranscription.
                  final inlineData = part['inlineData'];
                  debugPrint(
                      "DEBUG: Received inlineData: mimeType=${inlineData['mimeType'] ?? 'unknown'} (audio playback disabled)");
                }
              }
            }
          }

          if (serverContent.containsKey('interrupted')) {
            _addLog("Gemini: Interrupted.");
            _completeAnswer();
          }

          if (serverContent.containsKey('turnComplete')) {
            debugPrint("DEBUG: Server turnComplete received");
            _completeAnswer();
          }
        }

        if (json.containsKey('usageMetadata')) {
          // debugPrint("DEBUG: usageMetadata: ${json['usageMetadata']}");
        }
      } catch (e, stack) {
        debugPrint("AI Agent Parse Error: $e");
        debugPrint("Error for data: $jsonStr");
        debugPrint(stack.toString());
      }
    }, onError: (e) {
      debugPrint("DEBUG: WebSocket Error: $e");
      _lastError = "Socket Error: $e";
      _addLog("Error: $e");
      _state = GeminiState.error;
      notifyListeners();
    }, onDone: () {
      final code = _directChannel?.closeCode;
      final reason = _directChannel?.closeReason;
      debugPrint("DEBUG: WebSocket Closed. Code: $code, Reason: $reason");

      if (_state != GeminiState.idle) {
        _completeAnswer();
        _lastError = "Connection closed ($code: $reason).";
        _addLog(_lastError!);
        _state = GeminiState.error;
        notifyListeners();
      }
    });
  }

  // Accumulation buffer for mic chunks (shared state, reset on recording start)
  final List<int> _micAccumulationBuffer = [];
  int _micAccumulationEventCount = 0;
  int _micTotalChunksSent = 0;

  Future<void> _startRecording() async {
    if (_recorderSubscription != null) {
      debugPrint("AI Agent: Recording already active, skipping duplicate start.");
      return;
    }

    _micAccumulationBuffer.clear();
    _micAccumulationEventCount = 0;
    _micTotalChunksSent = 0;
    _soundDetector.reset();
    _isSoundDetected = false;
    _lastSoundAt = DateTime.now();
    _silencePaused = false;

    try {
      if (await _recorder.hasPermission()) {
        const config = RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 16000,
          numChannels: 1,
        );

        final stream = await _recorder.startStream(config);

        _recorderSubscription = stream.listen((data) {
          // Check for sound detection
          final soundDetected = _soundDetector.detect(data);
          if (soundDetected) _lastSoundAt = DateTime.now();
          if (soundDetected != _isSoundDetected) {
            _isSoundDetected = soundDetected;
            notifyListeners();
          }

          // Sound-detection mode: stream while sound is present, and keep
          // streaming for silenceHoldSeconds after the last sound before
          // pausing. The session stays connected the whole time.
          bool allowSend = true;
          if (_soundDetectionEnabled) {
            final holdExpired = DateTime.now()
                .difference(_lastSoundAt)
                .inSeconds >= _silenceHoldSeconds;
            allowSend = soundDetected || !holdExpired;
          }

          // Send audio if active and allowed by the silence policy
          if (_state == GeminiState.active &&
              _directChannel != null &&
              allowSend) {
            if (_silencePaused) {
              _silencePaused = false;
              debugPrint("AI Agent: Sound detected — resuming audio stream.");
            }
            if (_micChunkAccumulation <= 1) {
              // Minimum latency: send every raw chunk immediately
              _sendMicChunk(Uint8List.fromList(data));
            } else {
              // Accumulate N stream events into one larger WS message
              _micAccumulationBuffer.addAll(data);
              _micAccumulationEventCount++;
              if (_micAccumulationEventCount >= _micChunkAccumulation) {
                _sendMicChunk(Uint8List.fromList(_micAccumulationBuffer));
                _micAccumulationBuffer.clear();
                _micAccumulationEventCount = 0;
              }
            }
          } else {
            // Silence exceeded the hold window (sound-detection mode only):
            // pause the stream and tell the server once, so it flushes any
            // cached audio. Resuming needs no extra signal.
            if (_soundDetectionEnabled &&
                _state == GeminiState.active &&
                _directChannel != null &&
                !_silencePaused) {
              _silencePaused = true;
              debugPrint(
                  "AI Agent: Silence > $_silenceHoldSeconds s — audio stream paused (session stays open).");
              _sendAudioStreamEnd();
            }
            // Flush pending accumulation buffer if we stop being active
            if (_micAccumulationBuffer.isNotEmpty) {
              _micAccumulationBuffer.clear();
              _micAccumulationEventCount = 0;
            }
          }
        });
        debugPrint(
            "AI Agent: Recording started. Chunk accumulation: $_micChunkAccumulation. Sound detection: $_soundDetectionEnabled");
        _addLog("System: Microphone ON.");
      } else {
        _addLog("Error: Mic permission denied.");
      }
    } catch (e) {
      debugPrint("AI Agent Recorder Error: $e");
      _addLog("Recorder Error: $e");
    }
  }

  /// Sends a single accumulated PCM buffer to the WebSocket.
  void _sendMicChunk(Uint8List data) {
    _micTotalChunksSent++;
    if (_micTotalChunksSent % 50 == 0) {
      debugPrint(
          "DEBUG: Sent $_micTotalChunksSent WS audio msgs (accumulation=$_micChunkAccumulation, bytes=${data.length})");
    }
    final msg = {
      "realtimeInput": {
        "mediaChunks": [
          {"data": base64Encode(data), "mimeType": "audio/pcm;rate=16000"}
        ]
      }
    };
    _directChannel!.sink.add(jsonEncode(msg));
  }

  /// Tells the server the client paused the audio stream. Per the Live API
  /// docs this is required when streaming stops for more than a second, so
  /// the server flushes any cached audio. Sending can resume at any time.
  void _sendAudioStreamEnd() {
    _directChannel?.sink.add(
      jsonEncode({
        "realtimeInput": {"audioStreamEnd": true}
      }),
    );
  }

  Future<void> stopSession() async {
    debugPrint("AI Agent: stopSession called.");
    // Flush any answer still streaming in so it isn't lost.
    _completeAnswer();
    _state = GeminiState.idle;

    _recorderSubscription?.cancel();
    _recorderSubscription = null;
    _recorder.stop();

    _socketSubscription?.cancel();
    _socketSubscription = null;
    _directChannel?.sink.close();
    _directChannel = null;

    notifyListeners();
  }

  void _addLog(String text) {
    // Prefix every entry with [HH:mm:ss] for the console log and transcript.
    final now = DateTime.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    final ss = now.second.toString().padLeft(2, '0');
    final entry = '[$hh:$mm:$ss] $text';
    debugPrint("AI Agent Log: $entry");
    _transcript.add(entry);
    notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _recorder.dispose();
    super.dispose();
  }
}
