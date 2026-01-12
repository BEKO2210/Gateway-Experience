/// Configuration for binaural beat generation.
class BinauralConfig {
  /// Base carrier frequency in Hz (e.g., 200 Hz)
  final double carrierFrequency;

  /// Beat frequency in Hz - the perceived binaural beat (e.g., 10 Hz for alpha)
  final double beatFrequency;

  /// Volume level 0.0 to 1.0
  final double volume;

  const BinauralConfig({
    required this.carrierFrequency,
    required this.beatFrequency,
    this.volume = 0.5,
  });

  double get leftFrequency => carrierFrequency;
  double get rightFrequency => carrierFrequency + beatFrequency;

  // Preset configurations for different brainwave states
  // Based on Gateway Experience research

  /// Alpha waves (7-13 Hz) - relaxation, Focus 3
  static const focus3 = BinauralConfig(
    carrierFrequency: 200,
    beatFrequency: 10,
  );

  /// Theta waves (4-7 Hz) - deep meditation, Focus 10
  static const focus10 = BinauralConfig(
    carrierFrequency: 200,
    beatFrequency: 5,
  );

  /// Gamma waves (30-50 Hz) - expanded awareness, Focus 12
  static const focus12 = BinauralConfig(
    carrierFrequency: 200,
    beatFrequency: 40,
  );

  /// Create a custom configuration with validation
  factory BinauralConfig.custom({
    required double carrierFrequency,
    required double beatFrequency,
    double volume = 0.5,
  }) {
    // Keep carrier under 1500 Hz and beat under 40 Hz for effectiveness
    assert(carrierFrequency > 0 && carrierFrequency <= 1500,
        'Carrier frequency should be between 0 and 1500 Hz');
    assert(beatFrequency > 0 && beatFrequency <= 40,
        'Beat frequency should be between 0 and 40 Hz');
    assert(volume >= 0 && volume <= 1, 'Volume should be between 0.0 and 1.0');

    return BinauralConfig(
      carrierFrequency: carrierFrequency,
      beatFrequency: beatFrequency,
      volume: volume,
    );
  }

  /// Copy with modified volume
  BinauralConfig copyWith({double? volume}) {
    return BinauralConfig(
      carrierFrequency: carrierFrequency,
      beatFrequency: beatFrequency,
      volume: volume ?? this.volume,
    );
  }
}
