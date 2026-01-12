import 'package:go_router/go_router.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/focus_level/presentation/screens/focus_level_screen.dart';
import '../../features/theory/presentation/screens/theory_screen.dart';
import '../../features/theory/presentation/screens/theory_module_screen.dart';
import '../../features/session/presentation/screens/session_screen.dart';
import '../../features/session/presentation/screens/session_list_screen.dart';

/// Application router configuration using go_router.
/// Defines all routes for the Gateway Experience app.
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/focus-levels',
      builder: (context, state) => const FocusLevelScreen(),
    ),
    GoRoute(
      path: '/theory/:levelId',
      builder: (context, state) {
        final levelId = state.pathParameters['levelId']!;
        return TheoryScreen(levelId: levelId);
      },
    ),
    GoRoute(
      path: '/theory/:levelId/module/:moduleId',
      builder: (context, state) {
        final levelId = state.pathParameters['levelId']!;
        final moduleId = state.pathParameters['moduleId']!;
        return TheoryModuleScreen(levelId: levelId, moduleId: moduleId);
      },
    ),
    GoRoute(
      path: '/sessions/:levelId',
      builder: (context, state) {
        final levelId = state.pathParameters['levelId']!;
        return SessionListScreen(levelId: levelId);
      },
    ),
    GoRoute(
      path: '/session/:levelId/:sessionId',
      builder: (context, state) {
        final levelId = state.pathParameters['levelId']!;
        final sessionId = state.pathParameters['sessionId']!;
        return SessionScreen(levelId: levelId, sessionId: sessionId);
      },
    ),
  ],
);
