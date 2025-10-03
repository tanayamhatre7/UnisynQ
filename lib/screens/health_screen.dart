import 'package:flutter/material.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({Key? key}) : super(key: key);

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  int waterCups = 0;
  static const int waterTarget = 10;

  int totalCalories = 0;
  Map<String, int> foodCalories = {
    'Wheat Roti': 70,
    'Rice Roti': 80,
    'Rice (1 bowl)': 130,
    'Egg': 78,
    'Dal Curry': 100,
    'Chicken Curry': 200,
    'Apple': 52,
    'Banana': 89,
    'Cucumber': 16,
    'Tomato': 22,
  };

  List<Map<String, String>> exercisePlans = [
    {'title': 'Weight Loss', 'details': '• 20 min HIIT\n• 30 squats\n• 20 push-ups'},
    {'title': 'Muscle Gain', 'details': '• 4x12 bench press\n• 4x10 deadlifts\n• 3x15 curls'},
    {'title': 'Cardio', 'details': '• 30 min running\n• 20 min cycling\n• 15 min jump rope'},
  ];

  String selectedPlan = '';

  void addCalories(int value) {
    setState(() {
      totalCalories += value;
    });
  }

  void resetCalories() {
    setState(() {
      totalCalories = 0;
    });
  }

  void addCustomCalories() async {
    final TextEditingController customController = TextEditingController();
    final value = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add custom item'),
        content: TextField(
          controller: customController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Enter calories'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, null), child: const Text('Cancel')),
          TextButton(
              onPressed: () {
                final entered = int.tryParse(customController.text);
                Navigator.pop(context, entered);
              },
              child: const Text('Add'))
        ],
      ),
    );
    if (value != null && value > 0) {
      addCalories(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Tracker'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🌊 Water Intake Tracker
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Water Intake (10 glasses)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: waterCups / waterTarget,
                    backgroundColor: Colors.grey.shade300,
                    color: Colors.blue,
                    minHeight: 12,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if (waterCups > 0) waterCups--;
                          });
                        },
                      ),
                      Text('$waterCups / $waterTarget glasses',
                          style: const TextStyle(fontSize: 16)),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            if (waterCups < waterTarget) waterCups++;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 🍱 Calorie Tracker
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Calorie Tracker',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Total Calories: $totalCalories kcal',
                      style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: foodCalories.entries.map((entry) {
                      return ElevatedButton(
                        onPressed: () => addCalories(entry.value),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange.shade400),
                        child: Text('${entry.key}\n+${entry.value}'),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: addCustomCalories,
                        icon: const Icon(Icons.add),
                        label: const Text('Add custom'),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                          onPressed: resetCalories, child: const Text('Reset calories')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 🏋️‍♀️ Exercise Planner
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Exercise Planner',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: exercisePlans.map((plan) {
                      return ElevatedButton(
                        onPressed: () {
                          setState(() {
                            selectedPlan = plan['title']!;
                          });
                        },
                        child: Text(plan['title']!),
                      );
                    }).toList(),
                  ),
                  if (selectedPlan.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        exercisePlans
                            .firstWhere((p) => p['title'] == selectedPlan)['details']!,
                        style: const TextStyle(fontSize: 16),
                      ),
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
