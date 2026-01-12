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
  /// **'Explore expanded states of consciousness through binaural beats and proven meditation techniques.'**
  String get homeWelcome;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Based on the Gateway Program'**
  String get homeSubtitle;

  /// No description provided for @homeStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start Training'**
  String get homeStartButton;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @homeChooseLevel.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Level'**
  String get homeChooseLevel;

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

  /// No description provided for @focusLevel15.
  ///
  /// In en, this message translates to:
  /// **'Focus 15'**
  String get focusLevel15;

  /// No description provided for @focusLevel15Desc.
  ///
  /// In en, this message translates to:
  /// **'No Time'**
  String get focusLevel15Desc;

  /// No description provided for @focusLevel21.
  ///
  /// In en, this message translates to:
  /// **'Focus 21'**
  String get focusLevel21;

  /// No description provided for @focusLevel21Desc.
  ///
  /// In en, this message translates to:
  /// **'Other Energy Systems'**
  String get focusLevel21Desc;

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
  /// **'Focus 10 is the foundational state of the Gateway Experience, described as \'mind awake, body asleep.\' In this state, your physical body enters a deeply relaxed condition similar to sleep, while your mind remains fully alert and aware. This dissociation between body and mind is the gateway to all deeper explorations.\n\nThe Science of Focus 10:\n\nFocus 10 is achieved through Theta brainwave entrainment (4-8 Hz). While your normal waking state operates in Beta (14-30 Hz), and light relaxation brings you to Alpha (8-14 Hz), Focus 10 takes you into the Theta range - the same frequencies naturally occurring during the hypnagogic state between waking and sleeping.\n\nIn Theta, the boundary between conscious and subconscious becomes permeable. Creative insights flow more freely, intuition strengthens, and access to deeper aspects of consciousness becomes possible.\n\nPhysical Sensations:\n\nAs you enter Focus 10, you may experience:\n\n- Heaviness in your limbs, as if your body is sinking\n- Tingling or vibrating sensations, especially in hands and feet\n- A floating feeling, as if weightless\n- Difficulty sensing where your body ends and space begins\n- Warmth spreading through your body\n- Complete stillness - no desire to move\n\nThese sensations indicate your body is entering its sleep state while your awareness remains active. Don\'t be alarmed - this is exactly the goal.\n\nWhy Focus 10 Matters:\n\nFocus 10 is the launching pad for all advanced Gateway work. You cannot effectively explore Focus 12 (expanded awareness) or beyond without first mastering the body-asleep state. Think of it as learning to float before learning to swim.\n\nMaintaining Awareness:\n\nThe challenge of Focus 10 is staying mentally alert as your body falls asleep. Tips for maintaining awareness:\n\n- Keep a gentle focus on the binaural beats\n- Maintain curiosity about your internal experience\n- If you notice yourself drifting toward sleep, slightly increase your mental alertness\n- Use the preparatory techniques (Resonant Tuning, Energy Box) as anchors\n\nWith practice, Focus 10 becomes a familiar, comfortable state you can enter reliably. This mastery opens the door to profound inner exploration.'**
  String get theoryFocus10IntroContent;

  /// No description provided for @theoryFocus10RelaxationTitle.
  ///
  /// In en, this message translates to:
  /// **'Progressive Relaxation'**
  String get theoryFocus10RelaxationTitle;

  /// No description provided for @theoryFocus10RelaxationContent.
  ///
  /// In en, this message translates to:
  /// **'Progressive Relaxation is a systematic technique for releasing physical tension throughout your body, essential for achieving the Focus 10 state. By consciously relaxing each muscle group, you guide your body into a sleep-like state while maintaining mental awareness.\n\nThe Science:\n\nMuscle tension and mental tension are linked through the nervous system. When you consciously release physical tension, you send signals to your brain that it\'s safe to relax. This activates the parasympathetic nervous system, lowering heart rate, blood pressure, and stress hormones.\n\nThe Technique:\n\nProgressive relaxation works by systematically moving through your body, releasing tension in each area:\n\n1. Starting Position: Lie comfortably on your back, arms at your sides, legs uncrossed. Close your eyes.\n\n2. Feet: Focus on your feet. Notice any tension. As you exhale, let that tension flow out. Feel your feet becoming heavy and relaxed.\n\n3. Calves and Shins: Move your awareness up to your lower legs. Release any tightness. Let them sink into the surface beneath you.\n\n4. Thighs: Feel your upper legs relaxing completely. They become heavy, warm, and still.\n\n5. Pelvis and Hips: Release the deep muscles of your pelvis. Let your hips relax and settle.\n\n6. Abdomen: Let your belly soften. Release any holding in your core.\n\n7. Chest: Feel your chest rise and fall naturally. No effort, just gentle breathing.\n\n8. Hands and Arms: Let your fingers uncurl slightly. Feel relaxation flowing from shoulders to fingertips.\n\n9. Shoulders and Neck: These areas often hold significant tension. Consciously let your shoulders drop. Release your neck muscles.\n\n10. Face and Head: Relax your jaw, letting it hang slightly open. Soften your eyes. Release your forehead. Let your scalp relax.\n\nThe 10-Count Deepening:\n\nAfter completing the body scan, use the Gateway 10-count to deepen your relaxation:\n\n- Count slowly from 1 to 10\n- With each number, feel yourself sinking deeper\n- By 10, your body should feel completely asleep\n- Your mind remains alert, observing\n\nMental Cues:\n\nCreate personal anchor phrases:\n- \'Relax and let go\'\n- \'Deeper and deeper\'\n- \'Body asleep, mind awake\'\n\nWith practice, these cues trigger rapid relaxation, allowing you to enter Focus 10 more quickly in future sessions.'**
  String get theoryFocus10RelaxationContent;

  /// No description provided for @theoryFocus10EnergyBalloonTitle.
  ///
  /// In en, this message translates to:
  /// **'Energy Balloon'**
  String get theoryFocus10EnergyBalloonTitle;

  /// No description provided for @theoryFocus10EnergyBalloonContent.
  ///
  /// In en, this message translates to:
  /// **'The Energy Balloon, also known as the Resonant Energy Balloon or REBAL, is a protective energy visualization used throughout the Gateway Experience. It creates a defined boundary around your consciousness, serving both protective and focusing functions.\n\nPurpose of the REBAL:\n\nThe Energy Balloon serves multiple purposes:\n\n1. Protection: Creates an energetic boundary that defines your personal space during meditation and exploration\n\n2. Containment: Helps contain and amplify your own energy, making altered states more stable\n\n3. Definition: Gives your consciousness a clear sense of \'self\' when venturing into non-physical states\n\n4. Intention: The act of creating it reinforces your focused intention for the session\n\nThe Visualization:\n\nTo create your REBAL:\n\n1. After achieving a relaxed state, focus your attention on the center of your body - your solar plexus or heart area.\n\n2. Imagine a point of bright light or energy at this center. See it glowing with white, gold, or blue light - whatever color feels most natural to you.\n\n3. With each breath, see this light expanding outward in all directions simultaneously - forward and back, left and right, up and down.\n\n4. Let it grow until it forms a complete sphere or egg shape around your entire body, extending about arm\'s length in all directions.\n\n5. See this energy membrane as permeable to positive, helpful energies, but impervious to anything unwanted or negative.\n\n6. Feel the boundary - sense where your energy field meets the space around it.\n\n7. Know that this balloon will remain stable and protective throughout your session.\n\nStrengthening Your REBAL:\n\n- Visualize the boundary becoming more defined, more luminous\n- Feel it humming with energy, vibrant and alive\n- Breathe energy into it with each inhale\n- State your intention that it protects and supports you\n\nWhen to Use:\n\nCreate your REBAL:\n\n- At the beginning of every Gateway session, after initial relaxation\n- Before any exploration beyond Focus 10\n- Whenever you feel the need for additional grounding or protection\n- As a daily practice to strengthen your energy body\n\nWith practice, creating your REBAL becomes quick and automatic. Many practitioners report feeling tangible sensations - warmth, tingling, or a sense of expansion - as they activate this protective field.\n\nThe REBAL is not just visualization - it\'s the conscious shaping of your personal energy field, a skill that becomes increasingly real with practice.'**
  String get theoryFocus10EnergyBalloonContent;

  /// No description provided for @theoryFocus12IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Introduction to Focus 12'**
  String get theoryFocus12IntroTitle;

  /// No description provided for @theoryFocus12IntroContent.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 represents a significant leap beyond Focus 10. While Focus 10 is characterized as \'mind awake, body asleep,\' Focus 12 is the state of expanded awareness - where your consciousness actively extends beyond the boundaries of your physical body into what Robert Monroe called \'the near reaches of inner space.\'\n\nThe Science of Focus 12:\n\nFocus 12 is achieved through Gamma brainwave entrainment (around 40 Hz). Unlike the slower Theta waves of Focus 10, Gamma waves are associated with heightened perception, peak concentration, and expanded cognitive function. Research has linked Gamma activity to moments of insight, enhanced memory, and states of heightened awareness reported by experienced meditators.\n\nIn Focus 12, you\'re not simply relaxed with an alert mind - your consciousness is actively expanding. The boundary between \'self\' and \'not-self\' becomes fluid, allowing perception beyond normal sensory limits.\n\nThe Transition from Focus 10:\n\nFocus 12 builds directly on Focus 10 mastery. You must first achieve stable body-asleep awareness before expanding beyond it. Think of Focus 10 as the launching pad - you cannot skip it. The progression is:\n\n1. Enter Focus 10 (body asleep, mind awake)\n2. Stabilize in Focus 10 (comfortable, no risk of falling asleep)\n3. Intend expansion (the shift to Focus 12)\n4. Allow awareness to extend beyond physical boundaries\n\nWhat You May Experience:\n\nFocus 12 experiences vary greatly between practitioners, but common reports include:\n\n- A sense of vastness or expanded space around you\n- Perception of energy, light, or color beyond physical vision\n- Heightened intuition - knowing things without knowing how\n- Sensing presences or information sources beyond the physical\n- A feeling of \'more of you\' being present than just your body\n- Time distortion - sessions may feel much longer or shorter than clock time\n- Spontaneous insights or creative solutions arising\n\nSome practitioners experience Focus 12 visually - seeing inner landscapes, colors, or symbols. Others experience it kinesthetically - as movement, expansion, or energy flow. Still others receive information as direct knowing, without sensory translation. All approaches are valid.\n\nMaintaining Focus 12:\n\nThe challenge of Focus 12 is maintaining the expanded state without either:\n- Falling back to Focus 10 (comfortable but limited)\n- Losing coherence and drifting into unfocused reverie\n\nTips for stable Focus 12:\n\n- Maintain gentle intention without forcing\n- Stay curious but not grasping\n- Keep your REBAL active for grounding\n- If you feel yourself contracting, simply intend expansion again\n- Don\'t analyze experiences while having them - observe and remember\n\nPrerequisites:\n\nBefore attempting Focus 12, ensure you have:\n\n- Reliable entry to Focus 10\n- Stability in Focus 10 (can maintain for 10+ minutes without sleeping)\n- Comfortable familiarity with REBAL\n- Clear intention for exploration\n\nFocus 12 opens the door to powerful techniques: Problem Solving, Patterning, Color Breathing, and the Energy Bar Tool. Each of these leverages expanded awareness for practical purposes. With practice, Focus 12 becomes a familiar territory - strange at first, but eventually as comfortable as Focus 10.'**
  String get theoryFocus12IntroContent;

  /// No description provided for @theoryFocus12ProblemSolvingTitle.
  ///
  /// In en, this message translates to:
  /// **'Problem Solving'**
  String get theoryFocus12ProblemSolvingTitle;

  /// No description provided for @theoryFocus12ProblemSolvingContent.
  ///
  /// In en, this message translates to:
  /// **'Problem Solving in Focus 12 leverages your expanded awareness to access insights and solutions that may be unavailable to your ordinary waking consciousness. In the expanded state, you tap into deeper processing - what some call intuition, subconscious wisdom, or higher guidance.\n\nWhy Focus 12 for Problem Solving:\n\nYour normal waking mind (Beta state) is excellent for linear, logical analysis. But many problems resist logical solutions - they\'re too complex, too emotionally charged, or simply stuck in old patterns of thinking. Focus 12 bypasses these limitations by accessing a broader field of awareness where:\n\n- Creative connections form more easily\n- Emotional attachments to outcomes soften\n- New perspectives become available\n- Information from non-ordinary sources can be received\n\nThe Process:\n\n1. Formulate Your Question:\n\nBefore entering the session, clearly define what you want to understand or solve. Be specific but not rigid. Good questions:\n- \'What is the next right step regarding [situation]?\'\n- \'What am I not seeing about [problem]?\'\n- \'What do I need to understand about [challenge]?\'\n\nAvoid yes/no questions - they limit the response. Also avoid questions with hidden demands (\'How do I make X happen the way I want?\').\n\n2. Release Attachment:\n\nThis is crucial. Enter Focus 12 having set your question, then release it. Don\'t keep thinking about it, analyzing it, or hoping for specific answers. Attachment to outcomes blocks reception. Trust that your expanded awareness is processing.\n\n3. Be Receptive:\n\nIn Focus 12, adopt an attitude of open, patient receptivity. Solutions may come as:\n- Direct knowing (sudden certainty without reasoning)\n- Visual symbols or imagery requiring interpretation\n- Words, phrases, or concepts\n- Emotional shifts that point toward answers\n- Memories or associations that illuminate the problem\n\nDon\'t judge or filter what comes. Note everything - meaning often becomes clear later.\n\n4. Allow Time:\n\nSometimes insights come immediately. Sometimes they emerge hours or days after the session. Sometimes the answer comes through a \'coincidence\' in daily life. Trust the process.\n\nInterpreting Insights:\n\nInsights from Focus 12 may be:\n- Literally applicable (do this specific thing)\n- Symbolic (requiring interpretation)\n- Partial (one piece of a larger answer)\n- Directional (pointing where to look rather than giving answers)\n\nWrite down everything immediately after your session. Details fade quickly. Patterns often emerge when reviewing multiple session notes.\n\nPractical Applications:\n\n- Career decisions\n- Relationship challenges\n- Creative blocks\n- Health questions (as complement to medical care, not replacement)\n- Life direction and purpose\n- Understanding recurring patterns\n- Accessing creative ideas\n\nLimitations:\n\nProblem Solving in Focus 12 is not fortune-telling. It accesses expanded awareness, not omniscience. Answers reflect your current level of development and the information available to your expanded self. Always apply discernment to insights and test them against reality before making major decisions.\n\nWith practice, Focus 12 Problem Solving becomes a reliable tool for navigating life\'s complexities with wisdom beyond ordinary thinking.'**
  String get theoryFocus12ProblemSolvingContent;

  /// No description provided for @theoryFocus12PatterningTitle.
  ///
  /// In en, this message translates to:
  /// **'Patterning'**
  String get theoryFocus12PatterningTitle;

  /// No description provided for @theoryFocus12PatterningContent.
  ///
  /// In en, this message translates to:
  /// **'Patterning is one of the most powerful techniques in the Gateway Experience - a method for programming desired outcomes into your consciousness using the expanded state of Focus 12. It works by planting clear, emotionally-charged intentions into the receptive field of expanded awareness.\n\nThe Principle:\n\nYour thoughts and intentions shape your reality more than most people realize. In ordinary consciousness, this shaping is scattered and contradictory - you want one thing but fear another, intend success but expect failure. Patterning uses Focus 12\'s expanded state to plant clear, coherent intentions without the interference of doubt, fear, or contradiction.\n\nThe key is experiencing the desired outcome as already real - not hoping for it, not trying to make it happen, but living in the feeling of it being accomplished.\n\nThe Technique:\n\n1. Choose Your Pattern:\n\nSelect something you genuinely want to create or change. Be specific enough to visualize clearly, but not so rigid that you block better alternatives. Good patterns:\n- A quality you want to develop (confidence, patience, creativity)\n- An outcome you want to experience (health, opportunity, resolution)\n- A change you want to make (habit, behavior, attitude)\n\n2. Enter Focus 12:\n\nAchieve stable expanded awareness before beginning the patterning work.\n\n3. Create the Scene:\n\nVisualize yourself after the pattern has manifested. See yourself living with this quality, enjoying this outcome, being this way. Make it vivid:\n- What do you see around you?\n- How does your body feel?\n- What are you doing, saying, experiencing?\n- Who is with you? How do they respond?\n\n4. Feel the Reality:\n\nThis is the crucial step. Move from seeing the scene to feeling it as real, present, and accomplished. Generate the emotions of success, satisfaction, joy, gratitude. Your subconscious responds to feeling more than imagery. If you can feel it, you can create it.\n\n5. Release:\n\nHaving created the pattern with full feeling, release it completely. Don\'t cling or wonder or doubt. Trust that your expanded consciousness is now organizing toward this pattern.\n\nImportant Principles:\n\nPositive Framing:\nPattern what you want, not what you\'re avoiding. \'I am healthy and energetic\' not \'I am not sick.\' Consciousness moves toward what you focus on, so focus on desired outcomes.\n\nEmotional Charge:\nFlat, intellectual patterning has little effect. The emotion is the engine. Feel the joy, relief, satisfaction, excitement of your pattern being real.\n\nBelief Alignment:\nIf you deeply believe something is impossible, patterning will be blocked. Start with patterns you can genuinely imagine as possible. As you succeed with smaller patterns, your belief in the process grows.\n\nNon-Interference:\nDon\'t pattern specific people\'s behaviors - only your own experience. Patterning \'John will love me\' violates John\'s free will and creates resistance. Pattern \'I experience loving relationships\' instead.\n\nRepetition:\nOne session plants the seed; repeated sessions strengthen the pattern. Pattern consistently over days or weeks for significant changes.\n\nDetachment:\nParadoxically, the less you grasp at results, the better patterning works. Pattern, release, and live your life. Obsessive checking for results indicates attachment that blocks manifestation.\n\nPatterns work at the level of consciousness, then manifest through ordinary causation - through your decisions, perceptions, and the opportunities you notice and act upon. The magic is not mystical but psychological and perceptual.\n\nWith dedicated practice, Patterning becomes a powerful tool for conscious life creation.'**
  String get theoryFocus12PatterningContent;

  /// No description provided for @theoryFocus12ColorBreathingTitle.
  ///
  /// In en, this message translates to:
  /// **'Color Breathing'**
  String get theoryFocus12ColorBreathingTitle;

  /// No description provided for @theoryFocus12ColorBreathingContent.
  ///
  /// In en, this message translates to:
  /// **'Color Breathing is an energy work technique that combines breath, visualization, and intention to direct healing and transformative energy through your body. Each color carries specific vibrational qualities that can be absorbed and utilized in the expanded state of Focus 12.\n\nThe Concept:\n\nLight is energy vibrating at specific frequencies. Colors are how we perceive these frequencies. In Color Breathing, you visualize breathing in specific colors, absorbing their energetic qualities into your body and consciousness. While this works to some degree in ordinary awareness, Focus 12\'s expanded state significantly amplifies both perception and effect.\n\nThis isn\'t merely imagination - practitioners consistently report tangible sensations of warmth, tingling, or energetic movement when working with colors.\n\nColor Associations:\n\nEach color carries traditional associations, though personal experience may vary:\n\nRed:\n- Vitality, physical energy, life force\n- Grounding, strength, passion\n- Use for: Low energy, physical weakness, need for assertiveness\n- Caution: Can be overstimulating; use sparingly if anxious\n\nOrange:\n- Creativity, emotional balance, enthusiasm\n- Joy, sociability, courage\n- Use for: Creative blocks, emotional flatness, fear\n\nYellow:\n- Mental clarity, intellect, optimism\n- Personal power, confidence, happiness\n- Use for: Confusion, self-doubt, mental fog\n\nGreen:\n- Healing, balance, growth\n- Heart center, love, harmony\n- Use for: Any healing need, emotional wounds, need for balance\n- This is the safest, most universally beneficial color\n\nBlue:\n- Calm, peace, communication\n- Truth, serenity, cooling\n- Use for: Anxiety, inflammation, difficulty expressing\n\nIndigo:\n- Intuition, inner vision, depth\n- Third eye, perception, insight\n- Use for: Developing intuition, seeking guidance, inner work\n\nViolet/Purple:\n- Spiritual connection, transformation, transcendence\n- Crown energy, higher awareness, purification\n- Use for: Spiritual development, transmuting negativity, connection to higher self\n\nWhite:\n- Pure energy, all colors combined, universal healing\n- Use when unsure which color to choose\n- Always safe and beneficial\n\nThe Technique:\n\n1. Enter Focus 12 with stable expanded awareness.\n\n2. Choose your color based on your intention.\n\n3. Visualize a vast field or source of this color above, around, or before you - a sky of pure blue, a sea of green, a sun of golden yellow.\n\n4. As you inhale, see and feel the color streaming into your body - through your crown, through your whole skin, or through your breath.\n\n5. Distribute the color through your body, or direct it to specific areas needing attention. See your cells absorbing the color, your tissues glowing with it.\n\n6. As you exhale, release any darkness, tension, or stale energy. See it leaving as gray or muddy color, dissipating into light.\n\n7. Continue for several breaths, building the color\'s presence in your system.\n\n8. When complete, seal the energy with your REBAL.\n\nAdvanced Variations:\n\n- Color sequence: Move through colors systematically (rainbow progression)\n- Targeted healing: Direct color to specific body parts or conditions\n- Combine with Patterning: Breathe in color while holding your pattern\n- REBAL enhancement: Make your energy balloon a specific color\n\nWith practice, Color Breathing becomes an intuitive tool for self-healing and energy management, available whenever you need it.'**
  String get theoryFocus12ColorBreathingContent;

  /// No description provided for @theoryFocus12EnergyBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Energy Bar Tool'**
  String get theoryFocus12EnergyBarTitle;

  /// No description provided for @theoryFocus12EnergyBarContent.
  ///
  /// In en, this message translates to:
  /// **'The Energy Bar Tool (EBT) is a visualization technique for directing focused intention and energy toward specific purposes. It creates a tool of concentrated consciousness that can be used for exploration, healing, communication, and manifestation in the expanded state of Focus 12.\n\nThe Concept:\n\nIn Focus 12, your consciousness has expanded beyond physical boundaries. The Energy Bar Tool gives this expanded awareness a focused, directed form. Think of it as creating a beam of concentrated attention and intention that can be pointed and used like a flashlight in darkness - illuminating, reaching, and affecting what it touches.\n\nCreating the Energy Bar Tool:\n\n1. Enter Focus 12 with stable expanded awareness and active REBAL.\n\n2. Bring your hands together in front of you (physically or in visualization). Feel energy building between your palms - warmth, tingling, or magnetic sensation.\n\n3. Slowly draw your hands apart. As you do, visualize a bar of brilliant light or energy extending between them. See it glowing with white, gold, or blue light.\n\n4. Feel the bar solidify - it has substance, presence, reality in the non-physical realm.\n\n5. The bar extends from your hands but is connected to your consciousness. You can feel through it, direct with it, perceive with it.\n\n6. Practice rotating the bar, extending it, retracting it. It responds to your intention.\n\nUsing the Energy Bar Tool:\n\nFor Exploration:\n- Point the EBT toward areas you wish to explore in expanded awareness\n- It acts like a probe or antenna, gathering information from what it touches\n- Useful for exploring non-physical environments or sensing beyond normal perception\n\nFor Healing:\n- Direct the EBT toward parts of your body needing healing\n- Visualize healing energy flowing through the bar into the affected area\n- Can also be directed toward others (with their permission) for distance healing\n\nFor Communication:\n- Point the EBT toward presences or sources you wish to contact\n- It creates a focused channel for sending and receiving information\n- Useful for contacting guidance, higher self, or other consciousness\n\nFor Patterning Enhancement:\n- Project your pattern through the EBT for increased focus and power\n- See the pattern flowing along the bar into reality\n- Combines intention focusing with pattern manifestation\n\nAdvanced Techniques:\n\nRotation:\nSpin the EBT around its long axis. Many practitioners find this amplifies its energy and sensitivity. Rotation direction may matter - experiment with clockwise and counterclockwise.\n\nExtension:\nExtend the EBT to great distances. In expanded awareness, there are no spatial limits. Point toward distant locations, times, or dimensions.\n\nMultiple Bars:\nSome practitioners create multiple EBTs for complex work - one for receiving, one for sending, or several for comprehensive healing.\n\nColor Infusion:\nCombine with Color Breathing by making the EBT a specific color for specific purposes.\n\nRemember:\n\nThe Energy Bar Tool is not a physical object but a focused form of consciousness. Its power comes from your intention and attention. Don\'t get caught up in whether you\'re \'doing it right\' - consistent practice develops facility. The tool responds to what you believe and intend, so approach with confidence.\n\nWith practice, the EBT becomes a natural extension of your expanded awareness - a versatile instrument for the work of consciousness.'**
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
  /// **'Welcome to Focus 10 - the state of \'mind awake, body asleep.\' This session will guide you into a deeply relaxed physical state while maintaining full mental awareness.\n\nBegin with your preparatory techniques. Take a few moments for Resonant Tuning - deep breaths with humming on the exhale. Feel the vibration calming your entire system.\n\nVisualize your Energy Conversion Box. Place any concerns, worries, or mental chatter inside. Close the lid, knowing they\'ll wait safely until you return.\n\nRecite the Gateway Affirmation, setting your intention for this exploration.\n\nNow, as the theta frequencies begin, allow progressive relaxation to wash through your body. Start with your feet - feel them growing heavy, warm, and completely relaxed. Move this wave of relaxation slowly upward through your legs, hips, abdomen, chest, arms, and finally your head.\n\nCount slowly from one to ten. With each number, sink deeper. By ten, your body should feel distant, heavy, almost asleep - yet your mind remains clear and alert.\n\nCreate your Energy Balloon around yourself - a sphere of protective light extending in all directions.\n\nYou are now approaching Focus 10. Notice the sensations: heaviness, floating, tingling, warmth. Your body sleeps while your awareness expands.\n\nRest here. Observe. There is nothing to do except be present in this state.\n\nWhen you hear the return signal, count from ten back to one, gradually reawakening your body. Move your fingers and toes, take a deep breath, and when ready, open your eyes.'**
  String get sessionFocus10IntroInstruction;

  /// No description provided for @sessionFocus10DeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 10 Deep Session'**
  String get sessionFocus10DeepTitle;

  /// No description provided for @sessionFocus10DeepInstruction.
  ///
  /// In en, this message translates to:
  /// **'This extended session deepens your mastery of the Focus 10 state. You should already be familiar with the basic techniques from the introduction session.\n\nEnter quickly using your established anchors. Resonant Tuning - three breaths with humming. Energy Box - quick placement of concerns. Affirmation - stated with clear intention.\n\nBegin your descent. You know this path now. Let your body relax rapidly using your practiced cues. \'Relax and let go.\' Feel the familiar heaviness spreading through your limbs.\n\nCount down: 10... 9... 8... sinking deeper... 7... 6... body growing distant... 5... 4... 3... nearly there... 2... 1... Focus 10.\n\nActivate your REBAL - the protective energy sphere around you.\n\nNow, in this extended time, explore the Focus 10 state more fully. Notice subtle sensations you might have missed before. The gentle vibration throughout your body. The sense of floating. The clarity of mind despite the body\'s deep rest.\n\nExperiment with awareness:\n\n- Can you sense energy flowing through your body?\n- What does it feel like where your energy field meets the space around you?\n- Notice the silence beneath all sound.\n- Observe thoughts arising and passing without attachment.\n\nSome practitioners begin to sense separation from the physical body in deep Focus 10. If you notice feelings of expansion, floating, or loosening from physical sensations, allow them. Don\'t force anything - simply observe and accept whatever arises.\n\nThis is your foundation state. Every advanced technique builds from here. The more comfortable and stable you become in Focus 10, the deeper you\'ll be able to explore.\n\nRest in this state. There\'s no rush, no goal except presence.\n\nWhen the return signal sounds, take your time. Count slowly from 10 to 1. Feel your body reawakening with each number. Move gently. Stretch. Take several deep breaths before opening your eyes. Ground yourself fully before standing.'**
  String get sessionFocus10DeepInstruction;

  /// No description provided for @sessionFocus12IntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 Introduction'**
  String get sessionFocus12IntroTitle;

  /// No description provided for @sessionFocus12IntroInstruction.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Focus 12 - the state of expanded awareness. In this session, you will learn to extend your consciousness beyond the boundaries of your physical body into what Monroe called \'the near reaches of inner space.\'\n\nImportant: Focus 12 builds on Focus 10 mastery. Do not attempt this session until you can reliably achieve and maintain Focus 10.\n\nBegin with your preparatory techniques. Take several deep breaths for Resonant Tuning - humming on each exhale. Feel the vibration calming and centering you.\n\nVisualize your Energy Conversion Box. Place any concerns, thoughts, or distractions inside. Close the lid firmly. These will wait for your return.\n\nRecite the Gateway Affirmation, setting your intention for safe exploration and expansion.\n\nNow enter Focus 10. Use your practiced techniques - progressive relaxation, counting from one to ten, feeling your body grow heavy and distant while your mind stays clear. Take your time. There is no rush.\n\nOnce you are stable in Focus 10 - body asleep, mind awake - create your REBAL. See the sphere of protective energy surrounding you, extending in all directions. Feel its presence. Know that it will remain with you throughout your exploration.\n\nNow, for Focus 12:\n\nFrom your stable Focus 10 state, gently intend expansion. You are not trying to go anywhere or do anything specific. Simply allow your awareness to expand beyond your body\'s boundaries.\n\nAs the gamma frequencies support your consciousness, you may notice:\n\n- A sense of vastness or space opening around you\n- Your awareness extending in all directions\n- Perceptions that don\'t come through physical senses\n- A feeling of \'more\' - more of you present than just the body\n\nDon\'t grasp at experiences or try to make things happen. Simply observe with gentle curiosity. Whatever arises is valid. Some sessions will be subtle, others profound. All are progress.\n\nIf you feel yourself contracting back to Focus 10, simply intend expansion again. If you feel ungrounded, strengthen your REBAL. You are safe.\n\nSpend time in this expanded state. Explore what it feels like. Notice the quality of awareness. There is no agenda except to become familiar with this territory.\n\nWhen you hear the return signal, begin your return journey. First, contract your awareness back toward your body. Feel yourself settling back into Focus 10.\n\nIn Focus 10, feel your body again - heavy, relaxed, but present. Begin counting from ten to one. With each number, return more fully.\n\n10... 9... 8... feeling your body... 7... 6... 5... beginning to move... 4... 3... 2... almost back... 1.\n\nTake several deep breaths. Move your fingers and toes. Stretch gently. Feel the surface beneath you. Open your eyes when ready.\n\nGround yourself fully before standing. You may want to eat something light or drink water. Record any experiences in a journal while they\'re fresh.'**
  String get sessionFocus12IntroInstruction;

  /// No description provided for @sessionFocus12ExplorationTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus 12 Exploration'**
  String get sessionFocus12ExplorationTitle;

  /// No description provided for @sessionFocus12ExplorationInstruction.
  ///
  /// In en, this message translates to:
  /// **'This extended Focus 12 session is for practitioners comfortable with the expanded awareness state. You will use advanced techniques: Problem Solving, Patterning, Color Breathing, and the Energy Bar Tool.\n\nBefore beginning, decide on your intention for this session:\n- Do you have a question for Problem Solving?\n- Is there a pattern you want to establish?\n- Would you like to work with healing colors?\n- Do you want to explore using the Energy Bar Tool?\n\nYou may work with one technique or flow between several. Set your intention now.\n\nEnter quickly using your established anchors.\n\nResonant Tuning - three deep breaths with humming. Feel the vibration centering you.\n\nEnergy Box - quick placement of all concerns. Lid closed.\n\nAffirmation - spoken with clear intention for this exploration.\n\nDescend rapidly through Focus 10. You know this path well now.\n\nRelax and let go... body growing distant... counting if helpful... 10... 9... 8... sinking... 7... 6... 5... body asleep... 4... 3... 2... 1... Focus 10.\n\nREBAL activation - sphere of protection surrounding you.\n\nNow, expand into Focus 12. Intend it. Allow your awareness to extend beyond physical boundaries. Feel the vastness opening. You are in the expanded state.\n\nFrom here, work with your chosen technique:\n\nFor Problem Solving:\nHold your question lightly. Release attachment to answers. Be receptive. Notice any images, words, feelings, or knowing that arise. Don\'t analyze - just receive.\n\nFor Patterning:\nVisualize your desired outcome as already real. See yourself living it. Most importantly, feel it - the emotions of success, satisfaction, fulfillment. Hold the feeling, then release completely.\n\nFor Color Breathing:\nChoose your color. Visualize a vast source of this color. Breathe it in, filling your body with its energy. Direct it where needed. Exhale any darkness or tension.\n\nFor Energy Bar Tool:\nCreate the bar between your hands - feel the energy. Let it solidify into a tool of focused consciousness. Point it, extend it, use it for exploration, healing, or communication.\n\nSpend time with your chosen work. Follow your intuition. If something else calls your attention, allow it. This is your exploration.\n\nIn the expanded state, time moves differently. What feels like minutes may be longer, or vast experiences may happen in moments. Trust your inner sense.\n\nWhen you feel complete - or when the return signal sounds - begin to return.\n\nContract awareness toward your body. Gather any insights, feelings, or experiences - bringing them back with you.\n\nSettle into Focus 10. Feel your body. Heavy, relaxed, present.\n\nBegin the count back:\n\n10... gathering yourself... 9... 8... approaching the body... 7... 6... 5... feeling physical... 4... beginning to move... 3... 2... almost there... 1.\n\nDeep breaths. Movement in fingers and toes. Gentle stretching. Open your eyes.\n\nTake time to ground. You have traveled far. Drink water. Perhaps eat something. Most importantly, record your experiences now, while they\'re vivid. Details fade quickly from expanded state work.\n\nWhat did you experience? What insights arose? What do you want to remember?\n\nThis is your exploration. Every session teaches something. Honor the journey.'**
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
