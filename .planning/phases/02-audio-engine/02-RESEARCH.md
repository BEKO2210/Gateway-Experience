# Phase 2: Audio Engine - Research

**Researched:** 2026-01-12
**Domain:** Flutter real-time audio synthesis for binaural beats
**Confidence:** HIGH

<research_summary>
## Summary

Researched the Flutter ecosystem for implementing real-time binaural beat generation. Binaural beats require playing two slightly different sine wave frequencies to separate stereo channels (left/right ears) - the brain perceives the frequency difference as a "beat."

The standard approach for Flutter binaural beats is:
1. Generate stereo PCM audio with different frequencies per channel
2. Use `flutter_pcm_sound` or `flutter_sound` for real-time PCM playback
3. Add `audio_service` for background playback support
4. Use `headphones_detection` to warn users when headphones aren't connected

Key finding: There's no dedicated "binaural beats" Flutter package. The solution requires generating interleaved stereo PCM samples manually (left channel at frequency A, right channel at frequency B) and streaming them to a PCM player.

**Primary recommendation:** Use `flutter_pcm_sound` for low-latency stereo PCM playback with manually generated sine wave samples, combined with `audio_service` for background support and `headphones_detection` for headphone warnings.
</research_summary>

<standard_stack>
## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| flutter_pcm_sound | ^3.3.3 | Real-time PCM playback | Low-latency, stereo support, callback-based feeding |
| audio_service | ^0.18.x | Background audio | Lock screen controls, foreground service, prevents OS kill |
| headphones_detection | ^2.0.x | Headphone detection | Detects wired/Bluetooth, cross-platform |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| flutter_sound | ^9.x | Alternative PCM streaming | If flutter_pcm_sound has issues |
| just_audio | ^0.9.x | Pre-recorded audio playback | For voice guidance overlays |
| coast_audio | ^1.0.0 | Pure Dart audio processing | Complex DSP, isolate-based processing |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| flutter_pcm_sound | flutter_sound | flutter_sound more features but more complex setup |
| flutter_pcm_sound | sound_generator | sound_generator simpler but no stereo channel control |
| Manual PCM | flutter_soloud | SoLoud has waveform gen but unclear stereo channel separation |

**Installation:**
```yaml
dependencies:
  flutter_pcm_sound: ^3.3.3
  audio_service: ^0.18.12
  headphones_detection: ^2.0.3
  just_audio: ^0.9.36  # Optional: for voice guidance
```
</standard_stack>

<architecture_patterns>
## Architecture Patterns

### Recommended Project Structure
```
lib/
├── core/
│   └── audio/
│       ├── audio_service_handler.dart  # Background audio handler
│       ├── binaural_generator.dart     # Sine wave PCM generation
│       └── audio_session_manager.dart  # Session lifecycle
├── features/
│   └── session/
│       ├── domain/
│       │   └── models/
│       │       ├── binaural_config.dart    # Frequency settings
│       │       └── session_state.dart      # Playback state
│       └── presentation/
│           ├── screens/
│           │   └── session_screen.dart
│           └── widgets/
│               └── headphone_warning.dart
└── shared/
    └── services/
        └── headphone_service.dart
```

### Pattern 1: Binaural Beat Generator
**What:** Generate interleaved stereo PCM samples with different frequencies per channel
**When to use:** Core binaural beat generation
**Example:**
```dart
// Binaural beat generator - produces stereo PCM samples
class BinauralGenerator {
  final int sampleRate;
  double _phase1 = 0.0;
  double _phase2 = 0.0;

  BinauralGenerator({this.sampleRate = 44100});

  /// Generate stereo samples: left ear = freq1, right ear = freq2
  /// Returns interleaved Int16 samples: [L, R, L, R, ...]
  List<int> generateSamples({
    required double leftFrequency,   // e.g., 200 Hz
    required double rightFrequency,  // e.g., 210 Hz (10 Hz beat)
    required int sampleCount,
    double volume = 0.5,
  }) {
    final samples = <int>[];
    final amplitude = (32767 * volume).toInt();

    for (int i = 0; i < sampleCount; i++) {
      // Left channel sine wave
      final left = (sin(_phase1) * amplitude).toInt();
      _phase1 += 2 * pi * leftFrequency / sampleRate;

      // Right channel sine wave
      final right = (sin(_phase2) * amplitude).toInt();
      _phase2 += 2 * pi * rightFrequency / sampleRate;

      // Interleave: L, R, L, R...
      samples.add(left);
      samples.add(right);
    }

    // Wrap phases to prevent overflow
    _phase1 %= 2 * pi;
    _phase2 %= 2 * pi;

    return samples;
  }
}
```

