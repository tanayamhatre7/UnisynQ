import 'package:flutter/material.dart';
import '../models/note.dart';

class NotesProvider with ChangeNotifier {
  List<Note> _notes = [];
  List<String> _notebooks = []; // <-- add this

  List<Note> get notes => _notes;
  List<String> get notebooks => _notebooks; // <-- add this

  void addNote(Note note) {
    _notes.add(note);
    notifyListeners();
  }

  void addNotebook(String notebook) {
    _notebooks.add(notebook);
    notifyListeners();
  }
}
