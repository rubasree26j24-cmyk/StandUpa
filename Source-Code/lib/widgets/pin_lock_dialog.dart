import 'package:material_ui/material_ui.dart';

import '../core/utils/validators.dart';
import '../providers/app_state.dart';

class PrivacyLockGate extends StatefulWidget {
  final AppState appState;
  final Widget child;
  final String sectionTitle;

  const PrivacyLockGate({
    super.key,
    required this.appState,
    required this.child,
    this.sectionTitle = 'Private Student Records',
  });

  @override
  State<PrivacyLockGate> createState() => _PrivacyLockGateState();
}

class _PrivacyLockGateState extends State<PrivacyLockGate> {
  final _pinController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _unlock() {
    final pin = _pinController.text.trim();
    if (pin.length != 4) {
      setState(() => _error = 'Enter your 4-digit privacy PIN.');
      return;
    }
    final ok = widget.appState.verifyPin(pin);
    if (!ok) {
      setState(() => _error = 'Incorrect PIN. Please try again.');
    } else {
      _pinController.clear();
      setState(() => _error = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.appState.currentUser;
    final locked =
        (user?.pinLockEnabled ?? false) && !widget.appState.isSessionUnlocked;

    if (!locked) return widget.child;

    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.lock_rounded,
                    size: 34,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${widget.sectionTitle} Locked',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter your 4-digit privacy PIN to view your saved incident records and personal notes.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _pinController,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  maxLength: 4,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    labelText: '4-Digit Privacy PIN',
                    errorText: _error,
                    counterText: '',
                  ),
                  onSubmitted: (_) => _unlock(),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _unlock,
                    icon: const Icon(Icons.lock_open_rounded),
                    label: const Text('Unlock'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<String?> showSetPinDialog(BuildContext context) async {
  final formKey = GlobalKey<FormState>();
  final controller = TextEditingController();

  final result = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Set 4-Digit Privacy PIN'),
      content: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'This PIN protects your Personal Reference notes and Incident Documentation on this device.',
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              validator: Validators.pinValidator,
              decoration: const InputDecoration(
                labelText: 'Enter 4-digit PIN',
                counterText: '',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (formKey.currentState?.validate() ?? false) {
              Navigator.of(ctx).pop(controller.text.trim());
            }
          },
          child: const Text('Save PIN'),
        ),
      ],
    ),
  );
  controller.dispose();
  return result;
}