### Pattern 2: Callback-Based Audio Feeding
**What:** Use flutter_pcm_sound's callback to feed samples just-in-time
**When to use:** Real-time audio playback
**Example:**
```dart
import 'package:flutter_pcm_sound/flutter_pcm_sound.dart';

class AudioPlayer {
  final BinauralGenerator _generator;
  bool _isPlaying = false;

  Future<void> start({
    required double carrierFrequency,
    required double beatFrequency,
  }) async {
    await FlutterPcmSound.setup(
      sampleRate: 44100,
      channelCount: 2,  // Stereo
    );

    FlutterPcmSound.setFeedCallback((remainingFrames) {
      if (!_isPlaying) return;

      // Calculate frequencies
      final leftFreq = carrierFrequency;
      final rightFreq = carrierFrequency + beatFrequency;

      // Generate samples
      final samples = _generator.generateSamples(
        leftFrequency: leftFreq,
        rightFrequency: rightFreq,
        sampleCount: 2048,  // ~46ms at 44100Hz
      );

      FlutterPcmSound.feed(PcmArrayInt16.fromList(samples));
    });

    _isPlaying = true;
    await FlutterPcmSound.play();
  }
}
```

### Pattern 3: Background Audio Handler
**What:** Wrap audio player with audio_service for background support
**When to use:** App needs to continue playing when backgrounded
**Example:**
```dart
import 'package:audio_service/audio_service.dart';

class BinauralAudioHandler extends BaseAudioHandler {
  final AudioPlayer _player;

  @override
  Future<void> play() async {
    playbackState.add(playbackState.value.copyWith(
      playing: true,
      processingState: AudioProcessingState.ready,
    ));
    await _player.start(/* params */);
  }

  @override
  Future<void> stop() async {
    await _player.stop();
    playbackState.add(playbackState.value.copyWith(
      playing: false,
      processingState: AudioProcessingState.idle,
    ));
  }
}

// In main.dart:
final audioHandler = await AudioService.init(
  builder: () => BinauralAudioHandler(),
  config: const AudioServiceConfig(
    androidNotificationChannelId: 'com.app.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: true,
  ),
);
```

### Anti-Patterns to Avoid
- **Timer-based sample feeding:** Use callbacks, not timers - timers are unreliable in background
- **Single-channel generation:** Must use stereo (2 channels) for binaural effect
- **Speaker playback:** Binaural beats ONLY work with headphones - warn users
- **High-frequency carrier:** Keep carrier under 1500 Hz, beat under 40 Hz for effectiveness
</architecture_patterns>

<dont_hand_roll>
## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Sine wave math | Custom oscillator class | dart:math sin() function | Standard sine is sufficient, no audio aliasing concerns at these frequencies |
| Background audio | Custom isolate + timer | audio_service package | OS kills background processes, need foreground service properly |
| Headphone detection | Platform channel code | headphones_detection package | Already handles Android AudioManager + iOS AVAudioSession |
| PCM playback | Raw platform channels | flutter_pcm_sound | Cross-platform, handles buffer management, callbacks |
| Audio session conflicts | Manual AVAudioSession | audio_session package | Handles mixing with other apps properly |

**Key insight:** The audio synthesis math for binaural beats is actually simple (just two sine waves). The complexity is in:
1. Getting stereo PCM to hardware reliably
2. Keeping audio playing in background
3. Detecting headphone state

