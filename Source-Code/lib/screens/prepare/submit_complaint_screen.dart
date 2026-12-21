import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/storage/complaint_service.dart';
import '../../core/utils/validators.dart';
import '../../providers/app_state.dart';

class SubmitComplaintScreen extends StatefulWidget {
  final AppState appState;

  const SubmitComplaintScreen({super.key, required this.appState});

  @override
  State<SubmitComplaintScreen> createState() => _SubmitComplaintScreenState();
}

class _SubmitComplaintScreenState extends State<SubmitComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  final _witnessesCtrl = TextEditingController();
  final _evidenceCtrl = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locationCtrl.dispose();
    _descriptionCtrl.dispose();
    _witnessesCtrl.dispose();
    _evidenceCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final user = widget.appState.currentUser;
    if (user == null) return;
    if (user.classAdvisorUid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Add your Class Advisor account details in Profile first.',
          ),
        ),
      );
      return;
    }

    var firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) {
      try {
        final credential = await FirebaseAuth.instance.signInAnonymously();
        firebaseUser = credential.user;
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Cloud complaint delivery is not configured yet.'),
            ),
          );
        }
        return;
      }
    }

    setState(() => _submitting = true);
    try {
      await ComplaintService().submitComplaint(
        advisorUid: user.classAdvisorUid,
        advisorName: user.classAdvisorName,
        studentName: user.displayName,
        studentClass: user.gradeOrSchoolNote,
        title: _titleCtrl.text.trim(),
        description: _descriptionCtrl.text.trim(),
        location: _locationCtrl.text.trim(),
        witnesses: _witnessesCtrl.text.trim(),
        evidenceRefs: _evidenceCtrl.text.trim(),
      );
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Complaint submitted to your Class Advisor.'),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not submit complaint: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.appState.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Complaint to Class Advisor')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.person_rounded),
                title: Text(
                  user?.classAdvisorName.isEmpty == false
                      ? user!.classAdvisorName
                      : 'Class Advisor not set',
                ),
                subtitle: Text(
                  user?.classAdvisorEmail.isEmpty == false
                      ? user!.classAdvisorEmail
                      : 'Add advisor details in Profile',
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _titleCtrl,
              validator: (value) =>
                  Validators.minLength(value, 3, label: 'Complaint title'),
              decoration: const InputDecoration(
                labelText: 'Complaint Title *',
                hintText: 'e.g., Repeated bullying after lunch',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationCtrl,
              validator: (value) =>
                  Validators.requiredField(value, label: 'Location'),
              decoration: const InputDecoration(
                labelText: 'Location *',
                hintText: 'e.g., Corridor, Bus, School WhatsApp group',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descriptionCtrl,
              maxLines: 5,
              validator: (value) =>
                  Validators.minLength(value, 10, label: 'Description'),
              decoration: const InputDecoration(
                labelText: 'What Happened *',
                alignLabelWithHint: true,
                hintText: 'Describe the incident calmly and factually.',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _witnessesCtrl,
              decoration: const InputDecoration(
                labelText: 'Witnesses (Optional)',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _evidenceCtrl,
              decoration: const InputDecoration(
                labelText: 'Evidence References (Optional)',
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: _submitting ? null : _submit,
              icon: const Icon(Icons.send_rounded),
              label: Text(
                _submitting ? 'Submitting...' : 'Submit to Class Advisor',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
