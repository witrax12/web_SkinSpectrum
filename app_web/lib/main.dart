import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

import 'pages/landing_page.dart';
import 'pages/about_page.dart';   // 👈 IMPORTAR LA NUEVA
import 'pages/contact_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SkinSpectrum Web',
      theme: AppTheme.lightTheme,

      initialRoute: '/',

      routes: {
        '/': (context) => const LandingPage(),

        // 👇 AQUÍ ESTABA EL PROBLEMA
        '/nosotros': (context) => const AboutPage(),

        '/contacto': (context) => const ContactPage(),
      },
    );
  }
}
