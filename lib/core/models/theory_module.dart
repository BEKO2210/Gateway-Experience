import 'focus_level.dart';

/// Represents a theory module within a Focus level.
///
/// Each module contains educational content about Gateway Experience techniques.
class TheoryModule {
  /// Unique identifier (e.g., "focus3-intro", "focus3-energy-box")
  final String id;

  /// Localization key for the module title
  final String titleKey;

  /// Localization key for the module content (markdown)
  final String contentKey;

  /// The Focus level this module belongs to
  final FocusLevel focusLevel;

  /// Display order within the level (1-based)
  final int order;

  /// Optional path to illustration asset
  final String? imageAsset;

  const TheoryModule({
    required this.id,
    required this.titleKey,
    required this.contentKey,
    required this.focusLevel,
    required this.order,
    this.imageAsset,
  });

  // ============================================================
  // Focus 3 Modules: Introduction to Hemi-Sync
  // ============================================================

  /// Introduction to Hemi-Sync and brainwave synchronization
  static const focus3Intro = TheoryModule(
    id: 'focus3-intro',
    titleKey: 'theory_focus3_intro_title',
    contentKey: 'theory_focus3_intro_content',
    focusLevel: FocusLevel.focus3,
    order: 1,
  );

  /// Energy Conversion Box visualization technique
  static const focus3EnergyBox = TheoryModule(
    id: 'focus3-energy-box',
    titleKey: 'theory_focus3_energy_box_title',
    contentKey: 'theory_focus3_energy_box_content',
    focusLevel: FocusLevel.focus3,
    order: 2,
  );

  /// Resonant Tuning breathing and humming technique
  static const focus3ResonantTuning = TheoryModule(
    id: 'focus3-resonant-tuning',
    titleKey: 'theory_focus3_resonant_tuning_title',
    contentKey: 'theory_focus3_resonant_tuning_content',
    focusLevel: FocusLevel.focus3,
    order: 3,
  );

  /// Gateway Affirmation for intention setting
  static const focus3Affirmation = TheoryModule(
    id: 'focus3-affirmation',
    titleKey: 'theory_focus3_affirmation_title',
    contentKey: 'theory_focus3_affirmation_content',
    focusLevel: FocusLevel.focus3,
    order: 4,
  );

  // ============================================================
  // Focus 10 Modules: Mind Awake, Body Asleep
  // ============================================================

  /// Understanding the Focus 10 state
  static const focus10Intro = TheoryModule(
    id: 'focus10-intro',
    titleKey: 'theory_focus10_intro_title',
    contentKey: 'theory_focus10_intro_content',
    focusLevel: FocusLevel.focus10,
    order: 1,
  );

  /// Progressive physical relaxation technique
  static const focus10Relaxation = TheoryModule(
    id: 'focus10-relaxation',
    titleKey: 'theory_focus10_relaxation_title',
    contentKey: 'theory_focus10_relaxation_content',
    focusLevel: FocusLevel.focus10,
    order: 2,
  );

  /// Energy Balloon visualization for protection
  static const focus10EnergyBalloon = TheoryModule(
    id: 'focus10-energy-balloon',
    titleKey: 'theory_focus10_energy_balloon_title',
    contentKey: 'theory_focus10_energy_balloon_content',
    focusLevel: FocusLevel.focus10,
    order: 3,
  );

  // ============================================================
  // Focus 12 Modules: Expanded Awareness
  // ============================================================

  /// Understanding expanded awareness state
  static const focus12Intro = TheoryModule(
    id: 'focus12-intro',
    titleKey: 'theory_focus12_intro_title',
    contentKey: 'theory_focus12_intro_content',
    focusLevel: FocusLevel.focus12,
    order: 1,
  );

  /// Problem Solving technique in expanded state
  static const focus12ProblemSolving = TheoryModule(
    id: 'focus12-problem-solving',
    titleKey: 'theory_focus12_problem_solving_title',
    contentKey: 'theory_focus12_problem_solving_content',
    focusLevel: FocusLevel.focus12,
    order: 2,
  );

  /// Patterning for goal manifestation
  static const focus12Patterning = TheoryModule(
    id: 'focus12-patterning',
    titleKey: 'theory_focus12_patterning_title',
    contentKey: 'theory_focus12_patterning_content',
    focusLevel: FocusLevel.focus12,
    order: 3,
  );

  /// Color Breathing for energy work
  static const focus12ColorBreathing = TheoryModule(
    id: 'focus12-color-breathing',
    titleKey: 'theory_focus12_color_breathing_title',
    contentKey: 'theory_focus12_color_breathing_content',
    focusLevel: FocusLevel.focus12,
    order: 4,
  );

  /// Energy Bar Tool for focused intention
  static const focus12EnergyBar = TheoryModule(
    id: 'focus12-energy-bar',
    titleKey: 'theory_focus12_energy_bar_title',
    contentKey: 'theory_focus12_energy_bar_content',
    focusLevel: FocusLevel.focus12,
    order: 5,
  );

  // ============================================================
  // Static Accessors
  // ============================================================

  /// All theory modules
  static const List<TheoryModule> all = [
    // Focus 3
    focus3Intro,
    focus3EnergyBox,
    focus3ResonantTuning,
    focus3Affirmation,
    // Focus 10
    focus10Intro,
    focus10Relaxation,
    focus10EnergyBalloon,
    // Focus 12
    focus12Intro,
    focus12ProblemSolving,
    focus12Patterning,
    focus12ColorBreathing,
    focus12EnergyBar,
  ];

  /// Get all theory modules for a specific Focus level, ordered.
  static List<TheoryModule> getForLevel(FocusLevel level) {
    return all
        .where((module) => module.focusLevel == level)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }
}
