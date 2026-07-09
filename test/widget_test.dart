import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sucre_tours/app.dart';
import 'package:sucre_tours/core/providers/locale_provider.dart';
import 'package:sucre_tours/features/auth/data/auth_repository.dart';
import 'package:sucre_tours/features/auth/providers/auth_providers.dart';

class _FakeAuthRepository extends Fake implements AuthRepository {
  @override
  User? get currentUser => null;

  @override
  Stream<User?> authStateChanges() => Stream.value(null);
}

void main() {
  testWidgets('sin sesión, la app muestra la pantalla de login',
      (tester) async {
    // Simula que el usuario ya eligió español (prueba también la persistencia).
    SharedPreferences.setMockInitialValues({'preferredLang': 'es'});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
        ],
        child: const SucreToursApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sucre Tours'), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsOneWidget);
    expect(find.text('Continuar con Google'), findsOneWidget);
  });
}
