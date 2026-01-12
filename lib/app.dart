import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

/// Main application widget for Gateway Experience.
/// Uses go_router for declarative navigation.
class GatewayExperienceApp extends StatelessWidget {
  const GatewayExperienceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Gateway Experience',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,
    );
  }
}
