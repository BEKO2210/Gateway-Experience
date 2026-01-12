import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/models/models.dart';
import '../../../../main.dart' show progressionService;

/// Screen for displaying theory modules for a specific Focus level.
/// Shows a list of modules with completion state and navigation to detail.
class TheoryScreen extends StatelessWidget {
  final String levelId;

  const TheoryScreen({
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
          title: Text(l10n.theoryTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/focus-levels'),
          ),
        ),
        body: const Center(child: Text('Invalid level')),
      );
    }

    final modules = TheoryModule.getForLevel(focusLevel);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.theoryFor(levelId)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/focus-levels'),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          _ProgressHeader(focusLevel: focusLevel, modules: modules),
          // Module list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: modules.length,
              itemBuilder: (context, index) {
                final module = modules[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _TheoryModuleCard(
                    module: module,
                    levelId: levelId,
                  ),
                );
              },
            ),
          ),
          // Start Sessions button
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: () => context.go('/sessions/$levelId'),
              icon: const Icon(Icons.headphones),
              label: Text(l10n.startSession),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  final FocusLevel focusLevel;
  final List<TheoryModule> modules;

  const _ProgressHeader({
    required this.focusLevel,
    required this.modules,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final completedCount = modules
        .where((m) => progressionService.isTheoryModuleCompleted(m.id))
        .length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Row(
        children: [
          Icon(
            Icons.menu_book,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.theoryProgress(completedCount.toString(), modules.length.toString()),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: modules.isEmpty ? 0 : completedCount / modules.length,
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

class _TheoryModuleCard extends StatelessWidget {
  final TheoryModule module;
  final String levelId;

  const _TheoryModuleCard({
    required this.module,
    required this.levelId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isCompleted = progressionService.isTheoryModuleCompleted(module.id);

    // Get localized title using the titleKey
    final title = _getLocalizedString(l10n, module.titleKey);

    return Card(
      child: InkWell(
        onTap: () => context.go('/theory/$levelId/module/${module.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Module number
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
                          '${module.order}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                ),
              ),
              const SizedBox(width: 16),
              // Module info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (isCompleted) ...[
                      const SizedBox(height: 4),
                      Text(
                        l10n.moduleComplete,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              // Arrow
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper to get localized string by key
  String _getLocalizedString(AppLocalizations l10n, String key) {
    // Map titleKey to actual localized string
    switch (key) {
      case 'theory_focus3_intro_title':
        return l10n.theoryFocus3IntroTitle;
      case 'theory_focus3_energy_box_title':
        return l10n.theoryFocus3EnergyBoxTitle;
      case 'theory_focus3_resonant_tuning_title':
        return l10n.theoryFocus3ResonantTuningTitle;
      case 'theory_focus3_affirmation_title':
        return l10n.theoryFocus3AffirmationTitle;
      case 'theory_focus10_intro_title':
        return l10n.theoryFocus10IntroTitle;
      case 'theory_focus10_relaxation_title':
        return l10n.theoryFocus10RelaxationTitle;
      case 'theory_focus10_energy_balloon_title':
        return l10n.theoryFocus10EnergyBalloonTitle;
      case 'theory_focus12_intro_title':
        return l10n.theoryFocus12IntroTitle;
      case 'theory_focus12_problem_solving_title':
        return l10n.theoryFocus12ProblemSolvingTitle;
      case 'theory_focus12_patterning_title':
        return l10n.theoryFocus12PatterningTitle;
      case 'theory_focus12_color_breathing_title':
        return l10n.theoryFocus12ColorBreathingTitle;
      case 'theory_focus12_energy_bar_title':
        return l10n.theoryFocus12EnergyBarTitle;
      default:
        return key;
    }
  }
}
