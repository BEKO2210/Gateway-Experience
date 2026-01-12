import '../audio/binaural_config.dart';
import 'focus_level.dart';

/// Represents an audio meditation session within a Focus level.
///
/// Each session combines binaural beats with guided instructions.
class Session {
  /// Unique identifier (e.g., "focus3-session-1")
  final String id;

  /// Localization key for the session title
  final String titleKey;

  /// The Focus level this session belongs to
  final FocusLevel focusLevel;

  /// Duration of the session
  final Duration duration;

  /// Binaural beat configuration (defaults to level's config)
  final BinauralConfig binauralConfig;

  /// Localization key for guidance instructions
  final String instructionKey;

  /// Display order within the level (1-based)
  final int order;

  const Session({
    required this.id,
    required this.titleKey,
    required this.focusLevel,
    required this.duration,
    required this.binauralConfig,
    required this.instructionKey,
    required this.order,
  });

  // ============================================================
  // Focus 3 Sessions
  // ============================================================

  /// Introduction session for Focus 3 (15 minutes)
  static const focus3Intro = Session(
    id: 'focus3-session-1',
    titleKey: 'session_focus3_intro_title',
    focusLevel: FocusLevel.focus3,
    duration: Duration(minutes: 15),
    binauralConfig: BinauralConfig.focus3,
    instructionKey: 'session_focus3_intro_instruction',
    order: 1,
  );

  /// Practice session for Focus 3 (20 minutes)
  static const focus3Practice = Session(
    id: 'focus3-session-2',
    titleKey: 'session_focus3_practice_title',
    focusLevel: FocusLevel.focus3,
    duration: Duration(minutes: 20),
    binauralConfig: BinauralConfig.focus3,
    instructionKey: 'session_focus3_practice_instruction',
    order: 2,
  );

  // ============================================================
  // Focus 10 Sessions
  // ============================================================

  /// Introduction session for Focus 10 (20 minutes)
  static const focus10Intro = Session(
    id: 'focus10-session-1',
    titleKey: 'session_focus10_intro_title',
    focusLevel: FocusLevel.focus10,
    duration: Duration(minutes: 20),
    binauralConfig: BinauralConfig.focus10,
    instructionKey: 'session_focus10_intro_instruction',
    order: 1,
  );

  /// Deep session for Focus 10 (30 minutes)
  static const focus10Deep = Session(
    id: 'focus10-session-2',
    titleKey: 'session_focus10_deep_title',
    focusLevel: FocusLevel.focus10,
    duration: Duration(minutes: 30),
    binauralConfig: BinauralConfig.focus10,
    instructionKey: 'session_focus10_deep_instruction',
    order: 2,
  );

  // ============================================================
  // Focus 12 Sessions
  // ============================================================

  /// Introduction session for Focus 12 (25 minutes)
  static const focus12Intro = Session(
    id: 'focus12-session-1',
    titleKey: 'session_focus12_intro_title',
    focusLevel: FocusLevel.focus12,
    duration: Duration(minutes: 25),
    binauralConfig: BinauralConfig.focus12,
    instructionKey: 'session_focus12_intro_instruction',
    order: 1,
  );

  /// Exploration session for Focus 12 (30 minutes)
  static const focus12Exploration = Session(
    id: 'focus12-session-2',
    titleKey: 'session_focus12_exploration_title',
    focusLevel: FocusLevel.focus12,
    duration: Duration(minutes: 30),
    binauralConfig: BinauralConfig.focus12,
    instructionKey: 'session_focus12_exploration_instruction',
    order: 2,
  );

  // ============================================================
  // Static Accessors
  // ============================================================

  /// All sessions
  static const List<Session> all = [
    // Focus 3
    focus3Intro,
    focus3Practice,
    // Focus 10
    focus10Intro,
    focus10Deep,
    // Focus 12
    focus12Intro,
    focus12Exploration,
  ];

  /// Get all sessions for a specific Focus level, ordered.
  static List<Session> getForLevel(FocusLevel level) {
    return all
        .where((session) => session.focusLevel == level)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }
}
