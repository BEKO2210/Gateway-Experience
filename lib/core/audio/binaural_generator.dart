import 'dart:math';
import 'dart:typed_data';

/// Generates interleaved stereo PCM samples for binaural beats.
/// Left ear receives carrier frequency, right ear receives carrier + beat frequency.
class BinauralGenerator {
  final int sampleRate;
  double _phaseLeft = 0.0;
  double _phaseRight = 0.0;

  BinauralGenerator({this.sampleRate = 44100});

  /// Generate stereo samples with different frequencies per channel.
  /// Returns Int16List with interleaved samples: [L, R, L, R, ...]
  Int16List generateSamples({
    required double leftFrequency,
    required double rightFrequency,
    required int sampleCount,
    double volume = 0.5,
  }) {
    final samples = Int16List(sampleCount * 2); // Stereo = 2 channels
    final amplitude = (32767 * volume.clamp(0.0, 1.0)).toInt();

    for (int i = 0; i < sampleCount; i++) {
      // Left channel sine wave
      final left = (sin(_phaseLeft) * amplitude).toInt();
      _phaseLeft += 2 * pi * leftFrequency / sampleRate;

      // Right channel sine wave
      final right = (sin(_phaseRight) * amplitude).toInt();
      _phaseRight += 2 * pi * rightFrequency / sampleRate;

      // Interleave: L, R, L, R...
      samples[i * 2] = left;
      samples[i * 2 + 1] = right;
    }

    // Wrap phases to prevent overflow after long playback
    _phaseLeft %= 2 * pi;
    _phaseRight %= 2 * pi;

    return samples;
  }

  /// Reset phases (e.g., when starting new session)
  void reset() {
    _phaseLeft = 0.0;
    _phaseRight = 0.0;
  }
}
