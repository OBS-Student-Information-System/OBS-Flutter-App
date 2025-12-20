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
  String get username => 'Öğrenci Numarası';

  @override
  String get password => 'Şifre';

  @override
  String get gradesTitle => 'Notlarım';

  @override
  String get offlineWarning =>
      'Çevrimdışı moddasınız. Veriler güncel olmayabilir.';
}
