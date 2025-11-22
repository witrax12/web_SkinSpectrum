import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/animate.dart';
import '../utils/section_keys.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key}) : super(key: SectionKeys.aboutKey);


  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 20 : 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const FadeIn(
                delay: Duration(milliseconds: 100),
                child: Text(
                  "Nuestro Equipo",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF264653),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const FadeIn(
                delay: Duration(milliseconds: 200),
                child: Text(
                  "Las mentes detrás de SkinSpectrum",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 60),

              FadeIn(
                delay: const Duration(milliseconds: 300),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    int crossAxisCount = constraints.maxWidth < 800 ? 1 : 3;

                    return GridView.count(
                      shrinkWrap: true,
                      crossAxisSpacing: 30,
                      mainAxisSpacing: 30,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: crossAxisCount,
                      children: const [
                        _TeamCard(
                          image: "src/content/team/images/milian.png",
                          name: "Jose de Jesús Milian Ribera",
                          role:
                              "Desarrollador de IA y arquitecto de la app móvil y backend.",
                        ),
                        _TeamCard(
                          image: "src/content/team/images/ruby.png",
                          name: "Diana Ruby Ojeda Colohua",
                          role:
                              "Investigadora principal en dermatología y documentación científica.",
                        ),
                        _TeamCard(
                          image: "src/content/team/images/angelica.png",
                          name: "Angélica Lagunes Serna",
                          role:
                              "Encargada de documentación, análisis de requerimientos y QA.",
                        ),
                        _TeamCard(
                          image: "src/content/team/images/lalo.png",
                          name: "Eduardo Morales Morales",
                          role:
                              "Desarrollador web y conexión con base de datos para plataforma médica.",
                        ),
                        _TeamCard(
                          image: "src/content/team/images/eder.png",
                          name: "Eder Aldez",
                          role: "Inspiración y apoyo conceptual del proyecto.",
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamCard extends StatelessWidget {
  final String image;
  final String name;
  final String role;

  const _TeamCard({
    required this.image,
    required this.name,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.4),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  image,
                  height: 110,
                  width: 110,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF264653),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                role,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
