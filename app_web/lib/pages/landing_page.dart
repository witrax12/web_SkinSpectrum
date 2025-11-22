import 'package:flutter/material.dart';
import '../components/navbar.dart';
import '../components/footer.dart';
import '../components/hero_section.dart';
import '../components/feature_section.dart';
import '../components/stats_section.dart';
import '../components/doctor_section.dart';
import '../components/technology_section.dart';
import '../components/testimonials_section.dart';
import '../components/why_section.dart'; // 👈 NUEVA SECCIÓN IMPORTADA

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: const [
                SizedBox(height: 120),

                // 🔥 HERO PRINCIPAL
                HeroSection(),

                // 🔥 NUEVA SECCIÓN: ¿Por qué somos confiables?
                WhySection(),

                // 🔥 FUNCIONALIDADES
                FeatureSection(),

                // 🔥 ESTADÍSTICAS BONITAS
                StatsSection(),

                // 🔥 MÉDICOS / CÓMO SE USA
                DoctorSection(),

                // 🔥 TECNOLOGÍA / IA
                TechnologySection(),

                // 🔥 TESTIMONIOS
                TestimonialsSection(),

                // 🔥 FOOTER
                Footer(),
              ],
            ),
          ),

          // 🔥 NAVBAR FIJO
          const NavBar(),
        ],
      ),
    );
  }
}
