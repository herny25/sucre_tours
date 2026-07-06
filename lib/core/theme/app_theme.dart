import 'package:flutter/material.dart';

/// Paleta inspirada en Sucre: base blanca (Ciudad Blanca),
/// primario terracota (techos coloniales), acento azul cielo andino.
abstract final class AppTheme {
  static const _seed = Color(0xFFB55A3C); // terracota
  static const skyBlue = Color(0xFF4FA3D1);

  static ThemeData light() => _base(Brightness.light);

  static ThemeData dark() => _base(Brightness.dark);

  static ThemeData _base(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      cardTheme: const CardThemeData(clipBehavior: Clip.antiAlias),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }
}
