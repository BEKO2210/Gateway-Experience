import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/models/models.dart';
import '../../../../main.dart' show audioHandler, progressionService;
import '../../../../shared/services/headphone_service.dart';
import '../../../../shared/widgets/headphone_warning.dart';

/// Screen for an audio meditation session with binaural beats.
/// Displays timer, playback controls, and session instructions.
class SessionScreen extends StatefulWidget {
  final String levelId;
  final String sessionId;

  const SessionScreen({
    super.key,
    required this.levelId,
    required this.sessionId,
  });

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  late HeadphoneService _headphoneService;
  Timer? _timer;
  late Duration _remainingTime;
  bool _isPlaying = false;

  Session? get _session {
    return Session.all.cast<Session?>().firstWhere(
          (s) => s?.id == widget.sessionId,
          orElse: () => null,
        );
  }

  @override
  void initState() {
    super.initState();
    _headphoneService = HeadphoneService();
    _headphoneService.startListening();

    final session = _session;
    if (session != null) {
      _remainingTime = session.duration;
    } else {
      _remainingTime = const Duration(minutes: 15);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _headphoneService.dispose();
    // Stop audio when leaving the screen
    if (_isPlaying) {
      audioHandler.stop();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime.inSeconds > 0) {
        setState(() {
          _remainingTime = _remainingTime - const Duration(seconds: 1);
        });
      } else {
        _onSessionComplete();
      }
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _togglePlayPause() async {
    final session = _session;
    if (session == null) return;

    if (_isPlaying) {
      // Pause
      await audioHandler.pause();
      _pauseTimer();
    } else {
      // Play
      final title = _getLocalizedTitle(AppLocalizations.of(context)!, session.titleKey);
      await audioHandler.startSession(session.binauralConfig, title: title);
      _startTimer();
    }

    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  Future<void> _onSessionComplete() async {
    _timer?.cancel();
    await audioHandler.stop();

    final session = _session;
    if (session != null) {
      await progressionService.completeSession(session.id);
    }

    setState(() {
      _isPlaying = false;
    });

    if (mounted) {
      _showCompletionDialog();
    }
  }

  void _showCompletionDialog() {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(l10n.sessionComplete),
        content: Text(l10n.sessionCompleteMessage),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetSession();
            },
            child: Text(l10n.repeatSession),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/sessions/${widget.levelId}');
            },
            child: Text(l10n.returnToSessions),
          ),
        ],
      ),
    );
  }

  void _resetSession() {
    final session = _session;
    if (session != null) {
      setState(() {
        _remainingTime = session.duration;
      });
    }
  }

  Future<void> _showStopConfirmDialog() async {
    final l10n = AppLocalizations.of(context)!;

    final shouldStop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.stopSession),
        content: Text(l10n.stopSessionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.continueSession),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.stopSession),
          ),
        ],
      ),
    );

    if (shouldStop == true) {
      _timer?.cancel();
      await audioHandler.stop();
      if (mounted) {
        context.go('/sessions/${widget.levelId}');
      }
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  String _getLocalizedTitle(AppLocalizations l10n, String key) {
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

  String _getLocalizedInstruction(AppLocalizations l10n, String key) {
    switch (key) {
      case 'session_focus3_intro_instruction':
        return l10n.sessionFocus3IntroInstruction;
      case 'session_focus3_practice_instruction':
        return l10n.sessionFocus3PracticeInstruction;
      case 'session_focus10_intro_instruction':
        return l10n.sessionFocus10IntroInstruction;
      case 'session_focus10_deep_instruction':
        return l10n.sessionFocus10DeepInstruction;
      case 'session_focus12_intro_instruction':
        return l10n.sessionFocus12IntroInstruction;
      case 'session_focus12_exploration_instruction':
        return l10n.sessionFocus12ExplorationInstruction;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final session = _session;

    if (session == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.sessionTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/sessions/${widget.levelId}'),
          ),
        ),
        body: const Center(child: Text('Session not found')),
      );
    }

    final title = _getLocalizedTitle(l10n, session.titleKey);
    final instruction = _getLocalizedInstruction(l10n, session.instructionKey);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_isPlaying) {
              _showStopConfirmDialog();
            } else {
              context.go('/sessions/${widget.levelId}');
            }
          },
        ),
        actions: [
          if (_isPlaying)
            IconButton(
              icon: const Icon(Icons.stop),
              onPressed: _showStopConfirmDialog,
              tooltip: l10n.stopSession,
            ),
        ],
      ),
      body: Column(
        children: [
          // Headphone warning
          HeadphoneWarning(headphoneService: _headphoneService),

          // Main content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  // Timer display
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context)
                          .colorScheme
                          .primaryContainer
                          .withValues(alpha: 0.3),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primary,
                        width: 4,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _formatDuration(_remainingTime),
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _isPlaying ? l10n.sessionPlaying : l10n.sessionPaused,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.7),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 48),

                  // Play/Pause button
                  FilledButton.icon(
                    onPressed: _togglePlayPause,
                    icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                    label: Text(_isPlaying ? l10n.sessionPaused : l10n.startSession),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),

                  const SizedBox(height: 48),

                  // Instructions
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Instructions',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            instruction,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
