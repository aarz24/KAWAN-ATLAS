import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Kawan Atlas'**
  String get appTitle;

  /// No description provided for @demo.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE DEMO · FICTIONAL DATA'**
  String get demo;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Get help now'**
  String get help;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'A small step counts.'**
  String get welcome;

  /// No description provided for @subtitle.
  ///
  /// In en, this message translates to:
  /// **'Learn, try, and find company for movement. Without sharing your health data.'**
  String get subtitle;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'No account, location, or internet. Demo data exists only while the app is open.'**
  String get privacy;

  /// No description provided for @birth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get birth;

  /// No description provided for @chooseBirth.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get chooseBirth;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @ageHelp.
  ///
  /// In en, this message translates to:
  /// **'Your birth date selects a safer experience, then is immediately discarded.'**
  String get ageHelp;

  /// No description provided for @caregiver.
  ///
  /// In en, this message translates to:
  /// **'Information for caregivers'**
  String get caregiver;

  /// No description provided for @caregiverBody.
  ///
  /// In en, this message translates to:
  /// **'This experience is for ages 7 and up. Return with a caregiver when appropriate.'**
  String get caregiverBody;

  /// No description provided for @familyTitle.
  ///
  /// In en, this message translates to:
  /// **'Move together'**
  String get familyTitle;

  /// No description provided for @familyBody.
  ///
  /// In en, this message translates to:
  /// **'Try three ways to move indoors: walk, move your arms while seated, or stretch gently with someone you trust. Every kind of movement counts.'**
  String get familyBody;

  /// No description provided for @familyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which one counts as movement?'**
  String get familyQuestion;

  /// No description provided for @familyAnswer.
  ///
  /// In en, this message translates to:
  /// **'All of them! Choose what feels comfortable.'**
  String get familyAnswer;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Leave session'**
  String get exit;

  /// No description provided for @switchFamily.
  ///
  /// In en, this message translates to:
  /// **'Switch to family mode'**
  String get switchFamily;

  /// No description provided for @synthetic.
  ///
  /// In en, this message translates to:
  /// **'Open synthetic adult profile'**
  String get synthetic;

  /// No description provided for @syntheticNote.
  ///
  /// In en, this message translates to:
  /// **'For demonstration only. This is not age verification or access to a real community.'**
  String get syntheticNote;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get map;

  /// No description provided for @track.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get track;

  /// No description provided for @learn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learn;

  /// No description provided for @me.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get me;

  /// No description provided for @moveTitle.
  ///
  /// In en, this message translates to:
  /// **'Walking to the bus stop counts, too.'**
  String get moveTitle;

  /// No description provided for @idea.
  ///
  /// In en, this message translates to:
  /// **'Physical activity can be part of getting from place to place.'**
  String get idea;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Do you have to go to a gym for movement to count?'**
  String get question;

  /// No description provided for @answer.
  ///
  /// In en, this message translates to:
  /// **'No. Walking or wheeling to get somewhere counts as physical activity.'**
  String get answer;

  /// No description provided for @showAnswer.
  ///
  /// In en, this message translates to:
  /// **'See answer'**
  String get showAnswer;

  /// No description provided for @skipQuestion.
  ///
  /// In en, this message translates to:
  /// **'Skip question'**
  String get skipQuestion;

  /// No description provided for @solo.
  ///
  /// In en, this message translates to:
  /// **'Try it on my own'**
  String get solo;

  /// No description provided for @findGroup.
  ///
  /// In en, this message translates to:
  /// **'Find a group'**
  String get findGroup;

  /// No description provided for @soloBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a gentle walk or seated movement for as long as feels comfortable. Stop whenever you need.'**
  String get soloBody;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'I gave it a try'**
  String get complete;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Your step is recorded only in this demo session.'**
  String get completed;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Reading basis: WHO · Physical activity · https://www.who.int/news-room/fact-sheets/detail/physical-activity'**
  String get source;

  /// No description provided for @unreviewed.
  ///
  /// In en, this message translates to:
  /// **'Sample content for evaluation; not reviewed for publication.'**
  String get unreviewed;

  /// No description provided for @chooseArea.
  ///
  /// In en, this message translates to:
  /// **'Choose an area manually'**
  String get chooseArea;

  /// No description provided for @allDistricts.
  ///
  /// In en, this message translates to:
  /// **'All districts'**
  String get allDistricts;

  /// No description provided for @harbor.
  ///
  /// In en, this message translates to:
  /// **'Fictional Harbor'**
  String get harbor;

  /// No description provided for @north.
  ///
  /// In en, this message translates to:
  /// **'North Commons'**
  String get north;

  /// No description provided for @fictionalMap.
  ///
  /// In en, this message translates to:
  /// **'Fictional neighborhood · not a real location'**
  String get fictionalMap;

  /// No description provided for @list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get list;

  /// No description provided for @stepFree.
  ///
  /// In en, this message translates to:
  /// **'Step-free'**
  String get stepFree;

  /// No description provided for @beginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get beginner;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @seated.
  ///
  /// In en, this message translates to:
  /// **'Seated option'**
  String get seated;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching activities. Change filters or try on your own.'**
  String get noMatches;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved privately. The organizer cannot see your name.'**
  String get saved;

  /// No description provided for @myPlans.
  ///
  /// In en, this message translates to:
  /// **'My plans'**
  String get myPlans;

  /// No description provided for @noPlans.
  ///
  /// In en, this message translates to:
  /// **'No plans yet. Find an activity or try on your own.'**
  String get noPlans;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled · reminder removed. Try the solo activity instead.'**
  String get cancelled;

  /// No description provided for @simulateCancel.
  ///
  /// In en, this message translates to:
  /// **'Simulate host cancellation'**
  String get simulateCancel;

  /// No description provided for @advance.
  ///
  /// In en, this message translates to:
  /// **'Advance demo clock'**
  String get advance;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset demo'**
  String get reset;

  /// No description provided for @poll.
  ///
  /// In en, this message translates to:
  /// **'Help choose the next session'**
  String get poll;

  /// No description provided for @pollNote.
  ///
  /// In en, this message translates to:
  /// **'Your choice is simulated on this device only. A vote never reserves a place.'**
  String get pollNote;

  /// No description provided for @vote.
  ///
  /// In en, this message translates to:
  /// **'Choose this time'**
  String get vote;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw choice'**
  String get withdraw;

  /// No description provided for @pollHidden.
  ///
  /// In en, this message translates to:
  /// **'Results stay hidden until the poll closes.'**
  String get pollHidden;

  /// No description provided for @closePoll.
  ///
  /// In en, this message translates to:
  /// **'Close demo poll'**
  String get closePoll;

  /// No description provided for @pollWinner.
  ///
  /// In en, this message translates to:
  /// **'Selected time: Saturday morning. No new event until host confirmation and independent review.'**
  String get pollWinner;

  /// No description provided for @pollSuppressed.
  ///
  /// In en, this message translates to:
  /// **'The host will choose the next time.'**
  String get pollSuppressed;

  /// No description provided for @confirmHost.
  ///
  /// In en, this message translates to:
  /// **'Simulate host confirmation and review'**
  String get confirmHost;

  /// No description provided for @published.
  ///
  /// In en, this message translates to:
  /// **'A new session was published in the demo.'**
  String get published;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report activity'**
  String get report;

  /// No description provided for @reportState.
  ///
  /// In en, this message translates to:
  /// **'Report kept in this session only. Not delivered: this demo is offline. For immediate danger, contact local emergency services.'**
  String get reportState;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available in this offline demo. No health records are stored.'**
  String get unavailable;

  /// No description provided for @helpBody.
  ///
  /// In en, this message translates to:
  /// **'If in immediate danger, contact local emergency services. Talk to someone you trust. Choose a country manually for reviewed resources; country-specific listings are not available in this demo.'**
  String get helpBody;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline sample catalog. Check again before leaving; no real activities are listed here.'**
  String get offline;

  /// No description provided for @host.
  ///
  /// In en, this message translates to:
  /// **'Fictional organizer · identity not verified'**
  String get host;

  /// No description provided for @accessUnknown.
  ///
  /// In en, this message translates to:
  /// **'Step-free access unconfirmed'**
  String get accessUnknown;

  /// No description provided for @accessYes.
  ///
  /// In en, this message translates to:
  /// **'Step-free access available (sample)'**
  String get accessYes;

  /// No description provided for @accessNo.
  ///
  /// In en, this message translates to:
  /// **'No step-free access'**
  String get accessNo;

  /// No description provided for @demoControls.
  ///
  /// In en, this message translates to:
  /// **'Simulation controls'**
  String get demoControls;

  /// No description provided for @staleCatalog.
  ///
  /// In en, this message translates to:
  /// **'Sample catalog is over 6 hours old. Activities are not suggested until rechecked.'**
  String get staleCatalog;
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
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
