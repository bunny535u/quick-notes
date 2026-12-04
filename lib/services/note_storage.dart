import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

/// Handles offline persistence of notes using SharedPreferences.
class NoteStorage {
  static const String _storageKey = 'quick_notes_v1';

  Future<List<Note>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      return Note.decodeList(raw);
    } catch (_) {
      return [];
    }
  }

  Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, Note.encodeList(notes));
  }
}
