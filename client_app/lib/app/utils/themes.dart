import 'package:flutter/material.dart';

final _darkSurface = Color(0xFF030303);
final _darkSurfaceBrightest = Color(0xFF292728);
final _darkSurfaceContainer = Color(0xFF262626);
final _darkSurfaceContainerHigh = Color(0xFF181818);
final _darkOnSurface = Color(0xFFF8F8F8);
final _darkOnSurfaceVariant = Color(0xFFCDCDCD);
final _darkOutline = Color(0xFF343434);

final _lightSurface = Color(0xFFDEDEDE);
final _lightSurfaceBrightest = Color(0xFFFFFFFF);
final _lightSurfaceContainer = Color.fromARGB(255, 220, 220, 220);
final _lightSurfaceContainerHigh = Color.fromARGB(255, 213, 213, 213);
final _lightOnSurface = Color(0xFF1F1B1C);
final _lightOnSurfaceVariant = Color(0xFFE0E0E0);
final _lightOutline = Color(0xFF6E6E6E);

final _primary = Color(0xFFFF3D83);
final _onPrimary = Color(0xFFFFFFFF);

final lightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: _lightSurface,
    surfaceBright: _lightSurfaceBrightest,
    surfaceContainer: _lightSurfaceContainer,
    surfaceContainerHigh: _lightSurfaceContainerHigh,
    onSurface: _lightOnSurface,
    onSurfaceVariant: _lightOnSurfaceVariant,
    primary: _primary,
    onPrimary: _onPrimary,
    outline: _lightOutline,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent, // 👈 AppBar color
    foregroundColor: _lightOnSurfaceVariant, // icons + title
    surfaceTintColor: Colors.transparent, // important
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: _darkSurface,
    surfaceBright: _darkSurfaceBrightest,
    surfaceContainer: _darkSurfaceContainer,
    surfaceContainerHigh: _darkSurfaceContainerHigh,
    onSurface: _darkOnSurface,
    onSurfaceVariant: _darkOnSurfaceVariant,
    primary: _primary,
    onPrimary: _onPrimary,
    outline: _darkOutline,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent, // 👈 AppBar color
    foregroundColor: _darkOnSurfaceVariant, // icons + title
    surfaceTintColor: Colors.transparent, // important
  ),
);
