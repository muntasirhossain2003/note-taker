import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/database_service.dart';

class NotesProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  List<Note> _notes = [];
  bool _isLoading = false;
  bool _isInitialized = false;

  List<Note> get notes => _notes;
  bool get isLoading => _isLoading;

  Future<void> loadNotes() async {
    _isLoading = true;
    notifyListeners();

    _notes = await _db.getAllNotes();

    // Add demo notes if database is empty and not initialized
    if (_notes.isEmpty && !_isInitialized) {
      await _addDemoNotes();
      _notes = await _db.getAllNotes();
      _isInitialized = true;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _addDemoNotes() async {
    final now = DateTime.now();

    final demoNotes = [
      Note(
        title: 'Welcome to Notes App! 👋',
        content:
            'This is your first note. You can create, edit, and delete notes. Try tapping on this note to edit it, or create a new one using the + button below.',
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(days: 2)),
      ),
      Note(
        title: 'Shopping List 🛒',
        content:
            'Milk\nBread\nEggs\nCheese\nApples\nBananas\nChicken\nRice\nPasta\nTomatoes',
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(hours: 5)),
      ),
      Note(
        title: 'Meeting Notes 📝',
        content:
            'Discussed project timeline and deliverables.\n\nKey Points:\n- Launch date: Next month\n- Team size: 5 members\n- Budget approved\n- Weekly check-ins on Mondays\n\nAction items:\n- Prepare presentation\n- Review design mockups\n- Schedule follow-up meeting',
        createdAt: now.subtract(const Duration(days: 3)),
        updatedAt: now.subtract(const Duration(hours: 12)),
      ),
      Note(
        title: 'Book Recommendations 📚',
        content:
            '1. "The Pragmatic Programmer" - Essential for developers\n2. "Clean Code" - Writing maintainable code\n3. "Design Patterns" - Software architecture\n4. "Atomic Habits" - Building better habits\n5. "Deep Work" - Focus and productivity',
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
      Note(
        title: 'Project Ideas 💡',
        content:
            'Mobile app for habit tracking\nPersonal finance dashboard\nRecipe collection with meal planner\nFitness progress tracker\nLanguage learning companion app\n\nFocus on Flutter for cross-platform development!',
        createdAt: now.subtract(const Duration(days: 7)),
        updatedAt: now.subtract(const Duration(days: 3)),
      ),
    ];

    for (final note in demoNotes) {
      await _db.insertNote(note);
    }
  }

  Future<void> addNote(Note note) async {
    final id = await _db.insertNote(note);
    _notes.insert(0, note.copyWith(id: id));
    notifyListeners();
  }

  Future<void> updateNote(Note note) async {
    await _db.updateNote(note);
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
      notifyListeners();
    }
  }

  Future<void> deleteNote(int id) async {
    await _db.deleteNote(id);
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
  }

  Future<Note?> getNote(int id) async {
    return await _db.getNote(id);
  }
}
