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
