import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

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
    Locale('en'),
    Locale('tr')
  ];

  /// No description provided for @loginTitle.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get loginTitle;

  /// No description provided for @usernameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci No'**
  String get usernameLabel;

  /// No description provided for @usernameHint.
  ///
  /// In tr, this message translates to:
  /// **'123456789'**
  String get usernameHint;

  /// No description provided for @passwordLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In tr, this message translates to:
  /// **'••••••'**
  String get passwordHint;

  /// No description provided for @captchaLabel.
  ///
  /// In tr, this message translates to:
  /// **'Güvenlik Kodu'**
  String get captchaLabel;

  /// No description provided for @captchaHint.
  ///
  /// In tr, this message translates to:
  /// **'123'**
  String get captchaHint;

  /// No description provided for @loginButton.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get loginButton;

  /// No description provided for @quickLoginTitle.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci No'**
  String get quickLoginTitle;

  /// No description provided for @switchUserButton.
  ///
  /// In tr, this message translates to:
  /// **'Başka Kullanıcı'**
  String get switchUserButton;

  /// No description provided for @footerCopyright.
  ///
  /// In tr, this message translates to:
  /// **'© 2026 OBS Mobile'**
  String get footerCopyright;

  /// No description provided for @gradesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Notlarım'**
  String get gradesTitle;

  /// No description provided for @noGradesFound.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönem kayıtlı ders bulunamadı'**
  String get noGradesFound;

  /// No description provided for @termLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dönem:'**
  String get termLabel;

  /// No description provided for @courseCodeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ders Kodu'**
  String get courseCodeLabel;

  /// No description provided for @midtermLabel.
  ///
  /// In tr, this message translates to:
  /// **'Vize'**
  String get midtermLabel;

  /// No description provided for @finalLabel.
  ///
  /// In tr, this message translates to:
  /// **'Final'**
  String get finalLabel;

  /// No description provided for @makeupLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bütünleme'**
  String get makeupLabel;

  /// No description provided for @letterGradeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Harf Notu'**
  String get letterGradeLabel;

  /// No description provided for @homeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get homeTitle;

  /// No description provided for @gradesModuleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Notlar'**
  String get gradesModuleTitle;

  /// No description provided for @transcriptModuleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Transkript'**
  String get transcriptModuleTitle;

  /// No description provided for @updatedMinutesAgo.
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dakika önce güncellendi'**
  String updatedMinutesAgo(int minutes);

  /// No description provided for @updatedHoursAgo.
  ///
  /// In tr, this message translates to:
  /// **'{hours} saat önce güncellendi'**
  String updatedHoursAgo(int hours);

  /// No description provided for @updatedAtDate.
  ///
  /// In tr, this message translates to:
  /// **'{date} tarihinde güncellendi'**
  String updatedAtDate(String date);

  /// No description provided for @errorOccurred.
  ///
  /// In tr, this message translates to:
  /// **'Bir hata oluştu'**
  String get errorOccurred;

  /// No description provided for @sessionExpired.
  ///
  /// In tr, this message translates to:
  /// **'Oturum süresi doldu. Lütfen yenileyin.'**
  String get sessionExpired;

  /// No description provided for @invalidCredentials.
  ///
  /// In tr, this message translates to:
  /// **'Giriş başarısız, bilgileri kontrol edin.'**
  String get invalidCredentials;

  /// No description provided for @connectionError.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı hatası'**
  String get connectionError;

  /// No description provided for @academicCalendarTitle.
  ///
  /// In tr, this message translates to:
  /// **'Akademik Takvim'**
  String get academicCalendarTitle;

  /// No description provided for @calendarNowTag.
  ///
  /// In tr, this message translates to:
  /// **'ŞİMDİ'**
  String get calendarNowTag;

  /// No description provided for @calendarEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Takvim bilgisi bulunamadı.'**
  String get calendarEmpty;

  /// No description provided for @calendarError.
  ///
  /// In tr, this message translates to:
  /// **'Takvim yüklenemedi: {error}'**
  String calendarError(String error);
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
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
