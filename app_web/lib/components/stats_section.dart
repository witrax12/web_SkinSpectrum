import 'package:flutter/material.dart';
import '../theme/colors.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 70),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            "Resultados que respaldan nuestra tecnología",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.azulProfundo,
            ),
          ),
          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              StatBox(
                value: "95%",
                text: "Precisión del modelo CNN en lesiones cutáneas",
              ),
              StatBox(
                value: "+12,000",
                text: "Imágenes dermatológicas analizadas",
              ),
              StatBox(
                value: "0.8s",
                text: "Tiempo promedio de diagnóstico",
              ),
            ],
          )
        ],
      ),
    );
  }
}

class StatBox extends StatelessWidget {
  final String value;
  final String text;

  const StatBox({
    super.key,
    required this.value,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.bold,
            color: AppColors.verdeTurquesa,   // ✔ CAMBIADO
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: 200,
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        )
      ],
    );
  }
}
