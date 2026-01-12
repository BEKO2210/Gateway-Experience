import 'package:audio_service/audio_service.dart';
import 'audio_player_service.dart';
import 'binaural_config.dart';

/// Handler for background audio playback using audio_service.
/// Wraps AudioPlayerService to enable lock screen controls and prevent OS kill.
class BinauralAudioHandler extends BaseAudioHandler {
  final AudioPlayerService _playerService;
  BinauralConfig? _currentConfig;

  BinauralAudioHandler(this._playerService);

  /// Start a binaural beat session with the given configuration.
  Future<void> startSession(BinauralConfig config, {String? title}) async {
    _currentConfig = config;

    // Update media item for lock screen display
    mediaItem.add(MediaItem(
      id: 'binaural_session',
      title: title ?? 'Binaural Beat Session',
      artist: 'Gateway Experience',
      duration: const Duration(hours: 1), // Sessions can be long
      artUri: null, // TODO: Add app icon in future
    ));

    await _playerService.play(config);

    playbackState.add(playbackState.value.copyWith(
      playing: true,
      processingState: AudioProcessingState.ready,
      controls: [
        MediaControl.pause,
        MediaControl.stop,
      ],
    ));
  }

  @override
  Future<void> play() async {
    if (_currentConfig == null) return;

    _playerService.resume();

    playbackState.add(playbackState.value.copyWith(
      playing: true,
      controls: [
        MediaControl.pause,
        MediaControl.stop,
      ],
    ));
  }

  @override
  Future<void> pause() async {
    _playerService.pause();

    playbackState.add(playbackState.value.copyWith(
      playing: false,
      controls: [
        MediaControl.play,
        MediaControl.stop,
      ],
    ));
  }

  @override
  Future<void> stop() async {
    _playerService.stop();
    _currentConfig = null;

    playbackState.add(playbackState.value.copyWith(
      playing: false,
      processingState: AudioProcessingState.idle,
      controls: [],
    ));

    // Clear media item
    mediaItem.add(null);
  }

  /// Check if currently playing
  bool get isPlaying => playbackState.value.playing;

  /// Get current configuration
  BinauralConfig? get currentConfig => _currentConfig;
}
