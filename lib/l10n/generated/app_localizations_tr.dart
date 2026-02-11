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
}
