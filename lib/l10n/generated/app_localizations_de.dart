// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Gateway Experience';

  @override
  String get homeWelcome => 'Beginne deine Reise';

  @override
  String get homeStartButton => 'Training starten';

  @override
  String get focusLevelTitle => 'Focus-Level';

  @override
  String get focusLevel3 => 'Focus 3';

  @override
  String get focusLevel3Desc => 'Einführung in Hemi-Sync';

  @override
  String get focusLevel10 => 'Focus 10';

  @override
  String get focusLevel10Desc => 'Geist wach, Körper schläft';

  @override
  String get focusLevel12 => 'Focus 12';

  @override
  String get focusLevel12Desc => 'Erweiterte Wahrnehmung';

  @override
  String get theoryTitle => 'Theorie';

  @override
  String theoryFor(String levelId) {
    return 'Theorie für Focus $levelId';
  }

  @override
  String get sessionTitle => 'Session';

  @override
  String sessionFor(String sessionId) {
    return 'Session $sessionId';
  }

  @override
  String get locked => 'Gesperrt';

  @override
  String get unlocked => 'Freigeschaltet';

  @override
  String get back => 'Zurück';

  @override
  String get startSession => 'Session starten';

  @override
  String get placeholderTheory => 'Platzhalter für Theorieinhalte';

  @override
  String get placeholderSession => 'Platzhalter für Sessioninhalte';

  @override
  String get headphonesRequired => 'Kopfhörer erforderlich für binaurale Beats';

  @override
  String get sessionPlaying => 'Wiedergabe';

  @override
  String get sessionPaused => 'Pausiert';

  @override
  String get levelLockedMessage =>
      'Schließe das vorherige Level ab, um freizuschalten';
}
