import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unisync/providers/notes_provider.dart';
import 'screens/dashboard_screen.dart';
import 'screens/assignment_screen.dart';
import 'screens/mood_tracker_screen.dart';
import 'screens/focus_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/expenses_screen.dart';
import 'screens/attendancetracker_screen.dart';
import 'screens/resume_screen.dart';
import 'screens/health_screen.dart';



void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => NotesProvider(),
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unisync',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
      routes: {
        '/assignments': (context) => const AssignmentScreen(),
        '/mood': (context) => const MoodTrackerScreen(),
        '/focus': (context) => const FocusScreen(),
        '/health': (context) => const HealthScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/expenses': (context) => const ExpensesScreen(),
        '/attendancetracker': (context) => const AttendanceTrackerScreen(),
        '/resume': (context) => const ResumeScreen(),
        

      },
    );
  }
}