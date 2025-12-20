// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Login';

  @override
  String get username => 'Student ID';

  @override
  String get password => 'Password';

  @override
  String get gradesTitle => 'My Grades';

  @override
  String get offlineWarning => 'You are offline. Data may be outdated.';
}