Use packages for infrastructure (2 and 3), hand-roll only the sine generation (1).
</dont_hand_roll>

<common_pitfalls>
## Common Pitfalls

### Pitfall 1: Audio Stops When App Backgrounded
**What goes wrong:** Audio plays fine in foreground, stops after 1-3 minutes in background
**Why it happens:** Android/iOS kill background processes to save battery
**How to avoid:** Use `audio_service` with proper foreground service configuration
**Warning signs:** Works in debug but fails in release, works while charging but not on battery

### Pitfall 2: No Binaural Effect (Mono Output)
**What goes wrong:** User hears beats but no brainwave effect
**Why it happens:** Audio playing through speakers, or cheap Bluetooth with mono mode
**How to avoid:**
- Detect headphones with `headphones_detection`
- Show prominent warning if no headphones detected
- Verify stereo separation in tests
**Warning signs:** "It's not working for me" user feedback

### Pitfall 3: Audio Glitches/Clicks
**What goes wrong:** Periodic clicking or popping sounds
**Why it happens:** Buffer underruns - not feeding samples fast enough
**How to avoid:**
- Use callback-based feeding, not timers
- Generate samples in chunks (2048+ samples)
- Keep generation code lightweight
- Consider separate isolate for generation
**Warning signs:** Audio fine in release, glitchy in debug (or vice versa)

### Pitfall 4: iOS Audio Session Conflicts
**What goes wrong:** Opening app stops other audio, or other apps stop your audio
**Why it happens:** iOS requires explicit audio session category configuration
**How to avoid:** Use `audio_session` package to configure properly
**Warning signs:** Users complain app stops their music

### Pitfall 5: Battery Drain
**What goes wrong:** App drains battery quickly
**Why it happens:** CPU constantly generating samples, screen kept on
**How to avoid:**
- Generate samples efficiently (no allocations in loop)
- Allow screen to dim during sessions
- Use appropriate sample chunk sizes
- Consider pre-generating common patterns
**Warning signs:** Phone warm during use, rapid battery drop
</common_pitfalls>

<code_examples>
## Code Examples

### Binaural Frequency Configurations
```dart
// Source: Gateway Experience documentation + binaural beat research
enum BrainwaveState {
  delta,  // 0.5-4 Hz - Deep sleep
  theta,  // 4-7 Hz - Meditation, creativity (Focus 10)
  alpha,  // 7-13 Hz - Relaxation (Focus 3)
  beta,   // 13-30 Hz - Alertness
  gamma,  // 30-50 Hz - Higher cognition (Focus 12)
}

class BinauralConfig {
  final double carrierFrequency;  // Base frequency (e.g., 200 Hz)
  final double beatFrequency;     // Difference = brainwave (e.g., 10 Hz)

  const BinauralConfig({
    required this.carrierFrequency,
    required this.beatFrequency,
  });

  double get leftFrequency => carrierFrequency;
  double get rightFrequency => carrierFrequency + beatFrequency;

  // Preset configurations for Gateway Focus levels
  static const focus3 = BinauralConfig(
    carrierFrequency: 200,
    beatFrequency: 10,  // Alpha - relaxation
  );

  static const focus10 = BinauralConfig(
    carrierFrequency: 200,
    beatFrequency: 5,   // Theta - deep meditation
  );

  static const focus12 = BinauralConfig(
    carrierFrequency: 200,
    beatFrequency: 40,  // Gamma - expanded awareness
  );
}
```

### Headphone Warning Widget
```dart
import 'package:headphones_detection/headphones_detection.dart';

class HeadphoneWarning extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<HeadphonesState>(
      stream: HeadphonesDetection.headphonesStateStream,
      initialData: HeadphonesState.disconnected,
      builder: (context, snapshot) {
        final connected = snapshot.data == HeadphonesState.connected;

        if (connected) return const SizedBox.shrink();

        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.orange.shade900,
          child: Row(
            children: [
              const Icon(Icons.headphones_off, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.headphonesRequired,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
```

