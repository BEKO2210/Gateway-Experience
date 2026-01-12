// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Gateway Experience';

  @override
  String get homeWelcome => 'Begin Your Journey';

  @override
  String get homeStartButton => 'Start Training';

  @override
  String get focusLevelTitle => 'Focus Levels';

  @override
  String get focusLevel3 => 'Focus 3';

  @override
  String get focusLevel3Desc => 'Introduction to Hemi-Sync';

  @override
  String get focusLevel10 => 'Focus 10';

  @override
  String get focusLevel10Desc => 'Mind awake, body asleep';

  @override
  String get focusLevel12 => 'Focus 12';

  @override
  String get focusLevel12Desc => 'Expanded awareness';

  @override
  String get theoryTitle => 'Theory';

  @override
  String theoryFor(String levelId) {
    return 'Theory for Focus $levelId';
  }

  @override
  String get sessionTitle => 'Session';

  @override
  String sessionFor(String sessionId) {
    return 'Session $sessionId';
  }

  @override
  String get locked => 'Locked';

  @override
  String get unlocked => 'Unlocked';

  @override
  String get back => 'Back';

  @override
  String get startSession => 'Start Session';

  @override
  String get placeholderTheory => 'Placeholder for theory content';

  @override
  String get placeholderSession => 'Placeholder for session content';

  @override
  String get headphonesRequired =>
      'Headphones required for binaural beats to work';

  @override
  String get sessionPlaying => 'Playing';

  @override
  String get sessionPaused => 'Paused';

  @override
  String get levelLockedMessage => 'Complete the previous level to unlock';
}
