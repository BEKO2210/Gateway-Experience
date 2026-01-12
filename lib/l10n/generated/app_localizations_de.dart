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

  @override
  String theoryProgress(String completed, String total) {
    return '$completed von $total abgeschlossen';
  }

  @override
  String get moduleComplete => 'Abgeschlossen';

  @override
  String get continueReading => 'Weiter';

  @override
  String get theoryFocus3IntroTitle => 'Einführung in Hemi-Sync';

  @override
  String get theoryFocus3IntroContent =>
      'Willkommen bei der Gateway Experience. Dieses Programm nutzt eine revolutionäre Audio-Technologie namens Hemi-Sync (Hemisphärische Synchronisation), um dir den Zugang zu veränderten Bewusstseinszuständen zu ermöglichen.\n\nHemi-Sync funktioniert durch binaurale Beats - wenn leicht unterschiedliche Frequenzen in jedem Ohr abgespielt werden, nimmt dein Gehirn eine dritte Frequenz wahr, die der Differenz entspricht. Wenn zum Beispiel 200 Hz im linken Ohr und 210 Hz im rechten Ohr abgespielt werden, nimmt dein Gehirn einen 10-Hz-Ton wahr, der dem Alpha-Gehirnwellenzustand entspricht.\n\nGehirnwellen-Zustände:\n\n- Beta (14-30 Hz): Normales Wachbewusstsein, aktives Denken\n- Alpha (8-14 Hz): Entspannte Wachheit, leichte Meditation, Kreativität\n- Theta (4-8 Hz): Tiefe Meditation, hypnagoger Zustand, verstärkte Intuition\n- Delta (0,5-4 Hz): Tiefschlaf, unbewusste Prozesse\n\nFocus 3 führt dich in den Alpha-Zustand ein - eine Brücke zwischen dem geschäftigen Beta-Verstand und tieferen Bewusstseinszuständen. In diesem entspannten, aber wachen Zustand wirst du empfänglicher für Lernen und innere Erforschung.\n\nVerwende immer Stereo-Kopfhörer, damit binaurale Beats effektiv wirken. Finde einen ruhigen, bequemen Ort, an dem du nicht gestört wirst.';

  @override
  String get theoryFocus3EnergyBoxTitle => 'Energie-Umwandlungsbox';

  @override
  String get theoryFocus3EnergyBoxContent =>
      'Die Energie-Umwandlungsbox ist eine kraftvolle Visualisierungstechnik, um deinen Geist vor der Meditation zu klären.\n\nZweck:\nUnsere Gedanken sind ständig mit Sorgen, Plänen, Ängsten und Ablenkungen gefüllt. Die Energie-Umwandlungsbox gibt dir ein mentales Werkzeug, um diese Bedenken vorübergehend beiseitezulegen, sodass du dich voll auf deine innere Reise konzentrieren kannst.\n\nAnwendung:\n\n1. Schließe deine Augen und stelle dir eine stabile Box mit Deckel vor. Dies kann jeder Behälter sein, der für dich bedeutungsvoll ist - eine Schatztruhe, ein Safe, eine schöne Holzbox.\n\n2. Identifiziere nacheinander die Gedanken, Sorgen oder Bedenken, die deinen Geist beschäftigen.\n\n3. Visualisiere, wie du jedes Anliegen in die Box legst. Sieh sie als Objekte, Farben, oder nimm sie einfach wahr, während du sie weglegst.\n\n4. Sobald alle Ablenkungen verstaut sind, schließe den Deckel fest.\n\n5. Wisse, dass deine Anliegen sicher sind und da sein werden, wenn du zurückkehrst. Sie sind nicht weg - nur vorübergehend beiseitegelegt.\n\nDiese Technik löst deine Probleme nicht, aber sie schafft mentalen Raum für tiefere Erforschung. Viele Praktizierende finden, dass nach der Meditation ihre Sorgen weniger überwältigend erscheinen oder Lösungen klarer werden.\n\nÜbe dies am Anfang jeder Session, bis es automatisch wird.';

  @override
  String get theoryFocus3ResonantTuningTitle => 'Resonantes Stimmen';

  @override
  String get theoryFocus3ResonantTuningContent =>
      'Resonantes Stimmen ist eine Atem- und Vokalisierungstechnik, die hilft, deinen Körper und Geist auf die Gateway Experience vorzubereiten.\n\nDie Wissenschaft:\nVokalisierung erzeugt Vibration im gesamten Körper. Wenn du summst oder chantest, stimulierst du den Vagusnerv, der das parasympathische Nervensystem aktiviert - den \'Ruhe und Verdauung\'-Modus deines Körpers. Dies senkt natürlich Herzfrequenz, Blutdruck und Muskelspannung.\n\nDie Technik:\n\n1. Atme tief durch die Nase ein und fülle deine Lungen vollständig.\n\n2. Während du langsam durch den Mund ausatmest, mache einen anhaltenden summenden oder \'OMMM\'-Klang.\n\n3. Spüre die Vibration im gesamten Körper - in Brust, Kehle und Kopf.\n\n4. Lass den Klang natürlich verklingen, wenn dir die Luft ausgeht.\n\n5. Pausiere kurz, dann wiederhole.\n\nWichtige Punkte:\n\n- Der Ton sollte angenehm sein - nicht zu hoch oder zu tief\n- Spüre, wie die Vibration durch deinen Körper resoniert\n- Erzwinge es nicht - lass es natürlich und entspannt sein\n- 3-7 Atemzüge sind normalerweise ausreichend\n\nResonantes Stimmen dient mehreren Zwecken: Es reichert dein Blut mit Sauerstoff an, entspannt deinen Körper, fokussiert deinen Geist und erhöht deine Energievibration. Es ist eine kraftvolle Brücke zwischen gewöhnlichem Bewusstsein und erweiterten Zuständen.\n\nMit Übung wirst du deine eigene Resonanzfrequenz entdecken - den Ton, der am harmonischsten mit deinem Körper schwingt.';

  @override
  String get theoryFocus3AffirmationTitle => 'Gateway-Affirmation';

  @override
  String get theoryFocus3AffirmationContent =>
      'Die Gateway-Affirmation ist eine Absichtserklärung, die du (mental oder laut) am Anfang jeder Session rezitierst. Sie setzt deinen Zweck und schafft einen schützenden Rahmen für die Erforschung.\n\nDie Affirmation:\n\n\"Ich bin mehr als mein physischer Körper. Weil ich mehr als physische Materie bin, kann ich wahrnehmen, was größer ist als die physische Welt.\n\nDaher wünsche ich mir zutiefst, mich auszudehnen, zu erfahren, zu wissen, zu verstehen, zu kontrollieren und solche größeren Energien und Energiesysteme zu nutzen, die mir und denen, die mir folgen, dienlich und konstruktiv sein können.\n\nAuch wünsche ich mir zutiefst die Hilfe und Zusammenarbeit, die Unterstützung, das Verständnis jener Individuen, deren Weisheit, Entwicklung und Erfahrung meiner eigenen gleich oder größer ist.\n\nIch bitte um ihre Führung und ihren Schutz vor jeglichem Einfluss oder jeder Quelle, die mir weniger bieten könnte als meine erklärten Wünsche.\"\n\nDie Affirmation verstehen:\n\nDiese Affirmation erreicht mehrere Dinge:\n\n1. Identität: Erkennt an, dass du Bewusstsein bist, nicht nur ein physischer Körper\n2. Absicht: Erklärt deinen Zweck - dich auszudehnen und zu wachsen\n3. Schutz: Bittet um Führung und setzt Grenzen\n4. Demut: Erkennt an, dass andere größere Weisheit haben können\n\nPasse die Worte gerne an, damit sie mit deinen persönlichen Überzeugungen resonieren, aber behalte die Kernelemente von Absicht, Offenheit für Wachstum und Schutz bei.\n\nDie Affirmation mit echtem Gefühl zu rezitieren, verstärkt ihre Wirksamkeit. Es sind keine Zauberworte - es ist fokussierte Intention.';

  @override
  String get theoryFocus10IntroTitle => 'Einführung in Focus 10';

  @override
  String get theoryFocus10IntroContent =>
      'Focus 10 wird als \'Geist wach, Körper schläft\' beschrieben - ein tief entspannter körperlicher Zustand bei voller geistiger Wachheit. Dies wird durch Theta-Gehirnwellen-Entrainment erreicht.';

  @override
  String get theoryFocus10RelaxationTitle => 'Progressive Entspannung';

  @override
  String get theoryFocus10RelaxationContent =>
      'Progressive Entspannung ist eine systematische Technik zur Lösung körperlicher Spannung im gesamten Körper, die dich auf den Focus-10-Zustand vorbereitet.';

  @override
  String get theoryFocus10EnergyBalloonTitle => 'Energie-Ballon';

  @override
  String get theoryFocus10EnergyBalloonContent =>
      'Der Energie-Ballon (auch Resonanter Energie-Ballon oder REBAL genannt) ist eine schützende Energie-Visualisierung, die deinen Körper während der Meditation umgibt.';

  @override
  String get theoryFocus12IntroTitle => 'Einführung in Focus 12';

  @override
  String get theoryFocus12IntroContent =>
      'Focus 12 ist der Zustand erweiterter Wahrnehmung, in dem sich dein Bewusstsein über den physischen Körper hinaus in das ausdehnt, was Monroe die \'nahen Bereiche des inneren Raums\' nannte.';

  @override
  String get theoryFocus12ProblemSolvingTitle => 'Problemlösung';

  @override
  String get theoryFocus12ProblemSolvingContent =>
      'Im Focus-12-Zustand kannst du auf tiefere Einsichten und kreative Lösungen für Probleme zugreifen, indem du dein erweitertes Bewusstsein einbeziehst.';

  @override
  String get theoryFocus12PatterningTitle => 'Musterung';

  @override
  String get theoryFocus12PatterningContent =>
      'Musterung ist eine Technik zur Programmierung gewünschter Ergebnisse in dein Bewusstsein, wobei der erweiterte Zustand von Focus 12 genutzt wird, um Samen der Intention zu pflanzen.';

  @override
  String get theoryFocus12ColorBreathingTitle => 'Farbatmung';

  @override
  String get theoryFocus12ColorBreathingContent =>
      'Farbatmung ist eine Energiearbeitstechnik, bei der du visualisierst, bestimmte Farben einzuatmen, die jeweils mit verschiedenen Qualitäten und Heilungseigenschaften verbunden sind.';

  @override
  String get theoryFocus12EnergyBarTitle => 'Energie-Stab-Werkzeug';

  @override
  String get theoryFocus12EnergyBarContent =>
      'Das Energie-Stab-Werkzeug ist eine Visualisierungstechnik zur Lenkung fokussierter Intention und Energie auf bestimmte Ziele oder Bereiche deines Lebens.';

  @override
  String get sessionsTitle => 'Sessions';

  @override
  String sessionDuration(String minutes) {
    return '$minutes Min';
  }

  @override
  String get sessionComplete => 'Session abgeschlossen';

  @override
  String get sessionCompleteMessage =>
      'Du hast diese Session abgeschlossen. Nimm dir einen Moment, um deine Erfahrung zu reflektieren.';

  @override
  String get repeatSession => 'Wiederholen';

  @override
  String get stopSession => 'Session beenden';

  @override
  String get stopSessionConfirm =>
      'Bist du sicher, dass du die Session beenden möchtest?';

  @override
  String get continueSession => 'Fortfahren';

  @override
  String get returnToSessions => 'Zurück zu Sessions';

  @override
  String get sessionFocus3IntroTitle => 'Focus 3 Einführung';

  @override
  String get sessionFocus3IntroInstruction =>
      'Willkommen bei deiner ersten Gateway Experience Session. Finde eine bequeme Position, setze deine Kopfhörer auf und schließe die Augen.\n\nWährend die binauralen Beats beginnen, erlaube dir zu entspannen. Konzentriere dich auf deine Atmung - langsame, tiefe Atemzüge. Mit jedem Ausatmen löse jede Spannung in deinem Körper.\n\nLass das Audio deinen Geist in einen entspannten Alpha-Zustand führen. Versuche nicht zu sehr - lass die Erfahrung einfach natürlich entfalten.\n\nWenn Gedanken aufkommen, nimm sie sanft wahr und kehre dann zum Klang und deiner Atmung zurück.';

  @override
  String get sessionFocus3PracticeTitle => 'Focus 3 Übung';

  @override
  String get sessionFocus3PracticeInstruction =>
      'Diese Übungssession baut auf deiner Einführung in Focus 3 auf.\n\nBeginne mit Resonantem Stimmen: Atme tief ein und summe beim Ausatmen, spüre die Vibration in deinem ganzen Körper.\n\nVisualisiere als nächstes deine Energie-Umwandlungsbox. Lege alle Sorgen oder Ablenkungen hinein und schließe den Deckel.\n\nRezitiere die Gateway-Affirmation, entweder laut oder in Gedanken.\n\nEntspanne dich nun in die binauralen Beats und halte einen Zustand entspannter Wachheit aufrecht. Du bist in Focus 3 - entspannt aber wach, offen für innere Erforschung.';

  @override
  String get sessionFocus10IntroTitle => 'Focus 10 Einführung';

  @override
  String get sessionFocus10IntroInstruction =>
      'Focus 10 ist der Zustand von \'Geist wach, Körper schläft\'. Lass die Theta-Frequenzen dich tiefer führen.';

  @override
  String get sessionFocus10DeepTitle => 'Focus 10 Tiefensession';

  @override
  String get sessionFocus10DeepInstruction =>
      'Diese erweiterte Session ermöglicht es dir, den Focus-10-Zustand tiefer zu erkunden.';

  @override
  String get sessionFocus12IntroTitle => 'Focus 12 Einführung';

  @override
  String get sessionFocus12IntroInstruction =>
      'Focus 12 erweitert dein Bewusstsein über das Physische hinaus. Die Gamma-Frequenzen werden deinem Bewusstsein helfen, sich auszudehnen.';

  @override
  String get sessionFocus12ExplorationTitle => 'Focus 12 Erkundung';

  @override
  String get sessionFocus12ExplorationInstruction =>
      'In dieser Session wirst du das erweiterte Bewusstsein von Focus 12 erkunden.';
}
