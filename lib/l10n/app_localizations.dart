import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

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
    Locale('en'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Taiwan Climbing'**
  String get appName;

  /// No description provided for @tabMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// No description provided for @tabDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get tabDiscover;

  /// No description provided for @tabTickList.
  ///
  /// In en, this message translates to:
  /// **'Tick List'**
  String get tabTickList;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search areas, boulders, problems...'**
  String get searchHint;

  /// No description provided for @gradeFilter.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get gradeFilter;

  /// No description provided for @allGrades.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allGrades;

  /// No description provided for @tickFlash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get tickFlash;

  /// No description provided for @tickSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get tickSend;

  /// No description provided for @tickRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get tickRepeat;

  /// No description provided for @addToProjects.
  ///
  /// In en, this message translates to:
  /// **'Add to Projects'**
  String get addToProjects;

  /// No description provided for @navigateTo.
  ///
  /// In en, this message translates to:
  /// **'Navigate Here'**
  String get navigateTo;

  /// No description provided for @problemDetails.
  ///
  /// In en, this message translates to:
  /// **'Problem Details'**
  String get problemDetails;

  /// No description provided for @boulderDetails.
  ///
  /// In en, this message translates to:
  /// **'Boulder Details'**
  String get boulderDetails;

  /// No description provided for @startType.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startType;

  /// No description provided for @sitStart.
  ///
  /// In en, this message translates to:
  /// **'Sit Start'**
  String get sitStart;

  /// No description provided for @standStart.
  ///
  /// In en, this message translates to:
  /// **'Stand Start'**
  String get standStart;

  /// No description provided for @firstAscent.
  ///
  /// In en, this message translates to:
  /// **'FA'**
  String get firstAscent;

  /// No description provided for @safetyNotes.
  ///
  /// In en, this message translates to:
  /// **'Safety Notes'**
  String get safetyNotes;

  /// No description provided for @landingQuality.
  ///
  /// In en, this message translates to:
  /// **'Landing'**
  String get landingQuality;

  /// No description provided for @betaVideo.
  ///
  /// In en, this message translates to:
  /// **'Beta Video'**
  String get betaVideo;

  /// No description provided for @totalSends.
  ///
  /// In en, this message translates to:
  /// **'Total Sends'**
  String get totalSends;

  /// No description provided for @hardestGrade.
  ///
  /// In en, this message translates to:
  /// **'Hardest Grade'**
  String get hardestGrade;

  /// No description provided for @gradePyramid.
  ///
  /// In en, this message translates to:
  /// **'Grade Pyramid'**
  String get gradePyramid;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @projecting.
  ///
  /// In en, this message translates to:
  /// **'Projecting'**
  String get projecting;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @curatedProblems.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s Picks'**
  String get curatedProblems;

  /// No description provided for @recentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get recentlyAdded;

  /// No description provided for @browseByArea.
  ///
  /// In en, this message translates to:
  /// **'Browse by Area'**
  String get browseByArea;

  /// No description provided for @filterByGrade.
  ///
  /// In en, this message translates to:
  /// **'Filter by Grade'**
  String get filterByGrade;

  /// No description provided for @noTicksYet.
  ///
  /// In en, this message translates to:
  /// **'No ticks yet. Start climbing!'**
  String get noTicksYet;

  /// No description provided for @myTickList.
  ///
  /// In en, this message translates to:
  /// **'My Tick List'**
  String get myTickList;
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
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
