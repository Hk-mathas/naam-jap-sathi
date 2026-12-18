import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naam_jap_sathi/core/providers/app_providers.dart';
import 'package:naam_jap_sathi/shared/models/user_model.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  final _photoUrlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      final userModel = ref.watch(userModelProvider);
      if (userModel != null) {
        final user = userModel.copyWith(
          name: _nameController.text.isEmpty ? null : _nameController.text,
          photoUrl: _photoUrlController.text.isEmpty ? null : _photoUrlController.text,
        );
        ref.read(userModelProvider.notifier).update((state) => user);
      }
      Navigator.of(context).pushReplacementNamed(AppConstants.routeHome);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userModel = ref.watch(userModelProvider);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.profileSetup),
        backgroundColor: AppConstants.saffron,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: localizations.name,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.nameRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _photoUrlController,
                decoration: InputDecoration(
                  labelText: localizations.photoUrl,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != null && !value.startsWith('http')) {
                    return localizations.invalidUrl;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.saffron,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                child: Text(localizations.save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}