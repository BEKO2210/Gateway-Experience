import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/models/models.dart';
import '../../../../main.dart' show progressionService;

/// Screen for selecting Focus levels (3, 10, 12).
/// Displays cards for each level with navigation to theory.
class FocusLevelScreen extends StatelessWidget {
  const FocusLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.focusLevelTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: StreamBuilder<Set<FocusLevel>>(
        stream: progressionService.unlockedLevels,
        initialData: {FocusLevel.focus3}, // Focus 3 always unlocked
        builder: (context, snapshot) {
          final unlockedLevels = snapshot.data ?? {FocusLevel.focus3};

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Available Focus Levels
              _FocusLevelCard(
                focusLevel: FocusLevel.focus3,
                title: l10n.focusLevel3,
                description: l10n.focusLevel3Desc,
                isUnlocked: unlockedLevels.contains(FocusLevel.focus3),
              ),
              const SizedBox(height: 16),
              _FocusLevelCard(
                focusLevel: FocusLevel.focus10,
                title: l10n.focusLevel10,
                description: l10n.focusLevel10Desc,
                isUnlocked: unlockedLevels.contains(FocusLevel.focus10),
              ),
              const SizedBox(height: 16),
              _FocusLevelCard(
                focusLevel: FocusLevel.focus12,
                title: l10n.focusLevel12,
                description: l10n.focusLevel12Desc,
                isUnlocked: unlockedLevels.contains(FocusLevel.focus12),
              ),
              const SizedBox(height: 16),
              // Coming Soon Focus Levels
              _ComingSoonCard(
                levelNumber: 15,
                title: l10n.focusLevel15,
                description: l10n.focusLevel15Desc,
                comingSoonText: l10n.comingSoon,
              ),
              const SizedBox(height: 16),
              _ComingSoonCard(
                levelNumber: 21,
                title: l10n.focusLevel21,
                description: l10n.focusLevel21Desc,
                comingSoonText: l10n.comingSoon,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FocusLevelCard extends StatelessWidget {
  final FocusLevel focusLevel;
  final String title;
  final String description;
  final bool isUnlocked;

  const _FocusLevelCard({
    required this.focusLevel,
    required this.title,
    required this.description,
    required this.isUnlocked,
  });

  void _handleTap(BuildContext context) {
    if (isUnlocked) {
      context.go('/theory/${focusLevel.levelNumber}');
    } else {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.levelLockedMessage),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => _handleTap(context),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    '${focusLevel.levelNumber}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.7),
                          ),
                    ),
                    if (isUnlocked) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: progressionService.getLevelProgress(focusLevel),
                          minHeight: 4,
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .primaryContainer
                              .withValues(alpha: 0.3),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                isUnlocked ? Icons.lock_open : Icons.lock,
                color: isUnlocked
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComingSoonCard extends StatelessWidget {
  final int levelNumber;
  final String title;
  final String description;
  final String comingSoonText;

  const _ComingSoonCard({
    required this.levelNumber,
    required this.title,
    required this.description,
    required this.comingSoonText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  '$levelNumber',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                comingSoonText,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.outline,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
