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

  @override
  String get captchaFormatError => 'Captcha data received in invalid format';

  @override
  String captchaLoadError(String error) {
    return 'Failed to load captcha: $error';
  }

  @override
  String get captchaWaitMessage => 'Please wait for captcha to load';

  @override
  String get changeThemeTooltip => 'Change Theme';

  @override
  String errorWithDetail(String error) {
    return 'Error: $error';
  }

  @override
  String get retryButton => 'Try Again';

  @override
  String get retryLabel => 'Retry';

  @override
  String configError(String error) {
    return 'Configuration Error: $error';
  }

  @override
  String get networkFailureMessage => 'Please check your internet connection';

  @override
  String get authFailureMessage => 'Session expired';

  @override
  String get cacheFailureMessage => 'Data read error';

  @override
  String get greetingMorning => 'Good Morning';

  @override
  String get greetingAfternoon => 'Good Afternoon';

  @override
  String get greetingEvening => 'Good Evening';

  @override
  String get greetingNight => 'Good Night';

  @override
  String get loadingText => 'Loading...';

  @override
  String get helloFallback => 'Hello';

  @override
  String get logoutButton => 'Log Out';

  @override
  String get studentFallbackName => 'Student';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearanceTitle => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsHighContrastTitle => 'High Contrast Mode';

  @override
  String get settingsHighContrastSubtitle =>
      'Uses pure black surfaces and pure white text in dark mode for maximum readability.';

  @override
  String get settingsReadabilityTitle => 'Readability';

  @override
  String settingsTextScaleLabel(String scale) {
    return 'Text Size: ${scale}x';
  }

  @override
  String get settingsTextPreview =>
      'Preview text updates instantly so you can tune readability.';

  @override
  String get settingsDyslexicFontTitle => 'Dyslexic Friendly Font';

  @override
  String get settingsDyslexicFontSubtitle =>
      'Switches the app font family to OpenDyslexic.';

  @override
  String get settingsLocalizationTitle => 'Localization';

  @override
  String get settingsAppLanguageTitle => 'Application Language';

  @override
  String get settingsAppLanguageSubtitle =>
      'Choose the language used across the app.';

  @override
  String get settingsLanguageTurkish => 'Turkish';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get currentLessonTag => 'CURRENT CLASS';

  @override
  String get nextLessonTag => 'NEXT CLASS';

  @override
  String get viewScheduleCta => 'View Schedule →';

  @override
  String get dailyMenuTitle => 'TODAY\'S MENU';

  @override
  String calorieLabel(int calorie) {
    return '$calorie Calories';
  }

  @override
  String get freeTimeTag => 'ENJOY';

  @override
  String get classesOverTitle => 'Classes Over! 🎉';

  @override
  String get freeTimeSubtitle => 'Nothing to do for now. Enjoy your rest!';

  @override
  String get foodMenuTitle => 'Food Menu';

  @override
  String get noFoodService => 'No food service today';

  @override
  String get academicCalendarWidget => 'Academic Calendar';

  @override
  String get toFinalsLabel => 'To Finals';

  @override
  String daysRemaining(String days) {
    return '$days Days';
  }

  @override
  String get remainingLabel => 'remaining';

  @override
  String get gradesWidgetTitle => 'Grades';

  @override
  String get agnoLabel => 'GPA';

  @override
  String get noAgnoInfo => 'No GPA Info';

  @override
  String get allGradesCta => 'All Grades';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesAddButton => 'Add';

  @override
  String get favoritesEditTitle => 'Edit Favorites';

  @override
  String get favoritesSaveButton => 'Save';

  @override
  String get otherModulesTitle => 'Other Modules';

  @override
  String get transcriptLabel => 'Transcript';

  @override
  String get interactiveTranscriptLabel => 'Interactive Transcript';

  @override
  String get examCalendarLabel => 'Exam\nCalendar';

  @override
  String get departmentScheduleLabel => 'Department\nSchedule';

  @override
  String get departmentScheduleTitle => 'Department Schedule';

  @override
  String get termAverageLabel => 'Term\nAverage';

  @override
  String get advisorLabel => 'Advisor';

  @override
  String get comingSoonMessage => 'This feature is coming soon ✨';

  @override
  String get scheduleTitle => 'Class Schedule';

  @override
  String get dayMon => 'MON';

  @override
  String get dayTue => 'TUE';

  @override
  String get dayWed => 'WED';

  @override
  String get dayThu => 'THU';

  @override
  String get dayFri => 'FRI';

  @override
  String get noClassToday => 'No classes today, enjoy your day!';

  @override
  String get nowBadge => 'NOW';

  @override
  String get transcriptTitle => 'Transcript';

  @override
  String get transcriptNotFound => 'Transcript not found';

  @override
  String get transcriptRefreshFailed => 'Failed to refresh transcript';

  @override
  String get transcriptLoading => 'Loading transcript...';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String get pdfNotFound => 'PDF file not found';

  @override
  String get userManualTitle => 'User Manual';

  @override
  String get userManualNotFound => 'User Manual not found';

  @override
  String get userManualRefreshFailed => 'Failed to refresh User Manual';

  @override
  String get userManualLoading => 'Loading User Manual...';

  @override
  String get personalInfoTitle => 'Personal Info';

  @override
  String get personalInfoNotFound => 'Personal Information not found';

  @override
  String get personalInfoRefreshFailed =>
      'Failed to refresh Personal Information';

  @override
  String get personalInfoLoading => 'Loading Personal Information...';

  @override
  String get yoksisBannerText =>
      'Your Email and Phone details will be synced with YÖKSİS.';

  @override
  String get contactInfoCardTitle => 'CONTACT INFO';

  @override
  String get addressInfoCardTitle => 'ADDRESS INFO';

  @override
  String get financialInfoCardTitle => 'FINANCIAL INFO';

  @override
  String get phone1Label => 'Primary Phone';

  @override
  String get phone2Label => 'Secondary Phone';

  @override
  String get email1Label => 'Primary Email';

  @override
  String get email2Label => 'Secondary Email';

  @override
  String get familyAddressLabel => 'Family';

  @override
  String get residentialAddressLabel => 'Residential';

  @override
  String get ibanLabel => 'IBAN';

  @override
  String get notSpecified => 'Not Specified';

  @override
  String get editButtonTooltip => 'Edit';

  @override
  String get updateBankInfoSheetTitle => 'Update Bank Details';

  @override
  String get updateContactInfoSheetTitle => 'Update Contact Details';

  @override
  String get bankNameLabel => 'Bank Name';

  @override
  String get saveButton => 'SAVE';

  @override
  String get demoSavedMessage =>
      'Meeting Demo: Information updated successfully (simulated) 🎉';

  @override
  String get midtermAbbr => 'M';

  @override
  String get finalAbbr => 'F';

  @override
  String get makeupAbbr => 'MU';

  @override
  String get monthJan => 'Jan';

  @override
  String get monthFeb => 'Feb';

  @override
  String get monthMar => 'Mar';

  @override
  String get monthApr => 'Apr';

  @override
  String get monthMay => 'May';

  @override
  String get monthJun => 'Jun';

  @override
  String get monthJul => 'Jul';

  @override
  String get monthAug => 'Aug';

  @override
  String get monthSep => 'Sep';

  @override
  String get monthOct => 'Oct';

  @override
  String get monthNov => 'Nov';

  @override
  String get monthDec => 'Dec';

  @override
  String get studentFileTitle => 'Student File';

  @override
  String get studentFileNotFound => 'Student File not found';

  @override
  String get studentFileRefreshFailed => 'Failed to refresh Student File';

  @override
  String get studentFileLoading => 'Loading Student File...';

  @override
  String get sfGenelBilgiler => 'General Information';

  @override
  String get sfEgitimBilgileri => 'Education Information';

  @override
  String get sfCezaBilgileri => 'Disciplinary Information';

  @override
  String get sfHazirlikDurumu => 'Prep School Status';

  @override
  String get sfBursVeBelgeler => 'Scholarships & Documents';

  @override
  String get sfKulupToplulukEtk => 'Club / Community Activities';

  @override
  String get sfDigerBilgilerEtk => 'Other Info / Activities';

  @override
  String get sfKayitDondurma => 'Registration Freeze';

  @override
  String get sfOnurYuksekOnur => 'Honor / High Honor';

  @override
  String get sfYonetimKuruluKarar => 'Board of Directors Decisions';

  @override
  String get sfSeminerBilgileri => 'Seminar Information';

  @override
  String get sfYeterlilikBilgileri => 'Proficiency Information';

  @override
  String get sfProjeBilgileri => 'Project Information';

  @override
  String get sfTezBilgileri => 'Thesis Information';

  @override
  String get sfArastirmaRaporlari => 'Research / Reports';

  @override
  String get sfTezIzlemeSinavlari => 'Thesis Monitoring Exams';

  @override
  String get sfTezSavunmaSinavlari => 'Thesis Defense Exams';

  @override
  String get noRecords => 'No records';

  @override
  String get gpaHistoryTitle => 'GPA History';

  @override
  String get gpaHistoryEmpty =>
      'Your academic history has not been created yet.';

  @override
  String get gpaHistorySyncing => 'Updating...';

  @override
  String get gpaHistoryAgnoLabel => 'Cumulative GPA';

  @override
  String get gpaHistoryYanoLabel => 'Term GPA';

  @override
  String gpaHistoryTrendUp(String delta) {
    return '+$delta';
  }

  @override
  String gpaHistoryTrendDown(String delta) {
    return '$delta';
  }

  @override
  String get gpaHistoryCreditsLabel => 'Total Credits';

  @override
  String get gpaHistoryEctsLabel => 'Total ECTS';

  @override
  String get gpaHistoryCoursesLabel => 'Courses Taken';

  @override
  String get enrolledCoursesTitle => 'Enrolled Courses';

  @override
  String get enrolledCoursesLabel => 'Enrolled Courses';

  @override
  String get enrolledCoursesEmpty => 'No enrolled courses found for this term';

  @override
  String get enrolledCoursesTotalCourses => 'Courses';

  @override
  String get enrolledCoursesTotalCredits => 'Total Credits';

  @override
  String get enrolledCoursesTotalEcts => 'Total ECTS';

  @override
  String get enrolledCoursesMandatoryLabel => 'Mandatory';

  @override
  String get enrolledCoursesElectiveLabel => 'Elective';

  @override
  String get enrolledCoursesGradeNotEntered => 'Grade has not been entered yet';

  @override
  String get enrolledCoursesLegendTitle => 'Grading & Status';

  @override
  String get enrolledCoursesLegendBody =>
      'The left border color shows the course status: green = passed, orange = in progress, red = failed. The Z/S badge indicates whether the course is mandatory (Z) or elective (S). If the grade field is empty or \'-\', the letter grade has not been entered yet.';

  @override
  String get offeredCoursesTitle => 'Offered Courses';

  @override
  String get offeredCoursesSearchHint => 'Search by course code or name';

  @override
  String get offeredCoursesClearTooltip => 'Clear';

  @override
  String get offeredCoursesFilterAll => 'All';

  @override
  String get offeredCoursesFilterClass1 => '1st Year';

  @override
  String get offeredCoursesFilterClass2 => '2nd Year';

  @override
  String get offeredCoursesFilterClass3 => '3rd Year';

  @override
  String get offeredCoursesFilterClass4 => '4th Year';

  @override
  String offeredCoursesEctsLabel(String ects) {
    return 'ECTS: $ects';
  }

  @override
  String get offeredCoursesMandatory => 'Mandatory';

  @override
  String get offeredCoursesElective => 'Elective';

  @override
  String offeredCoursesBranchLabel(String branch) {
    return 'Branch: $branch';
  }

  @override
  String offeredCoursesHoursLabel(String t, String u, String l) {
    return 'T: $t | U: $u | L: $l';
  }

  @override
  String offeredCoursesCreditLabel(String credit) {
    return 'Credit: $credit';
  }

  @override
  String get offeredCoursesEmptyTitle => 'No Courses Found';

  @override
  String get offeredCoursesEmptySubtitle =>
      'Try changing the search query or class filter.';

  @override
  String get offeredCoursesClearSearchButton => 'Clear Search';

  @override
  String get tuitionTitle => 'Tuition & Fees';

  @override
  String get tuitionLabel => 'Tuition & Fees';

  @override
  String get tuitionNoDebtSubtitle => 'You have no tuition debt.';

  @override
  String get tuitionDebtSubtitle => 'Please do not miss the due date.';

  @override
  String get tuitionSummaryPreviousBalance => 'Previous Balance';

  @override
  String get tuitionSummaryTermFee => 'Term Fee';

  @override
  String get tuitionSummaryTotalPayable => 'Total Payable';

  @override
  String get tuitionSummaryTotalPaid => 'Total Paid';

  @override
  String get tuitionTransactionsTitle => 'Tuition Transactions';

  @override
  String get tuitionPaidBadge => 'Paid';

  @override
  String get tuitionPendingBadge => 'Pending';

  @override
  String get tuitionAccrualDateLabel => 'Accrual';

  @override
  String get tuitionPaymentDateLabel => 'Payment';

  @override
  String get tuitionNoPayment => 'Not Paid';

  @override
  String get tuitionRefundLabel => 'Refund';

  @override
  String get tuitionEmptyTitle => 'No Tuition Records';

  @override
  String get tuitionEmptySubtitle =>
      'There are no tuition transactions to display right now.';

  @override
  String get courseRegistrationTitle => 'Course Registration Summary';

  @override
  String get courseRegistrationLabel => 'Course\nSummary';

  @override
  String get courseRegistrationStudentApproval => 'Student';

  @override
  String get courseRegistrationAdvisorApproval => 'Advisor';

  @override
  String get courseRegistrationInfoTitle =>
      'Registration & Tuition Information';

  @override
  String get courseRegistrationTotalCourses => 'Total Selected';

  @override
  String get courseRegistrationTotalCredits => 'Credit';

  @override
  String get courseRegistrationTotalEcts => 'ECTS';

  @override
  String get courseRegistrationMandatory => 'Mandatory';

  @override
  String get courseRegistrationElective => 'Elective';

  @override
  String get courseRegistrationClassYear => 'Class';

  @override
  String get courseRegistrationTu => 'T+U';

  @override
  String get courseRegistrationCredit => 'Credit';

  @override
  String get courseRegistrationEcts => 'ECTS';

  @override
  String get courseRegistrationNoCourses => 'No selected courses found.';

  @override
  String get courseRegistrationInfoGpa => 'GPA';

  @override
  String get courseRegistrationInfoGeneralBalance => 'General Balance';

  @override
  String get courseRegistrationInfoPreviousBalance => 'Previous Term Balance';

  @override
  String get courseRegistrationInfoTermFee => 'Term Fee';

  @override
  String get courseRegistrationInfoTotalPayable => 'Total Payable';

  @override
  String get courseRegistrationInfoTotalPaid => 'Total Paid';

  @override
  String get interactiveTranscriptDisclaimerTitle => 'Disclaimer';

  @override
  String get interactiveTranscriptDisclaimerBody =>
      'These actions on this screen do not make any changes on the system. They are for information only. They have no effect on your data. Please verify your actual grade point average via the transcript. Your average is calculated based on AKTS.';

  @override
  String get interactiveTranscriptLegendTitle => 'Legend';

  @override
  String get interactiveTranscriptLegendFailed => 'Red = Failed Courses';

  @override
  String get interactiveTranscriptLegendExempt =>
      'Gray = Exempt (Waived) Courses';

  @override
  String get interactiveTranscriptLegendReplaced => 'Orange = Replaced Courses';

  @override
  String get interactiveTranscriptDepartmentLabel => 'Department';

  @override
  String get interactiveTranscriptCgpaLabel => 'Cumulative GPA';

  @override
  String get interactiveTranscriptTotalEctsLabel => 'Total ECTS';

  @override
  String get interactiveTranscriptTermGpaLabel => 'Term GPA';

  @override
  String get interactiveTranscriptTermEctsLabel => 'Term ECTS';

  @override
  String get interactiveTranscriptChipCreditLabel => 'Krd';

  @override
  String get interactiveTranscriptChipEctsLabel => 'AKTS';

  @override
  String get interactiveTranscriptChipScoreLabel => 'Score';

  @override
  String get interactiveTranscriptEmptyTitle =>
      'Interactive transcript not found';

  @override
  String get interactiveTranscriptEmptySubtitle =>
      'There is no record to display right now, or it could not be loaded.';

  @override
  String get interactiveTranscriptSyncingTooltip => 'Syncing...';

  @override
  String get interactiveTranscriptLoadFailed =>
      'Failed to load interactive transcript';

  @override
  String get curriculumStatusLabel => 'Curriculum\nStatus';

  @override
  String get curriculumStatusTitle => 'Curriculum Status';

  @override
  String get curriculumLegendTitle => 'Curriculum Legend';

  @override
  String get curriculumLoadFailed => 'Failed to load curriculum status';

  @override
  String get curriculumEmptyTitle => 'Curriculum record not found';

  @override
  String get curriculumEmptySubtitle =>
      'There is no curriculum data to display right now, or it could not be loaded.';

  @override
  String get curriculumProgressLabel => 'Graduation Progress';

  @override
  String curriculumProgressPercent(int percent) {
    return '$percent% completed';
  }

  @override
  String get curriculumHeroPassedEcts => 'Completed ECTS';

  @override
  String get curriculumHeroRemainingEcts => 'Remaining ECTS';

  @override
  String get curriculumHeroGpa => 'Cumulative GPA';

  @override
  String get curriculumCourseRequired => 'Required';

  @override
  String get curriculumCourseElective => 'Elective';

  @override
  String get curriculumCourseCredit => 'Credit';

  @override
  String get curriculumCourseEcts => 'ECTS';

  @override
  String get curriculumTakenTerm => 'Taken Term';

  @override
  String get curriculumCourseNotTakenHint =>
      'This course appears as not taken yet.';

  @override
  String get curriculumStatusPassed => 'Passed';

  @override
  String get curriculumStatusFailed => 'Failed';

  @override
  String get curriculumStatusActive => 'Active / Excluded';

  @override
  String get curriculumStatusExempt => 'Exempt';

  @override
  String get curriculumStatusNotTaken => 'Not Taken';

  @override
  String get curriculumTermCompleted => 'Completed';

  @override
  String get curriculumTermInProgress => 'In Progress';

  @override
  String curriculumTermMissingEcts(String ects) {
    return '$ects ECTS missing';
  }

  @override
  String get curriculumTermCourseCount => 'courses';

  @override
  String get settingsDataSectionTitle => 'Data';

  @override
  String get settingsClearLocalData => 'Clear Local Data';

  @override
  String get settingsClearLocalDataSubtitle =>
      'Clears cache and session data. You will need to log in again.';

  @override
  String get settingsClearLocalDataConfirmTitle => 'Are you sure?';

  @override
  String get settingsClearLocalDataConfirmMessage =>
      'All local data will be deleted. This cannot be undone.';

  @override
  String get settingsClearLocalDataConfirmButton => 'Clear';

  @override
  String get settingsClearLocalDataCancelButton => 'Cancel';
}
