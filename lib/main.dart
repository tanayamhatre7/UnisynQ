import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/assignment_model.dart';
import 'models/mood_model.dart'; // import mood model
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Register Hive adapters
  Hive.registerAdapter(AssignmentModelAdapter());
  Hive.registerAdapter(MoodModelAdapter());




  // Open Hive boxes
  await Hive.openBox<AssignmentModel>('assignments');
  await Hive.openBox<MoodModel>('moods');

  runApp(const MyApp());
  
}
