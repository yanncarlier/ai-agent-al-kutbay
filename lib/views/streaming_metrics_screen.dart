import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/gemini_live_controller.dart';
import '../l10n/app_localizations.dart';

class StreamingMetricsScreen extends StatefulWidget {
  const StreamingMetricsScreen({super.key});

  @override
  State<StreamingMetricsScreen> createState() => _StreamingMetricsScreenState();
}

class _StreamingMetricsScreenState extends State<StreamingMetricsScreen> {
  late int _micChunkAccumulation;
  late bool _soundDetectionEnabled;
  late int _silenceHoldSeconds;

  static const _purple = Color(0xFFA855F7);
  static const _darkBg = Color(0xFF121212);
  static const _darkSurface = Color(0xFF1E1E1E);

  @override
  void initState() {
    super.initState();
    final controller = context.read<GeminiLiveController>();
    _micChunkAccumulation = controller.micChunkAccumulation;
    _soundDetectionEnabled = controller.soundDetectionEnabled;
    _silenceHoldSeconds = controller.silenceHoldSeconds;
  }

  void _saveConfig() {
    context.read<GeminiLiveController>().updateConfig(
          micChunkAccumulation: _micChunkAccumulation,
          soundDetectionEnabled: _soundDetectionEnabled,
          silenceHoldSeconds: _silenceHoldSeconds,
        );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 10,
            letterSpacing: 1.8,
            fontWeight: FontWeight.w700,
          ),
        ),
      );

  Widget _card({required Widget child, EdgeInsets? padding}) => Container(
        decoration: BoxDecoration(
          color: _darkSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const labelStyle = TextStyle(color: Colors.white70, fontSize: 12);
    const valueStyle = TextStyle(
        color: _purple, fontSize: 13, fontWeight: FontWeight.bold);
    const hintStyle = TextStyle(color: Colors.white38, fontSize: 10);

    return Scaffold(
      backgroundColor: _darkBg,
      appBar: AppBar(
        backgroundColor: _darkSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
          onPressed: () {
            _saveConfig();
            Navigator.pop(context);
          },
        ),
        title: Text(
          l10n.streamingMetrics,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.07),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          _sectionLabel(l10n.micChunkAccumulation),
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.micChunkAccumulation, style: labelStyle),
                    Text('$_micChunkAccumulation×', style: valueStyle),
                  ],
                ),
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: _purple,
                    inactiveTrackColor: _purple.withValues(alpha: 0.2),
                    thumbColor: _purple,
                    overlayColor: _purple.withValues(alpha: 0.12),
                    valueIndicatorColor: _purple,
                    showValueIndicator: ShowValueIndicator.always,
                  ),
                  child: Slider(
                    value: _micChunkAccumulation.toDouble(),
                    min: 1,
                    max: 8,
                    divisions: 7,
                    label: _micChunkAccumulation == 1
                        ? l10n.immediateLowestLatency
                        : l10n.nxBatch(_micChunkAccumulation),
                    onChanged: (v) {
                      setState(() => _micChunkAccumulation = v.round());
                      _saveConfig();
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.hintInstantSend, style: hintStyle),
                    Text(l10n.hintMaxBatch, style: hintStyle),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          _sectionLabel(l10n.soundDetection),
          _card(
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n.sendAudioOnlyWhenSoundDetected,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              subtitle: Text(
                l10n.savesBandwidth,
                style: hintStyle,
              ),
              value: _soundDetectionEnabled,
              activeThumbColor: _purple,
              activeTrackColor: _purple.withValues(alpha: 0.35),
              onChanged: (enabled) {
                setState(() => _soundDetectionEnabled = enabled);
                _saveConfig();
              },
            ),
          ),

          if (_soundDetectionEnabled) ...[
            const SizedBox(height: 16),
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.silenceHoldTime, style: labelStyle),
                      Text('$_silenceHoldSeconds s', style: valueStyle),
                    ],
                  ),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: _purple,
                      inactiveTrackColor: _purple.withValues(alpha: 0.2),
                      thumbColor: _purple,
                      overlayColor: _purple.withValues(alpha: 0.12),
                      valueIndicatorColor: _purple,
                      showValueIndicator: ShowValueIndicator.always,
                    ),
                    child: Slider(
                      value: _silenceHoldSeconds.toDouble(),
                      min: 1,
                      max: 10,
                      divisions: 9,
                      label: '$_silenceHoldSeconds s',
                      onChanged: (v) {
                        setState(() => _silenceHoldSeconds = v.round());
                        _saveConfig();
                      },
                    ),
                  ),
                  Text(l10n.streamAfterSilenceHint, style: hintStyle),
                ],
              ),
            ),
          ],

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
