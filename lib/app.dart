import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'l10n/generated/app_localizations.dart';

/// Main application widget for Gateway Experience.
/// Uses go_router for declarative navigation.
/// Supports German (default) and English locales.
class GatewayExperienceApp extends StatelessWidget {
  const GatewayExperienceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Gateway Experience',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('de'), // Default to German
    );
  }
}
