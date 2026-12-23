import 'package:cloud_firestore/cloud_firestore.dart';

enum ComplaintStatus { submitted, inReview, resolved, closed }

extension ComplaintStatusExt on ComplaintStatus {
  String get label {
    switch (this) {
      case ComplaintStatus.submitted:
        return 'Submitted';
      case ComplaintStatus.inReview:
        return 'In Review';
      case ComplaintStatus.resolved:
        return 'Resolved';
      case ComplaintStatus.closed:
        return 'Closed';
    }
  }
}

class ComplaintRecord {
  final String id;
  final String studentUid;
  final String studentName;
  final String studentClass;
  final String advisorUid;
  final String advisorName;
  final String title;
  final String description;
  final String location;
  final String witnesses;
  final String evidenceRefs;
  final ComplaintStatus status;
  final String advisorReply;
  final DateTime? advisorRepliedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ComplaintRecord({
    required this.id,
    required this.studentUid,
    required this.studentName,
    required this.studentClass,
    required this.advisorUid,
    required this.advisorName,
    required this.title,
    required this.description,
    required this.location,
    required this.witnesses,
    required this.evidenceRefs,
    required this.status,
    this.advisorReply = '',
    this.advisorRepliedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'studentUid': studentUid,
    'studentName': studentName,
    'studentClass': studentClass,
    'advisorUid': advisorUid,
    'advisorName': advisorName,
    'title': title,
    'description': description,
    'location': location,
    'witnesses': witnesses,
    'evidenceRefs': evidenceRefs,
    'status': status.name,
    'advisorReply': advisorReply,
    if (advisorRepliedAt != null)
      'advisorRepliedAt': Timestamp.fromDate(advisorRepliedAt!),
    'createdAt': Timestamp.fromDate(createdAt),
    'updatedAt': Timestamp.fromDate(updatedAt),
  };

  factory ComplaintRecord.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data() ?? <String, dynamic>{};
    final statusName = data['status'] as String? ?? 'submitted';
    return ComplaintRecord(
      id: snapshot.id,
      studentUid: data['studentUid'] as String? ?? '',
      studentName: data['studentName'] as String? ?? 'Student',
      studentClass: data['studentClass'] as String? ?? '',
      advisorUid: data['advisorUid'] as String? ?? '',
      advisorName: data['advisorName'] as String? ?? 'Class Advisor',
      title: data['title'] as String? ?? 'Complaint',
      description: data['description'] as String? ?? '',
      location: data['location'] as String? ?? '',
      witnesses: data['witnesses'] as String? ?? '',
      evidenceRefs: data['evidenceRefs'] as String? ?? '',
      status: ComplaintStatus.values.firstWhere(
        (status) => status.name == statusName,
        orElse: () => ComplaintStatus.submitted,
      ),
      advisorReply: data['advisorReply'] as String? ?? '',
      advisorRepliedAt: (data['advisorRepliedAt'] as Timestamp?)?.toDate(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
