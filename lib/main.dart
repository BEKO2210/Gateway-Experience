import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';
import 'app.dart';
import 'core/audio/audio.dart';
import 'shared/services/progression_service.dart';

late BinauralAudioHandler audioHandler;
late ProgressionService progressionService;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize audio service for background playback
  final playerService = AudioPlayerService();
  await playerService.init();

  audioHandler = await AudioService.init(
    builder: () => BinauralAudioHandler(playerService),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.gateway.experience.audio',
      androidNotificationChannelName: 'Gateway Experience',
      androidNotificationOngoing: false,
      androidStopForegroundOnPause: true,
    ),
  );

  // Initialize progression service for tracking user progress
  progressionService = ProgressionService();
  await progressionService.initialize();

  runApp(const GatewayExperienceApp());
}
