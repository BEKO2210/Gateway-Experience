import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// Home screen - main entry point of the Gateway Experience app.
/// Displays welcome message, app info, and Focus Level cards.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              // App Title
              Text(
                l10n.appTitle,
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Subtitle
              Text(
                l10n.homeSubtitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Description
              Text(
                l10n.homeWelcome,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              // Choose Level Header
              Text(
                l10n.homeChooseLevel,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              // Available Focus Levels
              _FocusLevelCard(
                title: l10n.focusLevel3,
                description: l10n.focusLevel3Desc,
                isAvailable: true,
                onTap: () => context.go('/focus-levels'),
              ),
              const SizedBox(height: 12),
              _FocusLevelCard(
                title: l10n.focusLevel10,
                description: l10n.focusLevel10Desc,
                isAvailable: true,
                onTap: () => context.go('/focus-levels'),
              ),
              const SizedBox(height: 12),
              _FocusLevelCard(
                title: l10n.focusLevel12,
                description: l10n.focusLevel12Desc,
                isAvailable: true,
                onTap: () => context.go('/focus-levels'),
              ),
              const SizedBox(height: 12),
              // Coming Soon Levels
              _FocusLevelCard(
                title: l10n.focusLevel15,
                description: l10n.focusLevel15Desc,
                isAvailable: false,
                comingSoonText: l10n.comingSoon,
              ),
              const SizedBox(height: 12),
              _FocusLevelCard(
                title: l10n.focusLevel21,
                description: l10n.focusLevel21Desc,
                isAvailable: false,
                comingSoonText: l10n.comingSoon,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _FocusLevelCard extends StatelessWidget {
  const _FocusLevelCard({
    required this.title,
    required this.description,
    required this.isAvailable,
    this.onTap,
    this.comingSoonText,
  });

  final String title;
  final String description;
  final bool isAvailable;
  final VoidCallback? onTap;
  final String? comingSoonText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = isAvailable
        ? theme.colorScheme.primaryContainer
        : theme.colorScheme.surfaceContainerHighest;
    final textColor = isAvailable
        ? theme.colorScheme.onPrimaryContainer
        : theme.colorScheme.onSurface.withValues(alpha: 0.5);

    return Card(
      elevation: isAvailable ? 2 : 0,
      color: cardColor,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isAvailable ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: textColor.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              if (isAvailable)
                Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: textColor,
                )
              else if (comingSoonText != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outline.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    comingSoonText!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.outline,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
