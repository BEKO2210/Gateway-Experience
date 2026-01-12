import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/models/models.dart';

/// Service for tracking user progress through Focus levels.
///
/// Manages completion state for theory modules and sessions,
/// determines which levels are unlocked, and persists state locally.
class ProgressionService {
  static const _completedModulesKey = 'completed_modules';
  static const _completedSessionsKey = 'completed_sessions';

  SharedPreferences? _prefs;

  /// IDs of completed theory modules
  final Set<String> _completedModules = {};

  /// IDs of completed sessions
  final Set<String> _completedSessions = {};

  /// Stream controller for reactive unlock state updates
  final _unlockedLevelsController =
      StreamController<Set<FocusLevel>>.broadcast();

  /// Stream of currently unlocked Focus levels
  Stream<Set<FocusLevel>> get unlockedLevels => _unlockedLevelsController.stream;

  /// Initialize the service by loading persisted state.
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    _loadState();
    _notifyUnlockedLevels();
  }

  void _loadState() {
    final modules = _prefs?.getStringList(_completedModulesKey) ?? [];
    final sessions = _prefs?.getStringList(_completedSessionsKey) ?? [];
    _completedModules.addAll(modules);
    _completedSessions.addAll(sessions);
  }

  Future<void> _saveState() async {
    await _prefs?.setStringList(_completedModulesKey, _completedModules.toList());
    await _prefs?.setStringList(_completedSessionsKey, _completedSessions.toList());
  }

  void _notifyUnlockedLevels() {
    final unlocked = <FocusLevel>{};
    for (final level in FocusLevel.values) {
      if (isLevelUnlocked(level)) {
        unlocked.add(level);
      }
    }
    _unlockedLevelsController.add(unlocked);
  }

  /// Check if a Focus level is unlocked.
  ///
  /// Focus 3 is always unlocked.
  /// Focus 10 requires all Focus 3 theory modules + at least 1 session completed.
  /// Focus 12 requires all Focus 10 theory modules + at least 1 session completed.
  bool isLevelUnlocked(FocusLevel level) {
    switch (level) {
      case FocusLevel.focus3:
        // Focus 3 is always unlocked
        return true;
      case FocusLevel.focus10:
        // Requires Focus 3 completion
        return _isPreviousLevelComplete(FocusLevel.focus3);
      case FocusLevel.focus12:
        // Requires Focus 10 completion
        return _isPreviousLevelComplete(FocusLevel.focus10);
    }
  }

  /// Check if a level is complete (all theory + at least 1 session).
  bool _isPreviousLevelComplete(FocusLevel level) {
    final modules = TheoryModule.getForLevel(level);
    final sessions = Session.getForLevel(level);

    // All theory modules must be completed
    final allModulesComplete = modules.every(
      (module) => _completedModules.contains(module.id),
    );

    // At least one session must be completed
    final anySessionComplete = sessions.any(
      (session) => _completedSessions.contains(session.id),
    );

    return allModulesComplete && anySessionComplete;
  }

  /// Mark a theory module as completed.
  Future<void> completeTheoryModule(String moduleId) async {
    if (_completedModules.add(moduleId)) {
      await _saveState();
      _notifyUnlockedLevels();
    }
  }

  /// Mark a session as completed.
  Future<void> completeSession(String sessionId) async {
    if (_completedSessions.add(sessionId)) {
      await _saveState();
      _notifyUnlockedLevels();
    }
  }

  /// Check if a theory module is completed.
  bool isTheoryModuleCompleted(String moduleId) {
    return _completedModules.contains(moduleId);
  }

  /// Check if a session is completed.
  bool isSessionCompleted(String sessionId) {
    return _completedSessions.contains(sessionId);
  }

  /// Get progress for a Focus level (0.0 to 1.0).
  ///
  /// Progress is calculated as completed items / total items
  /// (theory modules + sessions for the level).
  double getLevelProgress(FocusLevel level) {
    final modules = TheoryModule.getForLevel(level);
    final sessions = Session.getForLevel(level);

    final totalItems = modules.length + sessions.length;
    if (totalItems == 0) return 0.0;

    final completedModulesCount =
        modules.where((m) => _completedModules.contains(m.id)).length;
    final completedSessionsCount =
        sessions.where((s) => _completedSessions.contains(s.id)).length;

    return (completedModulesCount + completedSessionsCount) / totalItems;
  }

  /// Dispose of resources.
  void dispose() {
    _unlockedLevelsController.close();
  }
}
