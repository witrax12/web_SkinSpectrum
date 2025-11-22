import 'package:flutter/material.dart';
import '../components/navbar.dart';
import '../components/footer.dart';
import '../components/about_section.dart'; // 👈 AQUI ESTA todo lo bonito

class NosotrosPage extends StatelessWidget {
  const NosotrosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          // NAVBAR FIJO
          NavBar(),

          // CONTENIDO SCROLLEABLE
          Positioned.fill(
            top: 120,
            child: SingleChildScrollView(
              child: Column(
                children: [

                  // HERO SUPER BONITO (curva + fondo degradado)
                  HeroSectionNosotros(),

                  SizedBox(height: 40),

                  // TODA LA INFO: timeline moderno + mision vision valores + cards animadas
                  AboutSection(),

                  SizedBox(height: 60),

                  Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
