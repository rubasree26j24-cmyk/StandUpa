import 'package:material_ui/material_ui.dart';

enum BullyingType {
  physical,
  verbal,
  social,
  emotional,
  cyber,
}

extension BullyingTypeExt on BullyingType {
  String get label {
    switch (this) {
      case BullyingType.physical:
        return 'Physical Bullying';
      case BullyingType.verbal:
        return 'Verbal Bullying';
      case BullyingType.social:
        return 'Social Bullying';
      case BullyingType.emotional:
        return 'Emotional Bullying';
      case BullyingType.cyber:
        return 'Cyberbullying';
    }
  }

  IconData get icon {
    switch (this) {
      case BullyingType.physical:
        return Icons.pan_tool_rounded;
      case BullyingType.verbal:
        return Icons.record_voice_over_rounded;
      case BullyingType.social:
        return Icons.groups_rounded;
      case BullyingType.emotional:
        return Icons.psychology_alt_rounded;
      case BullyingType.cyber:
        return Icons.phonelink_lock_rounded;
    }
  }

  Color get color {
    switch (this) {
      case BullyingType.physical:
        return const Color(0xFFDC2626);
      case BullyingType.verbal:
        return const Color(0xFF2563EB);
      case BullyingType.social:
        return const Color(0xFF7C3AED);
      case BullyingType.emotional:
        return const Color(0xFF0D9488);
      case BullyingType.cyber:
        return const Color(0xFF0284C7);
    }
  }
}

class IncidentRecord {
  final String id;
  final String title;
  final DateTime dateTime;
  final String location;
  final BullyingType type;
  final String description;
  final String witnesses;
  final String evidenceRefs;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const IncidentRecord({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.location,
    required this.type,
    required this.description,
    this.witnesses = '',
    this.evidenceRefs = '',
    this.notes = '',
    required this.createdAt,
    required this.updatedAt,
  });

  IncidentRecord copyWith({
    String? id,
    String? title,
    DateTime? dateTime,
    String? location,
    BullyingType? type,
    String? description,
    String? witnesses,
    String? evidenceRefs,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return IncidentRecord(
      id: id ?? this.id,
      title: title ?? this.title,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      type: type ?? this.type,
      description: description ?? this.description,
      witnesses: witnesses ?? this.witnesses,
      evidenceRefs: evidenceRefs ?? this.evidenceRefs,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'dateTime': dateTime.toIso8601String(),
        'location': location,
        'type': type.name,
        'description': description,
        'witnesses': witnesses,
        'evidenceRefs': evidenceRefs,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory IncidentRecord.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? 'verbal';
    final parsedType = BullyingType.values.firstWhere(
      (t) => t.name == typeName,
      orElse: () => BullyingType.verbal,
    );
    return IncidentRecord(
      id: json['id'] as String,
      title: json['title'] as String? ?? 'Incident',
      dateTime: DateTime.tryParse(json['dateTime'] as String? ?? '') ??
          DateTime.now(),
      location: json['location'] as String? ?? '',
      type: parsedType,
      description: json['description'] as String? ?? '',
      witnesses: json['witnesses'] as String? ?? '',
      evidenceRefs: json['evidenceRefs'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  String toFormattedSummary() {
    final d =
        '${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year} '
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    return '''
Incident Title: $title
Category: ${type.label}
Date & Time: $d
Location: $location

What Happened:
$description

Witnesses: ${witnesses.isEmpty ? 'None noted' : witnesses}
Evidence References: ${evidenceRefs.isEmpty ? 'None noted' : evidenceRefs}
Additional Notes: ${notes.isEmpty ? 'None' : notes}
'''.trim();
  }
}
