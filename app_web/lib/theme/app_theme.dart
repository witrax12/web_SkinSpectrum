import 'package:flutter/material.dart';

class AppColors {
  static const azulProfundo = Color(0xFF264653);
  static const azulMedianoche = Color(0xFF304C89);
  static const verdeTurquesa = Color(0xFF2A9D8F);
  static const terracota = Color(0xFFE76F51);
  static const mostaza = Color(0xFFE9C46A);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: "Montserrat",

    /// 🎨 Paleta principal
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.azulProfundo),

    /// 🧼 FONDO UNIFORME → BLANCO TOTAL
    scaffoldBackgroundColor: Colors.white,

    /// 👇 Opcional: quitar sombras raras o efectos en Material3
    cardColor: Colors.white,
    dialogBackgroundColor: Colors.white,

    /// 👇 Barra de scroll y otros detalles (cosmético)
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
  );
}
