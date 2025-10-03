import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/mood_model.dart';

class MoodTrackerScreen extends StatefulWidget {
  const MoodTrackerScreen({super.key});

  @override
  State<MoodTrackerScreen> createState() => _MoodTrackerScreenState();
}

class _MoodTrackerScreenState extends State<MoodTrackerScreen> {
  final _moodBox = Hive.box<MoodModel>('moods');
  String _selectedMood = '';

  void _saveMood(String mood) {
    final newMood = MoodModel(mood: mood, date: DateTime.now());
    _moodBox.add(newMood);
    setState(() => _selectedMood = mood);
  }

  @override
  Widget build(BuildContext context) {
    final moods = _moodBox.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Mood Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('How are you feeling today?', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              children: ['😄', '😊', '😐', '😢', '😠'].map((mood) {
                return GestureDetector(
                  onTap: () => _saveMood(mood),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _selectedMood == mood ? Colors.orange.shade100 : Colors.white,
                      border: Border.all(color: Colors.orangeAccent),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: _selectedMood == mood
                          ? [BoxShadow(color: Colors.orangeAccent.withOpacity(0.6), blurRadius: 8)]
                          : [],
                    ),
                    child: Text(mood, style: const TextStyle(fontSize: 24)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text('Mood History', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: moods.length,
                itemBuilder: (context, index) {
                  final mood = moods[index];
                  return ListTile(
                    leading: Text(mood.mood, style: const TextStyle(fontSize: 22)),
                    title: Text('Date: ${mood.date.toLocal()}'.split(' ')[0]),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
