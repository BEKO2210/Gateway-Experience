import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/models/models.dart';
import '../../../../main.dart' show progressionService;

/// Screen for displaying the content of a single theory module.
/// Marks the module as complete when viewed.
class TheoryModuleScreen extends StatefulWidget {
  final String levelId;
  final String moduleId;

  const TheoryModuleScreen({
    super.key,
    required this.levelId,
    required this.moduleId,
  });

  @override
  State<TheoryModuleScreen> createState() => _TheoryModuleScreenState();
}

class _TheoryModuleScreenState extends State<TheoryModuleScreen> {
  TheoryModule? _module;

  @override
  void initState() {
    super.initState();
    _loadModule();
  }

  void _loadModule() {
    // Find the module by ID
    _module = TheoryModule.all.cast<TheoryModule?>().firstWhere(
          (m) => m?.id == widget.moduleId,
          orElse: () => null,
        );

    // Mark as complete when viewed
    if (_module != null) {
      progressionService.completeTheoryModule(widget.moduleId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_module == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.theoryTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/theory/${widget.levelId}'),
          ),
        ),
        body: const Center(child: Text('Module not found')),
      );
    }

    final title = _getLocalizedTitle(l10n, _module!.titleKey);
    final content = _getLocalizedContent(l10n, _module!.contentKey);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/theory/${widget.levelId}'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Module header with number
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${l10n.theoryTitle} ${_module!.order}',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
              ),
            ),
            const SizedBox(height: 16),
            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            // Content
            Text(
              content,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                  ),
            ),
            const SizedBox(height: 32),
            // Completion indicator
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.moduleComplete,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Continue button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.go('/theory/${widget.levelId}'),
                child: Text(l10n.continueReading),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper to get localized title by key
  String _getLocalizedTitle(AppLocalizations l10n, String key) {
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

  /// Helper to get localized content by key
  String _getLocalizedContent(AppLocalizations l10n, String key) {
    switch (key) {
      case 'theory_focus3_intro_content':
        return l10n.theoryFocus3IntroContent;
      case 'theory_focus3_energy_box_content':
        return l10n.theoryFocus3EnergyBoxContent;
      case 'theory_focus3_resonant_tuning_content':
        return l10n.theoryFocus3ResonantTuningContent;
      case 'theory_focus3_affirmation_content':
        return l10n.theoryFocus3AffirmationContent;
      case 'theory_focus10_intro_content':
        return l10n.theoryFocus10IntroContent;
      case 'theory_focus10_relaxation_content':
        return l10n.theoryFocus10RelaxationContent;
      case 'theory_focus10_energy_balloon_content':
        return l10n.theoryFocus10EnergyBalloonContent;
      case 'theory_focus12_intro_content':
        return l10n.theoryFocus12IntroContent;
      case 'theory_focus12_problem_solving_content':
        return l10n.theoryFocus12ProblemSolvingContent;
      case 'theory_focus12_patterning_content':
        return l10n.theoryFocus12PatterningContent;
      case 'theory_focus12_color_breathing_content':
        return l10n.theoryFocus12ColorBreathingContent;
      case 'theory_focus12_energy_bar_content':
        return l10n.theoryFocus12EnergyBarContent;
      default:
        return key;
    }
  }
}
