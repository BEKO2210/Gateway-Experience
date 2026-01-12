import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/models/models.dart';
import '../../../../main.dart' show progressionService;

/// Screen displaying a list of available sessions for a Focus level.
class SessionListScreen extends StatelessWidget {
  final String levelId;

  const SessionListScreen({
    super.key,
    required this.levelId,
  });

  FocusLevel? _getFocusLevel() {
    final levelNum = int.tryParse(levelId);
    if (levelNum == null) return null;
    return FocusLevel.values.cast<FocusLevel?>().firstWhere(
          (level) => level?.levelNumber == levelNum,
          orElse: () => null,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final focusLevel = _getFocusLevel();

    if (focusLevel == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.sessionsTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/theory/$levelId'),
          ),
        ),
        body: const Center(child: Text('Invalid level')),
      );
    }

    final sessions = Session.getForLevel(focusLevel);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sessionsTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/theory/$levelId'),
        ),
      ),
      body: Column(
        children: [
          // Progress header
          _ProgressHeader(focusLevel: focusLevel, sessions: sessions),
          // Session list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SessionCard(
                    session: session,
                    levelId: levelId,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  final FocusLevel focusLevel;
  final List<Session> sessions;

  const _ProgressHeader({
    required this.focusLevel,
    required this.sessions,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final completedCount = sessions
        .where((s) => progressionService.isSessionCompleted(s.id))
        .length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Row(
        children: [
          Icon(
            Icons.headphones,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.theoryProgress(
                      completedCount.toString(), sessions.length.toString()),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: sessions.isEmpty ? 0 : completedCount / sessions.length,
                    minHeight: 6,
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.2),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final Session session;
  final String levelId;

  const _SessionCard({
    required this.session,
    required this.levelId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isCompleted = progressionService.isSessionCompleted(session.id);

    // Get localized title using the titleKey
    final title = _getLocalizedString(l10n, session.titleKey);
    final durationMinutes = session.duration.inMinutes;

    return Card(
      child: InkWell(
        onTap: () => context.go('/session/$levelId/${session.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Session number
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: isCompleted
                      ? Icon(
                          Icons.check,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 20,
                        )
                      : Text(
                          '${session.order}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                ),
              ),
              const SizedBox(width: 16),
              // Session info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.timer_outlined,
                          size: 16,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.6),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.sessionDuration(durationMinutes.toString()),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.6),
                              ),
                        ),
                        if (isCompleted) ...[
                          const SizedBox(width: 12),
                          Text(
                            l10n.moduleComplete,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              // Arrow
              Icon(
                Icons.chevron_right,
                color:
                    Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper to get localized string by key
  String _getLocalizedString(AppLocalizations l10n, String key) {
    switch (key) {
      case 'session_focus3_intro_title':
        return l10n.sessionFocus3IntroTitle;
      case 'session_focus3_practice_title':
        return l10n.sessionFocus3PracticeTitle;
      case 'session_focus10_intro_title':
        return l10n.sessionFocus10IntroTitle;
      case 'session_focus10_deep_title':
        return l10n.sessionFocus10DeepTitle;
      case 'session_focus12_intro_title':
        return l10n.sessionFocus12IntroTitle;
      case 'session_focus12_exploration_title':
        return l10n.sessionFocus12ExplorationTitle;
      default:
        return key;
    }
  }
}
