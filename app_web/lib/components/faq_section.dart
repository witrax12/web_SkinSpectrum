import 'package:flutter/material.dart';
import '../theme/colors.dart';

class FAQSection extends StatelessWidget {
  const FAQSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
      color: const Color(0xFFF6F6F6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Preguntas Frecuentes",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.azulProfundo,
            ),
          ),
          SizedBox(height: 30),
          FAQItem(
            question: "¿Es SkinSpectrum un diagnóstico definitivo?",
            answer:
                "No. Es un análisis preliminar asistido por IA. El diagnóstico final lo debe confirmar un dermatólogo.",
          ),
          FAQItem(
            question: "¿Qué tipo de imágenes se recomiendan?",
            answer:
                "Imágenes bien iluminadas, enfocadas y que muestren claramente la lesión dermatológica.",
          ),
          FAQItem(
            question: "¿La IA funciona con piel morena?",
            answer:
                "Sí. Nuestro dataset contiene miles de imágenes de distintos tonos de piel.",
          ),
        ],
      ),
    );
  }
}

class FAQItem extends StatelessWidget {
  final String question;
  final String answer;

  const FAQItem({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.azulProfundo,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            answer,
            style: const TextStyle(color: Colors.black87, height: 1.4),
          )
        ],
      ),
    );
  }
}
