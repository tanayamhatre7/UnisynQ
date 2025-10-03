import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final peach = const Color.fromARGB(255, 115, 225, 239); // Soft peach
    final mustard = const Color.fromARGB(255, 121, 88, 255); // Mustard yellow
    final textColor = const Color.fromARGB(255, 252, 252, 252); // Warm dark brown for text
    final appBarColor = const Color.fromARGB(255, 81, 95, 255); // Warm orange for app bar

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 18, 14, 11), // Warm off-white background
      appBar: AppBar(
        title: const Text("Unisync Dashboard"),
        backgroundColor: appBarColor,
        foregroundColor: const Color.fromARGB(255, 253, 250, 250),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          children: [
            _dashboardCard(context, "Profile", Icons.person, peach, mustard, textColor, '/profile'),
            _dashboardCard(context, "Assignments", Icons.assignment,peach, mustard, textColor, '/assignments'),
            _dashboardCard(context, "Notes", Icons.track_changes,peach, mustard, textColor, '/notes'),
            _dashboardCard(context, "Mood", Icons.emoji_emotions, peach, mustard,textColor, '/mood'),
            _dashboardCard(context, "Focus", Icons.timer, peach, mustard, textColor, '/focus'),
            _dashboardCard(context, "Health", Icons.favorite, peach, mustard, textColor, '/health'),
            _dashboardCard(context, "Expenses", Icons.attach_money, peach, mustard, textColor, '/expenses'),
            _dashboardCard(context, "Attendance", Icons.calendar_today,peach, mustard, textColor, '/attendancetracker'),
            _dashboardCard(context, "Resume", Icons.assignment,peach, mustard, textColor, '/resume'),
            
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    Color startColor,
    Color endColor,
    Color textColor,
    String? routeName,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 6,
      shadowColor: Colors.orange.withOpacity(0.2),
      child: InkWell(
        onTap: routeName != null
            ? () => Navigator.pushNamed(context, routeName)
            : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [startColor, endColor],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 36, color: textColor),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}