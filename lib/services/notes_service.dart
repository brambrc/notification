import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/note.dart';
import 'notification_service.dart';

class NotesService extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> get notes => _notes;

  final NotificationService _notificationService = NotificationService();

  NotesService() {
    loadNotes();
  }

  Future<void> loadNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = prefs.getStringList('notes') ?? [];
      
      _notes = notesJson.map((noteJson) {
        final noteMap = json.decode(noteJson);
        return Note.fromJson(noteMap);
      }).toList();
      
      // Sort notes by creation date (newest first)
      _notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading notes: $e');
      }
    }
  }

  Future<void> saveNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = _notes.map((note) => json.encode(note.toJson())).toList();
      await prefs.setStringList('notes', notesJson);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving notes: $e');
      }
    }
  }

  Future<void> addNote({
    required String title,
    required String content,
  }) async {
    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );

    _notes.insert(0, note);
    await saveNotes();
    notifyListeners();

    // Show notification when note is added
    await _notificationService.showNoteAddedNotification();
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index] = Note(
        id: id,
        title: title,
        content: content,
        createdAt: _notes[index].createdAt,
        updatedAt: DateTime.now(),
      );
      await saveNotes();
      notifyListeners();
    }
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((note) => note.id == id);
    await saveNotes();
    notifyListeners();
  }

  Note? getNoteById(String id) {
    try {
      return _notes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  int get notesCount => _notes.length;
}
