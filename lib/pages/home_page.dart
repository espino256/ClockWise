import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/pomodoro_provider.dart';
import '../providers/notification_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/gradient_card.dart';
import '../widgets/task_list_widget.dart';
import 'focus_timer_page.dart';
import 'calendar_page.dart';
import 'notifications_page.dart';
import 'analytics_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const FocusTimerPage(),
    const CalendarPage(),
    const NotificationsPage(),
    const AnalyticsPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2C1810), Color(0xFF3D2314)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          backgroundColor: Colors.transparent,
          indicatorColor: const Color(0xFFD4845C).withOpacity(0.3),
          elevation: 0,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Colors.white70),
              selectedIcon: Icon(Icons.home, color: Color(0xFFE8A87C)),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.timer_outlined, color: Colors.white70),
              selectedIcon: Icon(Icons.timer, color: Color(0xFFE8A87C)),
              label: 'Focus',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_today_outlined, color: Colors.white70),
              selectedIcon: Icon(Icons.calendar_today, color: Color(0xFFE8A87C)),
              label: 'Calendar',
            ),
            NavigationDestination(
              icon: Icon(Icons.notifications_outlined, color: Colors.white70),
              selectedIcon: Icon(Icons.notifications, color: Color(0xFFE8A87C)),
              label: 'Alerts',
            ),
            NavigationDestination(
              icon: Icon(Icons.analytics_outlined, color: Colors.white70),
              selectedIcon: Icon(Icons.analytics, color: Color(0xFFE8A87C)),
              label: 'Analytics',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outlined, color: Colors.white70),
              selectedIcon: Icon(Icons.person, color: Color(0xFFE8A87C)),
              label: 'Profile',
            ),
          ],
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        ),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A0F0A),
            Color(0xFF2C1810),
            Color(0xFF3D2314),
          ],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              _buildQuickStats(context),
              const SizedBox(height: 24),
              _buildQuickActions(context),
              const SizedBox(height: 24),
              const Text(
                'Today\'s Tasks',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE8A87C),
                ),
              ),
              const SizedBox(height: 16),
              const TaskListWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ClockWise',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE8A87C),
              ),
            ),
            Text(
              'Smart Time Management',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFD4845C), Color(0xFFE8A87C)],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFD4845C).withOpacity(0.3),
                blurRadius: 12,
              ),
            ],
          ),
          child: const Icon(
            Icons.access_time_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Consumer<TaskProvider>(
            builder: (context, taskProvider, _) {
              return GradientCard(
                gradient: const LinearGradient(
                  colors: [Color(0xFFD4845C), Color(0xFFE8A87C)],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.task_alt, color: Colors.white, size: 32),
                    const SizedBox(height: 8),
                    Text(
                      '${taskProvider.completedTasks.length}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'Completed',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Consumer<PomodoroProvider>(
            builder: (context, pomodoroProvider, _) {
              return GradientCard(
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5A3C), Color(0xFFD4845C)],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.timer, color: Colors.white, size: 32),
                    const SizedBox(height: 8),
                    Text(
                      '${pomodoroProvider.completedSessions}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'Sessions',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFFE8A87C),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _ActionButton(
                icon: Icons.add_task,
                label: 'Add Task',
                gradient: const LinearGradient(
                  colors: [Color(0xFFD4845C), Color(0xFFE8A87C)],
                ),
                onTap: () => _showAddTaskDialog(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ActionButton(
                icon: Icons.play_circle_outline,
                label: 'Start Focus',
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5A3C), Color(0xFFD4845C)],
                ),
                onTap: () {
                  // Navigate to focus timer
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2C1810),
        title: const Text(
          'New Task',
          style: TextStyle(color: Color(0xFFE8A87C)),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Enter task title',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xFFD4845C)),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                context.read<TaskProvider>().addTask(controller.text);
                context.read<NotificationProvider>().addNotification(
                      'Task Added',
                      'New task: ${controller.text}',
                    );
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4845C),
            ),
            child: const Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GradientCard(
        gradient: gradient,
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
