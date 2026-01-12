import '../audio/binaural_config.dart';

/// Represents the three Focus levels from the Gateway Experience.
enum FocusLevel {
  /// Focus 3: Relaxation and preparation (Alpha waves, 10 Hz)
  focus3,

  /// Focus 10: Mind awake, body asleep (Theta waves, 5 Hz)
  focus10,

  /// Focus 12: Expanded awareness (Gamma waves, 40 Hz)
  focus12,
}

/// Extension providing properties for each Focus level.
extension FocusLevelExtension on FocusLevel {
  /// The numeric level (3, 10, or 12).
  int get levelNumber {
    switch (this) {
      case FocusLevel.focus3:
        return 3;
      case FocusLevel.focus10:
        return 10;
      case FocusLevel.focus12:
        return 12;
    }
  }

  /// Localization key for the level name.
  String get nameKey {
    switch (this) {
      case FocusLevel.focus3:
        return 'focusLevel3';
      case FocusLevel.focus10:
        return 'focusLevel10';
      case FocusLevel.focus12:
        return 'focusLevel12';
    }
  }

  /// Localization key for the level description.
  String get descriptionKey {
    switch (this) {
      case FocusLevel.focus3:
        return 'focusLevel3Desc';
      case FocusLevel.focus10:
        return 'focusLevel10Desc';
      case FocusLevel.focus12:
        return 'focusLevel12Desc';
    }
  }

  /// The binaural beat configuration for this level.
  BinauralConfig get binauralConfig {
    switch (this) {
      case FocusLevel.focus3:
        return BinauralConfig.focus3;
      case FocusLevel.focus10:
        return BinauralConfig.focus10;
      case FocusLevel.focus12:
        return BinauralConfig.focus12;
    }
  }

  /// All Focus levels in order of progression.
  static List<FocusLevel> get ordered => [
        FocusLevel.focus3,
        FocusLevel.focus10,
        FocusLevel.focus12,
      ];
}
