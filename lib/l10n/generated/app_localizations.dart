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

  /// No description provided for @captchaFormatError.
  ///
  /// In tr, this message translates to:
  /// **'Captcha verisi hatalı formatta geldi'**
  String get captchaFormatError;

  /// No description provided for @captchaLoadError.
  ///
  /// In tr, this message translates to:
  /// **'Captcha yüklenemedi: {error}'**
  String captchaLoadError(String error);

  /// No description provided for @captchaWaitMessage.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen captcha yüklenmesini bekleyin'**
  String get captchaWaitMessage;

  /// No description provided for @changeThemeTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Tema Değiştir'**
  String get changeThemeTooltip;

  /// No description provided for @errorWithDetail.
  ///
  /// In tr, this message translates to:
  /// **'Hata: {error}'**
  String errorWithDetail(String error);

  /// No description provided for @retryButton.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Dene'**
  String get retryButton;

  /// No description provided for @retryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar'**
  String get retryLabel;

  /// No description provided for @configError.
  ///
  /// In tr, this message translates to:
  /// **'Yapılandırma Hatası: {error}'**
  String configError(String error);

  /// No description provided for @networkFailureMessage.
  ///
  /// In tr, this message translates to:
  /// **'İnternet bağlantınızı kontrol edin'**
  String get networkFailureMessage;

  /// No description provided for @authFailureMessage.
  ///
  /// In tr, this message translates to:
  /// **'Oturum süresi doldu'**
  String get authFailureMessage;

  /// No description provided for @cacheFailureMessage.
  ///
  /// In tr, this message translates to:
  /// **'Veri okuma hatası'**
  String get cacheFailureMessage;

  /// No description provided for @greetingMorning.
  ///
  /// In tr, this message translates to:
  /// **'Günaydın'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In tr, this message translates to:
  /// **'İyi Günler'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In tr, this message translates to:
  /// **'İyi Akşamlar'**
  String get greetingEvening;

  /// No description provided for @greetingNight.
  ///
  /// In tr, this message translates to:
  /// **'İyi Geceler'**
  String get greetingNight;

  /// No description provided for @loadingText.
  ///
  /// In tr, this message translates to:
  /// **'Yükleniyor...'**
  String get loadingText;

  /// No description provided for @helloFallback.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba'**
  String get helloFallback;

  /// No description provided for @logoutButton.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get logoutButton;

  /// No description provided for @studentFallbackName.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci'**
  String get studentFallbackName;

  /// No description provided for @settingsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// No description provided for @settingsAppearanceTitle.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm'**
  String get settingsAppearanceTitle;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In tr, this message translates to:
  /// **'Koyu'**
  String get settingsThemeDark;

  /// No description provided for @settingsHighContrastTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yüksek Kontrast Modu'**
  String get settingsHighContrastTitle;

  /// No description provided for @settingsHighContrastSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık modda en iyi okunabilirlik için saf siyah yüzeyler ve saf beyaz metin kullanır.'**
  String get settingsHighContrastSubtitle;

  /// No description provided for @settingsReadabilityTitle.
  ///
  /// In tr, this message translates to:
  /// **'Okunabilirlik'**
  String get settingsReadabilityTitle;

  /// No description provided for @settingsTextScaleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Metin Boyutu: {scale}x'**
  String settingsTextScaleLabel(String scale);

  /// No description provided for @settingsTextPreview.
  ///
  /// In tr, this message translates to:
  /// **'Önizleme metni anında güncellenir; boyutu rahat okuyana kadar ayarlayabilirsiniz.'**
  String get settingsTextPreview;

  /// No description provided for @settingsDyslexicFontTitle.
  ///
  /// In tr, this message translates to:
  /// **'Disleksi Dostu Yazı Tipi'**
  String get settingsDyslexicFontTitle;

  /// No description provided for @settingsDyslexicFontSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama genelinde OpenDyslexic yazı tipine geçer.'**
  String get settingsDyslexicFontSubtitle;

  /// No description provided for @settingsLocalizationTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dil ve Bölge'**
  String get settingsLocalizationTitle;

  /// No description provided for @settingsAppLanguageTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Dili'**
  String get settingsAppLanguageTitle;

  /// No description provided for @settingsAppLanguageSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamada kullanılacak dili seçin.'**
  String get settingsAppLanguageSubtitle;

  /// No description provided for @settingsLanguageTurkish.
  ///
  /// In tr, this message translates to:
  /// **'Türkçe'**
  String get settingsLanguageTurkish;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In tr, this message translates to:
  /// **'İngilizce'**
  String get settingsLanguageEnglish;

  /// No description provided for @currentLessonTag.
  ///
  /// In tr, this message translates to:
  /// **'ŞU ANKİ DERS'**
  String get currentLessonTag;

  /// No description provided for @nextLessonTag.
  ///
  /// In tr, this message translates to:
  /// **'SIRADAKİ DERS'**
  String get nextLessonTag;

  /// No description provided for @viewScheduleCta.
  ///
  /// In tr, this message translates to:
  /// **'Programı Gör →'**
  String get viewScheduleCta;

  /// No description provided for @dailyMenuTitle.
  ///
  /// In tr, this message translates to:
  /// **'GÜNÜN MENÜSÜ'**
  String get dailyMenuTitle;

  /// No description provided for @calorieLabel.
  ///
  /// In tr, this message translates to:
  /// **'{calorie} Kalori'**
  String calorieLabel(int calorie);

  /// No description provided for @freeTimeTag.
  ///
  /// In tr, this message translates to:
  /// **'KEYFİNE BAK'**
  String get freeTimeTag;

  /// No description provided for @classesOverTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dersler Bitti! 🎉'**
  String get classesOverTitle;

  /// No description provided for @freeTimeSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Şimdilik yapacak bir şey yok. İyi dinlenmeler!'**
  String get freeTimeSubtitle;

  /// No description provided for @foodMenuTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yemek Menüsü'**
  String get foodMenuTitle;

  /// No description provided for @noFoodService.
  ///
  /// In tr, this message translates to:
  /// **'Bugün yemek hizmeti yok'**
  String get noFoodService;

  /// No description provided for @academicCalendarWidget.
  ///
  /// In tr, this message translates to:
  /// **'Akademik Takvim'**
  String get academicCalendarWidget;

  /// No description provided for @toFinalsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Finallere'**
  String get toFinalsLabel;

  /// No description provided for @daysRemaining.
  ///
  /// In tr, this message translates to:
  /// **'{days} Gün'**
  String daysRemaining(String days);

  /// No description provided for @remainingLabel.
  ///
  /// In tr, this message translates to:
  /// **'kaldı'**
  String get remainingLabel;

  /// No description provided for @gradesWidgetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Notlar'**
  String get gradesWidgetTitle;

  /// No description provided for @agnoLabel.
  ///
  /// In tr, this message translates to:
  /// **'AGNO'**
  String get agnoLabel;

  /// No description provided for @noAgnoInfo.
  ///
  /// In tr, this message translates to:
  /// **'AGNO Bilgisi Yok'**
  String get noAgnoInfo;

  /// No description provided for @allGradesCta.
  ///
  /// In tr, this message translates to:
  /// **'Tüm Notlar'**
  String get allGradesCta;

  /// No description provided for @favoritesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Favoriler'**
  String get favoritesTitle;

  /// No description provided for @favoritesAddButton.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get favoritesAddButton;

  /// No description provided for @favoritesEditTitle.
  ///
  /// In tr, this message translates to:
  /// **'Favorileri Düzenle'**
  String get favoritesEditTitle;

  /// No description provided for @favoritesSaveButton.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get favoritesSaveButton;

  /// No description provided for @otherModulesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Diğer Modüller'**
  String get otherModulesTitle;

  /// No description provided for @transcriptLabel.
  ///
  /// In tr, this message translates to:
  /// **'Transkript'**
  String get transcriptLabel;

  /// No description provided for @interactiveTranscriptLabel.
  ///
  /// In tr, this message translates to:
  /// **'İnteraktif Transkript'**
  String get interactiveTranscriptLabel;

  /// No description provided for @examCalendarLabel.
  ///
  /// In tr, this message translates to:
  /// **'Sınav\nTakvimi'**
  String get examCalendarLabel;

  /// No description provided for @departmentScheduleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm\nProgramı'**
  String get departmentScheduleLabel;

  /// No description provided for @departmentScheduleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm Programı'**
  String get departmentScheduleTitle;

  /// No description provided for @termAverageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dönem\nOrtalama'**
  String get termAverageLabel;

  /// No description provided for @advisorLabel.
  ///
  /// In tr, this message translates to:
  /// **'Danışman'**
  String get advisorLabel;

  /// No description provided for @comingSoonMessage.
  ///
  /// In tr, this message translates to:
  /// **'Bu özellik yakında eklenecek ✨'**
  String get comingSoonMessage;

  /// No description provided for @scheduleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ders Programı'**
  String get scheduleTitle;

  /// No description provided for @dayMon.
  ///
  /// In tr, this message translates to:
  /// **'PZT'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In tr, this message translates to:
  /// **'SAL'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In tr, this message translates to:
  /// **'ÇAR'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In tr, this message translates to:
  /// **'PER'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In tr, this message translates to:
  /// **'CUM'**
  String get dayFri;

  /// No description provided for @noClassToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün ders yok, keyfine bak!'**
  String get noClassToday;

  /// No description provided for @nowBadge.
  ///
  /// In tr, this message translates to:
  /// **'ŞİMDİ'**
  String get nowBadge;

  /// No description provided for @transcriptTitle.
  ///
  /// In tr, this message translates to:
  /// **'Transkript'**
  String get transcriptTitle;

  /// No description provided for @transcriptNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Transkript bulunamadı'**
  String get transcriptNotFound;

  /// No description provided for @transcriptRefreshFailed.
  ///
  /// In tr, this message translates to:
  /// **'Transkript yenilenemedi'**
  String get transcriptRefreshFailed;

  /// No description provided for @transcriptLoading.
  ///
  /// In tr, this message translates to:
  /// **'Transkript yükleniyor...'**
  String get transcriptLoading;

  /// No description provided for @refreshTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Yenile'**
  String get refreshTooltip;

  /// No description provided for @pdfNotFound.
  ///
  /// In tr, this message translates to:
  /// **'PDF dosyası bulunamadı'**
  String get pdfNotFound;

  /// No description provided for @userManualTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Kılavuzu'**
  String get userManualTitle;

  /// No description provided for @userManualNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Kılavuzu bulunamadı'**
  String get userManualNotFound;

  /// No description provided for @userManualRefreshFailed.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Kılavuzu yenilenemedi'**
  String get userManualRefreshFailed;

  /// No description provided for @userManualLoading.
  ///
  /// In tr, this message translates to:
  /// **'Kullanım Kılavuzu yükleniyor...'**
  String get userManualLoading;

  /// No description provided for @personalInfoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Özlük Bilgileri'**
  String get personalInfoTitle;

  /// No description provided for @personalInfoNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Özlük Bilgileri bulunamadı'**
  String get personalInfoNotFound;

  /// No description provided for @personalInfoRefreshFailed.
  ///
  /// In tr, this message translates to:
  /// **'Özlük bilgileri yenilenemedi'**
  String get personalInfoRefreshFailed;

  /// No description provided for @personalInfoLoading.
  ///
  /// In tr, this message translates to:
  /// **'Özlük Bilgileri yükleniyor...'**
  String get personalInfoLoading;

  /// No description provided for @yoksisBannerText.
  ///
  /// In tr, this message translates to:
  /// **'E-Posta ve Cep Telefonu bilgileriniz YÖKSİS\'e aktarılacaktır.'**
  String get yoksisBannerText;

  /// No description provided for @contactInfoCardTitle.
  ///
  /// In tr, this message translates to:
  /// **'İLETİŞİM BİLGİLERİ'**
  String get contactInfoCardTitle;

  /// No description provided for @addressInfoCardTitle.
  ///
  /// In tr, this message translates to:
  /// **'ADRES BİLGİLERİ'**
  String get addressInfoCardTitle;

  /// No description provided for @financialInfoCardTitle.
  ///
  /// In tr, this message translates to:
  /// **'BANKA BİLGİLERİ'**
  String get financialInfoCardTitle;

  /// No description provided for @phone1Label.
  ///
  /// In tr, this message translates to:
  /// **'1. Cep Telefonu'**
  String get phone1Label;

  /// No description provided for @phone2Label.
  ///
  /// In tr, this message translates to:
  /// **'2. Cep Telefonu'**
  String get phone2Label;

  /// No description provided for @email1Label.
  ///
  /// In tr, this message translates to:
  /// **'1. E-Posta'**
  String get email1Label;

  /// No description provided for @email2Label.
  ///
  /// In tr, this message translates to:
  /// **'2. E-Posta'**
  String get email2Label;

  /// No description provided for @familyAddressLabel.
  ///
  /// In tr, this message translates to:
  /// **'Aile'**
  String get familyAddressLabel;

  /// No description provided for @residentialAddressLabel.
  ///
  /// In tr, this message translates to:
  /// **'İkamet'**
  String get residentialAddressLabel;

  /// No description provided for @ibanLabel.
  ///
  /// In tr, this message translates to:
  /// **'IBAN'**
  String get ibanLabel;

  /// No description provided for @notSpecified.
  ///
  /// In tr, this message translates to:
  /// **'Belirtilmemiş'**
  String get notSpecified;

  /// No description provided for @editButtonTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get editButtonTooltip;

  /// No description provided for @updateBankInfoSheetTitle.
  ///
  /// In tr, this message translates to:
  /// **'Banka Bilgilerini Güncelle'**
  String get updateBankInfoSheetTitle;

  /// No description provided for @updateContactInfoSheetTitle.
  ///
  /// In tr, this message translates to:
  /// **'İletişim Bilgilerini Güncelle'**
  String get updateContactInfoSheetTitle;

  /// No description provided for @bankNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Banka Adı'**
  String get bankNameLabel;

  /// No description provided for @saveButton.
  ///
  /// In tr, this message translates to:
  /// **'KAYDET'**
  String get saveButton;

  /// No description provided for @demoSavedMessage.
  ///
  /// In tr, this message translates to:
  /// **'Toplantı Demosu: Bilgiler başarıyla güncellendi (gibi yapıldı) 🎉'**
  String get demoSavedMessage;

  /// No description provided for @midtermAbbr.
  ///
  /// In tr, this message translates to:
  /// **'V'**
  String get midtermAbbr;

  /// No description provided for @finalAbbr.
  ///
  /// In tr, this message translates to:
  /// **'F'**
  String get finalAbbr;

  /// No description provided for @makeupAbbr.
  ///
  /// In tr, this message translates to:
  /// **'B'**
  String get makeupAbbr;

  /// No description provided for @monthJan.
  ///
  /// In tr, this message translates to:
  /// **'Oca'**
  String get monthJan;

  /// No description provided for @monthFeb.
  ///
  /// In tr, this message translates to:
  /// **'Şub'**
  String get monthFeb;

  /// No description provided for @monthMar.
  ///
  /// In tr, this message translates to:
  /// **'Mar'**
  String get monthMar;

  /// No description provided for @monthApr.
  ///
  /// In tr, this message translates to:
  /// **'Nis'**
  String get monthApr;

  /// No description provided for @monthMay.
  ///
  /// In tr, this message translates to:
  /// **'May'**
  String get monthMay;

  /// No description provided for @monthJun.
  ///
  /// In tr, this message translates to:
  /// **'Haz'**
  String get monthJun;

  /// No description provided for @monthJul.
  ///
  /// In tr, this message translates to:
  /// **'Tem'**
  String get monthJul;

  /// No description provided for @monthAug.
  ///
  /// In tr, this message translates to:
  /// **'Ağu'**
  String get monthAug;

  /// No description provided for @monthSep.
  ///
  /// In tr, this message translates to:
  /// **'Eyl'**
  String get monthSep;

  /// No description provided for @monthOct.
  ///
  /// In tr, this message translates to:
  /// **'Ekim'**
  String get monthOct;

  /// No description provided for @monthNov.
  ///
  /// In tr, this message translates to:
  /// **'Kas'**
  String get monthNov;

  /// No description provided for @monthDec.
  ///
  /// In tr, this message translates to:
  /// **'Ara'**
  String get monthDec;

  /// No description provided for @studentFileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci Dosyası'**
  String get studentFileTitle;

  /// No description provided for @studentFileNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci Dosyası bulunamadı'**
  String get studentFileNotFound;

  /// No description provided for @studentFileRefreshFailed.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci Dosyası yenilenemedi'**
  String get studentFileRefreshFailed;

  /// No description provided for @studentFileLoading.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci Dosyası yükleniyor...'**
  String get studentFileLoading;

  /// No description provided for @sfGenelBilgiler.
  ///
  /// In tr, this message translates to:
  /// **'Genel Bilgiler'**
  String get sfGenelBilgiler;

  /// No description provided for @sfEgitimBilgileri.
  ///
  /// In tr, this message translates to:
  /// **'Eğitim Bilgileri'**
  String get sfEgitimBilgileri;

  /// No description provided for @sfCezaBilgileri.
  ///
  /// In tr, this message translates to:
  /// **'Ceza Bilgileri'**
  String get sfCezaBilgileri;

  /// No description provided for @sfHazirlikDurumu.
  ///
  /// In tr, this message translates to:
  /// **'Hazırlık Durumu'**
  String get sfHazirlikDurumu;

  /// No description provided for @sfBursVeBelgeler.
  ///
  /// In tr, this message translates to:
  /// **'Burs ve Belgeler'**
  String get sfBursVeBelgeler;

  /// No description provided for @sfKulupToplulukEtk.
  ///
  /// In tr, this message translates to:
  /// **'Kulüp / Topluluk Etkinlikleri'**
  String get sfKulupToplulukEtk;

  /// No description provided for @sfDigerBilgilerEtk.
  ///
  /// In tr, this message translates to:
  /// **'Diğer Bilgiler / Etkinlikler'**
  String get sfDigerBilgilerEtk;

  /// No description provided for @sfKayitDondurma.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Dondurma'**
  String get sfKayitDondurma;

  /// No description provided for @sfOnurYuksekOnur.
  ///
  /// In tr, this message translates to:
  /// **'Onur / Yüksek Onur'**
  String get sfOnurYuksekOnur;

  /// No description provided for @sfYonetimKuruluKarar.
  ///
  /// In tr, this message translates to:
  /// **'Yönetim Kurulu Kararları'**
  String get sfYonetimKuruluKarar;

  /// No description provided for @sfSeminerBilgileri.
  ///
  /// In tr, this message translates to:
  /// **'Seminer Bilgileri'**
  String get sfSeminerBilgileri;

  /// No description provided for @sfYeterlilikBilgileri.
  ///
  /// In tr, this message translates to:
  /// **'Yeterlilik Bilgileri'**
  String get sfYeterlilikBilgileri;

  /// No description provided for @sfProjeBilgileri.
  ///
  /// In tr, this message translates to:
  /// **'Proje Bilgileri'**
  String get sfProjeBilgileri;

  /// No description provided for @sfTezBilgileri.
  ///
  /// In tr, this message translates to:
  /// **'Tez Bilgileri'**
  String get sfTezBilgileri;

  /// No description provided for @sfArastirmaRaporlari.
  ///
  /// In tr, this message translates to:
  /// **'Araştırma / Raporları'**
  String get sfArastirmaRaporlari;

  /// No description provided for @sfTezIzlemeSinavlari.
  ///
  /// In tr, this message translates to:
  /// **'Tez İzleme Sınavları'**
  String get sfTezIzlemeSinavlari;

  /// No description provided for @sfTezSavunmaSinavlari.
  ///
  /// In tr, this message translates to:
  /// **'Tez Savunma Sınavları'**
  String get sfTezSavunmaSinavlari;

  /// No description provided for @noRecords.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt yok'**
  String get noRecords;

  /// No description provided for @gpaHistoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dönem Ortalamaları'**
  String get gpaHistoryTitle;

  /// No description provided for @gpaHistoryEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Henüz akademik geçmişin oluşmamış.'**
  String get gpaHistoryEmpty;

  /// No description provided for @gpaHistorySyncing.
  ///
  /// In tr, this message translates to:
  /// **'Güncelleniyor...'**
  String get gpaHistorySyncing;

  /// No description provided for @gpaHistoryAgnoLabel.
  ///
  /// In tr, this message translates to:
  /// **'Genel Not Ort.'**
  String get gpaHistoryAgnoLabel;

  /// No description provided for @gpaHistoryYanoLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dönem Ort.'**
  String get gpaHistoryYanoLabel;

  /// No description provided for @gpaHistoryTrendUp.
  ///
  /// In tr, this message translates to:
  /// **'+{delta}'**
  String gpaHistoryTrendUp(String delta);

  /// No description provided for @gpaHistoryTrendDown.
  ///
  /// In tr, this message translates to:
  /// **'{delta}'**
  String gpaHistoryTrendDown(String delta);

  /// No description provided for @gpaHistoryCreditsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Kredi'**
  String get gpaHistoryCreditsLabel;

  /// No description provided for @gpaHistoryEctsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Toplam AKTS'**
  String get gpaHistoryEctsLabel;

  /// No description provided for @gpaHistoryCoursesLabel.
  ///
  /// In tr, this message translates to:
  /// **'Alınan Ders Sayısı'**
  String get gpaHistoryCoursesLabel;

  /// No description provided for @enrolledCoursesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alınan Dersler'**
  String get enrolledCoursesTitle;

  /// No description provided for @enrolledCoursesLabel.
  ///
  /// In tr, this message translates to:
  /// **'Alınan Dersler'**
  String get enrolledCoursesLabel;

  /// No description provided for @enrolledCoursesEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Bu dönem için alınan ders bulunamadı'**
  String get enrolledCoursesEmpty;

  /// No description provided for @enrolledCoursesTotalCourses.
  ///
  /// In tr, this message translates to:
  /// **'Ders Sayısı'**
  String get enrolledCoursesTotalCourses;

  /// No description provided for @enrolledCoursesTotalCredits.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Kredi'**
  String get enrolledCoursesTotalCredits;

  /// No description provided for @enrolledCoursesTotalEcts.
  ///
  /// In tr, this message translates to:
  /// **'Toplam AKTS'**
  String get enrolledCoursesTotalEcts;

  /// No description provided for @enrolledCoursesMandatoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Zorunlu'**
  String get enrolledCoursesMandatoryLabel;

  /// No description provided for @enrolledCoursesElectiveLabel.
  ///
  /// In tr, this message translates to:
  /// **'Seçmeli'**
  String get enrolledCoursesElectiveLabel;

  /// No description provided for @enrolledCoursesGradeNotEntered.
  ///
  /// In tr, this message translates to:
  /// **'Not henüz girilmedi'**
  String get enrolledCoursesGradeNotEntered;

  /// No description provided for @enrolledCoursesLegendTitle.
  ///
  /// In tr, this message translates to:
  /// **'Notlandırma ve Durumlar'**
  String get enrolledCoursesLegendTitle;

  /// No description provided for @enrolledCoursesLegendBody.
  ///
  /// In tr, this message translates to:
  /// **'Sol kenardaki renkler ders durumunu gösterir: yeşil = başarılı, turuncu = devam ediyor, kırmızı = başarısız. Z/S rozeti dersin zorunlu (Z) veya seçmeli (S) olduğunu gösterir. Not alanı boş veya \'-\' ise henüz harf notu girilmemiştir.'**
  String get enrolledCoursesLegendBody;

  /// No description provided for @offeredCoursesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Açılan Dersler'**
  String get offeredCoursesTitle;

  /// No description provided for @offeredCoursesSearchHint.
  ///
  /// In tr, this message translates to:
  /// **'Ders kodu veya adı ara'**
  String get offeredCoursesSearchHint;

  /// No description provided for @offeredCoursesClearTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get offeredCoursesClearTooltip;

  /// No description provided for @offeredCoursesFilterAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get offeredCoursesFilterAll;

  /// No description provided for @offeredCoursesFilterClass1.
  ///
  /// In tr, this message translates to:
  /// **'1. Sınıf'**
  String get offeredCoursesFilterClass1;

  /// No description provided for @offeredCoursesFilterClass2.
  ///
  /// In tr, this message translates to:
  /// **'2. Sınıf'**
  String get offeredCoursesFilterClass2;

  /// No description provided for @offeredCoursesFilterClass3.
  ///
  /// In tr, this message translates to:
  /// **'3. Sınıf'**
  String get offeredCoursesFilterClass3;

  /// No description provided for @offeredCoursesFilterClass4.
  ///
  /// In tr, this message translates to:
  /// **'4. Sınıf'**
  String get offeredCoursesFilterClass4;

  /// No description provided for @offeredCoursesEctsLabel.
  ///
  /// In tr, this message translates to:
  /// **'AKTS: {ects}'**
  String offeredCoursesEctsLabel(String ects);

  /// No description provided for @offeredCoursesMandatory.
  ///
  /// In tr, this message translates to:
  /// **'Zorunlu'**
  String get offeredCoursesMandatory;

  /// No description provided for @offeredCoursesElective.
  ///
  /// In tr, this message translates to:
  /// **'Seçmeli'**
  String get offeredCoursesElective;

  /// No description provided for @offeredCoursesBranchLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şube: {branch}'**
  String offeredCoursesBranchLabel(String branch);

  /// No description provided for @offeredCoursesHoursLabel.
  ///
  /// In tr, this message translates to:
  /// **'T: {t} | U: {u} | L: {l}'**
  String offeredCoursesHoursLabel(String t, String u, String l);

  /// No description provided for @offeredCoursesCreditLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kredi: {credit}'**
  String offeredCoursesCreditLabel(String credit);

  /// No description provided for @offeredCoursesEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ders Bulunamadı'**
  String get offeredCoursesEmptyTitle;

  /// No description provided for @offeredCoursesEmptySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Arama veya sınıf filtresini değiştirerek tekrar deneyebilirsin.'**
  String get offeredCoursesEmptySubtitle;

  /// No description provided for @offeredCoursesClearSearchButton.
  ///
  /// In tr, this message translates to:
  /// **'Aramayı Temizle'**
  String get offeredCoursesClearSearchButton;

  /// No description provided for @tuitionTitle.
  ///
  /// In tr, this message translates to:
  /// **'Harç Bilgileri'**
  String get tuitionTitle;

  /// No description provided for @tuitionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Harç Bilgileri'**
  String get tuitionLabel;

  /// No description provided for @tuitionNoDebtSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Harç borcunuz bulunmamaktadır.'**
  String get tuitionNoDebtSubtitle;

  /// No description provided for @tuitionDebtSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Son ödeme tarihini kaçırmayınız.'**
  String get tuitionDebtSubtitle;

  /// No description provided for @tuitionSummaryPreviousBalance.
  ///
  /// In tr, this message translates to:
  /// **'Önceki Bakiye'**
  String get tuitionSummaryPreviousBalance;

  /// No description provided for @tuitionSummaryTermFee.
  ///
  /// In tr, this message translates to:
  /// **'Dönemlik Ücret'**
  String get tuitionSummaryTermFee;

  /// No description provided for @tuitionSummaryTotalPayable.
  ///
  /// In tr, this message translates to:
  /// **'Ödenmesi Gereken'**
  String get tuitionSummaryTotalPayable;

  /// No description provided for @tuitionSummaryTotalPaid.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi'**
  String get tuitionSummaryTotalPaid;

  /// No description provided for @tuitionTransactionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Harç Hareketleri'**
  String get tuitionTransactionsTitle;

  /// No description provided for @tuitionPaidBadge.
  ///
  /// In tr, this message translates to:
  /// **'Ödendi'**
  String get tuitionPaidBadge;

  /// No description provided for @tuitionPendingBadge.
  ///
  /// In tr, this message translates to:
  /// **'Bekliyor'**
  String get tuitionPendingBadge;

  /// No description provided for @tuitionAccrualDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tahakkuk'**
  String get tuitionAccrualDateLabel;

  /// No description provided for @tuitionPaymentDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme'**
  String get tuitionPaymentDateLabel;

  /// No description provided for @tuitionNoPayment.
  ///
  /// In tr, this message translates to:
  /// **'Ödeme Yapılmadı'**
  String get tuitionNoPayment;

  /// No description provided for @tuitionRefundLabel.
  ///
  /// In tr, this message translates to:
  /// **'İade'**
  String get tuitionRefundLabel;

  /// No description provided for @tuitionEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Harç Kaydınız Bulunmuyor'**
  String get tuitionEmptyTitle;

  /// No description provided for @tuitionEmptySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Şu anda görüntülenecek bir harç hareketi bulunamadı.'**
  String get tuitionEmptySubtitle;

  /// No description provided for @courseRegistrationTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ders Kayıt Özeti'**
  String get courseRegistrationTitle;

  /// No description provided for @courseRegistrationLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ders Kayıt\nÖzeti'**
  String get courseRegistrationLabel;

  /// No description provided for @courseRegistrationStudentApproval.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenci'**
  String get courseRegistrationStudentApproval;

  /// No description provided for @courseRegistrationAdvisorApproval.
  ///
  /// In tr, this message translates to:
  /// **'Danışman'**
  String get courseRegistrationAdvisorApproval;

  /// No description provided for @courseRegistrationInfoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt ve Harç Bilgileri'**
  String get courseRegistrationInfoTitle;

  /// No description provided for @courseRegistrationTotalCourses.
  ///
  /// In tr, this message translates to:
  /// **'Toplam Seçilen'**
  String get courseRegistrationTotalCourses;

  /// No description provided for @courseRegistrationTotalCredits.
  ///
  /// In tr, this message translates to:
  /// **'Kredi'**
  String get courseRegistrationTotalCredits;

  /// No description provided for @courseRegistrationTotalEcts.
  ///
  /// In tr, this message translates to:
  /// **'AKTS'**
  String get courseRegistrationTotalEcts;

  /// No description provided for @courseRegistrationMandatory.
  ///
  /// In tr, this message translates to:
  /// **'Zorunlu'**
  String get courseRegistrationMandatory;

  /// No description provided for @courseRegistrationElective.
  ///
  /// In tr, this message translates to:
  /// **'Seçmeli'**
  String get courseRegistrationElective;

  /// No description provided for @courseRegistrationClassYear.
  ///
  /// In tr, this message translates to:
  /// **'Sınıf'**
  String get courseRegistrationClassYear;

  /// No description provided for @courseRegistrationTu.
  ///
  /// In tr, this message translates to:
  /// **'T+U'**
  String get courseRegistrationTu;

  /// No description provided for @courseRegistrationCredit.
  ///
  /// In tr, this message translates to:
  /// **'Kredi'**
  String get courseRegistrationCredit;

  /// No description provided for @courseRegistrationEcts.
  ///
  /// In tr, this message translates to:
  /// **'AKTS'**
  String get courseRegistrationEcts;

  /// No description provided for @courseRegistrationNoCourses.
  ///
  /// In tr, this message translates to:
  /// **'Seçili ders bulunamadı.'**
  String get courseRegistrationNoCourses;

  /// No description provided for @courseRegistrationInfoGpa.
  ///
  /// In tr, this message translates to:
  /// **'Genel Ortalama'**
  String get courseRegistrationInfoGpa;

  /// No description provided for @courseRegistrationInfoGeneralBalance.
  ///
  /// In tr, this message translates to:
  /// **'Genel Bakiye'**
  String get courseRegistrationInfoGeneralBalance;

  /// No description provided for @courseRegistrationInfoPreviousBalance.
  ///
  /// In tr, this message translates to:
  /// **'Önceki Dönem Bakiye'**
  String get courseRegistrationInfoPreviousBalance;

  /// No description provided for @courseRegistrationInfoTermFee.
  ///
  /// In tr, this message translates to:
  /// **'Dönemlik Ücret'**
  String get courseRegistrationInfoTermFee;

  /// No description provided for @courseRegistrationInfoTotalPayable.
  ///
  /// In tr, this message translates to:
  /// **'Ödenmesi Gereken Toplam Ücret'**
  String get courseRegistrationInfoTotalPayable;

  /// No description provided for @courseRegistrationInfoTotalPaid.
  ///
  /// In tr, this message translates to:
  /// **'Ödenen Toplam Ücret'**
  String get courseRegistrationInfoTotalPaid;

  /// No description provided for @interactiveTranscriptDisclaimerTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bilgilendirme'**
  String get interactiveTranscriptDisclaimerTitle;

  /// No description provided for @interactiveTranscriptDisclaimerBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu ekrandaki işlemler sistem üzerinde herhangi bir değişiklik yapılmadan, sadece bilgilendirme amaçlı olarak yapılmaktadır. Veriler üzerinde herhangi bir etkisi yoktur. Gerçek not ortalamanızı transkript üzerinden kontrol ediniz. Ortalamanız AKTS ye göre hesaplanmaktadır'**
  String get interactiveTranscriptDisclaimerBody;

  /// No description provided for @interactiveTranscriptLegendTitle.
  ///
  /// In tr, this message translates to:
  /// **'Lejant'**
  String get interactiveTranscriptLegendTitle;

  /// No description provided for @interactiveTranscriptLegendFailed.
  ///
  /// In tr, this message translates to:
  /// **'Kırmızı = Başarısız Dersler'**
  String get interactiveTranscriptLegendFailed;

  /// No description provided for @interactiveTranscriptLegendExempt.
  ///
  /// In tr, this message translates to:
  /// **'Gri = Muaf olunan dersler'**
  String get interactiveTranscriptLegendExempt;

  /// No description provided for @interactiveTranscriptLegendReplaced.
  ///
  /// In tr, this message translates to:
  /// **'Turuncu = Değiştirilen Dersler'**
  String get interactiveTranscriptLegendReplaced;

  /// No description provided for @interactiveTranscriptDepartmentLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bölüm'**
  String get interactiveTranscriptDepartmentLabel;

  /// No description provided for @interactiveTranscriptCgpaLabel.
  ///
  /// In tr, this message translates to:
  /// **'Genel Ort.'**
  String get interactiveTranscriptCgpaLabel;

  /// No description provided for @interactiveTranscriptTotalEctsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Toplam AKTS'**
  String get interactiveTranscriptTotalEctsLabel;

  /// No description provided for @interactiveTranscriptTermGpaLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dönem Ort.'**
  String get interactiveTranscriptTermGpaLabel;

  /// No description provided for @interactiveTranscriptTermEctsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dönem AKTS'**
  String get interactiveTranscriptTermEctsLabel;

  /// No description provided for @interactiveTranscriptChipCreditLabel.
  ///
  /// In tr, this message translates to:
  /// **'Krd'**
  String get interactiveTranscriptChipCreditLabel;

  /// No description provided for @interactiveTranscriptChipEctsLabel.
  ///
  /// In tr, this message translates to:
  /// **'AKTS'**
  String get interactiveTranscriptChipEctsLabel;

  /// No description provided for @interactiveTranscriptChipScoreLabel.
  ///
  /// In tr, this message translates to:
  /// **'Puan'**
  String get interactiveTranscriptChipScoreLabel;

  /// No description provided for @interactiveTranscriptEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'İnteraktif transkript bulunamadı'**
  String get interactiveTranscriptEmptyTitle;

  /// No description provided for @interactiveTranscriptEmptySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Şu an görüntülenecek bir kayıt yok veya yüklenemedi.'**
  String get interactiveTranscriptEmptySubtitle;

  /// No description provided for @interactiveTranscriptSyncingTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Güncelleniyor...'**
  String get interactiveTranscriptSyncingTooltip;

  /// No description provided for @interactiveTranscriptLoadFailed.
  ///
  /// In tr, this message translates to:
  /// **'İnteraktif transkript yüklenemedi'**
  String get interactiveTranscriptLoadFailed;

  /// No description provided for @curriculumStatusLabel.
  ///
  /// In tr, this message translates to:
  /// **'Müfredat\nDurumu'**
  String get curriculumStatusLabel;

  /// No description provided for @curriculumStatusTitle.
  ///
  /// In tr, this message translates to:
  /// **'Müfredat Durumu'**
  String get curriculumStatusTitle;

  /// No description provided for @curriculumLegendTitle.
  ///
  /// In tr, this message translates to:
  /// **'Müfredat Lejantı'**
  String get curriculumLegendTitle;

  /// No description provided for @curriculumLoadFailed.
  ///
  /// In tr, this message translates to:
  /// **'Müfredat durumu yüklenemedi'**
  String get curriculumLoadFailed;

  /// No description provided for @curriculumEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Müfredat kaydı bulunamadı'**
  String get curriculumEmptyTitle;

  /// No description provided for @curriculumEmptySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Şu an görüntülenecek müfredat verisi yok veya yüklenemedi.'**
  String get curriculumEmptySubtitle;

  /// No description provided for @curriculumProgressLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mezuniyet İlerlemesi'**
  String get curriculumProgressLabel;

  /// No description provided for @curriculumProgressPercent.
  ///
  /// In tr, this message translates to:
  /// **'%{percent} tamamlandı'**
  String curriculumProgressPercent(int percent);

  /// No description provided for @curriculumHeroPassedEcts.
  ///
  /// In tr, this message translates to:
  /// **'Başarılı AKTS'**
  String get curriculumHeroPassedEcts;

  /// No description provided for @curriculumHeroRemainingEcts.
  ///
  /// In tr, this message translates to:
  /// **'Kalan AKTS'**
  String get curriculumHeroRemainingEcts;

  /// No description provided for @curriculumHeroGpa.
  ///
  /// In tr, this message translates to:
  /// **'Genel Ort.'**
  String get curriculumHeroGpa;

  /// No description provided for @curriculumCourseRequired.
  ///
  /// In tr, this message translates to:
  /// **'Zorunlu'**
  String get curriculumCourseRequired;

  /// No description provided for @curriculumCourseElective.
  ///
  /// In tr, this message translates to:
  /// **'Seçmeli'**
  String get curriculumCourseElective;

  /// No description provided for @curriculumCourseCredit.
  ///
  /// In tr, this message translates to:
  /// **'Kredi'**
  String get curriculumCourseCredit;

  /// No description provided for @curriculumCourseEcts.
  ///
  /// In tr, this message translates to:
  /// **'AKTS'**
  String get curriculumCourseEcts;

  /// No description provided for @curriculumTakenTerm.
  ///
  /// In tr, this message translates to:
  /// **'Alınan Dönem'**
  String get curriculumTakenTerm;

  /// No description provided for @curriculumCourseNotTakenHint.
  ///
  /// In tr, this message translates to:
  /// **'Bu ders henüz alınmamış görünüyor.'**
  String get curriculumCourseNotTakenHint;

  /// No description provided for @curriculumStatusPassed.
  ///
  /// In tr, this message translates to:
  /// **'Geçildi'**
  String get curriculumStatusPassed;

  /// No description provided for @curriculumStatusFailed.
  ///
  /// In tr, this message translates to:
  /// **'Başarısız'**
  String get curriculumStatusFailed;

  /// No description provided for @curriculumStatusActive.
  ///
  /// In tr, this message translates to:
  /// **'Aktif / Ortalama Dışı'**
  String get curriculumStatusActive;

  /// No description provided for @curriculumStatusExempt.
  ///
  /// In tr, this message translates to:
  /// **'Muaf'**
  String get curriculumStatusExempt;

  /// No description provided for @curriculumStatusNotTaken.
  ///
  /// In tr, this message translates to:
  /// **'Alınmadı'**
  String get curriculumStatusNotTaken;

  /// No description provided for @curriculumTermCompleted.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlandı'**
  String get curriculumTermCompleted;

  /// No description provided for @curriculumTermInProgress.
  ///
  /// In tr, this message translates to:
  /// **'Aktif'**
  String get curriculumTermInProgress;

  /// No description provided for @curriculumTermMissingEcts.
  ///
  /// In tr, this message translates to:
  /// **'{ects} AKTS eksik'**
  String curriculumTermMissingEcts(String ects);

  /// No description provided for @curriculumTermCourseCount.
  ///
  /// In tr, this message translates to:
  /// **'ders'**
  String get curriculumTermCourseCount;

  /// No description provided for @settingsDataSectionTitle.
  ///
  /// In tr, this message translates to:
  /// **'Veri'**
  String get settingsDataSectionTitle;

  /// No description provided for @settingsClearLocalData.
  ///
  /// In tr, this message translates to:
  /// **'Yerel Verileri Temizle'**
  String get settingsClearLocalData;

  /// No description provided for @settingsClearLocalDataSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Önbellek ve oturum verileri silinir, tekrar giriş yapmanız gerekir.'**
  String get settingsClearLocalDataSubtitle;

  /// No description provided for @settingsClearLocalDataConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Emin misiniz?'**
  String get settingsClearLocalDataConfirmTitle;

  /// No description provided for @settingsClearLocalDataConfirmMessage.
  ///
  /// In tr, this message translates to:
  /// **'Tüm yerel veriler silinecek. Bu işlem geri alınamaz.'**
  String get settingsClearLocalDataConfirmMessage;

  /// No description provided for @settingsClearLocalDataConfirmButton.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get settingsClearLocalDataConfirmButton;

  /// No description provided for @settingsClearLocalDataCancelButton.
  ///
  /// In tr, this message translates to:
  /// **'İptal'**
  String get settingsClearLocalDataCancelButton;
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
