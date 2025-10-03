import 'package:flutter/material.dart';
import 'dart:async';

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  int _minutes = 25;
  int _remainingSeconds = 0;
  Timer? _timer;
  bool _isRunning = false;
  final List<int> _focusHistory = [];

  void _startTimer() {
    setState(() {
      _remainingSeconds = _minutes * 60;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        _stopTimer(save: true);
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _stopTimer({bool save = false}) {
    if (_timer != null) _timer!.cancel();
    if (save) {
      int focusedMinutes = ((_minutes * 60 - _remainingSeconds) / 60).round();
      _focusHistory.add(focusedMinutes);
    }
    setState(() {
      _isRunning = false;
      _remainingSeconds = 0;
    });
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double _averageFocus() {
    if (_focusHistory.isEmpty) return 0;
    return _focusHistory.reduce((a, b) => a + b) / _focusHistory.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Focus Timer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (!_isRunning)
              Slider(
                min: 5,
                max: 120,
                value: _minutes.toDouble(),
                divisions: 23,
                label: '$_minutes minutes',
                onChanged: (value) => setState(() => _minutes = value.toInt()),
              ),
            const SizedBox(height: 20),
            Text(
              _formatTime(_isRunning ? _remainingSeconds : _minutes * 60),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            if (!_isRunning)
              ElevatedButton(
                onPressed: _startTimer,
                child: const Text('Start Focus'),
              )
            else
              ElevatedButton(
                onPressed: () => _stopTimer(save: true),
                child: const Text('Stop & Save'),
              ),
            const SizedBox(height: 30),
            Text('Average Focus Time: ${_averageFocus().toStringAsFixed(1)} min',
                style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
