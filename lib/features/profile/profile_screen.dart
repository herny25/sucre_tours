import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/providers/locale_provider.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/providers/auth_providers.dart';
import '../auth/widgets/auth_form_helpers.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _name = TextEditingController();
  final _country = TextEditingController();
  bool _busy = false;
  bool _seeded = false;

  @override
  void dispose() {
    _name.dispose();
    _country.dispose();
    super.dispose();
  }

  Future<void> _changePhoto(String uid) async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1280,
      imageQuality: 80,
    );
    if (picked == null) return;
    setState(() => _busy = true);
    try {
      final storageRef =
          FirebaseStorage.instance.ref('users/$uid/avatar.jpg');
      await storageRef.putData(
        await picked.readAsBytes(),
        SettableMetadata(contentType: 'image/jpeg'),
      );
      final url = await storageRef.getDownloadURL();
      await ref.read(authRepositoryProvider).updateProfile(uid, photoUrl: url);
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save(String uid) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(authRepositoryProvider).updateProfile(
            uid,
            displayName: _name.text.trim(),
            country: _country.text.trim(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.saved)));
      }
    } catch (e) {
      if (mounted) showAuthError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setLanguage(String uid, String code) async {
    await ref.read(localeProvider.notifier).setLanguage(code);
    await ref.read(authRepositoryProvider).updateProfile(
          uid,
          preferredLang: code,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final userAsync = ref.watch(currentUserProvider);
    final user = userAsync.value;

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!_seeded) {
      _name.text = user.displayName;
      _country.text = user.country ?? '';
      _seeded = true;
    }

    final currentLang = ref.watch(localeProvider)?.languageCode ??
        Localizations.localeOf(context).languageCode;
    final langLabels = {
      'es': l10n.languageSpanish,
      'fr': l10n.languageFrench,
      'en': l10n.languageEnglish,
    };

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundImage: user.photoUrl != null
                          ? CachedNetworkImageProvider(user.photoUrl!)
                          : null,
                      child: user.photoUrl == null
                          ? Text(
                              user.displayName.isNotEmpty
                                  ? user.displayName[0].toUpperCase()
                                  : '?',
                              style: const TextStyle(fontSize: 32),
                            )
                          : null,
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: IconButton.filled(
                        tooltip: l10n.changePhoto,
                        icon: const Icon(Icons.camera_alt, size: 18),
                        onPressed:
                            _busy ? null : () => _changePhoto(user.uid),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  user.email,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.name),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _country,
                decoration: InputDecoration(labelText: l10n.country),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 16),
              DropdownMenu<String>(
                initialSelection: currentLang,
                label: Text(l10n.language),
                expandedInsets: EdgeInsets.zero,
                dropdownMenuEntries: [
                  for (final code in supportedLanguages)
                    DropdownMenuEntry(value: code, label: langLabels[code]!),
                ],
                onSelected: (code) {
                  if (code != null) _setLanguage(user.uid, code);
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _busy ? null : () => _save(user.uid),
                child: Text(l10n.save),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => ref.read(authRepositoryProvider).signOut(),
                icon: const Icon(Icons.logout),
                label: Text(l10n.signOut),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
