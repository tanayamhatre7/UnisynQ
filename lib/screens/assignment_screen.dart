import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/assignment_model.dart';

class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({Key? key}) : super(key: key);

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  final _box = Hive.box<AssignmentModel>('assignments');
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController();
  DateTime? _selectedDate;

  void _addAssignment() {
    if (_titleController.text.isEmpty || _subjectController.text.isEmpty || _selectedDate == null) return;

    final newAssignment = AssignmentModel(
      title: _titleController.text,
      subject: _subjectController.text,
      dueDate: _selectedDate!,
    );

    _box.add(newAssignment);
    _titleController.clear();
    _subjectController.clear();
    setState(() => _selectedDate = null);
  }

  @override
  Widget build(BuildContext context) {
    final assignments = _box.values.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Assignments')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: _subjectController, decoration: const InputDecoration(labelText: 'Subject')),
            Row(
              children: [
                Text(_selectedDate == null
                    ? 'Select Due Date'
                    : 'Due: ${_selectedDate!.toLocal()}'.split(' ')[0]),
                IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now().subtract(const Duration(days: 1)),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => _selectedDate = picked);
                  },
                )
              ],
            ),
            ElevatedButton(onPressed: _addAssignment, child: const Text('Add Assignment')),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: assignments.length,
                itemBuilder: (context, index) {
                  final a = assignments[index];
                  return Card(
                    color: const Color(0xFFFFE5B4),
                    elevation: 6,
                    shadowColor: Colors.orange.shade200,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(a.title),
                      subtitle: Text('Subject: ${a.subject}\nDue: ${a.dueDate.toLocal()}'.split(' ')[0]),
                      trailing: Checkbox(
                        value: a.isCompleted,
                        onChanged: (val) {
                          a.isCompleted = val!;
                          a.save();
                          setState(() {});
                        },
                      ),
                    ),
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
