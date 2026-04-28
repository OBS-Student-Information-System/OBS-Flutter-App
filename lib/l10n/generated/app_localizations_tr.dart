// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get loginTitle => 'Giriş Yap';

  @override
  String get usernameLabel => 'Öğrenci No';

  @override
  String get usernameHint => '123456789';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get passwordHint => '••••••';

  @override
  String get captchaLabel => 'Güvenlik Kodu';

  @override
  String get captchaHint => '123';

  @override
  String get loginButton => 'Giriş Yap';

  @override
  String get quickLoginTitle => 'Öğrenci No';

  @override
  String get switchUserButton => 'Başka Kullanıcı';

  @override
  String get footerCopyright => '© 2026 OBS Mobile';

  @override
  String get gradesTitle => 'Notlarım';

  @override
  String get noGradesFound => 'Bu dönem kayıtlı ders bulunamadı';

  @override
  String get termLabel => 'Dönem:';

  @override
  String get courseCodeLabel => 'Ders Kodu';

  @override
  String get midtermLabel => 'Vize';

  @override
  String get finalLabel => 'Final';

  @override
  String get makeupLabel => 'Bütünleme';

  @override
  String get letterGradeLabel => 'Harf Notu';

  @override
  String get homeTitle => 'Ana Sayfa';

  @override
  String get gradesModuleTitle => 'Notlar';

  @override
  String get transcriptModuleTitle => 'Transkript';

  @override
  String updatedMinutesAgo(int minutes) {
    return '$minutes dakika önce güncellendi';
  }

  @override
  String updatedHoursAgo(int hours) {
    return '$hours saat önce güncellendi';
  }

  @override
  String updatedAtDate(String date) {
    return '$date tarihinde güncellendi';
  }

  @override
  String get errorOccurred => 'Bir hata oluştu';

  @override
  String get sessionExpired => 'Oturum süresi doldu. Lütfen yenileyin.';

  @override
  String get invalidCredentials => 'Giriş başarısız, bilgileri kontrol edin.';

  @override
  String get connectionError => 'Bağlantı hatası';

  @override
  String get academicCalendarTitle => 'Akademik Takvim';

  @override
  String get calendarNowTag => 'ŞİMDİ';

  @override
  String get calendarEmpty => 'Takvim bilgisi bulunamadı.';

  @override
  String calendarError(String error) {
    return 'Takvim yüklenemedi: $error';
  }

  @override
  String get captchaFormatError => 'Captcha verisi hatalı formatta geldi';

  @override
  String captchaLoadError(String error) {
    return 'Captcha yüklenemedi: $error';
  }

  @override
  String get captchaWaitMessage => 'Lütfen captcha yüklenmesini bekleyin';

  @override
  String get changeThemeTooltip => 'Tema Değiştir';

  @override
  String errorWithDetail(String error) {
    return 'Hata: $error';
  }

  @override
  String get retryButton => 'Tekrar Dene';

  @override
  String get retryLabel => 'Tekrar';

  @override
  String configError(String error) {
    return 'Yapılandırma Hatası: $error';
  }

  @override
  String get networkFailureMessage => 'İnternet bağlantınızı kontrol edin';

  @override
  String get authFailureMessage => 'Oturum süresi doldu';

  @override
  String get cacheFailureMessage => 'Veri okuma hatası';

  @override
  String get greetingMorning => 'Günaydın';

  @override
  String get greetingAfternoon => 'İyi Günler';

  @override
  String get greetingEvening => 'İyi Akşamlar';

  @override
  String get greetingNight => 'İyi Geceler';

  @override
  String get loadingText => 'Yükleniyor...';

  @override
  String get helloFallback => 'Merhaba';

  @override
  String get logoutButton => 'Çıkış Yap';

  @override
  String get studentFallbackName => 'Öğrenci';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsAppearanceTitle => 'Görünüm';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsHighContrastTitle => 'Yüksek Kontrast Modu';

  @override
  String get settingsHighContrastSubtitle =>
      'Karanlık modda en iyi okunabilirlik için saf siyah yüzeyler ve saf beyaz metin kullanır.';

  @override
  String get settingsReadabilityTitle => 'Okunabilirlik';

  @override
  String settingsTextScaleLabel(String scale) {
    return 'Metin Boyutu: ${scale}x';
  }

  @override
  String get settingsTextPreview =>
      'Önizleme metni anında güncellenir; boyutu rahat okuyana kadar ayarlayabilirsiniz.';

  @override
  String get settingsDyslexicFontTitle => 'Disleksi Dostu Yazı Tipi';

  @override
  String get settingsDyslexicFontSubtitle =>
      'Uygulama genelinde OpenDyslexic yazı tipine geçer.';

  @override
  String get settingsLocalizationTitle => 'Dil ve Bölge';

  @override
  String get settingsAppLanguageTitle => 'Uygulama Dili';

  @override
  String get settingsAppLanguageSubtitle =>
      'Uygulamada kullanılacak dili seçin.';

  @override
  String get settingsLanguageTurkish => 'Türkçe';

  @override
  String get settingsLanguageEnglish => 'İngilizce';

  @override
  String get currentLessonTag => 'ŞU ANKİ DERS';

  @override
  String get nextLessonTag => 'SIRADAKİ DERS';

  @override
  String get viewScheduleCta => 'Programı Gör →';

  @override
  String get dailyMenuTitle => 'GÜNÜN MENÜSÜ';

  @override
  String calorieLabel(int calorie) {
    return '$calorie Kalori';
  }

  @override
  String get freeTimeTag => 'KEYFİNE BAK';

  @override
  String get classesOverTitle => 'Dersler Bitti! 🎉';

  @override
  String get freeTimeSubtitle =>
      'Şimdilik yapacak bir şey yok. İyi dinlenmeler!';

  @override
  String get foodMenuTitle => 'Yemek Menüsü';

  @override
  String get noFoodService => 'Bugün yemek hizmeti yok';

  @override
  String get academicCalendarWidget => 'Akademik Takvim';

  @override
  String get toFinalsLabel => 'Finallere';

  @override
  String daysRemaining(String days) {
    return '$days Gün';
  }

  @override
  String get remainingLabel => 'kaldı';

  @override
  String get gradesWidgetTitle => 'Notlar';

  @override
  String get agnoLabel => 'AGNO';

  @override
  String get noAgnoInfo => 'AGNO Bilgisi Yok';

  @override
  String get allGradesCta => 'Tüm Notlar';

  @override
  String get favoritesTitle => 'Favoriler';

  @override
  String get favoritesAddButton => 'Ekle';

  @override
  String get favoritesEditTitle => 'Favorileri Düzenle';

  @override
  String get favoritesSaveButton => 'Kaydet';

  @override
  String get otherModulesTitle => 'Diğer Modüller';

  @override
  String get transcriptLabel => 'Transkript';

  @override
  String get interactiveTranscriptLabel => 'İnteraktif Transkript';

  @override
  String get examCalendarLabel => 'Sınav\nTakvimi';

  @override
  String get departmentScheduleLabel => 'Bölüm\nProgramı';

  @override
  String get departmentScheduleTitle => 'Bölüm Programı';

  @override
  String get termAverageLabel => 'Dönem\nOrtalama';

  @override
  String get advisorLabel => 'Danışman';

  @override
  String get comingSoonMessage => 'Bu özellik yakında eklenecek ✨';

  @override
  String get scheduleTitle => 'Ders Programı';

  @override
  String get dayMon => 'PZT';

  @override
  String get dayTue => 'SAL';

  @override
  String get dayWed => 'ÇAR';

  @override
  String get dayThu => 'PER';

  @override
  String get dayFri => 'CUM';

  @override
  String get noClassToday => 'Bugün ders yok, keyfine bak!';

  @override
  String get nowBadge => 'ŞİMDİ';

  @override
  String get transcriptTitle => 'Transkript';

  @override
  String get transcriptNotFound => 'Transkript bulunamadı';

  @override
  String get transcriptRefreshFailed => 'Transkript yenilenemedi';

  @override
  String get transcriptLoading => 'Transkript yükleniyor...';

  @override
  String get refreshTooltip => 'Yenile';

  @override
  String get pdfNotFound => 'PDF dosyası bulunamadı';

  @override
  String get userManualTitle => 'Kullanım Kılavuzu';

  @override
  String get userManualNotFound => 'Kullanım Kılavuzu bulunamadı';

  @override
  String get userManualRefreshFailed => 'Kullanım Kılavuzu yenilenemedi';

  @override
  String get userManualLoading => 'Kullanım Kılavuzu yükleniyor...';

  @override
  String get personalInfoTitle => 'Özlük Bilgileri';

  @override
  String get personalInfoNotFound => 'Özlük Bilgileri bulunamadı';

  @override
  String get personalInfoRefreshFailed => 'Özlük bilgileri yenilenemedi';

  @override
  String get personalInfoLoading => 'Özlük Bilgileri yükleniyor...';

  @override
  String get yoksisBannerText =>
      'E-Posta ve Cep Telefonu bilgileriniz YÖKSİS\'e aktarılacaktır.';

  @override
  String get contactInfoCardTitle => 'İLETİŞİM BİLGİLERİ';

  @override
  String get addressInfoCardTitle => 'ADRES BİLGİLERİ';

  @override
  String get financialInfoCardTitle => 'BANKA BİLGİLERİ';

  @override
  String get phone1Label => '1. Cep Telefonu';

  @override
  String get phone2Label => '2. Cep Telefonu';

  @override
  String get email1Label => '1. E-Posta';

  @override
  String get email2Label => '2. E-Posta';

  @override
  String get familyAddressLabel => 'Aile';

  @override
  String get residentialAddressLabel => 'İkamet';

  @override
  String get ibanLabel => 'IBAN';

  @override
  String get notSpecified => 'Belirtilmemiş';

  @override
  String get editButtonTooltip => 'Düzenle';

  @override
  String get updateBankInfoSheetTitle => 'Banka Bilgilerini Güncelle';

  @override
  String get updateContactInfoSheetTitle => 'İletişim Bilgilerini Güncelle';

  @override
  String get bankNameLabel => 'Banka Adı';

  @override
  String get saveButton => 'KAYDET';

  @override
  String get demoSavedMessage =>
      'Toplantı Demosu: Bilgiler başarıyla güncellendi (gibi yapıldı) 🎉';

  @override
  String get midtermAbbr => 'V';

  @override
  String get finalAbbr => 'F';

  @override
  String get makeupAbbr => 'B';

  @override
  String get monthJan => 'Oca';

  @override
  String get monthFeb => 'Şub';

  @override
  String get monthMar => 'Mar';

  @override
  String get monthApr => 'Nis';

  @override
  String get monthMay => 'May';

  @override
  String get monthJun => 'Haz';

  @override
  String get monthJul => 'Tem';

  @override
  String get monthAug => 'Ağu';

  @override
  String get monthSep => 'Eyl';

  @override
  String get monthOct => 'Ekim';

  @override
  String get monthNov => 'Kas';

  @override
  String get monthDec => 'Ara';

  @override
  String get studentFileTitle => 'Öğrenci Dosyası';

  @override
  String get studentFileNotFound => 'Öğrenci Dosyası bulunamadı';

  @override
  String get studentFileRefreshFailed => 'Öğrenci Dosyası yenilenemedi';

  @override
  String get studentFileLoading => 'Öğrenci Dosyası yükleniyor...';

  @override
  String get sfGenelBilgiler => 'Genel Bilgiler';

  @override
  String get sfEgitimBilgileri => 'Eğitim Bilgileri';

  @override
  String get sfCezaBilgileri => 'Ceza Bilgileri';

  @override
  String get sfHazirlikDurumu => 'Hazırlık Durumu';

  @override
  String get sfBursVeBelgeler => 'Burs ve Belgeler';

  @override
  String get sfKulupToplulukEtk => 'Kulüp / Topluluk Etkinlikleri';

  @override
  String get sfDigerBilgilerEtk => 'Diğer Bilgiler / Etkinlikler';

  @override
  String get sfKayitDondurma => 'Kayıt Dondurma';

  @override
  String get sfOnurYuksekOnur => 'Onur / Yüksek Onur';

  @override
  String get sfYonetimKuruluKarar => 'Yönetim Kurulu Kararları';

  @override
  String get sfSeminerBilgileri => 'Seminer Bilgileri';

  @override
  String get sfYeterlilikBilgileri => 'Yeterlilik Bilgileri';

  @override
  String get sfProjeBilgileri => 'Proje Bilgileri';

  @override
  String get sfTezBilgileri => 'Tez Bilgileri';

  @override
  String get sfArastirmaRaporlari => 'Araştırma / Raporları';

  @override
  String get sfTezIzlemeSinavlari => 'Tez İzleme Sınavları';

  @override
  String get sfTezSavunmaSinavlari => 'Tez Savunma Sınavları';

  @override
  String get noRecords => 'Kayıt yok';

  @override
  String get gpaHistoryTitle => 'Dönem Ortalamaları';

  @override
  String get gpaHistoryEmpty => 'Henüz akademik geçmişin oluşmamış.';

  @override
  String get gpaHistorySyncing => 'Güncelleniyor...';

  @override
  String get gpaHistoryAgnoLabel => 'Genel Not Ort.';

  @override
  String get gpaHistoryYanoLabel => 'Dönem Ort.';

  @override
  String gpaHistoryTrendUp(String delta) {
    return '+$delta';
  }

  @override
  String gpaHistoryTrendDown(String delta) {
    return '$delta';
  }

  @override
  String get gpaHistoryCreditsLabel => 'Toplam Kredi';

  @override
  String get gpaHistoryEctsLabel => 'Toplam AKTS';

  @override
  String get gpaHistoryCoursesLabel => 'Alınan Ders Sayısı';

  @override
  String get enrolledCoursesTitle => 'Alınan Dersler';

  @override
  String get enrolledCoursesLabel => 'Alınan Dersler';

  @override
  String get enrolledCoursesEmpty => 'Bu dönem için alınan ders bulunamadı';

  @override
  String get enrolledCoursesTotalCourses => 'Ders Sayısı';

  @override
  String get enrolledCoursesTotalCredits => 'Toplam Kredi';

  @override
  String get enrolledCoursesTotalEcts => 'Toplam AKTS';

  @override
  String get enrolledCoursesMandatoryLabel => 'Zorunlu';

  @override
  String get enrolledCoursesElectiveLabel => 'Seçmeli';

  @override
  String get enrolledCoursesGradeNotEntered => 'Not henüz girilmedi';

  @override
  String get enrolledCoursesLegendTitle => 'Notlandırma ve Durumlar';

  @override
  String get enrolledCoursesLegendBody =>
      'Sol kenardaki renkler ders durumunu gösterir: yeşil = başarılı, turuncu = devam ediyor, kırmızı = başarısız. Z/S rozeti dersin zorunlu (Z) veya seçmeli (S) olduğunu gösterir. Not alanı boş veya \'-\' ise henüz harf notu girilmemiştir.';

  @override
  String get offeredCoursesTitle => 'Açılan Dersler';

  @override
  String get offeredCoursesSearchHint => 'Ders kodu veya adı ara';

  @override
  String get offeredCoursesClearTooltip => 'Temizle';

  @override
  String get offeredCoursesFilterAll => 'Tümü';

  @override
  String get offeredCoursesFilterClass1 => '1. Sınıf';

  @override
  String get offeredCoursesFilterClass2 => '2. Sınıf';

  @override
  String get offeredCoursesFilterClass3 => '3. Sınıf';

  @override
  String get offeredCoursesFilterClass4 => '4. Sınıf';

  @override
  String offeredCoursesEctsLabel(String ects) {
    return 'AKTS: $ects';
  }

  @override
  String get offeredCoursesMandatory => 'Zorunlu';

  @override
  String get offeredCoursesElective => 'Seçmeli';

  @override
  String offeredCoursesBranchLabel(String branch) {
    return 'Şube: $branch';
  }

  @override
  String offeredCoursesHoursLabel(String t, String u, String l) {
    return 'T: $t | U: $u | L: $l';
  }

  @override
  String offeredCoursesCreditLabel(String credit) {
    return 'Kredi: $credit';
  }

  @override
  String get offeredCoursesEmptyTitle => 'Ders Bulunamadı';

  @override
  String get offeredCoursesEmptySubtitle =>
      'Arama veya sınıf filtresini değiştirerek tekrar deneyebilirsin.';

  @override
  String get offeredCoursesClearSearchButton => 'Aramayı Temizle';

  @override
  String get tuitionTitle => 'Harç Bilgileri';

  @override
  String get tuitionLabel => 'Harç Bilgileri';

  @override
  String get tuitionNoDebtSubtitle => 'Harç borcunuz bulunmamaktadır.';

  @override
  String get tuitionDebtSubtitle => 'Son ödeme tarihini kaçırmayınız.';

  @override
  String get tuitionSummaryPreviousBalance => 'Önceki Bakiye';

  @override
  String get tuitionSummaryTermFee => 'Dönemlik Ücret';

  @override
  String get tuitionSummaryTotalPayable => 'Ödenmesi Gereken';

  @override
  String get tuitionSummaryTotalPaid => 'Ödendi';

  @override
  String get tuitionTransactionsTitle => 'Harç Hareketleri';

  @override
  String get tuitionPaidBadge => 'Ödendi';

  @override
  String get tuitionPendingBadge => 'Bekliyor';

  @override
  String get tuitionAccrualDateLabel => 'Tahakkuk';

  @override
  String get tuitionPaymentDateLabel => 'Ödeme';

  @override
  String get tuitionNoPayment => 'Ödeme Yapılmadı';

  @override
  String get tuitionRefundLabel => 'İade';

  @override
  String get tuitionEmptyTitle => 'Harç Kaydınız Bulunmuyor';

  @override
  String get tuitionEmptySubtitle =>
      'Şu anda görüntülenecek bir harç hareketi bulunamadı.';

  @override
  String get courseRegistrationTitle => 'Ders Kayıt Özeti';

  @override
  String get courseRegistrationLabel => 'Ders Kayıt\nÖzeti';

  @override
  String get courseRegistrationStudentApproval => 'Öğrenci';

  @override
  String get courseRegistrationAdvisorApproval => 'Danışman';

  @override
  String get courseRegistrationInfoTitle => 'Kayıt ve Harç Bilgileri';

  @override
  String get courseRegistrationTotalCourses => 'Toplam Seçilen';

  @override
  String get courseRegistrationTotalCredits => 'Kredi';

  @override
  String get courseRegistrationTotalEcts => 'AKTS';

  @override
  String get courseRegistrationMandatory => 'Zorunlu';

  @override
  String get courseRegistrationElective => 'Seçmeli';

  @override
  String get courseRegistrationClassYear => 'Sınıf';

  @override
  String get courseRegistrationTu => 'T+U';

  @override
  String get courseRegistrationCredit => 'Kredi';

  @override
  String get courseRegistrationEcts => 'AKTS';

  @override
  String get courseRegistrationNoCourses => 'Seçili ders bulunamadı.';

  @override
  String get courseRegistrationInfoGpa => 'Genel Ortalama';

  @override
  String get courseRegistrationInfoGeneralBalance => 'Genel Bakiye';

  @override
  String get courseRegistrationInfoPreviousBalance => 'Önceki Dönem Bakiye';

  @override
  String get courseRegistrationInfoTermFee => 'Dönemlik Ücret';

  @override
  String get courseRegistrationInfoTotalPayable =>
      'Ödenmesi Gereken Toplam Ücret';

  @override
  String get courseRegistrationInfoTotalPaid => 'Ödenen Toplam Ücret';

  @override
  String get interactiveTranscriptDisclaimerTitle => 'Bilgilendirme';

  @override
  String get interactiveTranscriptDisclaimerBody =>
      'Bu ekrandaki işlemler sistem üzerinde herhangi bir değişiklik yapılmadan, sadece bilgilendirme amaçlı olarak yapılmaktadır. Veriler üzerinde herhangi bir etkisi yoktur. Gerçek not ortalamanızı transkript üzerinden kontrol ediniz. Ortalamanız AKTS ye göre hesaplanmaktadır';

  @override
  String get interactiveTranscriptLegendTitle => 'Lejant';

  @override
  String get interactiveTranscriptLegendFailed => 'Kırmızı = Başarısız Dersler';

  @override
  String get interactiveTranscriptLegendExempt => 'Gri = Muaf olunan dersler';

  @override
  String get interactiveTranscriptLegendReplaced =>
      'Turuncu = Değiştirilen Dersler';

  @override
  String get interactiveTranscriptDepartmentLabel => 'Bölüm';

  @override
  String get interactiveTranscriptCgpaLabel => 'Genel Ort.';

  @override
  String get interactiveTranscriptTotalEctsLabel => 'Toplam AKTS';

  @override
  String get interactiveTranscriptTermGpaLabel => 'Dönem Ort.';

  @override
  String get interactiveTranscriptTermEctsLabel => 'Dönem AKTS';

  @override
  String get interactiveTranscriptChipCreditLabel => 'Krd';

  @override
  String get interactiveTranscriptChipEctsLabel => 'AKTS';

  @override
  String get interactiveTranscriptChipScoreLabel => 'Puan';

  @override
  String get interactiveTranscriptEmptyTitle =>
      'İnteraktif transkript bulunamadı';

  @override
  String get interactiveTranscriptEmptySubtitle =>
      'Şu an görüntülenecek bir kayıt yok veya yüklenemedi.';

  @override
  String get interactiveTranscriptSyncingTooltip => 'Güncelleniyor...';

  @override
  String get interactiveTranscriptLoadFailed =>
      'İnteraktif transkript yüklenemedi';

  @override
  String get curriculumStatusLabel => 'Müfredat\nDurumu';

  @override
  String get curriculumStatusTitle => 'Müfredat Durumu';

  @override
  String get curriculumLegendTitle => 'Müfredat Lejantı';

  @override
  String get curriculumLoadFailed => 'Müfredat durumu yüklenemedi';

  @override
  String get curriculumEmptyTitle => 'Müfredat kaydı bulunamadı';

  @override
  String get curriculumEmptySubtitle =>
      'Şu an görüntülenecek müfredat verisi yok veya yüklenemedi.';

  @override
  String get curriculumProgressLabel => 'Mezuniyet İlerlemesi';

  @override
  String curriculumProgressPercent(int percent) {
    return '%$percent tamamlandı';
  }

  @override
  String get curriculumHeroPassedEcts => 'Başarılı AKTS';

  @override
  String get curriculumHeroRemainingEcts => 'Kalan AKTS';

  @override
  String get curriculumHeroGpa => 'Genel Ort.';

  @override
  String get curriculumCourseRequired => 'Zorunlu';

  @override
  String get curriculumCourseElective => 'Seçmeli';

  @override
  String get curriculumCourseCredit => 'Kredi';

  @override
  String get curriculumCourseEcts => 'AKTS';

  @override
  String get curriculumTakenTerm => 'Alınan Dönem';

  @override
  String get curriculumCourseNotTakenHint =>
      'Bu ders henüz alınmamış görünüyor.';

  @override
  String get curriculumStatusPassed => 'Geçildi';

  @override
  String get curriculumStatusFailed => 'Başarısız';

  @override
  String get curriculumStatusActive => 'Aktif / Ortalama Dışı';

  @override
  String get curriculumStatusExempt => 'Muaf';

  @override
  String get curriculumStatusNotTaken => 'Alınmadı';

  @override
  String get curriculumTermCompleted => 'Tamamlandı';

  @override
  String get curriculumTermInProgress => 'Aktif';

  @override
  String curriculumTermMissingEcts(String ects) {
    return '$ects AKTS eksik';
  }

  @override
  String get curriculumTermCourseCount => 'ders';

  @override
  String get settingsDataSectionTitle => 'Veri';

  @override
  String get settingsClearLocalData => 'Yerel Verileri Temizle';

  @override
  String get settingsClearLocalDataSubtitle =>
      'Önbellek ve oturum verileri silinir, tekrar giriş yapmanız gerekir.';

  @override
  String get settingsClearLocalDataConfirmTitle => 'Emin misiniz?';

  @override
  String get settingsClearLocalDataConfirmMessage =>
      'Tüm yerel veriler silinecek. Bu işlem geri alınamaz.';

  @override
  String get settingsClearLocalDataConfirmButton => 'Temizle';

  @override
  String get settingsClearLocalDataCancelButton => 'İptal';
}
