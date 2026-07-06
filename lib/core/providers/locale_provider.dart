import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const supportedLanguages = ['es', 'fr', 'en'];
const _prefsKey = 'preferredLang';

/// Se sobreescribe en main() con la instancia real ya inicializada.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override en main()'),
);

/// Idioma elegido por el usuario; null = usar el del sistema.
final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);

class LocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() {
    final saved = ref.read(sharedPreferencesProvider).getString(_prefsKey);
    return saved != null ? Locale(saved) : null;
  }

  Future<void> setLanguage(String code) async {
    assert(supportedLanguages.contains(code));
    state = Locale(code);
    await ref.read(sharedPreferencesProvider).setString(_prefsKey, code);
  }
}
