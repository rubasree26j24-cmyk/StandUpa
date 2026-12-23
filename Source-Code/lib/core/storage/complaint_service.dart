import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/complaint_record.dart';

class ComplaintService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  ComplaintService({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _complaints =>
      _firestore.collection('complaints');

  Stream<List<ComplaintRecord>> watchStudentComplaints(String studentUid) {
    return _complaints
        .where('studentUid', isEqualTo: studentUid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(ComplaintRecord.fromSnapshot)
              .toList(growable: false),
        );
  }

  Stream<List<ComplaintRecord>> watchAdvisorComplaints(String advisorUid) {
    return _complaints
        .where('advisorUid', isEqualTo: advisorUid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(ComplaintRecord.fromSnapshot)
              .toList(growable: false),
        );
  }

  Future<String> submitComplaint({
    required String advisorUid,
    required String advisorName,
    required String studentName,
    required String studentClass,
    required String title,
    required String description,
    required String location,
    required String witnesses,
    required String evidenceRefs,
  }) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('A signed-in student account is required.');
    }

    final now = DateTime.now();
    final complaint = ComplaintRecord(
      id: '',
      studentUid: user.uid,
      studentName: studentName,
      studentClass: studentClass,
      advisorUid: advisorUid,
      advisorName: advisorName,
      title: title,
      description: description,
      location: location,
      witnesses: witnesses,
      evidenceRefs: evidenceRefs,
      status: ComplaintStatus.submitted,
      createdAt: now,
      updatedAt: now,
    );

    final document = await _complaints.add(complaint.toJson());
    return document.id;
  }

  Future<void> updateStatus({
    required String complaintId,
    required ComplaintStatus status,
  }) {
    return _complaints.doc(complaintId).update({
      'status': status.name,
      'updatedAt': Timestamp.now(),
    });
  }

  Future<void> replyToComplaint({
    required String complaintId,
    required String reply,
  }) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('A signed-in advisor account is required.');
    }
    await _complaints.doc(complaintId).update({
      'advisorReply': reply.trim(),
      'advisorRepliedAt': Timestamp.now(),
      'updatedAt': Timestamp.now(),
    });
  }

  Future<void> deleteComplaint(String complaintId) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('A signed-in advisor account is required.');
    }
    await _complaints.doc(complaintId).delete();
  }
}
