import 'dart:convert';

/// Represents a single offline note.
class Note {
  final String id;
  final String title;
  final String content;
  final DateTime updatedAt;
  final bool isPinned;
  final int colorIndex;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.updatedAt,
    this.isPinned = false,
    this.colorIndex = 0,
  });

  Note copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? updatedAt,
    bool? isPinned,
    int? colorIndex,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
      isPinned: isPinned ?? this.isPinned,
      colorIndex: colorIndex ?? this.colorIndex,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'updatedAt': updatedAt.toIso8601String(),
      'isPinned': isPinned,
      'colorIndex': colorIndex,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      content: map['content'] as String? ?? '',
      updatedAt: DateTime.tryParse(map['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      isPinned: map['isPinned'] as bool? ?? false,
      colorIndex: map['colorIndex'] as int? ?? 0,
    );
  }

  static String encodeList(List<Note> notes) {
    return jsonEncode(notes.map((n) => n.toMap()).toList());
  }

  static List<Note> decodeList(String source) {
    final List<dynamic> decoded = jsonDecode(source) as List<dynamic>;
    return decoded
        .map((item) => Note.fromMap(item as Map<String, dynamic>))
        .toList();
  }
}
