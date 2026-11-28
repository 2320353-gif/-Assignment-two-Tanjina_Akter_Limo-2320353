import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_bar_icon_button.dart';

class CourseProgressItem {
  final String code;
  final String title;
  final String subtitle;
  final int percentage;
  final Color themeColor;
  final Color lightBg;
  final Color darkBg;
  final Color textColor;
  final int credits;
  bool isEnrolled;

  CourseProgressItem({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.percentage,
    required this.themeColor,
    required this.lightBg,
    required this.darkBg,
    required this.textColor,
    required this.credits,
    this.isEnrolled = true,
  });
}

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _currentWeekIndex = 1; // 0: Last week, 1: This week, 2: Next week

  final List<Map<String, dynamic>> _weekData = [
    {
      'label': 'Last week · 2 to 8 Nov',
      'hours': '8h 10m',
      'goal': '8h 10m of 12h goal',
      'tasksDone': '11',
      'streak': '5 days',
      'percentage': 68,
      'trend': '+12% vs previous',
      'trendPositive': true,
    },
    {
      'label': 'This week · 9 to 15 Nov',
      'hours': '9h 21m',
      'goal': '9h 21m of 12h goal',
      'tasksDone': '14',
      'streak': '6 days',
      'percentage': 78,
      'trend': '+18% vs last week',
      'trendPositive': true,
    },
    {
      'label': 'Next week · 16 to 22 Nov',
      'hours': '0h 00m',
      'goal': '0h 00m of 12h target',
      'tasksDone': '0',
      'streak': '6 days',
      'percentage': 0,
      'trend': 'Upcoming week',
      'trendPositive': true,
    },
  ];

  final List<CourseProgressItem> _courses = [
    CourseProgressItem(
      code: '464',
      title: 'CSE 464 · Mobile Dev',
      subtitle: 'Next: Lab 6, today',
      percentage: 72,
      themeColor: AppColors.primary,
      lightBg: AppColors.primaryLight,
      darkBg: AppColors.primaryLightDark,
      textColor: AppColors.primary,
      credits: 3,
      isEnrolled: true,
    ),
    CourseProgressItem(
      code: '303',
      title: 'CSE 303 · Databases',
      subtitle: 'Next: ER diagram, Sat',
      percentage: 58,
      themeColor: AppColors.amber,
      lightBg: AppColors.amberBg,
      darkBg: AppColors.amberBgDark,
      textColor: AppColors.amberDark,
      credits: 3,
      isEnrolled: true,
    ),
    CourseProgressItem(
      code: '212',
      title: 'MAT 212 · Linear Algebra',
      subtitle: 'Next: Problem set 4, Mon',
      percentage: 84,
      themeColor: AppColors.green,
      lightBg: AppColors.greenBg,
      darkBg: AppColors.greenBgDark,
      textColor: AppColors.greenDark,
      credits: 3,
      isEnrolled: true,
    ),
  ];

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 11, 15),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Viewing analytics for: ${picked.day}/${picked.month}/${picked.year}'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _showManageCoursesSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final titleTextColor =
                isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
            final subtitleTextColor =
                isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
            final itemBg =
                isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
            final itemBorder =
                isDark ? AppColors.borderDark : const Color(0xFFE2E8F0);

            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle Bar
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

                    // Header Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Manage Courses',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: titleTextColor,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '12th Semester · CSE Dept',
                              style: TextStyle(
                                fontSize: 13,
                                color: subtitleTextColor,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: subtitleTextColor),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Course list in manage modal
                    ..._courses.map((course) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: itemBg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: itemBorder),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: isDark ? course.darkBg : course.lightBg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    course.code,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: isDark && course.code == '303'
                                          ? AppColors.amber
                                          : course.textColor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      course.title,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: titleTextColor,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '${course.credits} Credits · Target: ${course.percentage}%',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: subtitleTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: course.isEnrolled,
                                activeColor: AppColors.primary,
                                onChanged: (val) {
                                  setModalState(() {
                                    course.isEnrolled = val;
                                  });
                                  setState(() {});
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 12),

                    // Add New Course Button
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 46),
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.add, color: AppColors.primary, size: 20),
                      label: const Text(
                        'Enroll in New Course',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      onPressed: () {
                        _showAddNewCourseDialog(ctx, () {
                          setModalState(() {});
                          setState(() {});
                        });
                      },
                    ),
                    const SizedBox(height: 14),

                    // Done Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Course settings updated!'),
                              backgroundColor: AppColors.primary,
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        child: const Text(
                          'Save & Close',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showAddNewCourseDialog(BuildContext parentContext, VoidCallback onAdded) {
    final titleController = TextEditingController();
    final codeController = TextEditingController();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: parentContext,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
        title: Text(
          'Add New Course',
          style: TextStyle(
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: codeController,
              decoration: const InputDecoration(
                labelText: 'Course Code (e.g. 400)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Course Name (e.g. Senior Project)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            onPressed: () {
              final code = codeController.text.trim();
              final name = titleController.text.trim();
              if (code.isNotEmpty && name.isNotEmpty) {
                _courses.add(
                  CourseProgressItem(
                    code: code,
                    title: 'CSE $code · $name',
                    subtitle: 'Next: Orientation, Mon',
                    percentage: 50,
                    themeColor: AppColors.primary,
                    lightBg: AppColors.primaryLight,
                    darkBg: AppColors.primaryLightDark,
                    textColor: AppColors.primary,
                    credits: 3,
                    isEnrolled: true,
                  ),
                );
                onAdded();
                Navigator.pop(dialogCtx);
              }
            },
            child: const Text('Add Course', style: TextStyle(color: Colors.white)),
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

    final currentWeek = _weekData[_currentWeekIndex];
    final enrolledCourses = _courses.where((c) => c.isEnrolled).toList();

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progress',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: textTitleColor,
                    ),
                  ),
                  AppBarIconButton(
                    icon: Icons.calendar_today_outlined,
                    onTap: _pickDate,
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Interactive Week Selector Bar
              Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.chevron_left,
                          color: _currentWeekIndex > 0
                              ? textTitleColor
                              : textSubtitleColor.withValues(alpha: 0.4),
                          size: 22),
                      onPressed: _currentWeekIndex > 0
                          ? () {
                              setState(() {
                                _currentWeekIndex--;
                              });
                            }
                          : null,
                    ),
                    Text(
                      currentWeek['label'] as String,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textTitleColor,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.chevron_right,
                          color: _currentWeekIndex < _weekData.length - 1
                              ? textTitleColor
                              : textSubtitleColor.withValues(alpha: 0.4),
                          size: 22),
                      onPressed: _currentWeekIndex < _weekData.length - 1
                          ? () {
                              setState(() {
                                _currentWeekIndex++;
                              });
                            }
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3 KPI Metric Cards
              Row(
                children: [
                  Expanded(
                    child: _buildKpiCard(
                      icon: Icons.access_time,
                      iconBg: isDark
                          ? AppColors.primaryLightDark
                          : AppColors.primaryLight,
                      iconColor: AppColors.primary,
                      metric: currentWeek['hours'] as String,
                      label: 'Studied',
                      cardBg: cardBg,
                      borderColor: borderColor,
                      titleColor: textTitleColor,
                      subtitleColor: textSubtitleColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildKpiCard(
                      icon: Icons.check_box_outlined,
                      iconBg: isDark
                          ? AppColors.greenBgDark
                          : const Color(0xFFECFDF5),
                      iconColor: AppColors.green,
                      metric: currentWeek['tasksDone'] as String,
                      label: 'Tasks done',
                      cardBg: cardBg,
                      borderColor: borderColor,
                      titleColor: textTitleColor,
                      subtitleColor: textSubtitleColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildKpiCard(
                      icon: Icons.local_fire_department_outlined,
                      iconBg:
                          isDark ? AppColors.amberBgDark : AppColors.amberBg,
                      iconColor: AppColors.amber,
                      metric: currentWeek['streak'] as String,
                      label: 'Streak',
                      cardBg: cardBg,
                      borderColor: borderColor,
                      titleColor: textTitleColor,
                      subtitleColor: textSubtitleColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // This Week Progress Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _currentWeekIndex == 1
                              ? 'This week'
                              : (_currentWeekIndex == 0 ? 'Last week' : 'Next week'),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textTitleColor,
                          ),
                        ),
                        Text(
                          '${currentWeek['percentage']}%',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentWeek['goal'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        color: textSubtitleColor,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (currentWeek['percentage'] as int) / 100.0,
                        minHeight: 8,
                        backgroundColor: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFF1F5F9),
                        valueColor:
                            const AlwaysStoppedAnimation(AppColors.primary),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color:
                            isDark ? AppColors.greenBgDark : AppColors.greenBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.trending_up,
                            size: 16,
                            color: AppColors.greenDark,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            currentWeek['trend'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.greenDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Courses Section Header with Working "Manage" Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Courses',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textTitleColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: _showManageCoursesSheet,
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      child: const Row(
                        children: [
                          Text(
                            'Manage',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 3),
                          Icon(
                            Icons.tune,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Courses List
              if (enrolledCourses.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      'No courses enrolled. Tap "Manage" to enroll.',
                      style: TextStyle(color: textSubtitleColor, fontSize: 13),
                    ),
                  ),
                )
              else
                ...enrolledCourses.map((c) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildCourseCard(
                        code: c.code,
                        codeBg: isDark ? c.darkBg : c.lightBg,
                        codeTextColor: isDark && c.code == '303'
                            ? AppColors.amber
                            : c.textColor,
                        title: c.title,
                        subtitle: c.subtitle,
                        percentage: '${c.percentage}%',
                        percentageColor: isDark && c.code == '303'
                            ? AppColors.amber
                            : c.textColor,
                        progress: c.percentage / 100.0,
                        progressBarColor: c.themeColor,
                        cardBg: cardBg,
                        borderColor: borderColor,
                        titleColor: textTitleColor,
                        subtitleColor: textSubtitleColor,
                        trackColor: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFF1F5F9),
                      ),
                    )),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKpiCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String metric,
    required String label,
    required Color cardBg,
    required Color borderColor,
    required Color titleColor,
    required Color subtitleColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: 10),
          Text(
            metric,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: subtitleColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String code,
    required Color codeBg,
    required Color codeTextColor,
    required String title,
    required String subtitle,
    required String percentage,
    required Color percentageColor,
    required double progress,
    required Color progressBarColor,
    required Color cardBg,
    required Color borderColor,
    required Color titleColor,
    required Color subtitleColor,
    required Color trackColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: codeBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    code,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: codeTextColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 3),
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
              Text(
                percentage,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: percentageColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: trackColor,
              valueColor: AlwaysStoppedAnimation(progressBarColor),
            ),
          ),
        ],
      ),
    );
  }
}
