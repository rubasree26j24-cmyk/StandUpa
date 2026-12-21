import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../core/utils/validators.dart';
import '../../models/incident_record.dart';
import '../../providers/app_state.dart';

class IncidentFormScreen extends StatefulWidget {
  final AppState appState;
  final IncidentRecord? existing;

  const IncidentFormScreen({super.key, required this.appState, this.existing});

  @override
  State<IncidentFormScreen> createState() => _IncidentFormScreenState();
}

class _IncidentFormScreenState extends State<IncidentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _descriptionCtrl;
  late final TextEditingController _witnessesCtrl;
  late final TextEditingController _evidenceCtrl;
  late final TextEditingController _notesCtrl;

  late DateTime _selectedDateTime;
  late BullyingType _selectedType;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _locationCtrl = TextEditingController(text: e?.location ?? '');
    _descriptionCtrl = TextEditingController(text: e?.description ?? '');
    _witnessesCtrl = TextEditingController(text: e?.witnesses ?? '');
    _evidenceCtrl = TextEditingController(text: e?.evidenceRefs ?? '');
    _notesCtrl = TextEditingController(text: e?.notes ?? '');
    _selectedDateTime = e?.dateTime ?? DateTime.now();
    _selectedType = e?.type ?? BullyingType.verbal;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locationCtrl.dispose();
    _descriptionCtrl.dispose();
    _witnessesCtrl.dispose();
    _evidenceCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date != null) {
      setState(() {
        _selectedDateTime = DateTime(
          date.year,
          date.month,
          date.day,
          _selectedDateTime.hour,
          _selectedDateTime.minute,
        );
      });
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );
    if (time != null) {
      setState(() {
        _selectedDateTime = DateTime(
          _selectedDateTime.year,
          _selectedDateTime.month,
          _selectedDateTime.day,
          time.hour,
          time.minute,
        );
      });
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);

    final now = DateTime.now();
    final record = IncidentRecord(
      id: widget.existing?.id ?? 'inc_${now.microsecondsSinceEpoch}',
      title: _titleCtrl.text.trim(),
      dateTime: _selectedDateTime,
      location: _locationCtrl.text.trim(),
      type: _selectedType,
      description: _descriptionCtrl.text.trim(),
      witnesses: _witnessesCtrl.text.trim(),
      evidenceRefs: _evidenceCtrl.text.trim(),
      notes: _notesCtrl.text.trim(),
      createdAt: widget.existing?.createdAt ?? now,
      updatedAt: now,
    );

    await widget.appState.addOrUpdateIncident(record);
    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    final dateText = DateFormat('dd MMM yyyy').format(_selectedDateTime);
    final timeText = DateFormat('hh:mm a').format(_selectedDateTime);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Incident Record' : 'New Incident Record'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleCtrl,
              validator: (v) =>
                  Validators.minLength(v, 3, label: 'Incident title'),
              decoration: const InputDecoration(
                labelText: 'Incident Title *',
                hintText: 'e.g., Corridor intimidation after lunch',
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<BullyingType>(
              initialValue: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Type of Bullying *',
              ),
              items: BullyingType.values
                  .map(
                    (t) => DropdownMenuItem(
                      value: t,
                      child: Row(
                        children: [
                          Icon(t.icon, size: 18, color: t.color),
                          const SizedBox(width: 8),
                          Text(t.label),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedType = v);
              },
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today_rounded, size: 18),
                    label: Text(dateText),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.access_time_rounded, size: 18),
                    label: Text(timeText),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationCtrl,
              validator: (v) => Validators.requiredField(v, label: 'Location'),
              decoration: const InputDecoration(
                labelText: 'Location *',
                hintText: 'e.g., Class 8B, Bus Route 4, WhatsApp Group',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descriptionCtrl,
              maxLines: 4,
              validator: (v) =>
                  Validators.minLength(v, 10, label: 'Description'),
              decoration: const InputDecoration(
                labelText: 'What Happened (Factual Description) *',
                hintText: 'Write clearly what was said or done, in order.',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _witnessesCtrl,
              decoration: const InputDecoration(
                labelText: 'Witness Information (Optional)',
                hintText: 'Names/classes of classmates or staff nearby',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _evidenceCtrl,
              decoration: const InputDecoration(
                labelText: 'Evidence References (Optional)',
                hintText: 'e.g., 3 screenshots saved on phone, torn notebook',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Additional Notes / Support Needed (Optional)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: const Icon(Icons.save_rounded),
                label: Text(
                  isEdit ? 'Save Changes' : 'Save Privately on Device',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
