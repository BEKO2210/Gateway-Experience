import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';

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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _FocusLevelCard(
            level: 3,
            title: l10n.focusLevel3,
            description: l10n.focusLevel3Desc,
            isUnlocked: true,
            onTap: () => context.go('/theory/3'),
          ),
          const SizedBox(height: 16),
          _FocusLevelCard(
            level: 10,
            title: l10n.focusLevel10,
            description: l10n.focusLevel10Desc,
            isUnlocked: false,
            onTap: () => context.go('/theory/10'),
          ),
          const SizedBox(height: 16),
          _FocusLevelCard(
            level: 12,
            title: l10n.focusLevel12,
            description: l10n.focusLevel12Desc,
            isUnlocked: false,
            onTap: () => context.go('/theory/12'),
          ),
        ],
      ),
    );
  }
}

class _FocusLevelCard extends StatelessWidget {
  final int level;
  final String title;
  final String description;
  final bool isUnlocked;
  final VoidCallback onTap;

  const _FocusLevelCard({
    required this.level,
    required this.title,
    required this.description,
    required this.isUnlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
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
                    '$level',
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
                            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                    ),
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
