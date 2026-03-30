import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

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
    Locale('es'),
    Locale('pt')
  ];

  /// Login to your account to access personalized features and settings.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Enter your username to log in.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// Enter your password to log in.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Create a new account to start using the app.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// Register a new account with your details.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// The login attempt was unsuccessful. Please check your credentials.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// Your account has been successfully created. You can now log in.
  ///
  /// In en, this message translates to:
  /// **'Registration successful'**
  String get registrationSuccessful;

  /// There was an error during registration. Please try again.
  ///
  /// In en, this message translates to:
  /// **'Registration failed'**
  String get registrationFailed;

  /// View the featured image of the day from the space agency.
  ///
  /// In en, this message translates to:
  /// **'Image of the Day'**
  String get imageOfTheDay;

  /// An error occurred while trying to load the data. Please check your internet connection.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get failedLoadData;

  /// There was an error while trying to load the image. Please try again later.
  ///
  /// In en, this message translates to:
  /// **'Error loading image'**
  String get errorLoadingImage;

  /// An unexpected error has occurred. Please try again later.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// There is no image available for the selected date. Please choose another date.
  ///
  /// In en, this message translates to:
  /// **'No image for selected date'**
  String get noImageForDate;

  /// Navigate to the home screen of the app.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Access the settings to customize your app experience.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Log out of your account.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Save the changes made in the settings.
  ///
  /// In en, this message translates to:
  /// **'Save Settings'**
  String get saveSettings;

  /// Select the language for the app interface.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// View and edit your profile information.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// View the distance map of Near-Earth Objects (NEOs) from NASA's Near-Earth Object Web Service (NeoWs).
  ///
  /// In en, this message translates to:
  /// **'Asteroids - NeoWs'**
  String get distanceMap;

  /// Read the app's privacy policy to understand how your data is handled.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Choose a date to view the image of the day or other related content.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// Save the current image to your device.
  ///
  /// In en, this message translates to:
  /// **'Download image'**
  String get downloadImage;

  /// Share the image of the day with its description and a link to the site.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// Label for the slider that controls global text size.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// Confirmation message when the image has been saved successfully.
  ///
  /// In en, this message translates to:
  /// **'Image saved'**
  String get imageSaved;

  /// Label for selecting the app theme mode.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;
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
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
