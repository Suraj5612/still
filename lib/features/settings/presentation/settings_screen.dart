import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/screen_body.dart';
import '../../profile/data/profile_providers.dart';
import '../../profile/presentation/name_form.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final name = ref.watch(profileProvider).value?.displayName ?? '';

    return ScreenBody(
      children: [
        Text('Settings', style: theme.textTheme.headlineMedium),
        const SizedBox(height: 24),
        Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Your name'),
            subtitle: Text(name),
            trailing: const Icon(Icons.edit_outlined),
            onTap: () => showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text('Change name'),
                scrollable: true,
                content: SizedBox(
                  width: 320,
                  child: NameForm(
                    buttonLabel: 'Save',
                    initialName: name,
                    onSaved: () => Navigator.of(dialogContext).pop(),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'More preferences will arrive in later milestones.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
