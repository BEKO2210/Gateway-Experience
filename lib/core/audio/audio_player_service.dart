import 'package:flutter_pcm_sound/flutter_pcm_sound.dart';
import 'binaural_generator.dart';
import 'binaural_config.dart';

/// Service for playing binaural beats using real-time PCM synthesis.
///
/// flutter_pcm_sound works by feeding PCM samples via callback.
/// Playback starts automatically when samples are fed, and stops
/// when we stop feeding (by setting _isPlaying = false).
class AudioPlayerService {
  final BinauralGenerator _generator;
  BinauralConfig? _currentConfig;
  bool _isPlaying = false;
  bool _isInitialized = false;

  AudioPlayerService() : _generator = BinauralGenerator();

  bool get isPlaying => _isPlaying;
  bool get isInitialized => _isInitialized;
  BinauralConfig? get currentConfig => _currentConfig;

  /// Initialize the audio system. Call once at app startup.
  Future<void> init() async {
    if (_isInitialized) return;

    await FlutterPcmSound.setup(
      sampleRate: 44100,
      channelCount: 2, // Stereo for binaural effect
    );

    // Set feed threshold for responsive callbacks
    await FlutterPcmSound.setFeedThreshold(8000);

    // Set up callback for feeding samples
    FlutterPcmSound.setFeedCallback(_onFeedCallback);

    _isInitialized = true;
  }

  void _onFeedCallback(int remainingFrames) {
    if (!_isPlaying || _currentConfig == null) return;

    // Generate ~46ms of audio at 44100Hz
    const sampleCount = 2048;

    final samples = _generator.generateSamples(
      leftFrequency: _currentConfig!.leftFrequency,
      rightFrequency: _currentConfig!.rightFrequency,
      sampleCount: sampleCount,
      volume: _currentConfig!.volume,
    );

    FlutterPcmSound.feed(PcmArrayInt16(bytes: samples.buffer.asByteData()));
  }

  /// Start playing binaural beats with the given configuration.
  Future<void> play(BinauralConfig config) async {
    if (!_isInitialized) {
      await init();
    }

    _currentConfig = config;
    _generator.reset();
    _isPlaying = true;

    // Trigger initial sample feed to start playback
    FlutterPcmSound.start();
  }

  /// Pause playback by stopping sample feeding.
  void pause() {
    _isPlaying = false;
    // Playback naturally stops when we stop feeding samples
  }

  /// Resume playback.
  void resume() {
    if (_currentConfig == null) return;
    _isPlaying = true;
    // Trigger sample feed to resume playback
    FlutterPcmSound.start();
  }

  /// Stop playback and reset.
  void stop() {
    _isPlaying = false;
    _currentConfig = null;
    _generator.reset();
  }

  /// Update configuration while playing (e.g., volume change).
  void updateConfig(BinauralConfig config) {
    _currentConfig = config;
  }

  /// Clean up resources. Call when disposing.
  Future<void> dispose() async {
    stop();
    await FlutterPcmSound.release();
    _isInitialized = false;
  }
}
