import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/profile_providers.dart';
import '../data/profile_repository.dart';

/// Name field and save button, shared by onboarding and Settings.
class NameForm extends ConsumerStatefulWidget {
  const NameForm({
    super.key,
    required this.buttonLabel,
    this.initialName = '',
    this.onSaved,
  });

  final String buttonLabel;
  final String initialName;
  final VoidCallback? onSaved;

  @override
  ConsumerState<NameForm> createState() => _NameFormState();
}

class _NameFormState extends ConsumerState<NameForm> {
  late final _controller = TextEditingController(text: widget.initialName);
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;
  String? _saveError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _saveError = null;
    });
    try {
      await ref.read(profileRepositoryProvider).saveName(_controller.text);
      // Saving on first launch replaces this screen, so check before using it.
      if (!mounted) return;
      widget.onSaved?.call();
    } catch (error, stack) {
      debugPrint('Saving the name failed: $error\n$stack');
      if (mounted) {
        setState(() => _saveError = 'Could not save. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _controller,
            autofocus: true,
            maxLength: ProfileRepository.maxNameLength,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _save(),
            decoration: InputDecoration(
              labelText: 'Your name',
              border: const OutlineInputBorder(),
              errorText: _saveError,
            ),
            validator: (value) =>
                (value ?? '').trim().isEmpty ? 'Enter your name' : null,
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(widget.buttonLabel),
          ),
        ],
      ),
    );
  }
}
