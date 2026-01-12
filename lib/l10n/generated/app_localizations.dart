import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Gateway Experience'**
  String get appTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Begin Your Journey'**
  String get homeWelcome;

  /// No description provided for @homeStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start Training'**
  String get homeStartButton;

  /// No description provided for @focusLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus Levels'**
  String get focusLevelTitle;

  /// No description provided for @focusLevel3.
  ///
  /// In en, this message translates to:
  /// **'Focus 3'**
  String get focusLevel3;

  /// No description provided for @focusLevel3Desc.
  ///
  /// In en, this message translates to:
  /// **'Introduction to Hemi-Sync'**
  String get focusLevel3Desc;

  /// No description provided for @focusLevel10.
  ///
  /// In en, this message translates to:
  /// **'Focus 10'**
  String get focusLevel10;

  /// No description provided for @focusLevel10Desc.
  ///
  /// In en, this message translates to:
  /// **'Mind awake, body asleep'**
  String get focusLevel10Desc;

  /// No description provided for @focusLevel12.
  ///
  /// In en, this message translates to:
  /// **'Focus 12'**
  String get focusLevel12;

  /// No description provided for @focusLevel12Desc.
  ///
  /// In en, this message translates to:
  /// **'Expanded awareness'**
  String get focusLevel12Desc;

  /// No description provided for @theoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Theory'**
  String get theoryTitle;

  /// No description provided for @theoryFor.
  ///
  /// In en, this message translates to:
  /// **'Theory for Focus {levelId}'**
  String theoryFor(String levelId);

  /// No description provided for @sessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get sessionTitle;

  /// No description provided for @sessionFor.
  ///
  /// In en, this message translates to:
  /// **'Session {sessionId}'**
  String sessionFor(String sessionId);

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @unlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get unlocked;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start Session'**
  String get startSession;

  /// No description provided for @placeholderTheory.
  ///
  /// In en, this message translates to:
  /// **'Placeholder for theory content'**
  String get placeholderTheory;

  /// No description provided for @placeholderSession.
  ///
  /// In en, this message translates to:
  /// **'Placeholder for session content'**
  String get placeholderSession;

  /// Warning message when headphones are not connected
  ///
  /// In en, this message translates to:
  /// **'Headphones required for binaural beats to work'**
  String get headphonesRequired;

  /// Status when session is playing
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get sessionPlaying;

  /// Status when session is paused
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get sessionPaused;

  /// Message shown when user taps a locked level
  ///
  /// In en, this message translates to:
  /// **'Complete the previous level to unlock'**
  String get levelLockedMessage;

  /// No description provided for @theoryProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} complete'**
  String theoryProgress(String completed, String total);

  /// No description provided for @moduleComplete.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get moduleComplete;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueReading;

  /// No description provided for @theoryFocus3IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Introduction to Hemi-Sync'**
  String get theoryFocus3IntroTitle;

  /// No description provided for @theoryFocus3IntroContent.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Gateway Experience. This program uses a revolutionary audio technology called Hemi-Sync (Hemispheric Synchronization) to help you access altered states of consciousness.\n\nHemi-Sync works through binaural beats - when slightly different frequencies are played in each ear, your brain perceives a third frequency equal to the difference. For example, if 200 Hz is played in your left ear and 210 Hz in your right, your brain will perceive a 10 Hz tone, which corresponds to the Alpha brainwave state.\n\nBrainwave States:\n\n- Beta (14-30 Hz): Normal waking consciousness, active thinking\n- Alpha (8-14 Hz): Relaxed awareness, light meditation, creativity\n- Theta (4-8 Hz): Deep meditation, hypnagogic state, enhanced intuition\n- Delta (0.5-4 Hz): Deep sleep, unconscious processes\n\nFocus 3 introduces you to the Alpha state - a bridge between the busy Beta mind and deeper states of consciousness. In this relaxed yet alert state, you become more receptive to learning and inner exploration.\n\nAlways use stereo headphones for binaural beats to work effectively. Find a quiet, comfortable space where you won\'t be disturbed.'**
  String get theoryFocus3IntroContent;

  /// No description provided for @theoryFocus3EnergyBoxTitle.
  ///
  /// In en, this message translates to:
  /// **'Energy Conversion Box'**
  String get theoryFocus3EnergyBoxTitle;

  /// No description provided for @theoryFocus3EnergyBoxContent.
  ///
  /// In en, this message translates to:
  /// **'The Energy Conversion Box is a powerful visualization technique for clearing your mind before meditation.\n\nPurpose:\nOur minds are constantly filled with worries, plans, fears, and distractions. The Energy Conversion Box gives you a mental tool to temporarily set aside these concerns, allowing you to focus fully on your inner journey.\n\nHow to Use:\n\n1. Close your eyes and imagine a sturdy box with a lid. This can be any container you find meaningful - a treasure chest, a safe, a beautiful wooden box.\n\n2. One by one, identify the thoughts, worries, or concerns occupying your mind.\n\n3. Visualize placing each concern into the box. See them as objects, colors, or simply acknowledge them as you put them away.\n\n4. Once all distractions are stored, close the lid firmly.\n\n5. Know that your concerns are safe and will be there when you return. They\'re not gone - just set aside for now.\n\nThis technique doesn\'t solve your problems, but it creates mental space for deeper exploration. Many practitioners find that after meditation, their concerns seem less overwhelming, or solutions become clearer.\n\nPractice this at the beginning of every session until it becomes automatic.'**
  String get theoryFocus3EnergyBoxContent;

  /// No description provided for @theoryFocus3ResonantTuningTitle.
  ///
  /// In en, this message translates to:
  /// **'Resonant Tuning'**
  String get theoryFocus3ResonantTuningTitle;

  /// No description provided for @theoryFocus3ResonantTuningContent.
  ///
  /// In en, this message translates to:
  /// **'Resonant Tuning is a breathing and vocalization technique that helps prepare your body and mind for the Gateway Experience.\n\nThe Science:\nVocalization creates vibration throughout your body. When you hum or chant, you stimulate the vagus nerve, which activates the parasympathetic nervous system - your body\'s \'rest and digest\' mode. This naturally lowers heart rate, blood pressure, and muscle tension.\n\nThe Technique:\n\n1. Take a deep breath through your nose, filling your lungs completely.\n\n2. As you exhale slowly through your mouth, make a sustained humming or \'OMMM\' sound.\n\n3. Feel the vibration throughout your body - in your chest, throat, and head.\n\n4. Let the sound naturally fade as you run out of breath.\n\n5. Pause briefly, then repeat.\n\nKey Points:\n\n- The tone should be comfortable - not too high or too low\n- Feel the vibration resonate through your body\n- Don\'t force it - let it be natural and relaxed\n- 3-7 breaths are usually sufficient\n\nResonant Tuning serves multiple purposes: it oxygenates your blood, relaxes your body, focuses your mind, and raises your energy vibration. It\'s a powerful bridge between ordinary consciousness and expanded states.\n\nWith practice, you\'ll discover your own resonant frequency - the tone that feels most harmonious with your body.'**
  String get theoryFocus3ResonantTuningContent;

  /// No description provided for @theoryFocus3AffirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Gateway Affirmation'**
  String get theoryFocus3AffirmationTitle;

  /// No description provided for @theoryFocus3AffirmationContent.
  ///
  /// In en, this message translates to:
  /// **'The Gateway Affirmation is a statement of intent that you recite (mentally or aloud) at the beginning of each session. It sets your purpose and creates a protective framework for exploration.\n\nThe Affirmation:\n\n\"I am more than my physical body. Because I am more than physical matter, I can perceive that which is greater than the physical world.\n\nTherefore, I deeply desire to expand, to experience, to know, to understand, to control, and to use such greater energies and energy systems as may be beneficial and constructive to me and to those who follow me.\n\nAlso, I deeply desire the help and cooperation, the assistance, the understanding of those individuals whose wisdom, development, and experience are equal to or greater than my own.\n\nI ask their guidance and protection from any influence or any source that might provide me with less than my stated desires.\"\n\nUnderstanding the Affirmation:\n\nThis affirmation accomplishes several things:\n\n1. Identity: Acknowledges that you are consciousness, not just a physical body\n2. Intent: States your purpose - to expand and grow\n3. Protection: Requests guidance and sets boundaries\n4. Humility: Recognizes others may have greater wisdom\n\nFeel free to modify the words to resonate with your personal beliefs, but maintain the core elements of intent, openness to growth, and protection.\n\nReciting the affirmation with genuine feeling amplifies its effectiveness. It\'s not magic words - it\'s focused intention.'**
  String get theoryFocus3AffirmationContent;

  /// No description provided for @theoryFocus10IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Introduction to Focus 10'**
  String get theoryFocus10IntroTitle;

  /// No description provided for @theoryFocus10IntroContent.
  ///
  /// In en, this message translates to:
  /// **'Focus 10 is described as \'mind awake, body asleep\' - a deeply relaxed physical state while maintaining full mental alertness. This is achieved through Theta brainwave entrainment.'**
  String get theoryFocus10IntroContent;

  /// No description provided for @theoryFocus10RelaxationTitle.
  ///
  /// In en, this message translates to:
  /// **'Progressive Relaxation'**
  String get theoryFocus10RelaxationTitle;

  /// No description provided for @theoryFocus10RelaxationContent.
  ///
  /// In en, this message translates to:
  /// **'Progressive relaxation is a systematic technique for releasing physical tension throughout the body, preparing you for the Focus 10 state.'**
  String get theoryFocus10RelaxationContent;

  /// No description provided for @theoryFocus10EnergyBalloonTitle.
  ///
  /// In en, this message translates to:
  /// **'Energy Balloon'**
  String get theoryFocus10EnergyBalloonTitle;

  /// No description provided for @theoryFocus10EnergyBalloonContent.
  ///
  /// In en, this message translates to:
  /// **'The Energy Balloon (also called Resonant Energy Balloon or REBAL) is a protective energy visualization that surrounds your body during meditation.'**
  String get theoryFocus10EnergyBalloonContent;

  /// No description provided for @theoryFocus12IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Introduction to Focus 12'**
  String get theoryFocus12IntroTitle;

  /// No description provided for @theoryFocus12IntroContent.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 is the state of expanded awareness, where your consciousness extends beyond the physical body into what Monroe called the \'near reaches of inner space.\''**
  String get theoryFocus12IntroContent;

  /// No description provided for @theoryFocus12ProblemSolvingTitle.
  ///
  /// In en, this message translates to:
  /// **'Problem Solving'**
  String get theoryFocus12ProblemSolvingTitle;

  /// No description provided for @theoryFocus12ProblemSolvingContent.
  ///
  /// In en, this message translates to:
  /// **'In the Focus 12 state, you can access deeper insights and creative solutions to problems by engaging your expanded awareness.'**
  String get theoryFocus12ProblemSolvingContent;

  /// No description provided for @theoryFocus12PatterningTitle.
  ///
  /// In en, this message translates to:
  /// **'Patterning'**
  String get theoryFocus12PatterningTitle;

  /// No description provided for @theoryFocus12PatterningContent.
  ///
  /// In en, this message translates to:
  /// **'Patterning is a technique for programming desired outcomes into your consciousness, using the expanded state of Focus 12 to plant seeds of intention.'**
  String get theoryFocus12PatterningContent;

  /// No description provided for @theoryFocus12ColorBreathingTitle.
  ///
  /// In en, this message translates to:
  /// **'Color Breathing'**
  String get theoryFocus12ColorBreathingTitle;

  /// No description provided for @theoryFocus12ColorBreathingContent.
  ///
  /// In en, this message translates to:
  /// **'Color breathing is an energy work technique where you visualize breathing in specific colors, each associated with different qualities and healing properties.'**
  String get theoryFocus12ColorBreathingContent;

  /// No description provided for @theoryFocus12EnergyBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Energy Bar Tool'**
  String get theoryFocus12EnergyBarTitle;

  /// No description provided for @theoryFocus12EnergyBarContent.
  ///
  /// In en, this message translates to:
  /// **'The Energy Bar Tool is a visualization technique for directing focused intention and energy toward specific goals or areas of your life.'**
  String get theoryFocus12EnergyBarContent;

  /// No description provided for @sessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessionsTitle;

  /// No description provided for @sessionDuration.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sessionDuration(String minutes);

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session Complete'**
  String get sessionComplete;

  /// No description provided for @sessionCompleteMessage.
  ///
  /// In en, this message translates to:
  /// **'You have completed this session. Take a moment to reflect on your experience.'**
  String get sessionCompleteMessage;

  /// No description provided for @repeatSession.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeatSession;

  /// No description provided for @stopSession.
  ///
  /// In en, this message translates to:
  /// **'Stop Session'**
  String get stopSession;

  /// No description provided for @stopSessionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to stop the session?'**
  String get stopSessionConfirm;

  /// No description provided for @continueSession.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueSession;

  /// No description provided for @returnToSessions.
  ///
  /// In en, this message translates to:
  /// **'Return to Sessions'**
  String get returnToSessions;

  /// No description provided for @sessionFocus3IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 3 Introduction'**
  String get sessionFocus3IntroTitle;

  /// No description provided for @sessionFocus3IntroInstruction.
  ///
  /// In en, this message translates to:
  /// **'Welcome to your first Gateway Experience session. Find a comfortable position, put on your headphones, and close your eyes.\n\nAs the binaural beats begin, allow yourself to relax. Focus on your breathing - slow, deep breaths. With each exhale, release any tension in your body.\n\nLet the audio guide your mind into a relaxed alpha state. Don\'t try too hard - simply allow the experience to unfold naturally.\n\nWhen thoughts arise, acknowledge them gently, then return your focus to the sound and your breathing.'**
  String get sessionFocus3IntroInstruction;

  /// No description provided for @sessionFocus3PracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 3 Practice'**
  String get sessionFocus3PracticeTitle;

  /// No description provided for @sessionFocus3PracticeInstruction.
  ///
  /// In en, this message translates to:
  /// **'This practice session builds on your introduction to Focus 3.\n\nBegin with Resonant Tuning: take deep breaths and hum on the exhale, feeling the vibration throughout your body.\n\nNext, visualize your Energy Conversion Box. Place any worries or distractions inside and close the lid.\n\nRecite the Gateway Affirmation, either aloud or in your mind.\n\nNow relax into the binaural beats, maintaining a state of relaxed awareness. You are in Focus 3 - relaxed yet alert, open to inner exploration.'**
  String get sessionFocus3PracticeInstruction;

  /// No description provided for @sessionFocus10IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 10 Introduction'**
  String get sessionFocus10IntroTitle;

  /// No description provided for @sessionFocus10IntroInstruction.
  ///
  /// In en, this message translates to:
  /// **'Focus 10 is the state of \'mind awake, body asleep\'. Allow the theta frequencies to guide you deeper.'**
  String get sessionFocus10IntroInstruction;

  /// No description provided for @sessionFocus10DeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 10 Deep Session'**
  String get sessionFocus10DeepTitle;

  /// No description provided for @sessionFocus10DeepInstruction.
  ///
  /// In en, this message translates to:
  /// **'This extended session allows you to explore the Focus 10 state more deeply.'**
  String get sessionFocus10DeepInstruction;

  /// No description provided for @sessionFocus12IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 Introduction'**
  String get sessionFocus12IntroTitle;

  /// No description provided for @sessionFocus12IntroInstruction.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 expands your awareness beyond the physical. The gamma frequencies will assist your consciousness in expanding.'**
  String get sessionFocus12IntroInstruction;

  /// No description provided for @sessionFocus12ExplorationTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 Exploration'**
  String get sessionFocus12ExplorationTitle;

  /// No description provided for @sessionFocus12ExplorationInstruction.
  ///
  /// In en, this message translates to:
  /// **'In this session, you will explore the expanded awareness of Focus 12.'**
  String get sessionFocus12ExplorationInstruction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
