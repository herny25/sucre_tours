import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sucre_tours/app.dart';
import 'package:sucre_tours/core/providers/locale_provider.dart';

void main() {
  testWidgets('la app arranca y muestra la pantalla de bienvenida',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const SucreToursApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sucre Tours'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
