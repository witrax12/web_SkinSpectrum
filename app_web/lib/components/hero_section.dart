import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/animate.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
  width: double.infinity,        // 👈 Asegura ANCHO COMPLETO
  height: isMobile ? 780 : 620,  // 👈 Un poco más alto para que luzca
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [
        AppColors.azulMedianoche.withOpacity(0.35),
        AppColors.azulProfundo.withOpacity(0.35),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),
  child: Stack(

        children: [
          // -----------------------------------------------------
          // IMAGEN DE FONDO (MUCHO MÁS VISIBLE)
          // -----------------------------------------------------
          Positioned.fill(
            child: Opacity(
              opacity: 0.55, // AUMENTADO (ANTES 0.22)
              child: Image.network(
                "https://blog.oncosalud.pe/hubfs/tipos-de-cancer-de-piel-todo-lo-que-debes-saber.webp",
                fit: BoxFit.cover,
              ),
            ),
          ),

          // -----------------------------------------------------
          // DEGRADADO SUPERIOR (MUCHO MÁS SUAVE)
          // -----------------------------------------------------
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.azulMedianoche.withOpacity(0.25),
                    AppColors.azulProfundo.withOpacity(0.40),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // -----------------------------------------------------
          // TEXTO IZQUIERDO
          // -----------------------------------------------------
          Padding(
            padding: EdgeInsets.only(left: isMobile ? 30 : 80),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeIn(
                  delay: const Duration(milliseconds: 150),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.white.withOpacity(0.20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.32),
                      ),
                    ),
                    child: const Text(
                      "Análisis inteligente para todo tipo de piel",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                const FadeIn(
                  delay: Duration(milliseconds: 250),
                  child: Text(
                    "Diagnóstico Dermatológico\nAsistido por IA",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const FadeIn(
                  delay: Duration(milliseconds: 350),
                  child: SizedBox(
                    width: 500,
                    child: Text(
                      "SkinSpectrum analiza imágenes de lesiones cutáneas para detectar "
                      "señales tempranas usando inteligencia artificial.",
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.5,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
