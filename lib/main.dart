import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';
import 'app.dart';
import 'core/audio/audio.dart';

late BinauralAudioHandler audioHandler;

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

  runApp(const GatewayExperienceApp());
}