### Flutter PCM Sound Setup
```dart
import 'package:flutter_pcm_sound/flutter_pcm_sound.dart';

Future<void> initAudio() async {
  // Setup stereo output at 44.1kHz
  await FlutterPcmSound.setup(
    sampleRate: 44100,
    channelCount: 2,
  );

  // Lower threshold for more responsive callbacks
  await FlutterPcmSound.setFeedThreshold(8000);

  // Log buffer status for debugging
  FlutterPcmSound.setLogEnabled(kDebugMode);
}
```
</code_examples>

<sota_updates>
## State of the Art (2024-2026)

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| audioplayers for all | flutter_pcm_sound for synthesis | 2024 | Lower latency, stereo control |
| Manual platform channels | audio_service + just_audio | 2022+ | Cross-platform background support |
| No headphone detection | headphones_detection package | 2023 | Bluetooth + wired detection |
| Timer-based audio | Callback-based feeding | 2024 | More reliable, no glitches |

**New tools/patterns to consider:**
- **coast_audio:** Pure Dart audio processing, good for complex DSP in isolates
- **flutter_soloud:** Game audio engine, potential for complex sound layering

**Deprecated/outdated:**
- **assets_audio_player:** Use just_audio instead, more maintained
- **Timer-based sample generation:** Use callbacks from flutter_pcm_sound
</sota_updates>

<open_questions>
## Open Questions

1. **Voice Guidance Overlay**
   - What we know: just_audio can play files, flutter_pcm_sound handles synthesis
   - What's unclear: Best way to mix voice guidance with binaural beats
   - Recommendation: Explore audio mixing in Phase 4, or pre-mix guidance into session files

2. **Smooth Frequency Transitions**
   - What we know: Abrupt frequency changes may be jarring
   - What's unclear: Best interpolation algorithm for smooth transitions
   - Recommendation: Implement linear interpolation first, refine later based on testing

3. **Session Recording/Export**
   - What we know: Users may want to save sessions
   - What's unclear: Best approach for encoding stereo PCM to file
   - Recommendation: Out of scope for v1, consider for future
</open_questions>

<sources>
## Sources

### Primary (HIGH confidence)
- [flutter_pcm_sound pub.dev](https://pub.dev/packages/flutter_pcm_sound) - stereo PCM playback API
- [audio_service pub.dev](https://pub.dev/packages/audio_service) - background audio configuration
- [headphones_detection pub.dev](https://pub.dev/packages/headphones_detection) - headphone state API

### Secondary (MEDIUM confidence)
- [Background audio with Audio Service and Just Audio](https://suragch.medium.com/background-audio-in-flutter-with-audio-service-and-just-audio-3cce17b4a7d) - verified patterns
- [Flutter audio pitfalls GitHub issues](https://github.com/ryanheise/just_audio/issues/1255) - real-world problems
- [Binaural beats Wikipedia](https://en.wikipedia.org/wiki/Beat_(acoustics)) - algorithm verification

### Tertiary (LOW confidence - validated during implementation)
- [GitHub Dechie/binaural-beats](https://github.com/Dechie/binaural-beats) - Flutter binaural app structure
- [coast_audio docs](https://pub.dev/packages/coast_audio) - alternative synthesis approach
</sources>

<metadata>
## Metadata

**Research scope:**
- Core technology: Flutter audio synthesis + playback
- Ecosystem: PCM streaming, background audio, headphone detection
- Patterns: Generator pattern, callback feeding, background handler
- Pitfalls: Background kill, mono output, glitches, battery

**Confidence breakdown:**
- Standard stack: HIGH - verified with pub.dev, real usage
- Architecture: HIGH - from package examples and community patterns
- Pitfalls: HIGH - documented in GitHub issues, verified
- Code examples: HIGH - derived from package documentation

**Research date:** 2026-01-12
**Valid until:** 2026-02-12 (30 days - Flutter audio ecosystem stable)
</metadata>

---

*Phase: 02-audio-engine*
*Research completed: 2026-01-12*
*Ready for planning: yes*
