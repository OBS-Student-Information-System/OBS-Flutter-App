import 'package:flutter/material.dart';

import '../../../../../core/theme/theme_generator.dart';
import '../../../../../l10n/generated/app_localizations.dart';
import '../../../../advisor_info/presentation/advisor_info_screen.dart';
import '../../../../curriculum_status/presentation/curriculum_status_screen.dart';
import '../../../../department_schedule/presentation/department_schedule_screen.dart';
import '../../../../enrolled_courses/presentation/enrolled_courses_screen.dart';
import '../../../../gpa_history/presentation/gpa_history_screen.dart';
import '../../../../offered_courses/presentation/offered_courses_screen.dart';
import '../../../../personal_info/presentation/personal_info_screen.dart';
import '../../../../course_registration_summary/presentation/course_registration_summary_screen.dart';
import '../../../../schedule/presentation/schedule_screen.dart';
import '../../../../transcript/presentation/transcript_screen.dart';
import '../../../../student_file/presentation/student_file_screen.dart';
import '../../../../tuition_fees/presentation/tuition_screen.dart';
import '../../../../user_manual/presentation/user_manual_screen.dart';
import '../../../domain/home_module_id.dart';
import '../../../../interactive_transcript/presentation/interactive_transcript_screen.dart';

class FavoriteModuleDefinition {
  final HomeModuleId id;
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const FavoriteModuleDefinition({
    required this.id,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}

List<FavoriteModuleDefinition> buildFavoriteModuleDefinitions(
  BuildContext context,
) {
  final theme = Theme.of(context);
  final appColors = theme.appColors;
  final colorScheme = theme.colorScheme;
  final l10n = AppLocalizations.of(context)!;

  void showComingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.comingSoonMessage),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  return <FavoriteModuleDefinition>[
    FavoriteModuleDefinition(
      id: HomeModuleId.schedule,
      icon: Icons.calendar_today_outlined,
      label: l10n.scheduleTitle,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ScheduleScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.transcript,
      icon: Icons.description_outlined,
      label: l10n.transcriptLabel,
      color: colorScheme.secondary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const TranscriptScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.interactiveTranscript,
      icon: Icons.auto_awesome_outlined,
      label: l10n.interactiveTranscriptLabel,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const InteractiveTranscriptScreen(),
        ),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.curriculumStatus,
      icon: Icons.route_outlined,
      label: l10n.curriculumStatusLabel,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CurriculumStatusScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.examCalendar,
      icon: Icons.event_note_outlined,
      label: l10n.examCalendarLabel,
      color: colorScheme.tertiary,
      onTap: showComingSoon,
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.tuition,
      icon: Icons.account_balance_wallet_outlined,
      label: l10n.tuitionLabel,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const TuitionScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.courseRegistration,
      icon: Icons.assignment_turned_in_outlined,
      label: l10n.courseRegistrationLabel,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CourseRegistrationSummaryScreen(),
        ),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.offeredCourses,
      icon: Icons.dataset_linked_outlined,
      label: l10n.offeredCoursesTitle,
      color: colorScheme.secondary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const OfferedCoursesScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.enrolledCourses,
      icon: Icons.playlist_add_check_rounded,
      label: l10n.enrolledCoursesLabel,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const EnrolledCoursesScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.departmentSchedule,
      icon: Icons.table_chart_outlined,
      label: l10n.departmentScheduleLabel,
      color: appColors.special,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DepartmentScheduleScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.termAverage,
      icon: Icons.bar_chart_rounded,
      label: l10n.termAverageLabel,
      color: colorScheme.tertiary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const GpaHistoryScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.userManual,
      icon: Icons.menu_book_outlined,
      label: l10n.userManualTitle,
      color: colorScheme.primary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UserManualScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.advisor,
      icon: Icons.badge_outlined,
      label: l10n.advisorLabel,
      color: colorScheme.tertiary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AdvisorInfoScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.personalInfo,
      icon: Icons.person_outline,
      label: l10n.personalInfoTitle,
      color: colorScheme.secondary,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PersonalInfoScreen()),
      ),
    ),
    FavoriteModuleDefinition(
      id: HomeModuleId.studentFile,
      icon: Icons.folder_shared_outlined,
      label: l10n.studentFileTitle,
      color: appColors.special,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const StudentFileScreen()),
      ),
    ),
  ];
}
