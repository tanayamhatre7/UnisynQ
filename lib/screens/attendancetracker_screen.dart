import 'package:flutter/material.dart';

class AttendanceTrackerScreen extends StatefulWidget {
  const AttendanceTrackerScreen({super.key});

  @override
  State<AttendanceTrackerScreen> createState() => _AttendanceTrackerScreenState();
}

class _AttendanceTrackerScreenState extends State<AttendanceTrackerScreen> {
  int collegeDays = 0;
  int lecturesPerDay = 0;
  int numSubjects = 0;
  bool setupDone = false;

  List<String> subjectNames = [];
  List<List<String>> attendanceRecords = [];

  final presentColor = Colors.green.shade100;
  final absentColor = Colors.red.shade100;
  final cancelledColor = Colors.grey.shade300;

  final List<String> statusOptions = ['Present', 'Absent', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance Tracker")),
      body: setupDone ? _buildAttendanceScreen() : _buildInitialSetup(),
    );
  }

  Widget _buildInitialSetup() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(labelText: 'No. of college days'),
            keyboardType: TextInputType.number,
            onChanged: (val) => collegeDays = int.tryParse(val) ?? 0,
          ),
          TextField(
            decoration: const InputDecoration(labelText: 'Lectures per day'),
            keyboardType: TextInputType.number,
            onChanged: (val) => lecturesPerDay = int.tryParse(val) ?? 0,
          ),
          TextField(
            decoration: const InputDecoration(labelText: 'No. of subjects'),
            keyboardType: TextInputType.number,
            onChanged: (val) => numSubjects = int.tryParse(val) ?? 0,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              setState(() {
                subjectNames = List.generate(numSubjects, (i) => 'Subject ${i + 1}');
                attendanceRecords = List.generate(numSubjects, (_) => []);
                setupDone = true;
              });
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceScreen() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Text("Edit Subject Names:", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          for (int i = 0; i < subjectNames.length; i++)
            TextField(
              controller: TextEditingController(text: subjectNames[i]),
              decoration: InputDecoration(labelText: 'Subject ${i + 1}'),
              onChanged: (val) => subjectNames[i] = val,
            ),
          const SizedBox(height: 16),
          const Text("Mark Today's Attendance"),
          const SizedBox(height: 10),
          for (int i = 0; i < subjectNames.length; i++)
            _attendanceSelector(i),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => setState(() {}),
            child: const Text('Refresh Stats'),
          ),
          const SizedBox(height: 16),
          _buildStats()
        ],
      ),
    );
  }

  Widget _attendanceSelector(int subjectIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(subjectNames[subjectIndex], style: const TextStyle(fontWeight: FontWeight.w500)),
        Row(
          children: statusOptions.map((status) {
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => attendanceRecords[subjectIndex].add(status)),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: status == 'Present'
                        ? presentColor
                        : status == 'Absent'
                            ? absentColor
                            : cancelledColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(child: Text(status)),
                ),
              ),
            );
          }).toList(),
        )
      ],
    );
  }

  Widget _buildStats() {
    int total = 0;
    int attended = 0;
    int cancelled = 0;

    for (var subject in attendanceRecords) {
      for (var status in subject) {
        if (status == 'Present') attended++;
        if (status == 'Cancelled') cancelled++;
        if (status != 'Cancelled') total++;
      }
    }

    final percentage = total == 0 ? 0 : (attended / total * 100);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Total Lectures (excluding cancelled): $total"),
        Text("Attended: $attended"),
        Text("Cancelled: $cancelled"),
        Text("Attendance %: ${percentage.toStringAsFixed(2)}%"),
      ],
    );
  }
}