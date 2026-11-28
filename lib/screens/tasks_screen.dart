import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_bar_icon_button.dart';

class TaskItem {
  final String id;
  final String title;
  final String course;
  final String time;
  final bool isRedTime;
  final String priority;
  final Color badgeBg;
  final Color badgeBgDark;
  final Color badgeTextColor;
  final String? scheduleDate;
  bool isCompleted;

  TaskItem({
    required this.id,
    required this.title,
    required this.course,
    required this.time,
    this.isRedTime = false,
    required this.priority,
    required this.badgeBg,
    required this.badgeBgDark,
    required this.badgeTextColor,
    this.scheduleDate,
    this.isCompleted = false,
  });
}

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<TaskItem> _todayTasks = [
    TaskItem(
      id: '1',
      title: 'Lab 6: Navigation and routing',
      course: 'CSE 464',
      time: '11:59 PM',
      isRedTime: true,
      priority: 'High',
      badgeBg: AppColors.redBg,
      badgeBgDark: AppColors.redBgDark,
      badgeTextColor: AppColors.red,
      isCompleted: false,
    ),
    TaskItem(
      id: '2',
      title: 'Read chapter 7: Normalization',
      course: 'CSE 303',
      time: '6:00 PM',
      isRedTime: false,
      priority: 'Medium',
      badgeBg: AppColors.amberBg,
      badgeBgDark: AppColors.amberBgDark,
      badgeTextColor: AppColors.amberDark,
      isCompleted: false,
    ),
    TaskItem(
      id: '3',
      title: 'Submit quiz 3 reflection',
      course: 'MAT 212',
      time: '2:00 PM',
      isRedTime: false,
      priority: 'Low',
      badgeBg: AppColors.greenBg,
      badgeBgDark: AppColors.greenBgDark,
      badgeTextColor: AppColors.greenDark,
      isCompleted: true,
    ),
  ];

  final List<TaskItem> _tomorrowTasks = [
    TaskItem(
      id: '4',
      title: 'ER diagram for library system',
      course: 'CSE 303',
      time: '5:00 PM',
      isRedTime: false,
      priority: 'Medium',
      badgeBg: AppColors.amberBg,
      badgeBgDark: AppColors.amberBgDark,
      badgeTextColor: AppColors.amberDark,
      isCompleted: false,
    ),
    TaskItem(
      id: '5',
      title: 'Watch lecture 9',
      course: 'CSE 464',
      time: '8:00 PM',
      isRedTime: false,
      priority: 'Low',
      badgeBg: AppColors.greenBg,
      badgeBgDark: AppColors.greenBgDark,
      badgeTextColor: AppColors.greenDark,
      isCompleted: false,
    ),
  ];

  final List<TaskItem> _futureTasks = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 11, 13),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Selected date: ${picked.day}/${picked.month}/${picked.year}'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _showAddTaskSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final titleController = TextEditingController();
    final courseController = TextEditingController(text: 'CSE 464');
    String selectedTime = '11:59 PM';
    String selectedPriority = 'Medium'; // High, Medium, Low
    int selectedSchedule = 0; // 0: Today, 1: Tomorrow, 2: Future Date
    DateTime? futurePickedDate;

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
            final modalBorder = isDark ? AppColors.borderDark : const Color(0xFFCBD5E1);
            final titleTextColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
            final subtitleTextColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

            Future<void> pickTime() async {
              final picked = await showTimePicker(
                context: context,
                initialTime: const TimeOfDay(hour: 23, minute: 59),
              );
              if (picked != null) {
                final hour = picked.hourOfPeriod == 0 ? 12 : picked.hourOfPeriod;
                final minute = picked.minute.toString().padLeft(2, '0');
                final period = picked.period == DayPeriod.am ? 'AM' : 'PM';
                setModalState(() {
                  selectedTime = '$hour:$minute $period';
                });
              }
            }

            Future<void> pickFutureDate() async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime(2026, 11, 15),
                firstDate: DateTime(2026, 11, 13),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                setModalState(() {
                  futurePickedDate = picked;
                  selectedSchedule = 2;
                });
              }
            }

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
                    // Header Row: Title & Close Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Add New Task',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: titleTextColor,
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: subtitleTextColor),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Task Title Field
                    TextField(
                      controller: titleController,
                      style: TextStyle(color: titleTextColor, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'Task Title',
                        hintStyle: TextStyle(color: subtitleTextColor, fontSize: 15),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: modalBorder),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: modalBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Course and Due Time Row
                    Row(
                      children: [
                        // Course
                        Expanded(
                          child: TextField(
                            controller: courseController,
                            style: TextStyle(color: titleTextColor, fontSize: 14),
                            decoration: InputDecoration(
                              labelText: 'Course',
                              labelStyle: TextStyle(color: subtitleTextColor, fontSize: 13),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: modalBorder),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: modalBorder),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Due Time
                        Expanded(
                          child: GestureDetector(
                            onTap: pickTime,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: modalBorder),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Due Time',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: subtitleTextColor,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        selectedTime,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: titleTextColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Icon(
                                    Icons.access_time,
                                    size: 18,
                                    color: AppColors.primary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Priority Section
                    Text(
                      'Priority',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: titleTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: ['High', 'Medium', 'Low'].map((p) {
                        final isSel = selectedPriority == p;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: GestureDetector(
                            onTap: () {
                              setModalState(() {
                                selectedPriority = p;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSel
                                    ? AppColors.primary
                                    : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9)),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSel ? AppColors.primary : modalBorder,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isSel) ...[
                                    const Icon(Icons.check, size: 14, color: Colors.white),
                                    const SizedBox(width: 4),
                                  ],
                                  Text(
                                    p,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isSel
                                          ? Colors.white
                                          : (isDark
                                              ? AppColors.textPrimaryDark
                                              : AppColors.textPrimary),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),

                    // Schedule For Section
                    Text(
                      'Schedule For',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: titleTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        // Today Option
                        _buildScheduleChip(
                          label: 'Today (Fri, 13 Nov)',
                          isSelected: selectedSchedule == 0,
                          isDark: isDark,
                          modalBorder: modalBorder,
                          onTap: () {
                            setModalState(() {
                              selectedSchedule = 0;
                            });
                          },
                        ),
                        // Tomorrow Option
                        _buildScheduleChip(
                          label: 'Tomorrow (Sat, 14 Nov)',
                          isSelected: selectedSchedule == 1,
                          isDark: isDark,
                          modalBorder: modalBorder,
                          onTap: () {
                            setModalState(() {
                              selectedSchedule = 1;
                            });
                          },
                        ),
                        // Future Date Option
                        _buildScheduleChip(
                          label: futurePickedDate != null
                              ? '${futurePickedDate!.day}/${futurePickedDate!.month}/${futurePickedDate!.year}'
                              : 'Future Date',
                          isSelected: selectedSchedule == 2,
                          isDark: isDark,
                          modalBorder: modalBorder,
                          onTap: pickFutureDate,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Save Task Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          final title = titleController.text.trim();
                          if (title.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter a task title'),
                                backgroundColor: AppColors.red,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            return;
                          }

                          final course = courseController.text.trim().isEmpty
                              ? 'CSE 464'
                              : courseController.text.trim();

                          Color bBg = AppColors.amberBg;
                          Color bBgDark = AppColors.amberBgDark;
                          Color bText = AppColors.amberDark;

                          if (selectedPriority == 'High') {
                            bBg = AppColors.redBg;
                            bBgDark = AppColors.redBgDark;
                            bText = AppColors.red;
                          } else if (selectedPriority == 'Low') {
                            bBg = AppColors.greenBg;
                            bBgDark = AppColors.greenBgDark;
                            bText = AppColors.greenDark;
                          }

                          final newTask = TaskItem(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            title: title,
                            course: course,
                            time: selectedTime,
                            isRedTime: selectedPriority == 'High',
                            priority: selectedPriority,
                            badgeBg: bBg,
                            badgeBgDark: bBgDark,
                            badgeTextColor: bText,
                            scheduleDate: selectedSchedule == 2
                                ? (futurePickedDate != null
                                    ? '${futurePickedDate!.day}/${futurePickedDate!.month}/${futurePickedDate!.year}'
                                    : 'Future')
                                : null,
                            isCompleted: false,
                          );

                          setState(() {
                            if (selectedSchedule == 0) {
                              _todayTasks.insert(0, newTask);
                            } else if (selectedSchedule == 1) {
                              _tomorrowTasks.insert(0, newTask);
                            } else {
                              _futureTasks.insert(0, newTask);
                            }
                          });

                          Navigator.pop(ctx);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Task "$title" added successfully!'),
                              backgroundColor: AppColors.primary,
                              behavior: SnackBarBehavior.floating,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        child: const Text(
                          'Save Task',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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

  Widget _buildScheduleChip({
    required String label,
    required bool isSelected,
    required bool isDark,
    required Color modalBorder,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : modalBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              const Icon(Icons.check, size: 14, color: Colors.white),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? Colors.white
                    : (isDark ? AppColors.textPrimaryDark : AppColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TaskItem> _filterTasks(List<TaskItem> tasks) {
    if (_searchQuery.isEmpty) return tasks;
    return tasks.where((t) {
      return t.title.toLowerCase().contains(_searchQuery) ||
          t.course.toLowerCase().contains(_searchQuery);
    }).toList();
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

    final filteredToday = _filterTasks(_todayTasks);
    final filteredTomorrow = _filterTasks(_tomorrowTasks);
    final filteredFuture = _filterTasks(_futureTasks);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      floatingActionButton: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IconButton(
          icon: const Icon(Icons.add, color: Colors.white, size: 26),
          onPressed: _showAddTaskSheet,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tasks',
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

              // Search Bar
              Container(
                height: 46,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search,
                      size: 20,
                      color: AppColors.textMuted,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        style: TextStyle(color: textTitleColor),
                        decoration: const InputDecoration(
                          hintText: 'Search tasks, courses...',
                          hintStyle: TextStyle(
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    if (_searchQuery.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                        },
                        child: const Icon(
                          Icons.clear,
                          size: 18,
                          color: AppColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Today Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'TODAY · FRI, 13 NOV',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: textSubtitleColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    '${filteredToday.length} TASKS',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Today Tasks List
              if (filteredToday.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: Text(
                      'No tasks for today',
                      style: TextStyle(color: textSubtitleColor, fontSize: 13),
                    ),
                  ),
                )
              else
                ...filteredToday.map((task) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTaskCard(
                        task: task,
                        cardBg: cardBg,
                        borderColor: borderColor,
                        titleColor: textTitleColor,
                        subtitleColor: textSubtitleColor,
                        isDark: isDark,
                      ),
                    )),

              const SizedBox(height: 20),

              // Tomorrow Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'TOMORROW · SAT, 14 NOV',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: textSubtitleColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    '${filteredTomorrow.length} TASKS',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Tomorrow Tasks List
              if (filteredTomorrow.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: Text(
                      'No tasks for tomorrow',
                      style: TextStyle(color: textSubtitleColor, fontSize: 13),
                    ),
                  ),
                )
              else
                ...filteredTomorrow.map((task) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTaskCard(
                        task: task,
                        cardBg: cardBg,
                        borderColor: borderColor,
                        titleColor: textTitleColor,
                        subtitleColor: textSubtitleColor,
                        isDark: isDark,
                      ),
                    )),

              // Future Dates Section (if any tasks added for future dates)
              if (filteredFuture.isNotEmpty) ...[
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'UPCOMING · FUTURE TASKS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: textSubtitleColor,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      '${filteredFuture.length} TASKS',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...filteredFuture.map((task) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTaskCard(
                        task: task,
                        cardBg: cardBg,
                        borderColor: borderColor,
                        titleColor: textTitleColor,
                        subtitleColor: textSubtitleColor,
                        isDark: isDark,
                      ),
                    )),
              ],

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard({
    required TaskItem task,
    required Color cardBg,
    required Color borderColor,
    required Color titleColor,
    required Color subtitleColor,
    required bool isDark,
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
          // Checkbox
          GestureDetector(
            onTap: () {
              setState(() {
                task.isCompleted = !task.isCompleted;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color:
                    task.isCompleted ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: task.isCompleted
                      ? AppColors.primary
                      : (isDark
                          ? const Color(0xFF64748B)
                          : const Color(0xFFCBD5E1)),
                  width: 1.8,
                ),
              ),
              child: task.isCompleted
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 14),

          // Title & Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: task.isCompleted ? AppColors.textMuted : titleColor,
                    decoration:
                        task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    text: '${task.course} · ',
                    style: TextStyle(
                      fontSize: 12,
                      color: subtitleColor,
                    ),
                    children: [
                      TextSpan(
                        text: task.scheduleDate != null
                            ? '${task.scheduleDate} at ${task.time}'
                            : task.time,
                        style: TextStyle(
                          color: task.isRedTime && !task.isCompleted
                              ? AppColors.red
                              : subtitleColor,
                          fontWeight: task.isRedTime && !task.isCompleted
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Priority Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isDark ? task.badgeBgDark : task.badgeBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              task.priority,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: task.badgeTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
