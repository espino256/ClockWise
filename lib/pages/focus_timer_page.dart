import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pomodoro_provider.dart';
import '../providers/notification_provider.dart';

class FocusTimerPage extends StatelessWidget {
  const FocusTimerPage({super.key});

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
          padding: const EdgeInsets.all(24.0),
          child: Consumer<PomodoroProvider>(
            builder: (context, provider, _) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Focus Timer',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE8A87C),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildStateChip(context, provider),
                  const SizedBox(height: 24),
                  _buildTimerCircle(context, provider),
                  const SizedBox(height: 24),
                  _buildControls(context, provider),
                  const SizedBox(height: 20),
                  _buildSessionCounter(provider),
                  const SizedBox(height: 20),
                  _buildSettingsButton(context, provider),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStateChip(BuildContext context, PomodoroProvider provider) {
    String label;
    Color color;

    switch (provider.state) {
      case PomodoroState.work:
        label = 'Work Session';
        color = const Color(0xFFD4845C);
        break;
      case PomodoroState.shortBreak:
        label = 'Short Break';
        color = const Color(0xFF8B5A3C);
        break;
      case PomodoroState.longBreak:
        label = 'Long Break';
        color = const Color(0xFFE8A87C);
        break;
    }

    return GestureDetector(
      onTap: () => _showSessionPicker(context, provider),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.7)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_drop_down, color: Colors.white),
          ],
        ),
      ),
    );
  }

  void _showSessionPicker(BuildContext context, PomodoroProvider provider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2C1810),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Session Type',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE8A87C),
              ),
            ),
            const SizedBox(height: 20),
            _buildSessionOption(
              context,
              provider,
              'Work Session',
              '25 minutes',
              PomodoroState.work,
              const Color(0xFFD4845C),
            ),
            const SizedBox(height: 12),
            _buildSessionOption(
              context,
              provider,
              'Short Break',
              '5 minutes',
              PomodoroState.shortBreak,
              const Color(0xFF8B5A3C),
            ),
            const SizedBox(height: 12),
            _buildSessionOption(
              context,
              provider,
              'Long Break',
              '15 minutes',
              PomodoroState.longBreak,
              const Color(0xFFE8A87C),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionOption(
    BuildContext context,
    PomodoroProvider provider,
    String title,
    String duration,
    PomodoroState state,
    Color color,
  ) {
    final isSelected = provider.state == state;
    return GestureDetector(
      onTap: () {
        provider.setSession(state);
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(colors: [color, color.withOpacity(0.7)])
              : null,
          color: isSelected ? null : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.white.withOpacity(0.2),
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.white70,
                  ),
                ),
                Text(
                  duration,
                  style: TextStyle(
                    fontSize: 14,
                    color: isSelected ? Colors.white70 : Colors.white54,
                  ),
                ),
              ],
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerCircle(BuildContext context, PomodoroProvider provider) {
    return GestureDetector(
      onTap: provider.isRunning ? null : () => _showTimerSettings(context, provider),
      child: SizedBox(
        width: 220,
        height: 220,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 220,
              height: 220,
              child: CircularProgressIndicator(
                value: provider.progress,
                strokeWidth: 10,
                backgroundColor: Colors.white.withOpacity(0.1),
                valueColor: AlwaysStoppedAnimation<Color>(
                  _getStateColor(provider.state),
                ),
              ),
            ),
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _getStateColor(provider.state).withOpacity(0.2),
                    _getStateColor(provider.state).withOpacity(0.1),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: _getStateColor(provider.state).withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    provider.timeDisplay,
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: _getStateColor(provider.state),
                    ),
                  ),
                  if (!provider.isRunning)
                    Text(
                      'Tap to edit',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTimerSettings(BuildContext context, PomodoroProvider provider) {
    int minutes = provider.remainingSeconds ~/ 60;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2C1810),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Set Timer Duration',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE8A87C),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      if (minutes > 1) setState(() => minutes -= 5);
                      if (minutes < 1) minutes = 1;
                    },
                    icon: const Icon(Icons.remove_circle, color: Color(0xFFD4845C), size: 40),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '$minutes min',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    onPressed: () => setState(() => minutes += 5),
                    icon: const Icon(Icons.add_circle, color: Color(0xFFD4845C), size: 40),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [5, 10, 15, 25, 30, 45, 60].map((m) {
                  return GestureDetector(
                    onTap: () => setState(() => minutes = m),
                    child: Chip(
                      label: Text('$m min'),
                      backgroundColor: minutes == m
                          ? const Color(0xFFD4845C)
                          : Colors.white.withOpacity(0.1),
                      labelStyle: TextStyle(
                        color: minutes == m ? Colors.white : Colors.white70,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    provider.setCustomDuration(minutes * 60);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4845C),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Set Timer',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStateColor(PomodoroState state) {
    switch (state) {
      case PomodoroState.work:
        return const Color(0xFFD4845C);
      case PomodoroState.shortBreak:
        return const Color(0xFF8B5A3C);
      case PomodoroState.longBreak:
        return const Color(0xFFE8A87C);
    }
  }

  Widget _buildControls(BuildContext context, PomodoroProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildControlButton(
          icon: provider.isRunning ? Icons.pause : Icons.play_arrow,
          label: provider.isRunning ? 'Pause' : 'Start',
          gradient: const LinearGradient(
            colors: [Color(0xFFD4845C), Color(0xFFE8A87C)],
          ),
          onPressed: () {
            if (provider.isRunning) {
              provider.pause();
            } else {
              provider.start();
              context.read<NotificationProvider>().addNotification(
                    'Timer Started',
                    'Focus session has begun!',
                  );
            }
          },
        ),
        const SizedBox(width: 24),
        _buildControlButton(
          icon: Icons.refresh,
          label: 'Reset',
          gradient: const LinearGradient(
            colors: [Color(0xFF8B5A3C), Color(0xFFD4845C)],
          ),
          onPressed: () => provider.reset(),
        ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required LinearGradient gradient,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCounter(PomodoroProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, color: Color(0xFFD4845C)),
          const SizedBox(width: 12),
          Text(
            'Completed Sessions: ${provider.completedSessions}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE8A87C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsButton(BuildContext context, PomodoroProvider provider) {
    return TextButton.icon(
      onPressed: () => _showTimerSettings(context, provider),
      icon: const Icon(Icons.settings, color: Color(0xFFD4845C)),
      label: const Text(
        'Timer Settings',
        style: TextStyle(color: Color(0xFFD4845C)),
      ),
    );
  }
}
