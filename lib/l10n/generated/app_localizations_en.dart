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
  String get usernameLabel => 'Student Number';

  @override
  String get usernameHint => '123456789';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => '••••••';

  @override
  String get captchaLabel => 'Security Code';

  @override
  String get captchaHint => '123';

  @override
  String get loginButton => 'Login';

  @override
  String get quickLoginTitle => 'Student Number';

  @override
  String get switchUserButton => 'Switch User';

  @override
  String get footerCopyright => '© 2026 OBS Mobile';

  @override
  String get gradesTitle => 'My Grades';

  @override
  String get noGradesFound => 'No courses found for this term';

  @override
  String get termLabel => 'Term:';

  @override
  String get courseCodeLabel => 'Course Code';

  @override
  String get midtermLabel => 'Midterm';

  @override
  String get finalLabel => 'Final';

  @override
  String get makeupLabel => 'Makeup';

  @override
  String get letterGradeLabel => 'Letter Grade';

  @override
  String get homeTitle => 'Home';

  @override
  String get gradesModuleTitle => 'Grades';

  @override
  String get transcriptModuleTitle => 'Transcript';

  @override
  String updatedMinutesAgo(int minutes) {
    return 'Updated $minutes minutes ago';
  }

  @override
  String updatedHoursAgo(int hours) {
    return 'Updated $hours hours ago';
  }

  @override
  String updatedAtDate(String date) {
    return 'Updated on $date';
  }

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get sessionExpired => 'Session expired. Please refresh.';

  @override
  String get invalidCredentials => 'Login failed, check credentials.';

  @override
  String get connectionError => 'Connection error';

  @override
  String get academicCalendarTitle => 'Academic Calendar';

  @override
  String get calendarNowTag => 'NOW';

  @override
  String get calendarEmpty => 'No calendar data found.';

  @override
  String calendarError(String error) {
    return 'Failed to load calendar: $error';
  }
}
