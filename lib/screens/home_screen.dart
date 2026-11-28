import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_bar_icon_button.dart';

class DueTaskModel {
  final String title;
  final String subtitle;
  final String priority;
  final Color accentColor;
  final Color badgeBg;
  final Color badgeBgDark;
  final Color badgeTextColor;

  const DueTaskModel({
    required this.title,
    required this.subtitle,
    required this.priority,
    required this.accentColor,
    required this.badgeBg,
    required this.badgeBgDark,
    required this.badgeTextColor,
  });
}

class ClassModel {
  final String time;
  final Color timeColor;
  final String course;
  final String room;
  final Color lightBg;
  final Color lightBorder;

  const ClassModel({
    required this.time,
    required this.timeColor,
    required this.course,
    required this.room,
    required this.lightBg,
    required this.lightBorder,
  });
}

class DayScheduleModel {
  final String day;
  final String date;
  final String goalTitle;
  final String studyTime;
  final String targetTime;
  final double progress;
  final String streakInfo;
  final String classesTitle;
  final List<DueTaskModel> tasks;
  final List<ClassModel> classes;

  const DayScheduleModel({
    required this.day,
    required this.date,
    required this.goalTitle,
    required this.studyTime,
    required this.targetTime,
    required this.progress,
    required this.streakInfo,
    required this.classesTitle,
    required this.tasks,
    required this.classes,
  });
}

class HomeScreen extends StatefulWidget {
  final VoidCallback? onNavigateToTasks;

  const HomeScreen({super.key, this.onNavigateToTasks});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedDayIndex = 4; // Default to Friday 13th (Figma design default)

