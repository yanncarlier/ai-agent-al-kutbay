import 'dart:typed_data';
import 'dart:math';

/// Sound level detector using RMS (Root Mean Square) audio analysis.
class SoundDetector {
  SoundDetector({
    this.threshold = 500,
    this.sampleSize = 1000,
  });

  /// Minimum RMS amplitude to count as sound detected.
  final int threshold;

  /// Number of samples to analyze for RMS calculation.
  final int sampleSize;

  int _sampleCount = 0;
  double _accumulatedSquared = 0;

  /// Returns true when sound level exceeds [threshold].
  bool detect(Uint8List pcmData) {
    if (pcmData.isEmpty) return false;

    // Process PCM16 data (16-bit signed samples)
    final samples = pcmData.length ~/ 2;
    
    for (int i = 0; i < samples; i++) {
      final offset = i * 2;
      if (offset + 1 >= pcmData.length) break;
      
      // Convert bytes to 16-bit signed integer
      final sample = (pcmData[offset + 1] << 8) | pcmData[offset];
      final signedSample = sample.toSigned(16);
      
      _accumulatedSquared += signedSample * signedSample;
      _sampleCount++;
    }

    // Check if we have enough samples to calculate RMS
    if (_sampleCount >= sampleSize) {
      final rms = sqrt(_accumulatedSquared / _sampleCount);
      
      // Reset for next batch
      _accumulatedSquared = 0;
      _sampleCount = 0;
      
      return rms > threshold;
    }

    return false;
  }

  void reset() {
    _sampleCount = 0;
    _accumulatedSquared = 0;
  }
}
