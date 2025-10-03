import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Map<String, dynamic>> _expenses = [];
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _selectedCategory = 'Food';

  final List<String> _categories = ['Food', 'Transport', 'Phone Recharge', 'Shopping', 'Xerox', 'Bills' ,'Other'];

  void _addExpense() {
    final amount = double.tryParse(_amountController.text.trim());
    final note = _noteController.text.trim();

    if (amount != null && note.isNotEmpty) {
      setState(() {
        _expenses.add({
          'amount': amount,
          'category': _selectedCategory,
          'note': note,
          'date': DateTime.now(),
        });
        _amountController.clear();
        _noteController.clear();
      });
    }
  }

  double get _monthlyTotal {
    final now = DateTime.now();
    return _expenses
        .where((e) => e['date'].month == now.month && e['date'].year == now.year)
        .fold(0.0, (sum, e) => sum + e['amount']);
  }

  Map<String, double> get _categoryStats {
    Map<String, double> stats = {};
    for (var e in _expenses) {
      final category = e['category'];
      stats[category] = (stats[category] ?? 0) + e['amount'];
    }
    return stats;
  }

  @override
  Widget build(BuildContext context) {
    final peach = const Color(0xFFFFD1B3);
    final textColor = Colors.brown.shade700;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        backgroundColor: peach,
        foregroundColor: textColor,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Add Expense', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount (₹)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
              decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Note', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addExpense,
              style: ElevatedButton.styleFrom(backgroundColor: peach, foregroundColor: textColor),
              child: const Text('Add'),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: peach.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: peach.withOpacity(0.4), blurRadius: 6, offset: const Offset(0, 4))
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total this month:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("₹${_monthlyTotal.toStringAsFixed(2)}", style: TextStyle(color: textColor)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Category-wise Stats', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: [
                  ..._categoryStats.entries.map((entry) {
                    return ListTile(
                      title: Text(entry.key),
                      trailing: Text("₹${entry.value.toStringAsFixed(2)}"),
                    );
                  }),
                  const Divider(),
                  const Text('Recent Expenses', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  ..._expenses.reversed.map((exp) {
                    return Card(
                      color: peach.withOpacity(0.5),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: peach,
                          child: Text("₹${exp['amount'].toStringAsFixed(0)}", style: const TextStyle(fontSize: 12)),
                        ),
                        title: Text(exp['note']),
                        subtitle: Text("${exp['category']} • ${DateFormat('dd MMM').format(exp['date'])}"),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