  // Complete per-day schedules for Tanjina Akter Limo (CSE 464, CSE 303, MAT 212)
  final List<DayScheduleModel> _weekSchedules = [
    // 0: Monday 9
    const DayScheduleModel(
      day: 'Mon',
      date: '9',
      goalTitle: "MONDAY'S STUDY GOAL",
      studyTime: '3h 00m',
      targetTime: 'of 3h',
      progress: 1.0,
      streakInfo: '4 tasks completed · 2 day streak',
      classesTitle: "Monday's classes",
      tasks: [
        DueTaskModel(
          title: 'Quiz 2: Mobile UI components',
          subtitle: 'CSE 464 · Mon, 11:59 PM',
          priority: 'High',
          accentColor: Color(0xFFF43F5E),
          badgeBg: AppColors.redBg,
          badgeBgDark: AppColors.redBgDark,
          badgeTextColor: AppColors.red,
        ),
        DueTaskModel(
          title: 'Database schema normalization',
          subtitle: 'CSE 303 · Mon, 5:00 PM',
          priority: 'Medium',
          accentColor: AppColors.amber,
          badgeBg: AppColors.amberBg,
          badgeBgDark: AppColors.amberBgDark,
          badgeTextColor: AppColors.amberDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '10:00 AM',
          timeColor: AppColors.primary,
          course: 'CSE 464',
          room: 'Room 7012',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '1:30 PM',
          timeColor: AppColors.greenDark,
          course: 'CSE 303',
          room: 'Room 4005',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
    // 1: Tuesday 10
    const DayScheduleModel(
      day: 'Tue',
      date: '10',
      goalTitle: "TUESDAY'S STUDY GOAL",
      studyTime: '2h 45m',
      targetTime: 'of 3h',
      progress: 0.92,
      streakInfo: '3 tasks completed · 3 day streak',
      classesTitle: "Tuesday's classes",
      tasks: [
        DueTaskModel(
          title: 'Linear Algebra problem set 4',
          subtitle: 'MAT 212 · Tue, 4:00 PM',
          priority: 'High',
          accentColor: Color(0xFFF43F5E),
          badgeBg: AppColors.redBg,
          badgeBgDark: AppColors.redBgDark,
          badgeTextColor: AppColors.red,
        ),
        DueTaskModel(
          title: 'Figma component auto-layout',
          subtitle: 'CSE 464 · Tue, 8:00 PM',
          priority: 'Medium',
          accentColor: AppColors.amber,
          badgeBg: AppColors.amberBg,
          badgeBgDark: AppColors.amberBgDark,
          badgeTextColor: AppColors.amberDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '11:30 AM',
          timeColor: AppColors.primary,
          course: 'MAT 212',
          room: 'Room 3021',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '3:00 PM',
          timeColor: AppColors.greenDark,
          course: 'CSE 464 Lab',
          room: 'Lab 5',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
    // 2: Wednesday 11
    const DayScheduleModel(
      day: 'Wed',
      date: '11',
      goalTitle: "WEDNESDAY'S STUDY GOAL",
      studyTime: '1h 30m',
      targetTime: 'of 2h 30m',
      progress: 0.60,
      streakInfo: '2 tasks completed · 4 day streak',
      classesTitle: "Wednesday's classes",
      tasks: [
        DueTaskModel(
          title: 'SQL queries & join practice',
          subtitle: 'CSE 303 · Wed, 11:59 PM',
          priority: 'Medium',
          accentColor: AppColors.amber,
          badgeBg: AppColors.amberBg,
          badgeBgDark: AppColors.amberBgDark,
          badgeTextColor: AppColors.amberDark,
        ),
        DueTaskModel(
          title: 'Vector spaces review quiz',
          subtitle: 'MAT 212 · Wed, 2:00 PM',
          priority: 'Low',
          accentColor: AppColors.green,
          badgeBg: AppColors.greenBg,
          badgeBgDark: AppColors.greenBgDark,
          badgeTextColor: AppColors.greenDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '10:00 AM',
          timeColor: AppColors.primary,
          course: 'CSE 464',
          room: 'Room 7012',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '1:30 PM',
          timeColor: AppColors.greenDark,
          course: 'MAT 212',
          room: 'Room 3021',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
    // 3: Thursday 12
    const DayScheduleModel(
      day: 'Thu',
      date: '12',
      goalTitle: "THURSDAY'S STUDY GOAL",
      studyTime: '3h 15m',
      targetTime: 'of 3h',
      progress: 1.0,
      streakInfo: '3 tasks completed · 5 day streak',
      classesTitle: "Thursday's classes",
      tasks: [
        DueTaskModel(
          title: 'Flutter PageView state controller',
          subtitle: 'CSE 464 · Thu, 6:00 PM',
          priority: 'High',
          accentColor: Color(0xFFF43F5E),
          badgeBg: AppColors.redBg,
          badgeBgDark: AppColors.redBgDark,
          badgeTextColor: AppColors.red,
        ),
        DueTaskModel(
          title: 'Relational algebra assignment draft',
          subtitle: 'CSE 303 · Thu, 9:00 PM',
          priority: 'Medium',
          accentColor: AppColors.amber,
          badgeBg: AppColors.amberBg,
          badgeBgDark: AppColors.amberBgDark,
          badgeTextColor: AppColors.amberDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '9:00 AM',
          timeColor: AppColors.primary,
          course: 'CSE 303',
          room: 'Room 4005',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '2:00 PM',
          timeColor: AppColors.greenDark,
          course: 'MAT 212',
          room: 'Room 3021',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
    // 4: Friday 13 (Exact Figma Design Default)
    const DayScheduleModel(
      day: 'Fri',
      date: '13',
      goalTitle: "TODAY'S STUDY GOAL",
      studyTime: '2h 15m',
      targetTime: 'of 3h',
      progress: 0.75,
      streakInfo: '3 tasks due today · 6 day streak',
      classesTitle: "Today's classes",
      tasks: [
        DueTaskModel(
          title: 'Lab 6: Navigation and routing',
          subtitle: 'CSE 464 · Today, 11:59 PM',
          priority: 'High',
          accentColor: Color(0xFFF43F5E),
          badgeBg: AppColors.redBg,
          badgeBgDark: AppColors.redBgDark,
          badgeTextColor: AppColors.red,
        ),
        DueTaskModel(
          title: 'ER diagram for library system',
          subtitle: 'CSE 303 · Tomorrow, 5:00 PM',
          priority: 'Medium',
          accentColor: AppColors.amber,
          badgeBg: AppColors.amberBg,
          badgeBgDark: AppColors.amberBgDark,
          badgeTextColor: AppColors.amberDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '10:00 AM',
          timeColor: AppColors.primary,
          course: 'CSE 464',
          room: 'Room 7012',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '1:30 PM',
          timeColor: AppColors.greenDark,
          course: 'MAT 212',
          room: 'Room 3021',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
    // 5: Saturday 14
    const DayScheduleModel(
      day: 'Sat',
      date: '14',
      goalTitle: "SATURDAY'S STUDY GOAL",
      studyTime: '1h 00m',
      targetTime: 'of 2h',
      progress: 0.50,
      streakInfo: '1 task due · Weekend review',
      classesTitle: "Saturday's activities",
      tasks: [
        DueTaskModel(
          title: 'Assignment 2 project submission pack',
          subtitle: 'CSE 464 · Sat, 11:59 PM',
          priority: 'Medium',
          accentColor: AppColors.amber,
          badgeBg: AppColors.amberBg,
          badgeBgDark: AppColors.amberBgDark,
          badgeTextColor: AppColors.amberDark,
        ),
        DueTaskModel(
          title: 'Math formulas summary sheet',
          subtitle: 'MAT 212 · Sat, 6:00 PM',
          priority: 'Low',
          accentColor: AppColors.green,
          badgeBg: AppColors.greenBg,
          badgeBgDark: AppColors.greenBgDark,
          badgeTextColor: AppColors.greenDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '11:00 AM',
          timeColor: AppColors.primary,
          course: 'Project Workshop',
          room: 'Study Center',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '3:00 PM',
          timeColor: AppColors.greenDark,
          course: 'Peer Review',
          room: 'Library Room 2',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
    // 6: Sunday 15
    const DayScheduleModel(
      day: 'Sun',
      date: '15',
      goalTitle: "SUNDAY'S STUDY GOAL",
      studyTime: '0h 45m',
      targetTime: 'of 2h',
      progress: 0.38,
      streakInfo: 'Weekly recap · Prep for Week 7',
      classesTitle: "Sunday's schedule",
      tasks: [
        DueTaskModel(
          title: 'Weekly study journal review',
          subtitle: 'All courses · Sun, 8:00 PM',
          priority: 'Low',
          accentColor: AppColors.green,
          badgeBg: AppColors.greenBg,
          badgeBgDark: AppColors.greenBgDark,
          badgeTextColor: AppColors.greenDark,
        ),
        DueTaskModel(
          title: 'Preview Week 7 lecture slides',
          subtitle: 'CSE 464 & CSE 303 · Sun, 10:00 PM',
          priority: 'Low',
          accentColor: AppColors.green,
          badgeBg: AppColors.greenBg,
          badgeBgDark: AppColors.greenBgDark,
          badgeTextColor: AppColors.greenDark,
        ),
      ],
      classes: [
        ClassModel(
          time: '12:00 PM',
          timeColor: AppColors.primary,
          course: 'Consultation Hour',
          room: 'Google Meet',
          lightBg: Color(0xFFEFF6FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassModel(
          time: '4:00 PM',
          timeColor: AppColors.greenDark,
          course: 'Self Revision',
          room: 'Home Office',
          lightBg: Color(0xFFECFDF5),
          lightBorder: Color(0xFFA7F3D0),
        ),
      ],
    ),
  ];

  void _showNotificationsSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Notifications',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:
                    isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            _buildNotificationTile(
              title: 'Lab 6: Navigation and routing is due tonight',
              subtitle: 'CSE 464 · Today at 11:59 PM',
              isUrgent: true,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _buildNotificationTile(
              title: 'ER diagram submission opens tomorrow',
              subtitle: 'CSE 303 · Tomorrow at 5:00 PM',
              isUrgent: false,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _buildNotificationTile(
              title: 'Quiz 3 reflection graded',
              subtitle: 'MAT 212 · Score: 10/10',
              isUrgent: false,
              isDark: isDark,
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  void _showTimetableSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Weekly Class Timetable',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                  ),
                ),
                const Text(
                  '12th Semester',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTimetableRow(
                'Monday',
                'CSE 464 (10:00 AM) · Room 7012\nCSE 303 (1:30 PM) · Room 4005',
                isDark),
            _buildTimetableRow(
                'Tuesday',
                'MAT 212 (11:30 AM) · Room 3021\nCSE 464 Lab (3:00 PM) · Lab 5',
                isDark),
            _buildTimetableRow(
                'Wednesday',
                'CSE 464 (10:00 AM) · Room 7012\nMAT 212 (1:30 PM) · Room 3021',
                isDark),
            _buildTimetableRow(
                'Thursday',
                'CSE 303 (9:00 AM) · Room 4005\nMAT 212 (2:00 PM) · Room 3021',
                isDark),
            _buildTimetableRow(
                'Friday',
                'CSE 464 (10:00 AM) · Room 7012\nMAT 212 (1:30 PM) · Room 3021',
                isDark),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildTimetableRow(String day, String schedule, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.border,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 90,
              child: Text(
                day,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontSize: 14,
                ),
              ),
            ),
            Expanded(
              child: Text(
                schedule,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSeeAllPressed() {
    if (widget.onNavigateToTasks != null) {
      widget.onNavigateToTasks!();
    } else {
      _showAllTasksSheet();
    }
  }

  void _showAllTasksSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'All Upcoming Tasks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:
                    isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            _buildDueCard(
              accentColor: const Color(0xFFF43F5E),
              title: 'Lab 6: Navigation and routing',
              subtitle: 'CSE 464 · Today, 11:59 PM',
              badgeText: 'High',
              badgeBg: isDark ? AppColors.redBgDark : AppColors.redBg,
              badgeTextColor: AppColors.red,
              cardBg: isDark ? AppColors.surfaceDark : AppColors.surface,
              borderColor: isDark ? AppColors.borderDark : AppColors.border,
              titleColor:
                  isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              subtitleColor: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondary,
            ),
            const SizedBox(height: 10),
            _buildDueCard(
              accentColor: AppColors.amber,
              title: 'ER diagram for library system',
              subtitle: 'CSE 303 · Tomorrow, 5:00 PM',
              badgeText: 'Medium',
              badgeBg: isDark ? AppColors.amberBgDark : AppColors.amberBg,
              badgeTextColor: isDark ? AppColors.amber : AppColors.amberDark,
              cardBg: isDark ? AppColors.surfaceDark : AppColors.surface,
              borderColor: isDark ? AppColors.borderDark : AppColors.border,
              titleColor:
                  isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              subtitleColor: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondary,
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationTile({
    required String title,
    required String subtitle,
    required bool isUrgent,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isUrgent ? AppColors.red : AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppColors.surfaceDark : AppColors.surface;
    final borderColor = isDark ? AppColors.borderDark : AppColors.border;
    final textTitleColor =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final textSubtitleColor =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    final currentSchedule = _weekSchedules[_selectedDayIndex];

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar / Greeting
              Row(
                children: [
                  const CircleAvatar(
                    radius: 23,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      'TAL',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good morning,',
                          style: TextStyle(
                            fontSize: 13,
                            color: textSubtitleColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Tanjina Akter Limo',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppBarIconButton(
                    icon: Icons.notifications_outlined,
                    hasBadge: true,
                    onTap: _showNotificationsSheet,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Calendar Strip with Interactive Day Selector
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_weekSchedules.length, (index) {
                  final isSelected = index == _selectedDayIndex;
                  final item = _weekSchedules[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDayIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(
                        horizontal: isSelected ? 12 : 8,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color:
                                      AppColors.primary.withValues(alpha: 0.35),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : null,
                      ),
                      child: Column(
                        children: [
                          Text(
                            item.day,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color:
                                  isSelected ? Colors.white : textSubtitleColor,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.date,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : textTitleColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),

              // Hero Card: Selected Day's Study Goal
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Container(
                  key: ValueKey<int>(_selectedDayIndex),
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentSchedule.goalTitle,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                          color: Color(0xFFDBEAFE),
                        ),
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        text: TextSpan(
                          text: '${currentSchedule.studyTime} ',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          children: [
                            TextSpan(
                              text: currentSchedule.targetTime,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: Color(0xFFE0E7FF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: LinearProgressIndicator(
                          value: currentSchedule.progress,
                          minHeight: 8,
                          backgroundColor: Colors.white.withValues(alpha: 0.28),
                          valueColor:
                              const AlwaysStoppedAnimation(Colors.white),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        currentSchedule.streakInfo,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFFE0E7FF),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Due Soon Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _selectedDayIndex == 4
                        ? 'Due soon'
                        : 'Due on ${currentSchedule.day}, ${currentSchedule.date} Nov',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textTitleColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: _onSeeAllPressed,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      child: const Row(
                        children: [
                          Text(
                            'See all',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.chevron_right,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Due Soon Tasks for the selected date
              ...currentSchedule.tasks.map((task) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _buildDueCard(
                      accentColor: task.accentColor,
                      title: task.title,
                      subtitle: task.subtitle,
                      badgeText: task.priority,
                      badgeBg: isDark ? task.badgeBgDark : task.badgeBg,
                      badgeTextColor: isDark && task.priority == 'Medium'
                          ? AppColors.amber
                          : task.badgeTextColor,
                      cardBg: cardBg,
                      borderColor: borderColor,
                      titleColor: textTitleColor,
                      subtitleColor: textSubtitleColor,
                    ),
                  )),
              const SizedBox(height: 14),

              // Classes Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    currentSchedule.classesTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textTitleColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: _showTimetableSheet,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      child: const Row(
                        children: [
                          Text(
                            'Timetable',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Classes Cards for the selected date
              Row(
                children: currentSchedule.classes.map((cls) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: cls == currentSchedule.classes.first ? 12 : 0,
                      ),
                      child: _buildClassCard(
                        time: cls.time,
                        timeColor: cls.timeColor,
                        course: cls.course,
                        room: cls.room,
                        bgColor: isDark ? const Color(0xFF1E293B) : cls.lightBg,
                        borderColor:
                            isDark ? AppColors.borderDark : cls.lightBorder,
                        titleColor: textTitleColor,
                        subtitleColor: textSubtitleColor,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDueCard({
    required Color accentColor,
    required String title,
    required String subtitle,
    required String badgeText,
    required Color badgeBg,
    required Color badgeTextColor,
    required Color cardBg,
    required Color borderColor,
    required Color titleColor,
    required Color subtitleColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 42,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: subtitleColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: badgeTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassCard({
    required String time,
    required Color timeColor,
    required String course,
    required String room,
    required Color bgColor,
    required Color borderColor,
    required Color titleColor,
    required Color subtitleColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: timeColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            course,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            room,
            style: TextStyle(
              fontSize: 12,
              color: subtitleColor,
            ),
          ),
        ],
      ),
    );
  }
}
