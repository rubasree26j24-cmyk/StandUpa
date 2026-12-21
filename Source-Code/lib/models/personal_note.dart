class PersonalNote {
  final String id;
  final String title;
  final String category;
  final String content;
  final DateTime updatedAt;

  const PersonalNote({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.updatedAt,
  });

  PersonalNote copyWith({
    String? title,
    String? category,
    String? content,
    DateTime? updatedAt,
  }) {
    return PersonalNote(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'content': content,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory PersonalNote.fromJson(Map<String, dynamic> json) => PersonalNote(
        id: json['id'] as String,
        title: json['title'] as String? ?? 'Note',
        category: json['category'] as String? ?? 'General',
        content: json['content'] as String? ?? '',
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
            DateTime.now(),
      );
}
